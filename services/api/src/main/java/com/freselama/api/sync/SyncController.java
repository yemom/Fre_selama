package com.freselama.api.sync;

import com.freselama.api.editorial.EditorialDtos;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/v1")
public class SyncController {
    private final SyncService syncService;

    public SyncController(SyncService syncService) {
        this.syncService = syncService;
    }

    @GetMapping("/sync/manifest")
    public SyncDtos.SyncManifestDto manifest() {
        return syncService.getManifest();
    }

    @GetMapping("/sync/changes")
    public SyncDtos.SyncChangesResponse changes(
            @RequestParam(defaultValue = "0") long after,
            @RequestParam(defaultValue = "50") int limit,
            @RequestHeader(value = "X-Device-Id", required = false) String deviceId,
            @RequestHeader(value = "X-Platform", required = false) String platform,
            @RequestHeader(value = "X-App-Version", required = false) String appVersion) {
        return syncService.getChanges(after, limit, deviceId, platform, appVersion);
    }

    @GetMapping("/sync/mezmurs/{id}/revisions/{revisionId}")
    public EditorialDtos.RevisionDto revision(@PathVariable UUID id, @PathVariable UUID revisionId) {
        return syncService.getRevision(id, revisionId);
    }

    @GetMapping("/sync/revisions/{revisionId}")
    public EditorialDtos.RevisionDto revisionById(@PathVariable UUID revisionId) {
        return syncService.getRevisionById(revisionId);
    }

    @GetMapping("/admin/sync/analytics")
    @PreAuthorize("hasAuthority('AUDIT_READ') or hasRole('SUPER_ADMIN')")
    public SyncDtos.SyncAnalyticsDto analytics() {
        return syncService.getAnalytics();
    }
}
