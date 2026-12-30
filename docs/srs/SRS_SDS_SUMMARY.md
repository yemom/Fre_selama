# ፍሬ ሰላማ (Fre Selama) — Software Requirements & Design Summary

## 1. Architecture Overview
Fre Selama is an offline-first Ethiopian Orthodox Tewahedo Mezmur and Lyrics Library built as a monorepo:
- **Backend (`services/api`)**: Modular monolith in Java/Spring Boot 3 with PostgreSQL, Flyway migrations (`V1`–`V3`), JWT authentication with refresh-token rotation, auth rate limiting (`RateLimitFilter`), RBAC (`SUPER_ADMIN`, `REVIEWER`, `EDITOR`, `USER`), Albums, hierarchical Categories, immutable revision snapshots, and cursor-based synchronization (`content_change_events` with pessimistic locking on publish/withdraw).
- **Super Admin Dashboard (`apps/admin-web`)**: Next.js 15 editorial portal enforcing `DRAFT -> SUBMITTED_FOR_REVIEW -> UNDER_REVIEW -> APPROVED -> PUBLISHED` (plus `CHANGES_REQUESTED`, `REJECTED`, `WITHDRAWN`), multilingual rendition editing, revision rollback, taxonomy management, and audit log inspection.
- **Mobile App (`apps/mobile`)**: Flutter (Android & iOS) using Drift/SQLite (schema v2) with FTS5 full-text search, Ethiopic homophone folding for search without altering original lyrics, local favorites/playlists/reading history, atomic cursor-based synchronization, a modern Navigation Drawer, an integrated **Mobile Super Admin** experience (secure `FlutterSecureStorage` JWT + refresh-token rotation, `/api/v1/admin/dashboard` statistics, Category Management, Multi-Step Mezmur Editor with multilingual renditions & live reader preview, and Editorial Workflow), and an **About** screen featuring ፍሬ ሰላማ ሰ/ት ቤት and the Developer Profile.

## 2. Offline-First & Conflict Rules
- Published lyrics & revisions: Server authoritative.
- Favorites, playlists, reading history, preferences: Local device authoritative.
- Sync cursor advances only inside the same SQLite transaction after payload SHA-256 checksum verification succeeds.
