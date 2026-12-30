package com.freselama.api.catalog;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "languages")
public class Language {
    @Id
    private UUID id;

    @Column(nullable = false, unique = true, length = 16)
    private String code;

    @Column(nullable = false, length = 100)
    private String name;

    @Column(name = "native_name", nullable = false, length = 100)
    private String nativeName;

    @Column(name = "script_type", nullable = false, length = 32)
    private String scriptType = "ETHIOPIC";

    @Column(name = "is_rtl", nullable = false)
    private boolean rtl = false;

    @Column(name = "is_active", nullable = false)
    private boolean active = true;

    @Column(name = "display_order", nullable = false)
    private int displayOrder = 0;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt = Instant.now();

    protected Language() {}

    public Language(String code, String name, String nativeName, String scriptType, boolean rtl, int displayOrder) {
        this.id = UUID.randomUUID();
        this.code = code.trim().toLowerCase();
        this.name = name.trim();
        this.nativeName = nativeName.trim();
        this.scriptType = scriptType != null ? scriptType : "ETHIOPIC";
        this.rtl = rtl;
        this.active = true;
        this.displayOrder = displayOrder;
        this.createdAt = Instant.now();
    }

    public UUID getId() { return id; }
    public String getCode() { return code; }
    public String getName() { return name; }
    public String getNativeName() { return nativeName; }
    public String getScriptType() { return scriptType; }
    public boolean isRtl() { return rtl; }
    public boolean isActive() { return active; }
    public int getDisplayOrder() { return displayOrder; }
    public Instant getCreatedAt() { return createdAt; }

    public void update(String name, String nativeName, String scriptType, boolean rtl, boolean active, int displayOrder) {
        this.name = name.trim();
        this.nativeName = nativeName.trim();
        this.scriptType = scriptType;
        this.rtl = rtl;
        this.active = active;
        this.displayOrder = displayOrder;
    }
}
