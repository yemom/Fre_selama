package com.freselama.api.sync;

import com.freselama.api.catalog.CatalogDtos;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

public final class SyncDtos {
    private SyncDtos() {}

    public record SyncManifestDto(
            long latestCursor,
            long publishedMezmurCount,
            List<CatalogDtos.LanguageDto> languages,
            List<CatalogDtos.CategoryDto> categories,
            Instant serverTime
    ) {}

    public record SyncChangeItemDto(
            long cursorId,
            UUID mezmurId,
            UUID revisionId,
            String eventType,
            String checksum,
            String payloadSnapshot,
            Instant createdAt
    ) {}

    public record SyncChangesResponse(
            long requestedAfter,
            long nextCursor,
            long latestCursor,
            boolean hasMore,
            List<SyncChangeItemDto> changes
    ) {}

    public record SyncAnalyticsDto(
            long latestCursor,
            long totalChangeEvents,
            long registeredDevices,
            long publishedMezmurs
    ) {}
}
