package com.freselama.api.sync;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "device_installations")
public class DeviceInstallation {
    @Id
    private UUID id;

    @Column(name = "device_identifier", nullable = false, unique = true, length = 128)
    private String deviceIdentifier;

    @Column(nullable = false, length = 32)
    private String platform;

    @Column(name = "app_version", length = 32)
    private String appVersion;

    @Column(name = "last_sync_cursor", nullable = false)
    private long lastSyncCursor = 0;

    @Column(name = "last_synced_at")
    private Instant lastSyncedAt;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    protected DeviceInstallation() {}

    public DeviceInstallation(String deviceIdentifier, String platform, String appVersion) {
        this.id = UUID.randomUUID();
        this.deviceIdentifier = deviceIdentifier;
        this.platform = platform != null ? platform : "UNKNOWN";
        this.appVersion = appVersion;
        this.createdAt = Instant.now();
        this.updatedAt = Instant.now();
    }

    public UUID getId() { return id; }
    public String getDeviceIdentifier() { return deviceIdentifier; }
    public String getPlatform() { return platform; }
    public String getAppVersion() { return appVersion; }
    public long getLastSyncCursor() { return lastSyncCursor; }
    public Instant getLastSyncedAt() { return lastSyncedAt; }

    public void recordSync(long cursor, String appVersion) {
        this.lastSyncCursor = cursor;
        this.lastSyncedAt = Instant.now();
        if (appVersion != null && !appVersion.isBlank()) {
            this.appVersion = appVersion;
        }
        this.updatedAt = Instant.now();
    }
}
