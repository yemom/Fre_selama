package com.freselama.api.sync;

import com.freselama.api.catalog.CatalogService;
import com.freselama.api.catalog.MezmurRepository;
import com.freselama.api.catalog.WorkflowStatus;
import com.freselama.api.common.exception.ResourceNotFoundException;
import com.freselama.api.editorial.EditorialDtos;
import com.freselama.api.editorial.Revision;
import com.freselama.api.editorial.RevisionRepository;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

@Service
public class SyncService {
    private final ContentChangeEventRepository changeEventRepository;
    private final DeviceInstallationRepository deviceRepository;
    private final MezmurRepository mezmurRepository;
    private final RevisionRepository revisionRepository;
    private final CatalogService catalogService;

    public SyncService(
            ContentChangeEventRepository changeEventRepository,
            DeviceInstallationRepository deviceRepository,
            MezmurRepository mezmurRepository,
            RevisionRepository revisionRepository,
            CatalogService catalogService) {
        this.changeEventRepository = changeEventRepository;
        this.deviceRepository = deviceRepository;
        this.mezmurRepository = mezmurRepository;
        this.revisionRepository = revisionRepository;
        this.catalogService = catalogService;
    }

    @Transactional(readOnly = true)
    public SyncDtos.SyncManifestDto getManifest() {
        return new SyncDtos.SyncManifestDto(
                changeEventRepository.findLatestCursor(),
                mezmurRepository.countByWorkflowStatusAndDeletedFalse(WorkflowStatus.PUBLISHED),
                catalogService.listActiveLanguages(),
                catalogService.listActiveCategories(),
                Instant.now()
        );
    }

    @Transactional
    public SyncDtos.SyncChangesResponse getChanges(long after, int limit, String deviceId, String platform, String appVersion) {
        int clampedLimit = Math.max(1, Math.min(limit, 200));
        List<ContentChangeEvent> fetched = changeEventRepository.findChangesAfter(
                after, PageRequest.of(0, clampedLimit + 1));

        boolean hasMore = fetched.size() > clampedLimit;
        List<ContentChangeEvent> pageItems = hasMore ? fetched.subList(0, clampedLimit) : fetched;

        long nextCursor = pageItems.isEmpty()
                ? after
                : pageItems.get(pageItems.size() - 1).getCursorId();
        long latestCursor = changeEventRepository.findLatestCursor();

        if (deviceId != null && !deviceId.isBlank()) {
            DeviceInstallation device = deviceRepository.findByDeviceIdentifier(deviceId)
                    .orElseGet(() -> new DeviceInstallation(deviceId, platform, appVersion));
            device.recordSync(nextCursor, appVersion);
            deviceRepository.save(device);
        }

        List<SyncDtos.SyncChangeItemDto> items = pageItems.stream()
                .map(e -> new SyncDtos.SyncChangeItemDto(
                        e.getCursorId(),
                        e.getMezmurId(),
                        e.getRevisionId(),
                        e.getEventType(),
                        e.getChecksum(),
                        e.getPayloadSnapshot(),
                        e.getCreatedAt()))
                .toList();

        return new SyncDtos.SyncChangesResponse(after, nextCursor, latestCursor, hasMore, items);
    }

    @Transactional(readOnly = true)
    public EditorialDtos.RevisionDto getRevision(UUID mezmurId, UUID revisionId) {
        Revision r = revisionRepository.findByIdAndMezmurId(revisionId, mezmurId)
                .orElseThrow(() -> new ResourceNotFoundException("Revision", revisionId));
        return toRevisionDto(r);
    }

    @Transactional(readOnly = true)
    public EditorialDtos.RevisionDto getRevisionById(UUID revisionId) {
        Revision r = revisionRepository.findById(revisionId)
                .orElseThrow(() -> new ResourceNotFoundException("Revision", revisionId));
        return toRevisionDto(r);
    }

    private EditorialDtos.RevisionDto toRevisionDto(Revision r) {
        return new EditorialDtos.RevisionDto(
                r.getId(), r.getMezmurId(), r.getRevisionNumber(),
                r.getAuthorId(), r.getReviewerId(), r.getPublisherId(),
                r.getPublishedAt(), r.getChecksum(), r.getChangeSummary(),
                r.getContentSnapshot());
    }

    @Transactional(readOnly = true)
    public SyncDtos.SyncAnalyticsDto getAnalytics() {
        return new SyncDtos.SyncAnalyticsDto(
                changeEventRepository.findLatestCursor(),
                changeEventRepository.count(),
                deviceRepository.count(),
                mezmurRepository.countByWorkflowStatusAndDeletedFalse(WorkflowStatus.PUBLISHED)
        );
    }
}
