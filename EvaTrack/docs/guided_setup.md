# Guided Setup: Local 3-System & `shared_db` Setup Guide

This guide explains how any team member can extract the zipped `CAPSTONE` folder, import their own local copy of `shared_db`, and run **EvaTrack**, **SafeTrack**, and **ResQperation** together on their local machine.

## Prerequisites
- **PHP 8.2+** (with `pdo_mysql` extension enabled)
- **Composer**
- **Node.js 18+** & **npm**
- **MySQL 8.0** (XAMPP, Laragon, MySQL Server, or Herd) running on `127.0.0.1:3306`

---

## Step 1: Import Your Own Local `shared_db`

Extract the zip folder (for example, to `C:\CAPSTONE`), open a terminal inside `C:\CAPSTONE`, and run:

```powershell
cd C:\CAPSTONE
php EvaTrack\database\shared_db_backup\import_shared_db.php --fresh --host=127.0.0.1 --port=3306 --user=root --password=YOUR_MYSQL_PASSWORD --db=shared_db
```

> **Note:** Replace `YOUR_MYSQL_PASSWORD` with your local MySQL password. If your local XAMPP/Laragon `root` user has no password, leave it blank: `--password=`.

This automatically creates `shared_db` and imports all **128 base tables**, latest operational/lookup data, and valid views in ~7 seconds (no `mysql` CLI or phpMyAdmin required).

---

## Step 2: Update the 3 Backend `.env` Files to Point to `127.0.0.1`

Update your local MySQL credentials and replace any `100.73.14.100` host references with `127.0.0.1`:

### 1. `C:\CAPSTONE\EvaTrack\.env`
```env
APP_URL=http://127.0.0.1:9000

DB_CONNECTION=mysql_v2
DB_HOST=127.0.0.1
DB_PORT=3306
DB_V2_DATABASE=shared_db
DB_USERNAME=root
DB_PASSWORD=YOUR_MYSQL_PASSWORD

SANCTUM_STATEFUL_DOMAINS=127.0.0.1:5173,localhost:5173
```

### 2. `C:\CAPSTONE\CapstoneProject.2\.env` *(SafeTrack)*
```env
APP_URL=http://127.0.0.1:8002

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=shared_db
DB_USERNAME=root
DB_PASSWORD=YOUR_MYSQL_PASSWORD

EVATRACK_BASE_URL=http://127.0.0.1:9000
RESQPERATIONS_BASE_URL=http://127.0.0.1:8989/api/v1
```

### 3. `C:\CAPSTONE\G10-CAPSTONE\backend-laravel\.env` *(ResQperation)*
```env
APP_URL=http://127.0.0.1:8989

DB_CONNECTION=shared_resq
SHARED_DB_HOST=127.0.0.1
SHARED_DB_PORT=3306
SHARED_DB_DATABASE=shared_db
SHARED_DB_USERNAME=root
SHARED_DB_PASSWORD=YOUR_MYSQL_PASSWORD

EVATRACK_REPORTS_URL=http://127.0.0.1:9000
SAFETRACK_API_URL=http://127.0.0.1:8002
```

---

## Step 3: Install Dependencies & Clear Laravel Config Cache

*(If `vendor/` and `node_modules/` were already included in the zip, you may skip `composer install` and `npm install`, **but still run `php artisan config:clear`** in all 3 Laravel backends after editing `.env`.)*

```powershell
# EvaTrack Backend & Frontend
cd C:\CAPSTONE\EvaTrack; composer install; php artisan config:clear
cd C:\CAPSTONE\EvaTrackFrontEnd; npm install

# SafeTrack (Laravel + Vite)
cd C:\CAPSTONE\CapstoneProject.2; composer install; npm install; npm run build; php artisan config:clear

# ResQperation Backend & Frontend
cd C:\CAPSTONE\G10-CAPSTONE\backend-laravel; composer install; php artisan config:clear
cd C:\CAPSTONE\G10-CAPSTONE\frontend-web; npm install
```

---

## Step 4: Run All 3 Systems Locally (5 Terminals)

| System | Terminal Command | Local URL |
| :--- | :--- | :--- |
| **1. EvaTrack Backend** | `cd C:\CAPSTONE\EvaTrack; php artisan serve --host=127.0.0.1 --port=9000` | `http://127.0.0.1:9000` |
| **2. EvaTrack Frontend** | `cd C:\CAPSTONE\EvaTrackFrontEnd; npm run dev` | `http://localhost:5173` |
| **3. SafeTrack** | `cd C:\CAPSTONE\CapstoneProject.2; php artisan serve --host=127.0.0.1 --port=8002` | `http://127.0.0.1:8002` |
| **4. ResQperation Backend** | `cd C:\CAPSTONE\G10-CAPSTONE\backend-laravel; php artisan serve --host=127.0.0.1 --port=8989` | `http://127.0.0.1:8989` |
| **5. ResQperation Frontend** | `cd C:\CAPSTONE\G10-CAPSTONE\frontend-web; npm run dev -- --port 5175` | `http://localhost:5175` |

---

## Notes & Credentials
- **Isolated Sessions:** All 3 systems use separate session cookie names (`evatrack-session`, `safetrack-session`, `resqperation-session`), so you can log in to all 3 systems simultaneously in the same browser.
- **EvaTrack Super Admin Login:**
  - **User ID:** `SUP-2026-EVA001`
  - **Password:** `SuperAdmin@2026`
- **Refreshing the SQL Snapshot Later:** Run `php C:\CAPSTONE\EvaTrack\database\shared_db_backup\export_shared_db.php` anytime to regenerate `shared_db_latest.sql`.
