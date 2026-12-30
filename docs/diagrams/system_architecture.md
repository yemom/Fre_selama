# ፍሬ ሰላማ (Fre Selama) — System Architecture

```mermaid
flowchart LR
    Mobile["Flutter Mobile App\n(Android & iOS)\nDrift + SQLite FTS5"] -->|"GET /api/v1/sync/manifest\nGET /api/v1/sync/changes?after=cursor"| API["Spring Boot 3 API\nModular Monolith (/api/v1)"]
    Admin["Next.js Super Admin Dashboard\nEditorial Workflow & RBAC"] -->|"JWT Bearer Auth\nHTTPS REST"| API
    API -->|"JPA + Flyway"| PG[("PostgreSQL 16\nAuthoritative Store\n+ Event Cursor Log")]
```
