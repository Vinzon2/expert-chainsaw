# Shared Database Backup & Restore (`shared_db`)

Self-contained PHP PDO scripts so any team member can import a complete copy of `shared_db` (schema + data) without needing `mysqldump` or `mysql` CLI installed.

## Files
- `shared_db_latest.sql` — Latest complete SQL dump (all base tables, data, and valid views).
- `import_shared_db.php` — Imports `shared_db_latest.sql` into your local MySQL server.
- `export_shared_db.php` — Re-generates `shared_db_latest.sql` from your current `shared_db`.

## For Team Members: How to Import Locally

### Option 1: Auto-read from your `.env` (Recommended)
Make sure your `.env` has your local MySQL credentials, then run from the project root:
```bash
php database/shared_db_backup/import_shared_db.php
```

### Option 2: Pass credentials directly (works anywhere, even without `.env`)
```bash
php database/shared_db_backup/import_shared_db.php --host=127.0.0.1 --port=3306 --user=root --password=YOUR_PASSWORD --db=shared_db
```
*(If your MySQL root password is blank, use `--password=`)*

### Option 3: Clean fresh recreate (`--fresh`)
Drops and recreates `shared_db` from scratch before importing:
```bash
php database/shared_db_backup/import_shared_db.php --fresh --host=127.0.0.1 --port=3306 --user=root --password=YOUR_PASSWORD --db=shared_db
```

## How to Refresh the SQL Dump Later
```bash
php database/shared_db_backup/export_shared_db.php
```
