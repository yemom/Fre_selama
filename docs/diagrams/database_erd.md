# ፍሬ ሰላማ (Fre Selama) — Database ERD

```mermaid
erDiagram
    USERS ||--o{ USER_ROLES : has
    ROLES ||--o{ USER_ROLES : assigned
    ROLES ||--o{ ROLE_PERMISSIONS : grants
    PERMISSIONS ||--o{ ROLE_PERMISSIONS : granted_by

    CATEGORIES ||--o{ MEZMURS : classifies
    MEZMURS ||--o{ MEZMUR_ARTISTS : credited_with
    ARTISTS ||--o{ MEZMUR_ARTISTS : performs
    MEZMURS ||--o{ MEZMUR_RENDITIONS : has_language
    LANGUAGES ||--o{ MEZMUR_RENDITIONS : written_in
    MEZMUR_RENDITIONS ||--o{ LYRIC_SECTIONS : contains

    MEZMURS ||--o{ REVISIONS : snapshots
    MEZMURS ||--o{ CONTENT_CHANGE_EVENTS : emits
    REVISIONS ||--o{ CONTENT_CHANGE_EVENTS : references
    USERS ||--o{ CONTRIBUTIONS : submits
```
