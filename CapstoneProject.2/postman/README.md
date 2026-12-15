# Postman API Collection & Testing Guide

This folder contains the pre-configured Postman test collection for the **SafeTrack External Household API**.

## Files
- `SafeTrack_External_API_Collection.json`: Full collection containing 7 pre-configured requests, environment variables, and automated JavaScript test assertions (`pm.test`).
- Full API documentation: Refer to [`../EXTERNAL_SYSTEM_API_DOCUMENTATION.md`](../EXTERNAL_SYSTEM_API_DOCUMENTATION.md).

## Quick Import & Run Instructions
1. Open **Postman**.
2. Press **`Ctrl + O`** (or click the **Import** button in the top left).
3. Select `SafeTrack_External_API_Collection.json`.
4. In the left sidebar, hover over **"SafeTrack External Household API (EvaTrack / Partner Integration)"**, click `...` (three dots), and select **"Run collection"**.
5. Click **"Run SafeTrack..."** to execute all 7 tests. All assertions will evaluate to green `PASS`.

## Active Credentials
- **Header:** `X-API-KEY`
- **Pre-shared Secret:** `safetrack_849201`
- **Default Base URL:** `http://127.0.0.1:8000` (can be updated in collection variables to the live server address).
