<?php
/**
 * EvaTrack / Shared Capstone Database Importer (Pure PHP PDO)
 *
 * Lets any team member recreate and populate their local `shared_db` in one command
 * with zero dependency on `mysql` CLI or Laravel/Composer.
 *
 * Usage:
 *   php database/shared_db_backup/import_shared_db.php
 *   php database/shared_db_backup/import_shared_db.php --host=127.0.0.1 --port=3306 --user=root --password= --db=shared_db
 *   php database/shared_db_backup/import_shared_db.php --fresh   (drops & recreates target DB before importing)
 */

declare(strict_types=1);

if (PHP_SAPI !== 'cli') {
    fwrite(STDERR, "This script must be run from the command line.\n");
    exit(1);
}

// ---------------------------------------------------------------------------
// 1. Parse .env (supports EvaTrack, SafeTrack, and ResQperation formats)
// ---------------------------------------------------------------------------
function loadDotEnv(array $paths): array
{
    foreach ($paths as $path) {
        if (!is_file($path)) {
            continue;
        }
        $env = [];
        foreach (file($path, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES) ?: [] as $line) {
            $trimmed = trim($line);
            if ($trimmed === '' || str_starts_with($trimmed, '#')) {
                continue;
            }
            $pos = strpos($trimmed, '=');
            if ($pos === false) {
                continue;
            }
            $key = trim(substr($trimmed, 0, $pos));
            $val = trim(substr($trimmed, $pos + 1));
            if (
                (str_starts_with($val, '"') && str_ends_with($val, '"')) ||
                (str_starts_with($val, "'") && str_ends_with($val, "'"))
            ) {
                $val = substr($val, 1, -1);
            }
            $env[$key] = $val;
        }
        return $env;
    }
    return [];
}

$env = loadDotEnv([
    __DIR__ . '/../../.env',
    getcwd() . '/.env',
]);

$opts = getopt('', ['host::', 'port::', 'user::', 'password::', 'db::', 'file::', 'fresh']);

$host     = $opts['host']     ?? ($env['DB_HOST']        ?? $env['SHARED_DB_HOST']     ?? '127.0.0.1');
$port     = $opts['port']     ?? ($env['DB_PORT']        ?? $env['SHARED_DB_PORT']     ?? '3306');
$database = $opts['db']       ?? ($env['DB_V2_DATABASE'] ?? $env['DB_DATABASE']        ?? $env['SHARED_DB_DATABASE'] ?? 'shared_db');
$username = $opts['user']     ?? ($env['DB_USERNAME']    ?? $env['SHARED_DB_USERNAME'] ?? 'root');
$password = array_key_exists('password', $opts)
    ? (string) $opts['password']
    : ($env['DB_PASSWORD'] ?? $env['SHARED_DB_PASSWORD'] ?? '');
$sqlFile  = $opts['file']     ?? (__DIR__ . '/shared_db_latest.sql');
$fresh    = array_key_exists('fresh', $opts);

if (!is_file($sqlFile)) {
    fwrite(STDERR, "ERROR: SQL dump file not found: {$sqlFile}\n");
    exit(1);
}

// Validate database identifier to prevent malformed SQL
if (!preg_match('/^[A-Za-z0-9_]+$/', $database)) {
    fwrite(STDERR, "ERROR: Invalid database name '{$database}'. Use letters, numbers, and underscores only.\n");
    exit(1);
}

// ---------------------------------------------------------------------------
// 2. Connect to MySQL server & create target database if needed
// ---------------------------------------------------------------------------
echo "Connecting to MySQL server ({$host}:{$port} as {$username})...\n";
try {
    $pdo = new PDO("mysql:host={$host};port={$port};charset=utf8mb4", $username, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    ]);
} catch (Throwable $e) {
    fwrite(STDERR, "ERROR: Could not connect to MySQL: {$e->getMessage()}\n");
    fwrite(STDERR, "Tip: Pass credentials explicitly, e.g.:\n");
    fwrite(STDERR, "  php import_shared_db.php --host=127.0.0.1 --port=3306 --user=root --password=YOUR_PASS --db=shared_db\n");
    exit(1);
}

if ($fresh) {
    echo "Dropping existing database `{$database}` (--fresh)...\n";
    $pdo->exec("DROP DATABASE IF EXISTS `{$database}`");
}

echo "Ensuring database `{$database}` exists...\n";
$pdo->exec("CREATE DATABASE IF NOT EXISTS `{$database}` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci");
$pdo->exec("USE `{$database}`");
$pdo->exec("SET NAMES utf8mb4");
$pdo->exec("SET FOREIGN_KEY_CHECKS = 0");

