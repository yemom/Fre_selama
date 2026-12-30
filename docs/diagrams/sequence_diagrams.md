# ፍሬ ሰላማ (Fre Selama) — Publishing & Incremental Sync Sequence

```mermaid
sequenceDiagram
    actor Admin as Super Admin
    participant Web as Next.js Admin
    participant API as Spring Boot API
    participant DB as PostgreSQL
    participant Mobile as Flutter App (SQLite)

    Admin->>Web: Approve & Publish Mezmur
    Web->>API: POST /api/v1/admin/mezmurs/{id}/publish
    API->>DB: BEGIN TX
    API->>DB: Save immutable Revision + SHA-256 checksum
    API->>DB: Insert ContentChangeEvent (cursor = N+1)
    API->>DB: COMMIT TX
    API-->>Web: 200 OK (PUBLISHED, version)

    Note over Mobile: Device reconnects with cursor = N
    Mobile->>API: GET /api/v1/sync/changes?after=N
    API-->>Mobile: Changes [cursor N+1], nextCursor = N+1
    Mobile->>Mobile: Verify SHA-256 checksum
    Mobile->>Mobile: BEGIN SQLite TX -> Upsert Mezmur & FTS5 -> Commit cursor N+1
```
