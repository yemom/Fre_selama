<<<<<<< HEAD
# ፍሬ ሰላማ ሰ/ት ቤት | Fre Selama

### Ethiopian Orthodox Tewahedo Mezmur Lyrics & Offline-First Digital Library
=======
# ፍሬ ሰላማ ሰ/ት ቤት (Fre Selama)

Ethiopian Orthodox Tewahedo Mezmur & Lyrics Library — an offline-first, multilingual, culturally authentic digital Mezmur library with unified Super Admin authentication across Web and Mobile.
>>>>>>> aaabd84 ( feat: implement secure persistent Super Admin authentication, environment-based credentials, multi-admin management, role-based access control, mobile and web session restoration, automatic token refresh, and Docker deployment)

<p align="center">
  <strong>Preserving spiritual heritage through modern technology.</strong>
</p>

<<<<<<< HEAD
<p align="center">
  A multilingual, offline-first Ethiopian Orthodox Tewahedo Mezmur application designed to make spiritual lyrics accessible, searchable, organized and available anywhere.
</p>

---

## Overview

**ፍሬ ሰላማ ሰ/ት ቤት (Fre Selama)** is a cross-platform digital Mezmur lyrics application built to organize, preserve and provide convenient access to Ethiopian Orthodox Tewahedo spiritual songs and lyrics.

The platform combines a modern Flutter mobile application, a Spring Boot REST API and a Next.js web administration dashboard.

Its primary architectural principle is **offline-first access with controlled online content synchronization**.

Users can download and access published Mezmur lyrics without an internet connection. When an authorized administrator creates or publishes new content, the backend records the changes and makes them available to mobile devices through incremental synchronization.

The platform also supports multilingual lyrics, categorized content, artist information, favorites, personal collections and a controlled editorial publishing workflow.

## Vision

To preserve and make Ethiopian Orthodox Tewahedo Mezmur lyrics more accessible through a reliable, modern and user-friendly digital platform.

## Core Objectives

- Digitally organize Ethiopian Orthodox Tewahedo Mezmur lyrics.
- Support multiple languages and lyric renditions.
- Provide reliable offline access.
- Enable efficient content administration.
- Preserve content revisions and publishing history.
- Support controlled editorial review.
- Provide a consistent experience across mobile and web platforms.
- Help preserve and make spiritual content accessible to future generations.

---

# 1. Key Features

## 1.1 Mobile Application

Built with Flutter for Android and iOS.

### Mezmur Library
- Browse published Mezmur lyrics.
- Explore categories.
- Discover artists.
- View multilingual lyric renditions.
- Read structured lyric sections.
- Access downloaded content offline.

### Search
- Search by Mezmur title.
- Search by lyrics.
- Search by artist.
- Filter by category.
- Support Ethiopic-aware search normalization.
- Search locally without internet access.

### Personal Library
- Add Mezmur to favorites.
- Create personal collections.
- View recently accessed lyrics.
- Maintain reading history.
- Access previously downloaded content.

### Reading Experience
- Structured lyric presentation.
- Multilingual rendition selection.
- Adjustable text appearance.
- Readable Ethiopic typography.
- Consistent Orthodox-inspired visual identity.

### Offline-First Architecture

The mobile application is designed to remain useful without an internet connection.

Users can:
- Open downloaded Mezmur.
- Search locally stored lyrics.
- View favorites.
- Browse downloaded categories and content.
- Continue using their personal library.

An internet connection is required for retrieving newly published content and other server-dependent operations.

## 1.2 Administrator Management

The application includes an additional Super Admin area inside the Flutter mobile application.

Authorized administrators can access it through the application navigation drawer.

### Mobile Administration

- Secure administrator login.
- Administrator dashboard.
- Category management.
- Mezmur creation and editing.
- Multilingual rendition management.
- Ordered lyric section management.
- Content preview.
- Review and publishing workflow.
- Revision history.
- Administrator management.
- Audit history.

Normal application users do not need administrator authentication to access the public Mezmur library.

### Web Administration

The Next.js administration dashboard provides a desktop-oriented management experience.

Features include:
- Administrative overview.
- Mezmur management.
- Category management.
- Artist management.
- Multilingual lyric editing.
- Review queue.
- Content approval.
- Publishing management.
- Revision history.
- Contributions management.
- User and role management.
- Audit logs.
- Synchronization analytics.

Both mobile and web administration use the same backend identity system.

## 1.3 Content Management Workflow

