# Capstone Monorepo — EvaTrack, SafeTrack & ResQperation

Complete local setup guide for running all **3 integrated capstone systems** on a shared local MySQL database (`shared_db`).

## Repository Structure
| Folder | System | Stack | Local Port |
| :--- | :--- | :--- | :--- |
| `EvaTrack/` | EvaTrack Backend API | Laravel (PHP) | `http://127.0.0.1:9000` |
| `EvaTrackFrontEnd/` | EvaTrack Web App | React + Vite | `https://localhost:5173` |
| `CapstoneProject.2/` | SafeTrack (Census & Admin Portal) | Laravel + Blade + Vite | `http://127.0.0.1:8002` |
| `G10-CAPSTONE/backend-laravel/` | ResQperation Backend API | Laravel (PHP) | `http://127.0.0.1:8989` |
| `G10-CAPSTONE/frontend-web/` | ResQperation Command Web App | React + Vite | `http://localhost:5175` |

---

## Prerequisites
- **PHP 8.2+** (with `pdo_mysql`, `mbstring`, `openssl`, `fileinfo`, `gd`, `zip`)
- **Composer**
- **Node.js 18+** & **npm**
- **MySQL 8.0** (XAMPP, Laragon, Herd, or standalone MySQL Server running on `127.0.0.1:3306`)

---

## Step 1: Clone the Repository

```bash
git clone https://github.com/klint-droid/expert-chainsaw.git CAPSTONE
cd CAPSTONE
```

---

## Step 2: Import Your Own Local Copy of `shared_db`

Run this from the root `CAPSTONE` folder *(replace `YOUR_MYSQL_PASSWORD` with your local MySQL password — leave it empty `--password=` if using default XAMPP/Laragon `root` with no password)*:

```bash
php EvaTrack/database/shared_db_backup/import_shared_db.php --fresh --host=127.0.0.1 --port=3306 --user=root --password=YOUR_MYSQL_PASSWORD --db=shared_db
```

This creates `shared_db` and imports all **128 tables**, latest operational/lookup data, and valid views in ~7 seconds (no `mysql` CLI or phpMyAdmin required).

---

## Step 3: Install Dependencies & Configure `.env` for Each System

### 1. EvaTrack Backend (`CAPSTONE/EvaTrack`)
```bash
cd EvaTrack
cp .env.example .env
composer install
php artisan key:generate
php artisan storage:link
```
Edit `EvaTrack/.env` with your local MySQL credentials:
```env
APP_URL=http://127.0.0.1:9000

DB_CONNECTION=mysql_v2
DB_HOST=127.0.0.1
DB_PORT=3306
DB_V2_DATABASE=shared_db
DB_USERNAME=root
DB_PASSWORD=YOUR_MYSQL_PASSWORD

SESSION_DRIVER=file
SANCTUM_STATEFUL_DOMAINS=127.0.0.1:5173,localhost:5173
```
Then clear config cache:
```bash
php artisan config:clear
cd ..
```

---

### 2. EvaTrack Frontend (`CAPSTONE/EvaTrackFrontEnd`)
```bash
cd EvaTrackFrontEnd
npm install
cd ..
```
*(No `.env` edit required — Vite automatically proxies `/api`, `/sanctum`, and `/storage` to `http://127.0.0.1:9000`.)*

---

### 3. SafeTrack (`CAPSTONE/CapstoneProject.2`)
```bash
cd CapstoneProject.2
cp .env.example .env
composer install
npm install
npm run build
php artisan key:generate
php artisan storage:link
```
Edit `CapstoneProject.2/.env` with your local MySQL credentials & local cross-system URLs:
```env
APP_URL=http://127.0.0.1:8002

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=shared_db
DB_USERNAME=root
DB_PASSWORD=YOUR_MYSQL_PASSWORD

SESSION_DRIVER=file
EVATRACK_BASE_URL=http://127.0.0.1:9000
EVATRACK_API_KEY=evatrack_live_sec_9a87f12bc34de56f
RESQPERATIONS_BASE_URL=http://127.0.0.1:8989/api/v1
RESQPERATIONS_API_KEY=9b6b62d0f2e692dbe2fb9f9d57d27bc983a9220d099b56f3dc8f83ed4fbb7959
```
Then clear config cache:
```bash
php artisan config:clear
cd ..
```

---

### 4. ResQperation Backend (`CAPSTONE/G10-CAPSTONE/backend-laravel`)
```bash
cd G10-CAPSTONE/backend-laravel
cp .env.example .env
composer install
php artisan key:generate
php artisan storage:link
```
Edit `G10-CAPSTONE/backend-laravel/.env`:
```env
APP_URL=http://127.0.0.1:8989

DB_CONNECTION=shared_resq
SHARED_DB_HOST=127.0.0.1
SHARED_DB_PORT=3306
SHARED_DB_DATABASE=shared_db
SHARED_DB_USERNAME=root
SHARED_DB_PASSWORD=YOUR_MYSQL_PASSWORD

SESSION_DRIVER=file
EVATRACK_REPORTS_URL=http://127.0.0.1:9000
EVATRACK_REPORTS_API_KEY=evatrack_live_sec_9a87f12bc34de56f
SAFETRACK_API_URL=http://127.0.0.1:8002
EXTERNAL_SYSTEM_API_KEY=9b6b62d0f2e692dbe2fb9f9d57d27bc983a9220d099b56f3dc8f83ed4fbb7959
```
Then clear config cache:
```bash
php artisan config:clear
cd ../..
```

---

### 5. ResQperation Frontend (`CAPSTONE/G10-CAPSTONE/frontend-web`)
```bash
cd G10-CAPSTONE/frontend-web
cp .env.example .env
npm install
```
Edit `G10-CAPSTONE/frontend-web/.env` so it points to port `8989`:
```env
VITE_API_BASE_URL=http://127.0.0.1:8989/api/v1
VITE_API_TIMEOUT_MS=10000
```
```bash
cd ../..
```

---

## Step 4: Run All 3 Applications Locally

Open **5 separate terminals** from inside `CAPSTONE`:

### Terminal 1 — EvaTrack Backend (`http://127.0.0.1:9000`)
```bash
cd EvaTrack
php artisan serve --host=127.0.0.1 --port=9000
```

### Terminal 2 — EvaTrack Frontend (`https://localhost:5173`)
```bash
cd EvaTrackFrontEnd
npm run dev
```
*(If your browser warns about the local self-signed HTTPS certificate, click **Advanced → Proceed to localhost**.)*

### Terminal 3 — SafeTrack (`http://127.0.0.1:8002`)
```bash
cd CapstoneProject.2
php artisan serve --host=127.0.0.1 --port=8002
```

### Terminal 4 — ResQperation Backend (`http://127.0.0.1:8989`)
```bash
cd G10-CAPSTONE/backend-laravel
php artisan serve --host=127.0.0.1 --port=8989
```

### Terminal 5 — ResQperation Frontend (`http://localhost:5175`)
```bash
cd G10-CAPSTONE/frontend-web
npm run dev -- --port 5175
```

---

## Default Test Credentials & Notes
- **EvaTrack Super Admin Login:**
  - **User ID:** `SUP-2026-EVA001`
  - **Password:** `SuperAdmin@2026`
- **Isolated Local Sessions:** All 3 systems use distinct session cookies (`evatrack-session`, `safetrack-session`, `resqperation-session`), so you can log in to all 3 systems simultaneously in the same browser.
- **Re-exporting `shared_db` Later:**
  ```bash
  php EvaTrack/database/shared_db_backup/export_shared_db.php
  ```
