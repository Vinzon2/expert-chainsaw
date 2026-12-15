-- =============================================================================
-- SafeTrack Shared Database Seed Script (shared_db)
-- Tables: sitios, puroks, addresses, households, household_members (+ lookups)
-- Safe to run multiple times (uses INSERT IGNORE / ON DUPLICATE KEY UPDATE)
-- =============================================================================

SET FOREIGN_KEY_CHECKS = 0;

-- 1. Location Hierarchy (Region VII -> Cebu -> Cebu City -> Barangay Mambaling)
INSERT IGNORE INTO `regions` (`region_id`, `region_name`, `region_code`) VALUES
(7, 'Central Visayas (Region VII)', '07');

INSERT IGNORE INTO `provinces` (`province_id`, `region_id`, `province_name`, `province_code`) VALUES
(1, 7, 'Cebu', '0722');

INSERT IGNORE INTO `cities` (`city_id`, `province_id`, `city_name`, `city_code`) VALUES
(17, 1, 'Cebu City', '072217');

INSERT IGNORE INTO `barangays` (`barangay_id`, `city_id`, `barangay_name`, `barangay_code`) VALUES
(396, 17, 'Mambaling', '072217047');

INSERT IGNORE INTO `zipcodes` (`zipcode_id`, `zipcode`, `city_id`) VALUES
(1, '6000', 17);

-- 2. Sitios (14 Sitios of Barangay Mambaling)
INSERT INTO `sitios` (`sitio_id`, `barangay_id`, `sitio_name`) VALUES
(1,  396, 'Camansi'),
(2,  396, 'Club'),
(3,  396, 'Kawayan'),
(4,  396, 'Kolo'),
(5,  396, 'Lawis'),
(6,  396, 'Manga'),
(7,  396, 'Manggasan'),
(8,  396, 'Paglaum'),
(9,  396, 'San'),
(10, 396, 'Tromar'),
(11, 396, 'Tupas'),
(12, 396, 'Viking'),
(13, 396, 'Ybanez Compounds'),
(14, 396, 'Larima')
ON DUPLICATE KEY UPDATE `barangay_id` = VALUES(`barangay_id`), `sitio_name` = VALUES(`sitio_name`);

-- 3. Puroks (50 Puroks across the 14 Sitios)
INSERT INTO `puroks` (`purok_id`, `sitio_id`, `purok_name`) VALUES
(1, 1, 'Purok 1'), (2, 1, 'Purok 2'), (3, 1, 'Purok 3'),
(4, 2, 'Purok 1'), (5, 2, 'Purok 2'), (6, 2, 'Purok 3'), (7, 2, 'Purok 4'),
(8, 3, 'Purok 1'), (9, 3, 'Purok 2'), (10, 3, 'Purok 3'),
(11, 4, 'Purok 1'), (12, 4, 'Purok 2'), (13, 4, 'Purok 3'), (14, 4, 'Purok 4'),
(15, 5, 'Purok 1'), (16, 5, 'Purok 2'), (17, 5, 'Purok 3'), (18, 5, 'Purok 4'), (19, 5, 'Purok 5'),
(20, 6, 'Purok 1'), (21, 6, 'Purok 2'), (22, 6, 'Purok 3'), (23, 6, 'Purok 4'),
(24, 7, 'Purok 1'), (25, 7, 'Purok 2'), (26, 7, 'Purok 3'),
(27, 8, 'Purok 1'), (28, 8, 'Purok 2'), (29, 8, 'Purok 3'), (30, 8, 'Purok 4'),
(31, 9, 'Purok 1'), (32, 9, 'Purok 2'), (33, 9, 'Purok 3'),
(34, 10, 'Purok 1'), (35, 10, 'Purok 2'), (36, 10, 'Purok 3'), (37, 10, 'Purok 4'),
(38, 11, 'Purok 1'), (39, 11, 'Purok 2'), (40, 11, 'Purok 3'),
(41, 12, 'Purok 1'), (42, 12, 'Purok 2'), (43, 12, 'Purok 3'),
(44, 13, 'Purok 1'), (45, 13, 'Purok 2'), (46, 13, 'Purok 3'), (47, 13, 'Purok 4'),
(48, 14, 'Purok 1'), (49, 14, 'Purok 2'), (50, 14, 'Purok 3')
ON DUPLICATE KEY UPDATE `sitio_id` = VALUES(`sitio_id`), `purok_name` = VALUES(`purok_name`);

