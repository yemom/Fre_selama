package com.freselama.api.catalog;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Entity
@Table(name = "mezmurs")
public class Mezmur {
    @Id
    private UUID id;

    @Column(nullable = false, unique = true, length = 160)
    private String slug;

    @Column(name = "primary_title", nullable = false, length = 255)
    private String primaryTitle;

    @Column(name = "alternative_title", length = 255)
    private String alternativeTitle;

    @Column(columnDefinition = "TEXT")
    private String description;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "category_id")
    private Category category;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "album_id")
    private Album album;

    @Enumerated(EnumType.STRING)
    @Column(name = "workflow_status", nullable = false, length = 32)
    private WorkflowStatus workflowStatus = WorkflowStatus.DRAFT;

    @Column(name = "current_version", nullable = false)
    private int currentVersion = 0;

    @Column(name = "current_published_revision_id")
    private UUID currentPublishedRevisionId;

    @Column(name = "source_attribution", length = 255)
    private String sourceAttribution;

    @Column(name = "copyright_note", length = 500)
    private String copyrightNote;

    @Column(name = "can_copy_share", nullable = false)
    private boolean canCopyShare = true;

    @Column(name = "is_featured", nullable = false)
    private boolean featured = false;

    @Column(name = "is_deleted", nullable = false)
    private boolean deleted = false;

    @Column(name = "rejection_reason", columnDefinition = "TEXT")
    private String rejectionReason;

    @Column(name = "created_by")
    private UUID createdBy;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    @OneToMany(mappedBy = "mezmur", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<MezmurRendition> renditions = new ArrayList<>();

    @OneToMany(mappedBy = "mezmur", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<MezmurArtist> artists = new ArrayList<>();

    protected Mezmur() {}

    public Mezmur(String slug, String primaryTitle, Category category, UUID createdBy) {
        this.id = UUID.randomUUID();
        this.slug = slug.trim().toLowerCase();
        this.primaryTitle = primaryTitle.trim();
        this.category = category;
        this.workflowStatus = WorkflowStatus.DRAFT;
        this.createdBy = createdBy;
        this.createdAt = Instant.now();
        this.updatedAt = Instant.now();
    }

    public UUID getId() { return id; }
    public String getSlug() { return slug; }
    public String getPrimaryTitle() { return primaryTitle; }
    public String getAlternativeTitle() { return alternativeTitle; }
    public String getDescription() { return description; }
    public Category getCategory() { return category; }
    public Album getAlbum() { return album; }
    public WorkflowStatus getWorkflowStatus() { return workflowStatus; }
    public int getCurrentVersion() { return currentVersion; }
    public UUID getCurrentPublishedRevisionId() { return currentPublishedRevisionId; }
    public String getSourceAttribution() { return sourceAttribution; }
    public String getCopyrightNote() { return copyrightNote; }
    public boolean isCanCopyShare() { return canCopyShare; }
    public boolean isFeatured() { return featured; }
    public boolean isDeleted() { return deleted; }
    public String getRejectionReason() { return rejectionReason; }
    public UUID getCreatedBy() { return createdBy; }
    public Instant getCreatedAt() { return createdAt; }
    public Instant getUpdatedAt() { return updatedAt; }
    public List<MezmurRendition> getRenditions() { return renditions; }
    public List<MezmurArtist> getArtists() { return artists; }

    public void updateMetadata(
            String slug,
            String primaryTitle,
            String alternativeTitle,
            String description,
            Category category,
            Album album,
            String sourceAttribution,
            String copyrightNote,
            boolean canCopyShare,
            boolean featured) {
        this.slug = slug.trim().toLowerCase();
        this.primaryTitle = primaryTitle.trim();
        this.alternativeTitle = alternativeTitle;
        this.description = description;
        this.category = category;
        this.album = album;
        this.sourceAttribution = sourceAttribution;
        this.copyrightNote = copyrightNote;
        this.canCopyShare = canCopyShare;
        this.featured = featured;
        this.updatedAt = Instant.now();
    }

    public void setWorkflowStatus(WorkflowStatus status) {
        this.workflowStatus = status;
        this.updatedAt = Instant.now();
    }

    public void setRejectionReason(String rejectionReason) {
        this.rejectionReason = rejectionReason;
        this.updatedAt = Instant.now();
    }

    public void markPublished(UUID revisionId, int newVersion) {
        this.workflowStatus = WorkflowStatus.PUBLISHED;
        this.currentPublishedRevisionId = revisionId;
        this.currentVersion = newVersion;
        this.rejectionReason = null;
        this.deleted = false;
        this.updatedAt = Instant.now();
    }

    public void markDeleted() {
        this.deleted = true;
        this.updatedAt = Instant.now();
    }
}