The platform follows a controlled editorial publishing process.

```text
DRAFT
  |
  v
SUBMITTED_FOR_REVIEW
  |
  v
UNDER_REVIEW
  |
  v
APPROVED
  |
  v
PUBLISHED
```

Authorized reviewers can request changes or reject submissions according to their permissions.

Publishing creates an immutable content revision and a corresponding synchronization event.

This allows the mobile application to retrieve updated content without downloading the entire library again.

## 1.4 Multilingual Content

The application supports multilingual Mezmur lyrics.

Configured language identifiers include:

| Code | Language |
|---|---|
| gez | Ge'ez |
| am | Amharic |
| ti | Tigrinya |
| om | Afaan Oromo |
| en | English |

Each Mezmur can contain separate language renditions.

A rendition can contain multiple ordered lyric sections.

The original submitted lyric text is preserved, while normalized representations can be used for efficient searching.

## 1.5 Developer Information

The application includes an About section introducing the project and its developer.

It provides:
- Project background.
- Developer biography.
- Selected software projects.
- Technology stack.
- GitHub profile.
- LinkedIn profile.
- Portfolio website.

---

# 2. System Architecture

The system uses a modular architecture with clear separation between the backend, mobile application and web administration.

```mermaid
flowchart TB
    A["Flutter Mobile Application"]
    B["Next.js Admin Dashboard"]
    C["Spring Boot REST API"]
    D["Authentication and RBAC"]
    E["Catalog and Editorial Services"]
    F["Incremental Sync Engine"]
    G[("PostgreSQL Database")]
    H[("SQLite Local Database")]

    A --> C
    B --> C
    C --> D
    C --> E
    C --> F
    D --> G
    E --> G
    F --> G
    A --> H
    F --> H
```

### Architecture Principles

- Offline-first mobile architecture.
- Modular Spring Boot backend.
- RESTful API communication.
- Role-based authorization.
- Separation of presentation and business logic.
- Transactional content publishing.
- Immutable content revisions.
- Incremental synchronization.
- Local database persistence.
- Secure session management.

---

# 3. Technology Stack

## Backend

| Technology | Purpose |
|---|---|
| Java | Backend programming language |
| Spring Boot | REST API and application services |
| Spring Security | Authentication and authorization |
| JWT | API access authentication |
| Spring Data JPA | Persistence and ORM |
| PostgreSQL | Central relational database |
| Flyway | Database schema versioning |
| BCrypt / Argon2 | Password hashing |
| Maven | Dependency and build management |

## Mobile

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform mobile development |
| Dart | Mobile programming language |
| SQLite | Local offline database |
| FTS5 | Full-text local search |
| Riverpod | State management |
| Flutter Secure Storage | Secure credential storage |
| REST API | Backend integration |

## Web Administration

| Technology | Purpose |
|---|---|
| Next.js | Web application framework |
| React | Component-based UI |
| TypeScript | Type-safe development |
| CSS | Responsive application styling |
| REST API | Backend integration |
| Vitest | Frontend testing |

## DevOps and Infrastructure

| Technology | Purpose |
|---|---|
| Docker | Containerization |
| Docker Compose | Local service orchestration |
| Git | Version control |
| GitHub Actions | CI/CD automation |

---

# 4. Repository Structure

```text
fre-selama/
│
├── services/
│   └── api/
│       ├── src/
│       │   ├── main/
│       │   │   ├── java/com/yezema/
│       │   │   │   ├── identity/
│       │   │   │   ├── lyrics/
│       │   │   │   ├── artists/
│       │   │   │   ├── albums/
│       │   │   │   ├── categories/
│       │   │   │   ├── collections/
│       │   │   │   ├── favorites/
│       │   │   │   ├── search/
│       │   │   │   ├── contributions/
│       │   │   │   ├── moderation/
│       │   │   │   ├── administration/
│       │   │   │   └── shared/
│       │   │   └── resources/
│       │   │       ├── db/migration/
│       │   │       └── application.yml
│       │   └── test/
│       ├── Dockerfile
│       └── pom.xml
│
├── apps/
│   ├── mobile/
│   │   ├── lib/
│   │   │   ├── core/
│   │   │   │   ├── constants/
│   │   │   │   ├── database/
│   │   │   │   ├── network/
│   │   │   │   ├── router/
│   │   │   │   ├── theme/
│   │   │   │   └── localization/
│   │   │   ├── features/
│   │   │   │   ├── home/
│   │   │   │   ├── lyrics/
│   │   │   │   ├── search/
│   │   │   │   ├── artists/
│   │   │   │   ├── categories/
│   │   │   │   ├── favorites/
│   │   │   │   ├── collections/
│   │   │   │   ├── history/
│   │   │   │   ├── settings/
│   │   │   │   ├── admin/
│   │   │   │   └── about/
│   │   │   ├── shared/
│   │   │   └── main.dart
│   │   ├── test/
│   │   ├── integration_test/
│   │   └── pubspec.yaml
│   │
│   └── admin-web/
│       ├── app/
│       ├── components/
│       ├── lib/
│       ├── public/
│       ├── tests/
│       ├── Dockerfile
│       └── package.json
│
├── docs/
│   ├── SRS_SDS_SUMMARY.md
│   ├── INSTALLATION.md
│   ├── system_architecture.md
│   ├── database_erd.md
│   ├── uml_class_diagram.md
│   └── sequence_diagrams.md
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── docker-compose.yml
├── docker-compose.dev.yml
├── docker-compose.prod.yml
├── .env.example
├── .gitignore
└── README.md
```

