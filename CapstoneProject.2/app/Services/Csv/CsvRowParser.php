<?php

namespace App\Services\Csv;

use App\Models\Household;
use App\Services\Csv\Traits\CsvEntityCreatorTrait;
use App\Services\HouseholdAccountService;
use App\Services\MemberDataBuilder;
use InvalidArgumentException;
use Exception;

class CsvRowParser
{
    use CsvEntityCreatorTrait;

    private CsvLocationResolver $locationResolver;

    public function __construct(
        private readonly string $dataSourceId,
        private readonly string $uploadedBy
    ) {
        $this->locationResolver = new CsvLocationResolver();
    }

    public function processRow(array $row, array $header, int $rowNumber, ?Household &$currentHousehold): void
    {
        $get    = CsvFieldExtractor::columnGetter($row, $header);
        $fields = CsvFieldExtractor::extractFields($get);

        $matchesCurrent = $currentHousehold !== null && (
            (!empty($fields['householdId']) && $currentHousehold->household_id === $fields['householdId'])
        );

        $isNew = !$matchesCurrent && (
            !empty($fields['headFirstName']) ||
            !empty($fields['headLastName']) ||
            !empty($fields['householdName'])
        );

        if ($isNew) {
            $this->validateHeadName($fields, $rowNumber);
            $this->ensureUniqueCode($fields['householdId'], $rowNumber);

            $fields = CsvFieldExtractor::applyHeadFallbacks($fields);

            $barangayId = $this->locationResolver->resolveBarangay($fields['barangayValue'], $rowNumber);
            $sitio      = $this->locationResolver->resolveSitio($fields['purokSitio'], $barangayId, $rowNumber);
            $purok      = $this->locationResolver->resolvePurok($fields['purokName'], $sitio, $rowNumber);
            $address    = $this->createAddress($fields, $barangayId, $sitio, $purok);
            $household  = $this->createHousehold($fields, $address);

            (new HouseholdAccountService())->provision(
                $household,
                $fields['email'] ?: null,
                MemberDataBuilder::buildFullName([
                    'first_name'  => $fields['headFirstName'],
                    'middle_name' => $fields['headMiddleName'],
                    'last_name'   => $fields['headLastName'],
                ])
            );

            $currentHousehold = $household;
        } else {
            if (!$currentHousehold) {
                throw new Exception("Row {$rowNumber}: Member row without an active household head context.");
            }
            $household = $currentHousehold;
        }

        $this->createMemberIfPresent($fields, $household, $rowNumber);
    }

    private function validateHeadName(array $fields, int $rowNumber): void
    {
        if (empty($fields['headFirstName']) || empty($fields['headLastName'])) {
            throw new InvalidArgumentException("Row {$rowNumber}: Household head first and last name are required.");
        }

        $birthDate = CsvDateParser::parse($fields['headBirthDate']);
        if (!$birthDate || $birthDate >= now()->toDateString()) {
            throw new InvalidArgumentException("Row {$rowNumber}: The household head must have a valid birth date before today.");
        }

        if (!$this->isValidSex($fields['headSex'])) {
            throw new InvalidArgumentException("Row {$rowNumber}: Please provide a valid sex (M or F) for the household head.");
        }
    }

    private function ensureUniqueCode(?string $id, int $rowNumber): void
    {
        if ($id !== null && Household::withTrashed()->where('household_id', $id)->exists()) {
            throw new InvalidArgumentException("Row {$rowNumber}: This household ID already exists. Please use a different ID.");
        }
    }

    private function isValidSex(string $value): bool
    {
        return in_array(strtolower(trim($value)), ['m', 'f', 'male', 'female'], true);
    }
}
