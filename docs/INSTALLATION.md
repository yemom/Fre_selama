# ፍሬ ሰላማ ሰ/ት ቤት (Fre Selama) — Installation, Docker & Access Guide

## 1. Prerequisites
- **Docker Desktop** (Windows 11 / macOS / Linux)
- **Java 17+** & **Maven 3.9+** (for local backend runs)
- **Node.js 22+** & **npm** (for local web runs)
- **Flutter 3.44+** (for Android APK / iOS builds)

## 2. Initial Docker Setup (Windows PowerShell)
1. Start **Docker Desktop** and wait until the Docker engine is running.
2. Copy `.env.example` to `.env` and set strong values for `POSTGRES_PASSWORD`, `DB_PASSWORD`, `JWT_SECRET`, and `BOOTSTRAP_ADMIN_*`:
   ```powershell
   Copy-Item .env.example .env
   ```
3. Validate Compose configuration:
   ```powershell
   docker compose config
   ```
4. Build and start PostgreSQL, Spring Boot API, and Next.js Admin Web:
   ```powershell
   docker compose build
   docker compose up -d
   ```
   For development with exposed PostgreSQL port and pgAdmin (`http://localhost:5050`):
   ```powershell
   docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d --build
   ```
5. Check container status and logs:
   ```powershell
   docker compose ps
   docker compose logs -f api
   docker compose logs -f admin-web
   docker compose logs -f postgres
   ```
6. Verify health endpoint:
   ```powershell
   Invoke-RestMethod http://localhost:8080/actuator/health
   ```
7. Stop services safely (preserves database volume):
   ```powershell
   docker compose down
   ```
   *(Intentional development database reset only — destroys data: `docker compose down -v`)*

## 3. Initial Super Admin Bootstrap & Security
- On first startup, `AdminBootstrapRunner` reads:
  - `BOOTSTRAP_ADMIN_ENABLED=true`
  - `BOOTSTRAP_ADMIN_NAME`
  - `BOOTSTRAP_ADMIN_EMAIL`
  - `BOOTSTRAP_ADMIN_PASSWORD`
- It creates the first `SUPER_ADMIN` transactionally with BCrypt (cost 12) and records `SUPER_ADMIN_BOOTSTRAPPED` in `audit_logs`.
- **Disable bootstrap after first creation**: Set `BOOTSTRAP_ADMIN_ENABLED=false` in `.env` and restart the `api` container.
- **Create additional administrators**: Log in as `SUPER_ADMIN` and use `/users` on Web (`POST /api/v1/admin/users`).
- **Password Reset Procedure**: Update `users.password_hash` with a newly generated BCrypt hash via an authorized admin or database maintenance script, and revoke existing `refresh_tokens` for that user.

## 4. Platform Access & Usage
### Web Super Admin (`http://localhost:3000/login`)
- Open `http://localhost:3000/login` and sign in with your `SUPER_ADMIN`, `REVIEWER`, or `EDITOR` account.
- Ordinary `USER` accounts are rejected.

### Mobile App (Flutter)
- **Android Emulator** (connects to host `localhost:8080`):
  ```powershell
  cd apps\mobile
  flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080/api/v1
  ```
- **Physical Android Device** (use your PC's LAN IP):
  ```powershell
  flutter build apk --release --dart-define=API_BASE_URL=http://<YOUR_LAN_IP>:8080/api/v1
  ```
- **Production**:
  ```powershell
  flutter build apk --release --dart-define=API_BASE_URL=https://api.yourdomain.org/api/v1
  ```
- **Mobile Administration**: Open the Navigation Drawer → tap **Administration** → sign in with the same Super Admin credentials → manage categories, create multilingual Mezmurs, review, and publish.
- **Mobile Sync**: Tap the Sync icon on Home or in Settings to pull published changes (`GET /api/v1/sync/changes?after={cursor}`), then read offline anytime.

## 5. Database Backup & Restore
```powershell
docker exec -t fre-selama-db pg_dump -U freselama -F c freselama > freselama_backup.dump
Get-Content freselama_backup.dump -Raw | docker exec -i fre-selama-db pg_restore -U freselama -d freselama --clean --if-exists
```

## 6. Troubleshooting
- **401 Unauthorized on Web/Mobile**: Check `JWT_SECRET` length (must be ≥ 64 chars) and verify clock sync.
- **CORS error in Browser**: Ensure `CORS_ALLOWED_ORIGINS` in `.env` includes the exact origin (e.g., `http://localhost:3000`).
- **Mobile cannot reach API**: On Android Emulator use `10.0.2.2`, never `localhost`. On a physical phone, allow port `8080` in Windows Firewall and use your PC's LAN IP.
