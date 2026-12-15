# SafeTrack Entity-Relationship Diagram (ERD) & Schema Specification

> **Live Server:** `klint` (MySQL 8.0.44 / InnoDB)  
> **Detailed DBA Report:** See [docs/SAFETRACK_DATABASE_CHANGES_REPORT.md](file:///c:/CapsoneProject/CapstoneProject.2/docs/SAFETRACK_DATABASE_CHANGES_REPORT.md) for full SQL migration script and change log.

---

## 1. Visual Entity-Relationship Diagram (Mermaid)

```mermaid
erDiagram
    REGIONS ||--o{ PROVINCES : "contains"
    PROVINCES ||--o{ CITIES : "contains"
    CITIES ||--o{ BARANGAYS : "contains"
    CITIES ||--o{ ZIPCODES : "covers"
    BARANGAYS ||--o{ SITIOS : "contains"
    SITIOS ||--o{ PUROKS : "contains"

    BARANGAYS ||--o{ ADDRESSES : "locates"
    SITIOS ||--o{ ADDRESSES : "locates"
    PUROKS ||--o{ ADDRESSES : "locates"
    ZIPCODES ||--o{ ADDRESSES : "codes"

    ADDRESSES ||--o| HOUSEHOLDS : "residential_unit"
    HOUSEHOLDS ||--o{ HOUSEHOLD_MEMBERS : "comprises"
    HOUSEHOLD_STATUSES ||--o{ HOUSEHOLDS : "classifies"

    GENDERS ||--o{ HOUSEHOLD_MEMBERS : "identifies"
    CIVIL_STATUSES ||--o{ HOUSEHOLD_MEMBERS : "records"
    RELATIONSHIPS ||--o{ HOUSEHOLD_MEMBERS : "relates_to_head"
    EDUCATION_LEVELS ||--o{ HOUSEHOLD_MEMBERS : "attainment"
    OCCUPATIONS ||--o{ HOUSEHOLD_MEMBERS : "employed_as"

    HOUSEHOLD_MEMBERS ||--o{ MEMBER_VULNERABLE_GROUPS : "classified_under"
    VULNERABLE_GROUPS ||--o{ MEMBER_VULNERABLE_GROUPS : "categorizes"

    ROLES ||--o{ USERS : "authorizes"
    USERS ||--o| HOUSEHOLDS : "head_account"
    USERS ||--o| HOUSEHOLD_MEMBERS : "resident_account"
    USERS ||--o{ PERSONAL_ACCESS_TOKENS : "bearer_tokens"

    USERS ||--o{ DATA_SOURCES : "uploads"
    DATA_SOURCES ||--o| CSV_UPLOADS : "file_meta"
    DATA_SOURCES ||--o{ IMPORT_LOGS : "row_audits"

    REGIONS {
        int region_id PK
        string region_code
        string region_name
    }

    PROVINCES {
        int province_id PK
        int region_id FK
        string province_code
        string province_name
    }

    CITIES {
        int city_id PK
        int province_id FK
        string city_code
        string city_name
    }

    BARANGAYS {
        int barangay_id PK
        int city_id FK
        string barangay_code
        string barangay_name
    }

    SITIOS {
        int sitio_id PK
        int barangay_id FK
        string sitio_name
    }

    PUROKS {
        int purok_id PK
        int sitio_id FK
        string purok_name
    }

    ZIPCODES {
        int zipcode_id PK "AUTO_INCREMENT"
        string zipcode
        int city_id FK "INDEXED"
    }

    ADDRESSES {
        int address_id PK "AUTO_INCREMENT"
        int barangay_id FK "INDEXED"
        int sitio_id FK "INDEXED"
        int purok_id FK "INDEXED"
        int zipcode_id FK
        string street
        string purok_sitio
        string full_address
    }

    HOUSEHOLDS {
        string household_id PK
        int address_id FK "INDEXED"
        string household_code "INDEXED"
        string household_name
        int member_count
        timestamp deleted_at "INDEXED"
    }

    HOUSEHOLD_MEMBERS {
        string member_id PK
        string household_id FK "INDEXED"
        string first_name
        string last_name
        date birth_date
        int gender_id FK
        int relationship_id FK "INDEXED"
        int civil_status_id FK
        int education_level_id FK
        boolean is_pwd
        boolean is_senior
        boolean is_pregnant
    }

    MEMBER_VULNERABLE_GROUPS {
        int id PK "AUTO_INCREMENT"
        string member_id FK "COMPOSITE UNIQUE"
        int vulnerable_group_id FK "COMPOSITE UNIQUE & INDEXED"
    }

    VULNERABLE_GROUPS {
        int vulnerable_group_id PK "AUTO_INCREMENT"
        string vulnerable_group_key "UNIQUE"
        string vulnerable_group_label
    }

    USERS {
        string user_id PK
        int role_id FK "INDEXED"
        string household_id FK "INDEXED"
        string member_id FK "UNIQUE"
        string email "INDEXED"
        string contact_number "INDEXED"
        string password
    }

    ROLES {
        int role_id PK
        string role_key "UNIQUE"
        string role_name
        string name
    }

    EDUCATION_LEVELS {
        int education_level_id PK
        string education_level_key "UNIQUE"
        string education_level_label
    }

    OCCUPATIONS {
        int occuaption_id PK
        string occupation_name
    }

    DATA_SOURCES {
        bigint id PK "AUTO_INCREMENT"
        string type
        string uploaded_by FK
        timestamp created_at
    }

    CSV_UPLOADS {
        bigint id PK "AUTO_INCREMENT"
        bigint data_source_id FK "INDEXED"
        string file_name
        int total_records
        int successful_records
        int failed_records
    }

    IMPORT_LOGS {
        bigint id PK "AUTO_INCREMENT"
        bigint data_source_id FK "INDEXED"
        int row_number
        string status
        text error_message
    }
```

---

## 2. DBML (Database Markup Language) Specification

```dbml
// ==========================================
// SAFETRACK / BIDRCS & SHARED CORE ENTITIES
// Database Engine: MySQL 8.0.44 (InnoDB)
// ==========================================

Table regions {
  region_id int [pk]
  region_code varchar(20)
  region_name varchar(100)
}

Table provinces {
  province_id int [pk]
  region_id int [ref: > regions.region_id]
  province_code varchar(20)
  province_name varchar(100)
}

Table cities {
  city_id int [pk]
  province_id int [ref: > provinces.province_id]
  city_code varchar(20)
  city_name varchar(100)
}

Table barangays {
  barangay_id int [pk]
  city_id int [ref: > cities.city_id]
  barangay_code varchar(20)
  barangay_name varchar(100)
}

Table sitios {
  sitio_id int [pk]
  barangay_id int [ref: > barangays.barangay_id]
  sitio_name varchar(100)
}

Table puroks {
  purok_id int [pk]
  sitio_id int [ref: > sitios.sitio_id]
  purok_name varchar(100)
}

Table zipcodes {
  zipcode_id int [pk, increment]
  zipcode varchar(10)
  city_id int [ref: > cities.city_id, note: 'Indexed: idx_zipcodes_city']
}

Table addresses {
  address_id int [pk, increment]
  street_address int
  street varchar(255)
  barangay_id int [ref: > barangays.barangay_id, note: 'Indexed: idx_addresses_barangay']
  sitio_id int [ref: > sitios.sitio_id, note: 'Indexed: idx_addresses_sitio']
  purok_id int [ref: > puroks.purok_id, note: 'Indexed: idx_addresses_purok']
  zipcode_id int [ref: > zipcodes.zipcode_id]
  purok_sitio varchar(255)
  house_number varchar(255)
  zip_code varchar(50)
  full_address varchar(500)
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp
}

Table household_statuses {
  status_id int [pk]
  status_key varchar(50) [unique]
  status_label varchar(50)
  is_active tinyint
}

Table households {
  household_id varchar(255) [pk]
  household_code varchar(50) [note: 'Indexed: idx_households_code']
  household_number varchar(50)
  household_name varchar(100)
  member_count int
  address_id int [ref: > addresses.address_id, note: 'Indexed: idx_households_address']
  login_user_id varchar(255)
  deleted_at timestamp [note: 'Indexed: idx_households_deleted']
}

Table genders {
  gender_id int [pk, increment]
  gender_key varchar(20) [unique]
  gender_label varchar(50)
}

Table civil_statuses {
  status_id int [pk, increment]
  status_key varchar(20) [unique]
  status_label varchar(50)
}

Table relationships {
  relationship_id int [pk, increment]
  relationship_key varchar(50) [unique]
  relationship_label varchar(50)
  is_head tinyint
}

Table education_levels {
  education_level_id int [pk]
  education_level_key varchar(50) [unique]
  education_level_label varchar(100)
}

Table occupations {
  occuaption_id int [pk, note: 'Column name preserved for backward compatibility']
  occupation_name varchar(100)
}

Table household_members {
  member_id varchar(255) [pk]
  household_id varchar(255) [ref: > households.household_id]
  first_name varchar(100)
  middle_name varchar(100)
  last_name varchar(100)
  birth_date date
  gender_id int [ref: > genders.gender_id]
  relationship_id int [ref: > relationships.relationship_id]
  civil_status_id int [ref: > civil_statuses.status_id]
  education_level_id int [ref: > education_levels.education_level_id]
  occupation int [note: 'References occupations.occuaption_id']
  is_household_head tinyint
  is_pwd tinyint
  is_senior tinyint
  is_pregnant tinyint
  deleted_at timestamp
}

Table vulnerable_groups {
  vulnerable_group_id int [pk, increment]
  vulnerable_group_key varchar(50) [unique]
  vulnerable_group_label varchar(100)
}

Table member_vulnerable_groups {
  id int [pk, increment]
  member_id varchar(255) [ref: > household_members.member_id]
  vulnerable_group_id int [ref: > vulnerable_groups.vulnerable_group_id]

  indexes {
    (member_id, vulnerable_group_id) [unique, name: 'uk_mvg_member_group']
    vulnerable_group_id [name: 'idx_mvg_group']
  }
}

Table roles {
  role_id int [pk]
  role_key varchar(50) [unique]
  role_name varchar(100)
  name varchar(255)
}

Table users {
  user_id varchar(255) [pk]
  role_id int [ref: > roles.role_id, note: 'Indexed: resq_a72d7dedb4f65441_idx']
  household_id varchar(255) [ref: > households.household_id, note: 'Indexed: idx_users_household']
  member_id varchar(255) [ref: > household_members.member_id, unique, note: 'Indexed: uk_users_member']
  name varchar(255)
  username varchar(100)
  email varchar(255) [note: 'Indexed: resq_fa2523b394e90219_idx']
  contact_number varchar(50) [note: 'Indexed: resq_843bb8b6c96fe181_idx']
  password varchar(255)
  temp_password varchar(255) [note: 'Cleaned: NULL for all active hashed users']
}

Table personal_access_tokens {
  id bigint [pk, increment]
  tokenable_type varchar(255)
  tokenable_id varchar(255)
  name varchar(255)
  token varchar(64) [unique, note: 'Indexed: resq_pat_token_unique']
  abilities text
  last_used_at timestamp
  expires_at timestamp
  created_at timestamp
  updated_at timestamp
}

Table data_sources {
  id bigint [pk, increment]
  type varchar(20)
  uploaded_by varchar(255) [ref: > users.user_id]
  created_at timestamp
  updated_at timestamp
}

Table csv_uploads {
  id bigint [pk, increment]
  data_source_id bigint [ref: > data_sources.id, note: 'Indexed: idx_csv_uploads_source']
  file_name varchar(255)
  total_records int
  successful_records int
  failed_records int
  created_at timestamp
  updated_at timestamp
}

Table import_logs {
  id bigint [pk, increment]
  data_source_id bigint [ref: > data_sources.id, note: 'Indexed: idx_import_logs_source']
  row_num int
  row_number int
  status varchar(20)
  error_message text
  created_at timestamp
  updated_at timestamp
}
```