Note: This is the intended logical structure. Keep the actual repository paths if some folders or files have different names.

---

# 5. Offline-First Synchronization

One of the most important features of Fre Selama is the ability to use downloaded Mezmur lyrics without an internet connection.

## How Synchronization Works

```mermaid
sequenceDiagram
    participant Admin as Super Admin
    participant API as Spring Boot API
    participant DB as PostgreSQL
    participant Mobile as Flutter Mobile
    participant Local as SQLite

    Admin->>API: Create or update Mezmur
    API->>DB: Save content revision
    API->>DB: Create content change event
    API-->>Admin: Publishing successful

    Mobile->>API: Request changes after cursor
    API->>DB: Retrieve published changes
    DB-->>API: Changes and revision data
    API-->>Mobile: Paginated synchronization response

    Mobile->>Mobile: Verify SHA-256 checksum
    Mobile->>Local: Apply changes transactionally
    Mobile->>Local: Update synchronization cursor
    Local-->>Mobile: Updated local library
```

### Synchronization Features

- Initial catalog synchronization.
- Incremental synchronization using cursors.
- Paginated content retrieval.
- SHA-256 content verification.
- Tombstone handling for removed content.
- Exponential backoff for retry operations.
- Atomic local database transactions.
- Failure-safe cursor management.

### Important Offline Behavior

If a synchronization request fails:

- Previously downloaded content remains available.
- The local database remains consistent.
- The synchronization cursor does not advance incorrectly.
- The application can retry synchronization later.

Publishing new content requires an internet connection and authorized administrator access.

After synchronization succeeds, newly downloaded published content becomes available offline.

---

# 6. Authentication and Authorization

The application uses centralized authentication through the Spring Boot backend.

### Supported Roles

| Role | Responsibilities |
|---|---|
| SUPER_ADMIN | Complete administration and account management |
| EDITOR | Create and manage permitted Mezmur content |
| REVIEWER | Review and moderate submissions |
| USER | Access the public Mezmur library |

### Authentication Architecture

- JWT-based API authentication.
- Short-lived access tokens.
- Refresh-token rotation.
- Secure mobile credential storage.
- Secure web session management.
- Backend-enforced permissions.
- Session revocation.
- Administrator activity auditing.

### Persistent Administrator Login

The mobile and web applications support session restoration.

After a successful login, the application securely maintains the session and attempts automatic token refresh when required.

The administrator does not need to repeatedly enter credentials while the session remains valid.

A new login is required when the session expires, is revoked, or the administrator explicitly logs out.

### Initial Super Admin

The initial administrator is created through secure backend environment configuration.

No administrator password or secret is embedded in source code or database seed migrations.

Additional Super Admin accounts can be created by authorized existing Super Administrators.

---

# 7. UI/UX Design

Fre Selama uses an Ethiopian Orthodox Tewahedo-inspired visual identity.

### Design Direction

- Traditional Orthodox visual inspiration.
- Modern and clean application layouts.
- Clear content hierarchy.
- Readable Ethiopic typography.
- Consistent mobile and desktop design language.
- Responsive administration dashboard.

### Color Palette

