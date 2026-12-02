# Core Gaming Hub — Laravel Full-Stack Platform

## Project Structure
- `backend/` — Complete Laravel PHP application (controllers, models, routes, Blade views, Vite assets)
- `frontend/` — View & asset structure guide (linked to `backend/resources/` and `backend/public/`)
- `other/` — Database schema (`core_gaming_hub.sql`) and database setup helper (`create_db.php`)

## Quick Start
```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan serve
```
