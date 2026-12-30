package com.freselama.api.catalog;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "artists")
public class Artist {
    @Id
    private UUID id;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(name = "native_name", length = 150)
    private String nativeName;

    @Column(columnDefinition = "TEXT")
    private String biography;

    @Column(name = "is_active", nullable = false)
    private boolean active = true;

    @Column(name = "profile_image_url", length = 500)
    private String profileImageUrl;

    @Column(name = "primary_language", length = 16)
    private String primaryLanguage;

    @Column(length = 255)
    private String attribution;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    protected Artist() {}

    public Artist(String name, String nativeName, String biography, String profileImageUrl, String primaryLanguage, String attribution) {
        this.id = UUID.randomUUID();
        this.name = name.trim();
        this.nativeName = nativeName;
        this.biography = biography;
        this.profileImageUrl = profileImageUrl;
        this.primaryLanguage = primaryLanguage;
        this.attribution = attribution;
        this.active = true;
        this.createdAt = Instant.now();
        this.updatedAt = Instant.now();
    }

    public UUID getId() { return id; }
    public String getName() { return name; }
    public String getNativeName() { return nativeName; }
    public String getBiography() { return biography; }
    public boolean isActive() { return active; }
    public String getProfileImageUrl() { return profileImageUrl; }
    public String getPrimaryLanguage() { return primaryLanguage; }
    public String getAttribution() { return attribution; }
    public Instant getCreatedAt() { return createdAt; }
    public Instant getUpdatedAt() { return updatedAt; }

    public void update(String name, String nativeName, String biography, String profileImageUrl, String primaryLanguage, String attribution, boolean active) {
        this.name = name.trim();
        this.nativeName = nativeName;
        this.biography = biography;
        this.profileImageUrl = profileImageUrl;
        this.primaryLanguage = primaryLanguage;
        this.attribution = attribution;
        this.active = active;
        this.updatedAt = Instant.now();
    }
}