| Color | Hex | Purpose |
|---|---|---|
| Deep Burgundy | #7B111B | Primary brand |
| Rich Burgundy | #990F1B | Primary actions |
| Dark Burgundy | #570D18 | Dark surfaces |
| Warm Gold | #E5B323 | Accent |
| Antique Gold | #C89B32 | Secondary accent |
| Deep Green | #173F32 | Supporting color |
| Ivory | #FFF9EC | Main background |
| Parchment | #F1E4C9 | Secondary surfaces |
| Charcoal | #29231F | Primary text |

### Typography

- Noto Sans Ethiopic.
- Noto Serif Ethiopic.

### Branding

Application name:

**ፍሬ ሰላማ ሰ/ት ቤት**

The official application logo should be used consistently across:

- Splash screen.
- Application icon.
- Login screen.
- Navigation drawer.
- About page.
- Web administration dashboard.
- Documentation and promotional materials.

---

# 8. Getting Started

## Prerequisites

Install the following development tools:

- Git.
- Java JDK compatible with the project's Maven configuration.
- Maven or Maven Wrapper.
- Flutter SDK.
- Dart SDK.
- Node.js and npm.
- Docker Desktop.
- PostgreSQL, if running the backend without Docker.

Verify installations:

```bash
java -version
flutter --version
dart --version
node --version
npm --version
docker --version
git --version
```

## Clone the Repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd fre-selama
```

Use the actual repository URL.

## Environment Configuration

Copy the example environment file:

### Windows PowerShell

```powershell
Copy-Item .env.example .env
```

### Linux / macOS

```bash
cp .env.example .env
```

Configure:

```env
APP_ENV=development

POSTGRES_DB=yezema
POSTGRES_USER=yezema
POSTGRES_PASSWORD=CHANGE_ME

DB_HOST=postgres
DB_PORT=5432
DB_NAME=yezema
DB_USERNAME=yezema
DB_PASSWORD=CHANGE_ME

SPRING_PROFILES_ACTIVE=docker

JWT_SECRET=GENERATE_A_STRONG_RANDOM_SECRET

BOOTSTRAP_ADMIN_ENABLED=true
BOOTSTRAP_ADMIN_NAME=Esrom Basazinaw
BOOTSTRAP_ADMIN_EMAIL=YOUR_ADMIN_EMAIL
BOOTSTRAP_ADMIN_PASSWORD=SET_YOUR_SECRET_PASSWORD
```

**Security:** The actual `.env` file must never be committed to Git.

Only the backend should receive bootstrap administrator secrets.

---

# 9. Running with Docker

Docker Compose is the recommended way to start the complete backend and web administration environment.

### Validate configuration

```bash
docker compose config
```

### Build services

```bash
docker compose build
```

### Start the application

```bash
docker compose up -d
```

### Check running containers

```bash
docker compose ps
```

### View backend logs

```bash
docker compose logs -f api
```

### View database logs

```bash
docker compose logs -f postgres
```

### View web administration logs

```bash
docker compose logs -f admin-web
```

### Stop services

```bash
docker compose down
```

Stopping services this way preserves persistent database volumes.

Do not use `docker compose down -v` unless you intentionally want to delete the database volume.

### Local Access

| Service | URL |
|---|---|
| Web administration | http://localhost:3000 |
| Backend API | http://localhost:8080 |
| API health | http://localhost:8080/actuator/health |
| PostgreSQL | localhost:5432 (if exposed in development) |

Use the actual ports configured in Docker Compose.

---

# 10. Running the Backend Without Docker

Navigate to the backend:

```bash
cd services/api
```

Run the application:

### Windows

```powershell
.\mvnw.cmd spring-boot:run
```

### Linux / macOS

```bash
./mvnw spring-boot:run
```

Run tests:

```bash
./mvnw clean test
```

Build the JAR:

```bash
./mvnw clean package
```

Ensure PostgreSQL is running and the required database environment variables are configured.

---

# 11. Running the Flutter Mobile Application

Navigate to:

```bash
cd apps/mobile
```

Install dependencies:

```bash
flutter pub get
```

Check Flutter configuration:

```bash
flutter doctor
```

Analyze the application:

```bash
dart analyze
```

Run tests:

```bash
flutter test
```

Run the application:

```bash
flutter run
```

### Configure API Connectivity

For Android emulator access to a backend running on the host computer:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080/api/v1
```

For a physical device, use the host computer's LAN IP address and ensure both devices are on the same network.

For production, use an HTTPS API endpoint.

### Build Android APK

```bash
flutter build apk --release
```

Generated APK:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

# 12. Running the Web Administration Dashboard

Navigate to:

```bash
cd apps/admin-web
```

