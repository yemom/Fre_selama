package com.freselama.api.catalog;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "albums")
public class Album {
    @Id
    private UUID id;

    @Column(nullable = false, length = 255)
    private String title;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Column(name = "cover_image_url", length = 500)
    private String coverImageUrl;

    @Column(name = "release_year")
    private Integer releaseYear;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "artist_id")
    private Artist artist;

    @Enumerated(EnumType.STRING)
    @Column(name = "workflow_status", nullable = false, length = 32)
    private WorkflowStatus workflowStatus = WorkflowStatus.PUBLISHED;

    @Column(name = "is_active", nullable = false)
    private boolean active = true;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    protected Album() {}

    public Album(String title, String description, String coverImageUrl, Integer releaseYear, Artist artist) {
        this.id = UUID.randomUUID();
        this.title = title.trim();
        this.description = description;
        this.coverImageUrl = coverImageUrl;
        this.releaseYear = releaseYear;
        this.artist = artist;
        this.workflowStatus = WorkflowStatus.PUBLISHED;
        this.active = true;
        this.createdAt = Instant.now();
        this.updatedAt = Instant.now();
    }

    public UUID getId() { return id; }
    public String getTitle() { return title; }
    public String getDescription() { return description; }
    public String getCoverImageUrl() { return coverImageUrl; }
    public Integer getReleaseYear() { return releaseYear; }
    public Artist getArtist() { return artist; }
    public WorkflowStatus getWorkflowStatus() { return workflowStatus; }
    public boolean isActive() { return active; }
    public Instant getCreatedAt() { return createdAt; }
    public Instant getUpdatedAt() { return updatedAt; }

    public void update(String title, String description, String coverImageUrl, Integer releaseYear, Artist artist, boolean active) {
        this.title = title.trim();
        this.description = description;
        this.coverImageUrl = coverImageUrl;
        this.releaseYear = releaseYear;
        this.artist = artist;
        this.active = active;
        this.updatedAt = Instant.now();
    }
}
