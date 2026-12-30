package com.freselama.api.editorial;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "revisions")
public class Revision {
    @Id
    private UUID id;

    @Column(name = "mezmur_id", nullable = false)
    private UUID mezmurId;

    @Column(name = "revision_number", nullable = false)
    private int revisionNumber;

    @Column(name = "author_id")
    private UUID authorId;

    @Column(name = "reviewer_id")
    private UUID reviewerId;

    @Column(name = "publisher_id")
    private UUID publisherId;

    @Column(name = "published_at", nullable = false)
    private Instant publishedAt;

    @Column(name = "content_snapshot", nullable = false, columnDefinition = "TEXT")
    private String contentSnapshot;

    @Column(nullable = false, length = 64)
    private String checksum;

    @Column(name = "change_summary", length = 500)
    private String changeSummary;

    protected Revision() {}

    public Revision(
            UUID mezmurId,
            int revisionNumber,
            UUID authorId,
            UUID reviewerId,
            UUID publisherId,
            String contentSnapshot,
            String checksum,
            String changeSummary) {
        this.id = UUID.randomUUID();
        this.mezmurId = mezmurId;
        this.revisionNumber = revisionNumber;
        this.authorId = authorId;
        this.reviewerId = reviewerId;
        this.publisherId = publisherId;
        this.publishedAt = Instant.now();
        this.contentSnapshot = contentSnapshot;
        this.checksum = checksum;
        this.changeSummary = changeSummary;
    }

    public UUID getId() { return id; }
    public UUID getMezmurId() { return mezmurId; }
    public int getRevisionNumber() { return revisionNumber; }
    public UUID getAuthorId() { return authorId; }
    public UUID getReviewerId() { return reviewerId; }
    public UUID getPublisherId() { return publisherId; }
    public Instant getPublishedAt() { return publishedAt; }
    public String getContentSnapshot() { return contentSnapshot; }
    public String getChecksum() { return checksum; }
    public String getChangeSummary() { return changeSummary; }
}
