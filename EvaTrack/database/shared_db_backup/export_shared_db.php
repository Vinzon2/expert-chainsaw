<?php
/**
 * EvaTrack / Shared Capstone Database Exporter (Pure PHP PDO)
 *
 * Exports the complete schema and data of `shared_db` into `shared_db_latest.sql`
 * without requiring `mysqldump`. Safe against broken legacy views and cross-user DEFINERs.
 *
 * Usage:
 *   php database/shared_db_backup/export_shared_db.php
 *   php database/shared_db_backup/export_shared_db.php --host=127.0.0.1 --port=3306 --user=root --password=secret --db=shared_db
 *   php database/shared_db_backup/export_shared_db.php --include-ephemeral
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

$opts = getopt('', ['host::', 'port::', 'user::', 'password::', 'db::', 'out::', 'include-ephemeral']);

$host     = $opts['host']     ?? ($env['DB_HOST']        ?? $env['SHARED_DB_HOST']     ?? '127.0.0.1');
$port     = $opts['port']     ?? ($env['DB_PORT']        ?? $env['SHARED_DB_PORT']     ?? '3306');
$database = $opts['db']       ?? ($env['DB_V2_DATABASE'] ?? $env['DB_DATABASE']        ?? $env['SHARED_DB_DATABASE'] ?? 'shared_db');
$username = $opts['user']     ?? ($env['DB_USERNAME']    ?? $env['SHARED_DB_USERNAME'] ?? 'root');
$password = array_key_exists('password', $opts)
    ? (string) $opts['password']
    : ($env['DB_PASSWORD'] ?? $env['SHARED_DB_PASSWORD'] ?? '');
$outFile  = $opts['out']      ?? (__DIR__ . '/shared_db_latest.sql');
$includeEphemeral = array_key_exists('include-ephemeral', $opts);

// Ephemeral runtime tables whose schema is exported, but transient data is skipped by default
$ephemeralTables = [
    'cache',
    'cache_locks',
    'sessions',
    'jobs',
    'job_batches',
    'failed_jobs',
    'personal_access_tokens',
    'realtime_outbox',
];

// ---------------------------------------------------------------------------
// 2. Connect via PDO
// ---------------------------------------------------------------------------
echo "Connecting to MySQL ({$host}:{$port} / {$database})...\n";
try {
    $dsn = "mysql:host={$host};port={$port};dbname={$database};charset=utf8mb4";
    $pdo = new PDO($dsn, $username, $password, [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::MYSQL_ATTR_USE_BUFFERED_QUERY => true,
    ]);
} catch (Throwable $e) {
    fwrite(STDERR, "ERROR: Failed to connect to database: {$e->getMessage()}\n");
    exit(1);
}

$fp = fopen($outFile, 'wb');
if (!$fp) {
    fwrite(STDERR, "ERROR: Unable to open output file for writing: {$outFile}\n");
    exit(1);
}

$write = static function (string $sql) use ($fp): void {
    fwrite($fp, $sql);
};

$timestamp = date('Y-m-d H:i:s T');
$write("-- ============================================================================\n");
$write("-- Shared Capstone Database Backup (EvaTrack / SafeTrack / ResQperation)\n");
$write("-- Database : `{$database}`\n");
$write("-- Exported : {$timestamp}\n");
$write("-- Generator: export_shared_db.php (Pure PHP PDO)\n");
$write("-- ============================================================================\n\n");
$write("SET NAMES utf8mb4;\n");
$write("SET TIME_ZONE = '+08:00';\n");
$write("SET FOREIGN_KEY_CHECKS = 0;\n");
$write("SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';\n");
$write("SET UNIQUE_CHECKS = 0;\n\n");

// ---------------------------------------------------------------------------
// 3. Discover base tables & views
// ---------------------------------------------------------------------------
$allObjects = $pdo->query('SHOW FULL TABLES')->fetchAll(PDO::FETCH_NUM);
$baseTables = [];
$views      = [];

foreach ($allObjects as $row) {
    if (($row[1] ?? '') === 'VIEW') {
        $views[] = $row[0];
    } else {
        $baseTables[] = $row[0];
    }
}
sort($baseTables);
sort($views);

$totalRowsExported = 0;
$batchSize = 200;

foreach ($baseTables as $table) {
    $createRow = $pdo->query("SHOW CREATE TABLE `{$table}`")->fetch(PDO::FETCH_NUM);
    $createSql = $createRow[1] ?? '';

    $write("-- ----------------------------------------------------------------------------\n");
    $write("-- Table structure for `{$table}`\n");
    $write("-- ----------------------------------------------------------------------------\n");
    $write("DROP TABLE IF EXISTS `{$table}`;\n");
    $write($createSql . ";\n\n");

    if (!$includeEphemeral && in_array($table, $ephemeralTables, true)) {
        $write("-- (Transient runtime data skipped for `{$table}`)\n\n");
        continue;
    }

    $count = (int) $pdo->query("SELECT COUNT(*) FROM `{$table}`")->fetchColumn();
    if ($count === 0) {
        continue;
    }

    // Column metadata (exclude MySQL GENERATED columns and detect binary columns)
    $colInfo = $pdo->query("SHOW COLUMNS FROM `{$table}`")->fetchAll(PDO::FETCH_ASSOC);
    $colNames = [];
    $binaryCols = [];
    foreach ($colInfo as $ci) {
        if (stripos((string) ($ci['Extra'] ?? ''), 'GENERATED') !== false) {
            continue;
        }
        $colNames[] = $ci['Field'];
        if (preg_match('/(blob|binary|varbinary|bit)/i', (string) ($ci['Type'] ?? ''))) {
            $binaryCols[$ci['Field']] = true;
        }
    }
    $quotedCols = implode(', ', array_map(static fn ($c) => "`{$c}`", $colNames));

    $write("-- Dumping data for `{$table}` ({$count} rows)\n");

    $stmt = $pdo->query("SELECT {$quotedCols} FROM `{$table}`");
    $batch = [];
    $tableRows = 0;

    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $vals = [];
        foreach ($colNames as $col) {
            $val = $row[$col];
            if ($val === null) {
                $vals[] = 'NULL';
            } elseif (isset($binaryCols[$col])) {
                $vals[] = $val === '' ? "''" : '0x' . bin2hex((string) $val);
            } elseif (is_int($val) || is_float($val)) {
                $vals[] = (string) $val;
            } else {
                $vals[] = $pdo->quote((string) $val);
            }
        }
        $batch[] = '(' . implode(', ', $vals) . ')';
        $tableRows++;
        $totalRowsExported++;

        if (count($batch) >= $batchSize) {
            $write("INSERT INTO `{$table}` ({$quotedCols}) VALUES\n" . implode(",\n", $batch) . ";\n");
            $batch = [];
        }
    }

    if (!empty($batch)) {
        $write("INSERT INTO `{$table}` ({$quotedCols}) VALUES\n" . implode(",\n", $batch) . ";\n");
    }
    $write("\n");
}

// ---------------------------------------------------------------------------
// 4. Export valid views (strip DEFINER / SQL SECURITY DEFINER for portability)
// ---------------------------------------------------------------------------
$exportedViews = 0;
$skippedViews  = [];

foreach ($views as $view) {
    try {
        // Test view validity before exporting so broken legacy views don't crash teammate imports
        $pdo->query("SELECT 1 FROM `{$view}` LIMIT 1")->fetchAll();
        $viewRow = $pdo->query("SHOW CREATE VIEW `{$view}`")->fetch(PDO::FETCH_NUM);
        $viewSql = $viewRow[1] ?? '';

        // Make portable across any MySQL user/host
        $viewSql = preg_replace('/CREATE\s+ALGORITHM=\w+\s+DEFINER=`[^`]+`@`[^`]+`\s+SQL\s+SECURITY\s+\w+\s+VIEW/i', 'CREATE OR REPLACE VIEW', $viewSql);
        $viewSql = preg_replace('/DEFINER=`[^`]+`@`[^`]+`\s*/i', '', (string) $viewSql);

        $write("-- ----------------------------------------------------------------------------\n");
        $write("-- View structure for `{$view}`\n");
        $write("-- ----------------------------------------------------------------------------\n");
        $write("DROP VIEW IF EXISTS `{$view}`;\n");
        $write($viewSql . ";\n\n");
        $exportedViews++;
    } catch (Throwable $e) {
        $skippedViews[] = $view;
        $write("-- Skipped invalid legacy view `{$view}`: " . str_replace(["\r", "\n"], ' ', $e->getMessage()) . "\n\n");
    }
}

$write("SET UNIQUE_CHECKS = 1;\n");
$write("SET FOREIGN_KEY_CHECKS = 1;\n");
fclose($fp);

$sizeKb = round(filesize($outFile) / 1024, 1);
echo "Export complete!\n";
echo "  Output file    : {$outFile} ({$sizeKb} KB)\n";
echo "  Base tables    : " . count($baseTables) . "\n";
echo "  Total rows     : {$totalRowsExported}\n";
echo "  Views exported : {$exportedViews}\n";
if (!empty($skippedViews)) {
    echo "  Views skipped  : " . implode(', ', $skippedViews) . " (invalid legacy view)\n";
}
