# ፍሬ ሰላማ (Fre Selama)

Ethiopian Orthodox Tewahedo Mezmur & Lyrics Library — an offline-first, multilingual, culturally authentic digital Mezmur library.

## Monorepo Structure

- `apps/mobile` — Flutter mobile app (Android & iOS) with Drift/SQLite offline-first storage, FTS5 Ethiopic-aware search, and cursor-based sync.
- `apps/admin-web` — Next.js Super Admin dashboard for Mezmur editorial workflow (`Draft -> Submitted -> Under Review -> Approved -> Published`), multilingual renditions, revision history, RBAC, and audit logs.
- `services/api` — Java Spring Boot modular monolith REST API (`/api/v1`) with PostgreSQL, Flyway migrations, JWT + RBAC, and OpenAPI docs.
- `contracts/` — OpenAPI specifications and shared JSON schemas.
- `docs/` — SRS, SDS, architecture docs, and Mermaid diagrams (ERD, UML, Sequence, System Architecture).
- `infra/` — Docker Compose, Dockerfiles, and deployment guides.

## Quick Start

See [docs/INSTALLATION.md](docs/INSTALLATION.md) for full local setup, Docker Compose instructions, and environment configuration.