Install dependencies:

```bash
npm install
```

Configure the public API URL using the environment variable supported by the web application.

For example:

```env
NEXT_PUBLIC_API_BASE_URL=http://localhost:8080/api/v1
```

Start development:

```bash
npm run dev
```

Build production:

```bash
npm run build
```

Run tests:

```bash
npm test
```

Open:

http://localhost:3000

Navigate to the administrator login route configured in the application.

Do not expose backend credentials or JWT signing secrets through Next.js public environment variables.

---

# 13. Administrator Access

The initial Super Admin is provisioned by the backend using the environment variables configured in `.env`.

### Web

1. Start the backend and web dashboard.
2. Open the administrator login page.
3. Enter the configured administrator credentials.
4. Access the administration dashboard.

### Mobile

1. Open the Fre Selama application.
2. Open the navigation drawer.
3. Select Administration.
4. Enter the administrator credentials on the first login.
5. Access the mobile administrator dashboard.

### Additional Administrators

An authorized Super Admin can create:

- Additional Super Admins.
- Editors.
- Reviewers.

Additional accounts must use secure invitation or password setup workflows.

The backend validates all role assignments and administrative permissions.

---

# 14. API Architecture

The backend exposes versioned REST endpoints under:

```text
/api/v1
```

The API is organized into functional modules.

| Module | Responsibility |
|---|---|
| Identity | Authentication, users and roles |
| Lyrics | Mezmur and rendition management |
| Artists | Artist information |
| Albums | Album organization |
| Categories | Content classification |
| Collections | Personal collections |
| Favorites | Favorite Mezmur |
| Search | Lyric and catalog search |
| Contributions | User submissions |
| Moderation | Editorial review |
| Administration | Administrative operations |
| Synchronization | Incremental offline updates |
| Audit | Administrative event history |

Refer to the backend controllers and API documentation for the exact endpoint contracts.

---

# 15. Database Design

PostgreSQL is the central application database.

The relational model includes:

- Users.
- Roles.
- Permissions.
- Languages.
- Categories.
- Artists.
- Albums.
- Mezmurs.
- Mezmur renditions.
- Lyric sections.
- Content revisions.
- Contributions.
- Content change events.
- Device installations.
- Refresh sessions or tokens.
- Audit logs.

### Important Design Decisions

**Separate renditions**

Each Mezmur can have multiple language renditions.

**Ordered lyric sections**

Lyrics are stored in structured sections, allowing accurate presentation and ordering.

**Immutable revisions**

Publishing produces revision snapshots so historical content can be tracked.

**Synchronization events**

Published changes generate synchronization events for mobile clients.

**Database migrations**

Flyway manages schema changes in a version-controlled manner.

See `docs/database_erd.md` for the detailed relational model.

---

# 16. Testing and Quality Assurance

Testing is an important part of the Fre Selama development process.

### Backend

```bash
cd services/api
./mvnw clean test
```

### Flutter

```bash
cd apps/mobile
dart analyze
flutter test
```

### Web

```bash
cd apps/admin-web
npm test
npm run build
```

### Docker

```bash
docker compose config
docker compose build
docker compose up -d
docker compose ps
```

### Important Integration Scenarios

- Initial Super Admin bootstrap.
- Shared mobile and web authentication.
- Administrator session restoration.
- Role-based access restrictions.
- Category creation.
- Multilingual Mezmur creation.
- Editorial workflow.
- Content revision creation.
- Incremental synchronization.
- Offline lyric search.
- Offline content availability.
- Synchronization failure recovery.

Tests must be executed in the actual development environment before reporting successful results.

---

# 17. Security Considerations

The project follows security-focused development practices.

- Password hashing using BCrypt or Argon2.
- Environment-based secrets.
- JWT authentication.
- Refresh-token rotation.
- Server-side role authorization.
- Secure mobile token storage.
- HttpOnly cookies for web sessions where implemented.
- Input validation.
- Login rate limiting.
- Account status enforcement.
- Administrative audit logging.
- Secure database configuration.
- No committed `.env` files.

Never publish:

- Administrator passwords.
- JWT signing keys.
- Database passwords.
- Private API credentials.
- Production tokens.

Report security issues responsibly rather than publishing exploit details.

---

# 18. Documentation

The project's technical documentation is maintained separately.

