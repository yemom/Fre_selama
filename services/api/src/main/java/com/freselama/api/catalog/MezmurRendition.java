package com.freselama.api.catalog;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Entity
@Table(name = "mezmur_renditions")
public class MezmurRendition {
    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "mezmur_id")
    private Mezmur mezmur;

    @ManyToOne(fetch = FetchType.EAGER, optional = false)
    @JoinColumn(name = "language_id")
    private Language language;

    @Enumerated(EnumType.STRING)
    @Column(name = "rendition_type", nullable = false, length = 32)
    private RenditionType renditionType = RenditionType.ORIGINAL;

    @Column(nullable = false, length = 255)
    private String title;

    @Column(length = 255)
    private String subtitle;

    @Column(name = "publication_version", nullable = false)
    private int publicationVersion = 1;

    @Column(name = "is_verified", nullable = false)
    private boolean verified = false;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    @OneToMany(mappedBy = "rendition", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("displayOrder ASC")
    private List<LyricSection> sections = new ArrayList<>();

    protected MezmurRendition() {}

    public MezmurRendition(Mezmur mezmur, Language language, RenditionType renditionType, String title, String subtitle, boolean verified) {
        this.id = UUID.randomUUID();
        this.mezmur = mezmur;
        this.language = language;
        this.renditionType = renditionType != null ? renditionType : RenditionType.ORIGINAL;
        this.title = title;
        this.subtitle = subtitle;
        this.verified = verified;
        this.publicationVersion = 1;
        this.createdAt = Instant.now();
        this.updatedAt = Instant.now();
    }

    public UUID getId() { return id; }
    public Mezmur getMezmur() { return mezmur; }
    public Language getLanguage() { return language; }
    public RenditionType getRenditionType() { return renditionType; }
    public String getTitle() { return title; }
    public String getSubtitle() { return subtitle; }
    public int getPublicationVersion() { return publicationVersion; }
    public boolean isVerified() { return verified; }
    public Instant getCreatedAt() { return createdAt; }
    public Instant getUpdatedAt() { return updatedAt; }
    public List<LyricSection> getSections() { return sections; }

    public void incrementVersion() {
        this.publicationVersion += 1;
        this.updatedAt = Instant.now();
    }
}
