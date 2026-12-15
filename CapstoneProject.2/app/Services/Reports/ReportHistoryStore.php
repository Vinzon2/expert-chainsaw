<?php

namespace App\Services\Reports;

use Illuminate\Support\Facades\Storage;

class ReportHistoryStore
{
    private const FILE_PATH = 'external_report_history.json';

    /**
     * Retrieve persisted report history for the given key and keep session in sync.
     */
    public static function get(string $key): array
    {
        $sessionItems = session($key, []);
        if (!is_array($sessionItems)) {
            $sessionItems = [];
        }

        $diskItems = self::readAllFromDisk()[$key] ?? [];
        if (!is_array($diskItems)) {
            $diskItems = [];
        }

        if (empty($diskItems)) {
            if (!empty($sessionItems) && !app()->runningUnitTests()) {
                self::writeKeyToDisk($key, $sessionItems);
            }
            return $sessionItems;
        }

        if (empty($sessionItems)) {
            session([$key => $diskItems]);
            return $diskItems;
        }

        $merged = self::mergeUnique($sessionItems, $diskItems);
        session([$key => $merged]);

        return $merged;
    }

    /**
     * Persist report history to both session and private local storage.
     */
    public static function put(string $key, array $items): void
    {
        $values = array_values($items);
        session([$key => $values]);
        self::writeKeyToDisk($key, $values);
    }

    private static function readAllFromDisk(): array
    {
        if (app()->runningUnitTests()) {
            return [];
        }

        try {
            $disk = Storage::disk('local');
            if (!$disk->exists(self::FILE_PATH)) {
                return [];
            }

            $decoded = json_decode((string) $disk->get(self::FILE_PATH), true);
            return is_array($decoded) ? $decoded : [];
        } catch (\Throwable) {
            return [];
        }
    }

    private static function writeKeyToDisk(string $key, array $items): void
    {
        if (app()->runningUnitTests()) {
            return;
        }

        try {
            $all = self::readAllFromDisk();
            $all[$key] = array_values($items);
            Storage::disk('local')->put(
                self::FILE_PATH,
                json_encode($all, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES)
            );
        } catch (\Throwable) {
            // Fail gracefully if storage is temporarily read-only
        }
    }

    private static function mergeUnique(array $primary, array $secondary): array
    {
        $seen = [];
        $result = [];

        foreach (array_merge($primary, $secondary) as $item) {
            if (!is_array($item)) {
                continue;
            }
            $sig = (string) ($item['request_id'] ?? $item['id'] ?? $item['download_url'] ?? md5(json_encode($item)));
            if (isset($seen[$sig])) {
                continue;
            }
            $seen[$sig] = true;
            $result[] = $item;
        }

        return $result;
    }
}