-- 4. Demographic Lookups
INSERT IGNORE INTO `genders` (`gender_id`, `gender_key`, `gender_label`) VALUES
(1, 'male', 'Male'), (2, 'female', 'Female');

INSERT IGNORE INTO `relationships` (`relationship_id`, `relationship_key`, `relationship_label`) VALUES
(1, 'head', 'Head of Household'), (2, 'spouse', 'Spouse'), (3, 'child', 'Child'),
(4, 'parent', 'Parent'), (5, 'sibling', 'Sibling'), (6, 'other_relative', 'Other Relative');

INSERT IGNORE INTO `civil_statuses` (`status_id`, `status_key`, `status_label`) VALUES
(1, 'single', 'Single'), (2, 'married', 'Married'), (3, 'widowed', 'Widowed'), (4, 'separated', 'Separated');

INSERT IGNORE INTO `education_levels` (`education_level_id`, `education_level_label`) VALUES
(1, 'No Formal Education'), (2, 'Elementary'), (3, 'High School'),
(4, 'Vocational'), (5, 'College'), (6, 'Post Graduate');

-- 5. Addresses (14 Household Addresses — populates BOTH street and street_address)
INSERT INTO `addresses` (`address_id`, `barangay_id`, `sitio_id`, `purok_id`, `zipcode_id`, `street`, `street_address`, `purok_sitio`, `barangay_name`, `created_at`, `updated_at`) VALUES
(1,  396, 1,  1,  1, '101 Camansi St',        101,  'Camansi',          'Mambaling', NOW(), NOW()),
(2,  396, 2,  5,  1, '204 Club Road',         204,  'Club',             'Mambaling', NOW(), NOW()),
(3,  396, 3,  10, 1, '308 Kawayan Lane',      308,  'Kawayan',          'Mambaling', NOW(), NOW()),
(4,  396, 4,  11, 1, '412 Kolo Highway',      412,  'Kolo',             'Mambaling', NOW(), NOW()),
(5,  396, 14, 49, 1, '518 Larima Path',       518,  'Larima',           'Mambaling', NOW(), NOW()),
(6,  396, 5,  18, 1, '605 Lawis Coastal Rd',  605,  'Lawis',            'Mambaling', NOW(), NOW()),
(7,  396, 6,  21, 1, '702 Manga Central',     702,  'Manga',            'Mambaling', NOW(), NOW()),
(8,  396, 7,  26, 1, '810 Manggasan Alley',   810,  'Manggasan',        'Mambaling', NOW(), NOW()),
(9,  396, 8,  27, 1, '915 Paglaum Ave',       915,  'Paglaum',          'Mambaling', NOW(), NOW()),
(10, 396, 9,  32, 1, '1012 San Isidro Way',   1012, 'San',              'Mambaling', NOW(), NOW()),
(11, 396, 10, 36, 1, '1105 Tromar Blvd',      1105, 'Tromar',           'Mambaling', NOW(), NOW()),
(12, 396, 11, 38, 1, '1204 Tupas Interior',   1204, 'Tupas',            'Mambaling', NOW(), NOW()),
(13, 396, 12, 42, 1, '1320 Viking Compound',  1320, 'Viking',           'Mambaling', NOW(), NOW()),
(14, 396, 13, 47, 1, '1403 Ybanez Extension', 1403, 'Ybanez Compounds', 'Mambaling', NOW(), NOW())
ON DUPLICATE KEY UPDATE `street` = VALUES(`street`), `street_address` = VALUES(`street_address`), `sitio_id` = VALUES(`sitio_id`), `purok_id` = VALUES(`purok_id`);