// ---------------------------------------------------------------------------
// 3. Stream & execute SQL statements cleanly (respects strings & comments)
// ---------------------------------------------------------------------------
echo "Importing " . basename($sqlFile) . " (" . round(filesize($sqlFile) / 1024, 1) . " KB)...\n";

$fp = fopen($sqlFile, 'rb');
if (!$fp) {
    fwrite(STDERR, "ERROR: Unable to open SQL file: {$sqlFile}\n");
    exit(1);
}

$buffer     = '';
$inSingle   = false;
$inDouble   = false;
$inBacktick = false;
$inBlockCmt = false;
$executed   = 0;
$t0         = microtime(true);

while (($line = fgets($fp)) !== false) {
    $len = strlen($line);
    $trimmedLine = ltrim($line);

    // Fast-skip standalone single-line comments when outside quotes/block comments
    if (!$inSingle && !$inDouble && !$inBacktick && !$inBlockCmt) {
        if ($trimmedLine === '' || str_starts_with($trimmedLine, '--') || str_starts_with($trimmedLine, '#')) {
            continue;
        }
    }

    for ($i = 0; $i < $len; $i++) {
        $ch   = $line[$i];
        $next = ($i + 1 < $len) ? $line[$i + 1] : '';

        if ($inBlockCmt) {
            if ($ch === '*' && $next === '/') {
                $inBlockCmt = false;
                $i++;
            }
            continue;
        }

        if ($inSingle) {
            $buffer .= $ch;
            if ($ch === '\\' && $next !== '') {
                $buffer .= $next;
                $i++;
            } elseif ($ch === "'") {
                if ($next === "'") {
                    $buffer .= $next;
                    $i++;
                } else {
                    $inSingle = false;
                }
            }
            continue;
        }

        if ($inDouble) {
            $buffer .= $ch;
            if ($ch === '\\' && $next !== '') {
                $buffer .= $next;
                $i++;
            } elseif ($ch === '"') {
                $inDouble = false;
            }
            continue;
        }

        if ($inBacktick) {
            $buffer .= $ch;
            if ($ch === '`') {
                $inBacktick = false;
            }
            continue;
        }

        // Start of comments
        if ($ch === '/' && $next === '*') {
            $inBlockCmt = true;
            $i++;
            continue;
        }
        if ($ch === '-' && $next === '-' && ($i + 2 >= $len || ctype_space($line[$i + 2]))) {
            break; // rest of line is comment
        }

        // Start of quotes
        if ($ch === "'") {
            $inSingle = true;
            $buffer .= $ch;
            continue;
        }
        if ($ch === '"') {
            $inDouble = true;
            $buffer .= $ch;
            continue;
        }
        if ($ch === '`') {
            $inBacktick = true;
            $buffer .= $ch;
            continue;
        }

        // Statement delimiter
        if ($ch === ';') {
            $statement = trim($buffer);
            $buffer = '';
            if ($statement !== '') {
                try {
                    $pdo->exec($statement);
                    $executed++;
                } catch (Throwable $e) {
                    $preview = substr(preg_replace('/\s+/', ' ', $statement) ?? $statement, 0, 220);
                    fwrite(STDERR, "\nERROR executing statement #{$executed}:\n  {$preview}...\n  MySQL: {$e->getMessage()}\n");
                    fclose($fp);
                    exit(1);
                }
            }
            continue;
        }

        $buffer .= $ch;
    }
}

$trailing = trim($buffer);
if ($trailing !== '') {
    $pdo->exec($trailing);
    $executed++;
}

fclose($fp);
$pdo->exec("SET FOREIGN_KEY_CHECKS = 1");

// ---------------------------------------------------------------------------
// 4. Verify imported database
// ---------------------------------------------------------------------------
$tables = $pdo->query("SHOW FULL TABLES WHERE Table_type = 'BASE TABLE'")->fetchAll(PDO::FETCH_NUM);
$views  = $pdo->query("SHOW FULL TABLES WHERE Table_type = 'VIEW'")->fetchAll(PDO::FETCH_NUM);
$elapsed = round(microtime(true) - $t0, 2);

echo "\nImport successful in {$elapsed}s!\n";
echo "  Target DB      : `{$database}` ({$host}:{$port})\n";
echo "  Statements run : {$executed}\n";
echo "  Tables present : " . count($tables) . "\n";
echo "  Views present  : " . count($views) . "\n";
