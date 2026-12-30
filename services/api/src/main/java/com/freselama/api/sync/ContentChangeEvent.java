package com.freselama.api.sync;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "content_change_events")
public class ContentChangeEvent {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "cursor_id")
    private Long cursorId;

    @Column(name = "mezmur_id", nullable = false)
    private UUID mezmurId;

    @Column(name = "revision_id")
    private UUID revisionId;

    @Column(name = "event_type", nullable = false, length = 32)
    private String eventType;

    @Column(name = "payload_snapshot", nullable = false, columnDefinition = "TEXT")
    private String payloadSnapshot;

    @Column(nullable = false, length = 64)
    private String checksum;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    protected ContentChangeEvent() {}

    public ContentChangeEvent(UUID mezmurId, UUID revisionId, String eventType, String payloadSnapshot, String checksum) {
        this.mezmurId = mezmurId;
        this.revisionId = revisionId;
        this.eventType = eventType;
        this.payloadSnapshot = payloadSnapshot;
        this.checksum = checksum;
        this.createdAt = Instant.now();
    }

    public Long getCursorId() { return cursorId; }
    public UUID getMezmurId() { return mezmurId; }
    public UUID getRevisionId() { return revisionId; }
    public String getEventType() { return eventType; }
    public String getPayloadSnapshot() { return payloadSnapshot; }
    public String getChecksum() { return checksum; }
    public Instant getCreatedAt() { return createdAt; }
}