-- 6. Households (14 Households)
INSERT INTO `households` (`household_id`, `household_name`, `email`, `member_count`, `address_id`, `contact_number`, `emergency_contact`, `created_at`, `updated_at`) VALUES
('HH-2026-0001', 'Dela Cruz Household',   'juandelacruz.hh01@example.com',     2, 1,  '09171234501', '09181234501', NOW(), NOW()),
('HH-2026-0002', 'Reyes Household',       'gabrielreyes.hh02@example.com',     2, 2,  '09171234502', '09181234502', NOW(), NOW()),
('HH-2026-0003', 'Padilla Household',     'pedropadilla.hh03@example.com',     2, 3,  '09171234503', '09181234503', NOW(), NOW()),
('HH-2026-0004', 'Torres Household',      'anatorres.hh04@example.com',        2, 4,  '09171234504', '09181234504', NOW(), NOW()),
('HH-2026-0005', 'Navarro Household',     'renatonavarro.hh05@example.com',    2, 5,  '09171234505', '09181234505', NOW(), NOW()),
('HH-2026-0006', 'Mercado Household',     'robertomercado.hh06@example.com',   2, 6,  '09171234506', '09181234506', NOW(), NOW()),
('HH-2026-0007', 'Flores Household',      'rosaflores.hh07@example.com',       2, 7,  '09171234507', '09181234507', NOW(), NOW()),
('HH-2026-0008', 'Gonzales Household',    'carlosgonzales.hh08@example.com',   2, 8,  '09171234508', '09181234508', NOW(), NOW()),
('HH-2026-0009', 'Del Rosario Household', 'teresadelrosario.hh08@example.com', 2, 9,  '09171234509', '09181234509', NOW(), NOW()),
('HH-2026-0010', 'Santos Household',      'dennissantos.hh10@example.com',     2, 10, '09171234510', '09181234510', NOW(), NOW()),
('HH-2026-0011', 'Salcedo Household',     'antoniosalcedo.hh11@example.com',   2, 11, '09171234511', '09181234511', NOW(), NOW()),
('HH-2026-0012', 'Castro Household',      'maritescastro.hh12@example.com',    2, 12, '09171234512', '09181234512', NOW(), NOW()),
('HH-2026-0013', 'Villanueva Household',  'luisvillanueva.hh13@example.com',   2, 13, '09171234513', '09181234513', NOW(), NOW()),
('HH-2026-0014', 'Lopez Household',       'patricialopez.hh14@example.com',    2, 14, '09171234514', '09181234514', NOW(), NOW())
ON DUPLICATE KEY UPDATE `household_name` = VALUES(`household_name`), `member_count` = VALUES(`member_count`), `deleted_at` = NULL;