| Document | Description |
|---|---|
| `SRS_SDS_SUMMARY.md` | Requirements and software design overview |
| `INSTALLATION.md` | Development and deployment instructions |
| `system_architecture.md` | Overall application architecture |
| `database_erd.md` | Database entity relationships |
| `uml_class_diagram.md` | Object-oriented class model |
| `sequence_diagrams.md` | System interaction and workflow diagrams |

These documents describe the requirements, design decisions and implementation structure.

---

# 19. Future Enhancements

Potential future improvements include:

- Advanced multilingual lyric search.
- Improved Ethiopic search normalization.
- Enhanced offline synchronization.
- Additional Orthodox content collections.
- Advanced artist and album discovery.
- Improved editorial collaboration.
- Content import and export tools.
- Enhanced accessibility.
- Usage analytics.
- Automated backup and recovery.
- Improved deployment monitoring.

Future enhancements should preserve the offline-first architecture and content integrity.

---

# 20. Developer

## Esrom Basazinaw

**Software Engineer | Full-Stack Developer | Mobile Application Developer**

I am a Software Engineering professional at Addis Ababa University Institute of Technology (AAiT), passionate about designing and developing practical software solutions that address real-world challenges.

My interests include full-stack development, backend engineering, mobile application development and emerging technologies. I enjoy transforming ideas into functional applications, solving technical problems and continuously improving my engineering skills through hands-on projects.

### Selected Projects

- **StockFlow** — Inventory and business management system.
- **YemomBizGrow** — Business growth and management platform.
- **CliniCel** — Hospital management system.
- **YeneCut AI** — AI-powered video editing project.

### Technology Interests

Flutter · Dart · Java · Spring Boot · React · Next.js · Node.js · Python · PostgreSQL · Firebase · REST APIs

### My Vision

I believe technology should serve people, preserve valuable knowledge and make information more accessible.

Through Fre Selama, I aim to combine modern software engineering with respect for Ethiopian Orthodox Tewahedo heritage and tradition.

### Connect

- **GitHub:** https://github.com/yemom
- **LinkedIn:** https://linkedin.com/in/esrom-basazinew-65102a339
- **Portfolio:** https://esrom12-portfolio.vercel.app/

---

# 21. License and Content Rights

The project's software license and the rights to its included spiritual content should be documented separately.

Do not assume that Mezmur lyrics, recordings, translations, arrangements or contributed content are automatically free to redistribute.

Before publishing content, establish appropriate permission, attribution and usage requirements.

The repository should contain a `LICENSE` file reflecting the actual software license selected by the project owner.

---

<p align="center">
  <strong>ፍሬ ሰላማ ሰ/ት ቤት</strong>
  <br/>
  Preserving spiritual heritage through modern technology.
  <br/><br/>
  Designed and developed by <strong>Esrom Basazinaw</strong>.
</p>
=======
- `apps/mobile` — Flutter mobile app (Android & iOS) with Drift/SQLite offline-first storage, FTS5 Ethiopic-aware search, cursor-based sync, Navigation Drawer, integrated **Mobile Super Admin** panel, and **About / Developer Profile**.
- `apps/admin-web` — Next.js 15 Super Admin dashboard (`/login`, `/dashboard`, `/mezmurs`, `/categories`, `/review-queue`, `/revisions`, `/contributions`, `/users`, `/roles`, `/audit-logs`, `/settings`).
- `services/api` — Java Spring Boot 3 modular monolith REST API (`/api/v1`) with PostgreSQL, Flyway migrations (`V1`–`V3`), JWT + refresh-token rotation, RBAC, and OpenAPI docs.
- `docs/` — SRS/SDS summary, installation guide, and Mermaid architecture/ERD/UML/sequence diagrams.
- `docker-compose.yml` / `docker-compose.dev.yml` / `docker-compose.prod.yml` — Containerized PostgreSQL, Spring Boot API, and Next.js Admin Web.

## Quick Access (Local)

- **Next.js Super Admin Web**: `http://localhost:3000/login`
- **Spring Boot REST API**: `http://localhost:8080/api/v1`
- **API Health Check**: `http://localhost:8080/actuator/health`
- **Swagger / OpenAPI UI**: `http://localhost:8080/swagger-ui.html`

See [docs/INSTALLATION.md](docs/INSTALLATION.md) for Windows PowerShell Docker setup, initial Super Admin bootstrap, mobile API configuration, and troubleshooting.
>>>>>>> aaabd84 ( feat: implement secure persistent Super Admin authentication, environment-based credentials, multi-admin management, role-based access control, mobile and web session restoration, automatic token refresh, and Docker deployment)
