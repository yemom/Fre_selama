package com.freselama.api.editorial;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "contributions")
public class Contribution {
    @Id
    private UUID id;

    @Column(name = "submitted_by")
    private UUID submittedBy;

    @Column(name = "mezmur_id")
    private UUID mezmurId;

    @Column(nullable = false, length = 255)
    private String title;

    @Column(name = "language_code", nullable = false, length = 16)
    private String languageCode;

    @Column(name = "lyric_text", nullable = false, columnDefinition = "TEXT")
    private String lyricText;

    @Column(name = "source_info", length = 500)
    private String sourceInfo;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 32)
    private ContributionStatus status = ContributionStatus.PENDING;

    @Column(name = "review_notes", columnDefinition = "TEXT")
    private String reviewNotes;

    @Column(name = "reviewed_by")
    private UUID reviewedBy;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    protected Contribution() {}

    public Contribution(UUID submittedBy, UUID mezmurId, String title, String languageCode, String lyricText, String sourceInfo) {
        this.id = UUID.randomUUID();
        this.submittedBy = submittedBy;
        this.mezmurId = mezmurId;
        this.title = title.trim();
        this.languageCode = languageCode.trim().toLowerCase();
        this.lyricText = lyricText;
        this.sourceInfo = sourceInfo;
        this.status = ContributionStatus.PENDING;
        this.createdAt = Instant.now();
        this.updatedAt = Instant.now();
    }

    public UUID getId() { return id; }
    public UUID getSubmittedBy() { return submittedBy; }
    public UUID getMezmurId() { return mezmurId; }
    public String getTitle() { return title; }
    public String getLanguageCode() { return languageCode; }
    public String getLyricText() { return lyricText; }
    public String getSourceInfo() { return sourceInfo; }
    public ContributionStatus getStatus() { return status; }
    public String getReviewNotes() { return reviewNotes; }
    public UUID getReviewedBy() { return reviewedBy; }
    public Instant getCreatedAt() { return createdAt; }
    public Instant getUpdatedAt() { return updatedAt; }

    public void review(ContributionStatus status, String reviewNotes, UUID reviewedBy) {
        this.status = status;
        this.reviewNotes = reviewNotes;
        this.reviewedBy = reviewedBy;
        this.updatedAt = Instant.now();
    }
}