-- 7. Household Members (28 Members)
INSERT INTO `household_members` (`member_id`, `household_id`, `name`, `first_name`, `middle_name`, `last_name`, `birth_date`, `sex`, `gender`, `gender_id`, `relation`, `relationship_id`, `is_household_head`, `civil_status`, `civil_status_id`, `education_level`, `education_level_id`, `is_pwd`, `is_pregnant`, `is_graduate`) VALUES
('HM-0001-1', 'HH-2026-0001', 'Juan Reyes Dela Cruz',     'Juan',     'Reyes',     'Dela Cruz',   '1961-04-12', 'M', 'Male',   1, 'Head',       1, 1, 'Married', 2, 'College',     5, 0, 0, 1),
('HM-0001-2', 'HH-2026-0001', 'Maria Santos Dela Cruz',   'Maria',    'Santos',    'Dela Cruz',   '1964-08-25', 'F', 'Female', 2, 'Spouse',     2, 0, 'Married', 2, 'High School', 3, 0, 0, 0),
('HM-0002-1', 'HH-2026-0002', 'Gabriel Tan Reyes',        'Gabriel',  'Tan',       'Reyes',       '1985-11-15', 'M', 'Male',   1, 'Head',       1, 1, 'Single',  1, 'College',     5, 1, 0, 1),
('HM-0002-2', 'HH-2026-0002', 'Angela Tan Reyes',         'Angela',   'Tan',       'Reyes',       '1988-06-10', 'F', 'Female', 2, 'Sibling',    5, 0, 'Single',  1, 'College',     5, 0, 0, 1),
('HM-0003-1', 'HH-2026-0003', 'Pedro Garcia Padilla',     'Pedro',    'Garcia',    'Padilla',     '1992-05-18', 'M', 'Male',   1, 'Head',       1, 1, 'Married', 2, 'High School', 3, 0, 0, 0),
('HM-0003-2', 'HH-2026-0003', 'Fatima Alvarez Padilla',   'Fatima',   'Alvarez',   'Padilla',     '1996-09-22', 'F', 'Female', 2, 'Spouse',     2, 0, 'Married', 2, 'High School', 3, 0, 1, 0),
('HM-0004-1', 'HH-2026-0004', 'Ana Bautista Torres',      'Ana',      'Bautista',  'Torres',      '1989-02-14', 'F', 'Female', 2, 'Head',       1, 1, 'Single',  1, 'College',     5, 0, 0, 1),
('HM-0004-2', 'HH-2026-0004', 'Lucas Bautista Torres',    'Lucas',    'Bautista',  'Torres',      '2018-10-05', 'M', 'Male',   1, 'Child',      3, 0, 'Single',  1, 'Elementary',  2, 0, 0, 0),
('HM-0005-1', 'HH-2026-0005', 'Renato Lim Navarro',       'Renato',   'Lim',       'Navarro',     '1958-03-22', 'M', 'Male',   1, 'Head',       1, 1, 'Married', 2, 'High School', 3, 0, 0, 0),
('HM-0005-2', 'HH-2026-0005', 'Corazon Lim Navarro',      'Corazon',  'Lim',       'Navarro',     '1962-11-09', 'F', 'Female', 2, 'Spouse',     2, 0, 'Married', 2, 'High School', 3, 1, 0, 0),
('HM-0006-1', 'HH-2026-0006', 'Roberto Dizon Mercado',    'Roberto',  'Dizon',     'Mercado',     '1956-07-30', 'M', 'Male',   1, 'Head',       1, 1, 'Widowed', 3, 'Elementary',  2, 1, 0, 0),
('HM-0006-2', 'HH-2026-0006', 'Jose Santos Mercado',      'Jose',     'Santos',    'Mercado',     '1984-03-12', 'M', 'Male',   1, 'Child',      3, 0, 'Single',  1, 'College',     5, 0, 0, 1),
('HM-0007-1', 'HH-2026-0007', 'Rosa Mendoza Flores',      'Rosa',     'Mendoza',   'Flores',      '1978-12-08', 'F', 'Female', 2, 'Head',       1, 1, 'Married', 2, 'High School', 3, 0, 0, 0),
('HM-0007-2', 'HH-2026-0007', 'Maya Mendoza Flores',      'Maya',     'Mendoza',   'Flores',      '2015-04-19', 'F', 'Female', 2, 'Child',      3, 0, 'Single',  1, 'Elementary',  2, 1, 0, 0),
('HM-0008-1', 'HH-2026-0008', 'Carlos Aquino Gonzales',   'Carlos',   'Aquino',    'Gonzales',    '1995-01-20', 'M', 'Male',   1, 'Head',       1, 1, 'Married', 2, 'College',     5, 0, 0, 1),
('HM-0008-2', 'HH-2026-0008', 'Beatrice Cruz Gonzales',   'Beatrice', 'Cruz',      'Gonzales',    '1998-07-14', 'F', 'Female', 2, 'Spouse',     2, 0, 'Married', 2, 'College',     5, 0, 1, 1),
('HM-0009-1', 'HH-2026-0009', 'Teresa Ramos Del Rosario', 'Teresa',   'Ramos',     'Del Rosario', '1959-10-02', 'F', 'Female', 2, 'Head',       1, 1, 'Widowed', 3, 'College',     5, 0, 0, 1),
('HM-0009-2', 'HH-2026-0009', 'Joaquin Ramos Del Rosario','Joaquin',  'Ramos',     'Del Rosario', '2012-11-28', 'M', 'Male',   1, 'Grandchild', 6, 0, 'Single',  1, 'High School', 3, 0, 0, 0),
('HM-0010-1', 'HH-2026-0010', 'Dennis Valderama Santos',  'Dennis',   'Valderama', 'Santos',      '1987-08-14', 'M', 'Male',   1, 'Head',       1, 1, 'Married', 2, 'Vocational',  4, 0, 0, 0),
('HM-0010-2', 'HH-2026-0010', 'Carmela Diaz Santos',      'Carmela',  'Diaz',      'Santos',      '1990-12-03', 'F', 'Female', 2, 'Spouse',     2, 0, 'Married', 2, 'College',     5, 0, 0, 1),
('HM-0011-1', 'HH-2026-0011', 'Antonio Cruz Salcedo',     'Antonio',  'Cruz',      'Salcedo',     '1975-06-19', 'M', 'Male',   1, 'Head',       1, 1, 'Married', 2, 'College',     5, 1, 0, 1),
('HM-0011-2', 'HH-2026-0011', 'Luisa Perez Salcedo',      'Luisa',    'Perez',     'Salcedo',     '1977-04-25', 'F', 'Female', 2, 'Spouse',     2, 0, 'Married', 2, 'College',     5, 0, 0, 1),
('HM-0012-1', 'HH-2026-0012', 'Marites Gomez Castro',     'Marites',  'Gomez',     'Castro',      '1994-02-11', 'F', 'Female', 2, 'Head',       1, 1, 'Single',  1, 'College',     5, 0, 1, 1),
('HM-0012-2', 'HH-2026-0012', 'Joshua Gomez Castro',      'Joshua',   'Gomez',     'Castro',      '2020-05-16', 'M', 'Male',   1, 'Child',      3, 0, 'Single',  1, 'Elementary',  2, 0, 0, 0),
('HM-0013-1', 'HH-2026-0013', 'Luis Castro Villanueva',   'Luis',     'Castro',    'Villanueva',  '1982-03-24', 'M', 'Male',   1, 'Head',       1, 1, 'Married', 2, 'College',     5, 1, 0, 1),
('HM-0013-2', 'HH-2026-0013', 'Elena Morales Villanueva', 'Elena',    'Morales',   'Villanueva',  '1985-09-17', 'F', 'Female', 2, 'Spouse',     2, 0, 'Married', 2, 'College',     5, 0, 0, 1),
('HM-0014-1', 'HH-2026-0014', 'Patricia Santiago Lopez',  'Patricia', 'Santiago',  'Lopez',       '1993-05-18', 'F', 'Female', 2, 'Head',       1, 1, 'Single',  1, 'College',     5, 0, 0, 1),
('HM-0014-2', 'HH-2026-0014', 'Sofia Santiago Lopez',     'Sofia',    'Santiago',  'Lopez',       '2021-08-30', 'F', 'Female', 2, 'Child',      3, 0, 'Single',  1, 'Elementary',  2, 0, 0, 0)
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`), `is_pwd` = VALUES(`is_pwd`), `is_pregnant` = VALUES(`is_pregnant`), `deleted_at` = NULL;

-- 8. Vulnerable Groups & Member Vulnerable Groups Pivot (for Evacuation / Rescue / Logistics systems)
INSERT IGNORE INTO `vulnerable_groups` (`vulnerable_group_id`, `vulnerable_group_key`, `vulnerable_group_label`) VALUES
(1, 'elderly',    'Elderly'),
(2, 'children',   'Children'),
(3, 'pwd',        'PWD'),
(4, 'pregnant',   'Pregnant Women'),
(5, 'indigenous', 'Indigenous People');

INSERT IGNORE INTO `member_vulnerable_groups` (`member_id`, `vulnerable_group_id`) VALUES
('HM-0001-1', 1), -- Juan Dela Cruz (Elderly)
('HM-0001-2', 1), -- Maria Dela Cruz (Elderly)
('HM-0002-1', 3), -- Gabriel Reyes (PWD)
('HM-0003-2', 4), -- Fatima Padilla (Pregnant)
('HM-0004-2', 2), -- Lucas Torres (Child)
('HM-0005-1', 1), -- Renato Navarro (Elderly)
('HM-0005-2', 1), -- Corazon Navarro (Elderly)
('HM-0005-2', 3), -- Corazon Navarro (PWD)
('HM-0006-1', 1), -- Roberto Mercado (Elderly)
('HM-0006-1', 3), -- Roberto Mercado (PWD)
('HM-0007-2', 2), -- Maya Flores (Child)
('HM-0007-2', 3), -- Maya Flores (PWD)
('HM-0008-2', 4), -- Beatrice Gonzales (Pregnant)
('HM-0009-1', 1), -- Teresa Del Rosario (Elderly)
('HM-0009-2', 2), -- Joaquin Del Rosario (Child)
('HM-0011-1', 3), -- Antonio Salcedo (PWD)
('HM-0012-1', 4), -- Marites Castro (Pregnant)
('HM-0012-2', 2), -- Joshua Castro (Child)
('HM-0013-1', 3), -- Luis Villanueva (PWD)
('HM-0014-2', 2); -- Sofia Lopez (Child)

SET FOREIGN_KEY_CHECKS = 1;

