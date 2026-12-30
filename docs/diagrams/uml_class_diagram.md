# ፍሬ ሰላማ (Fre Selama) — UML Class Diagram

```mermaid
classDiagram
    class Mezmur {
        +UUID id
        +String slug
        +String primaryTitle
        +WorkflowStatus workflowStatus
        +int currentVersion
        +UUID currentPublishedRevisionId
        +boolean canCopyShare
        +boolean featured
        +markPublished(revisionId, version)
    }
    class MezmurRendition {
        +UUID id
        +Language language
        +RenditionType renditionType
        +String title
        +boolean verified
    }
    class LyricSection {
        +UUID id
        +int sectionNumber
        +SectionType sectionType
        +String textContent
        +int displayOrder
    }
    class Revision {
        +UUID id
        +int revisionNumber
        +String contentSnapshot
        +String checksum
        +Instant publishedAt
    }
    class ContentChangeEvent {
        +Long cursorId
        +UUID mezmurId
        +String eventType
        +String checksum
    }
    Mezmur "1" *-- "*" MezmurRendition
    MezmurRendition "1" *-- "*" LyricSection
    Mezmur "1" --> "*" Revision
    Mezmur "1" --> "*" ContentChangeEvent
```
