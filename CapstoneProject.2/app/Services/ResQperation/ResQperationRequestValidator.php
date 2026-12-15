<?php

namespace App\Services\ResQperation;

use InvalidArgumentException;

class ResQperationRequestValidator
{
    public const VALID_SECTIONS = ['I', 'II', 'IV', 'V', 'VI', 'VII'];
    public const VALID_FORMATS  = ['pdf', 'csv', 'xlsx'];

    public static function validate(array $input): array
    {
        $eventId = trim((string) ($input['event_id'] ?? ''));
        if ($eventId === '') {
            throw new InvalidArgumentException('Please select a valid disaster event.');
        }

        $sitioId = trim((string) ($input['sitio_id'] ?? ''));
        if ($sitioId === '') {
            throw new InvalidArgumentException('Please select a sitio or choose "All Sitios".');
        }

        $rawSections = (array) ($input['included_sections'] ?? []);
        $includedSections = [];
        foreach ($rawSections as $sec) {
            $sec = strtoupper(trim((string) $sec));
            if ($sec === 'III') {
                throw new InvalidArgumentException("Section III is retired in API v4.0. Please choose from: " . implode(', ', self::VALID_SECTIONS));
            }
            if (in_array($sec, self::VALID_SECTIONS, true) && !in_array($sec, $includedSections, true)) {
                $includedSections[] = $sec;
            }
        }

        if (empty($includedSections)) {
            throw new InvalidArgumentException('Please select at least one valid report section.');
        }
        if (count($includedSections) > 6) {
            throw new InvalidArgumentException('You may select up to 6 sections.');
        }

        $format = strtolower(trim((string) ($input['format'] ?? 'pdf')));
        if ($format === 'excel') {
            $format = 'xlsx';
        }
        if (!in_array($format, self::VALID_FORMATS, true)) {
            throw new InvalidArgumentException('Invalid report format selected. Supported formats: PDF, CSV, XLSX.');
        }

        $purpose = trim((string) ($input['purpose'] ?? ''));
        if ($purpose === '') {
            throw new InvalidArgumentException('A purpose explanation is required for this report request.');
        }
        if (mb_strlen($purpose) > 2000) {
            throw new InvalidArgumentException('Purpose explanation cannot exceed 2,000 characters.');
        }

        $reference = trim((string) ($input['reference'] ?? ''));
        if ($reference !== '' && mb_strlen($reference) > 120) {
            throw new InvalidArgumentException('Reference cannot exceed 120 characters.');
        }

        return [
            'eventId'          => $eventId,
            'sitioId'          => $sitioId,
            'includedSections' => $includedSections,
            'format'           => $format,
            'purpose'          => $purpose,
            'reference'        => $reference !== '' ? $reference : null,
        ];
    }
}
