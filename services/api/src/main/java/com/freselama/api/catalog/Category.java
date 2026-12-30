package com.freselama.api.catalog;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "categories")
public class Category {
    @Id
    private UUID id;

    @Column(nullable = false, unique = true, length = 100)
    private String slug;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(name = "native_name", nullable = false, length = 150)
    private String nativeName;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Column(name = "display_order", nullable = false)
    private int displayOrder = 0;

    @Column(name = "is_active", nullable = false)
    private boolean active = true;

    @Column(name = "parent_id")
    private UUID parentId;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    protected Category() {}

    public Category(String slug, String name, String nativeName, String description, int displayOrder, UUID parentId) {
        this.id = UUID.randomUUID();
        this.slug = slug.trim().toLowerCase();
        this.name = name.trim();
        this.nativeName = nativeName.trim();
        this.description = description;
        this.displayOrder = displayOrder;
        this.parentId = parentId;
        this.active = true;
        this.createdAt = Instant.now();
        this.updatedAt = Instant.now();
    }

    public UUID getId() { return id; }
    public String getSlug() { return slug; }
    public String getName() { return name; }
    public String getNativeName() { return nativeName; }
    public String getDescription() { return description; }
    public int getDisplayOrder() { return displayOrder; }
    public boolean isActive() { return active; }
    public UUID getParentId() { return parentId; }
    public Instant getCreatedAt() { return createdAt; }
    public Instant getUpdatedAt() { return updatedAt; }

    public void update(String slug, String name, String nativeName, String description, int displayOrder, boolean active, UUID parentId) {
        this.slug = slug.trim().toLowerCase();
        this.name = name.trim();
        this.nativeName = nativeName.trim();
        this.description = description;
        this.displayOrder = displayOrder;
        this.active = active;
        this.parentId = parentId;
        this.updatedAt = Instant.now();
    }
}
