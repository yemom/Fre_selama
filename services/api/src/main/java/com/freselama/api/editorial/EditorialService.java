package com.freselama.api.editorial;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.freselama.api.audit.AuditService;
import com.freselama.api.catalog.*;
import com.freselama.api.common.dto.PageResponse;
import com.freselama.api.common.exception.ApiException;
import com.freselama.api.common.exception.BusinessRuleException;
import com.freselama.api.common.exception.ResourceNotFoundException;
import com.freselama.api.common.util.ChecksumUtil;
import com.freselama.api.identity.UserPrincipal;
import com.freselama.api.sync.ContentChangeEvent;
import com.freselama.api.sync.ContentChangeEventRepository;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@Service
public class EditorialService {
    private final MezmurRepository mezmurRepository;
    private final CategoryRepository categoryRepository;
    private final AlbumRepository albumRepository;
    private final LanguageRepository languageRepository;
    private final ArtistRepository artistRepository;
    private final RevisionRepository revisionRepository;
    private final ContributionRepository contributionRepository;
    private final ContentChangeEventRepository changeEventRepository;
    private final CatalogService catalogService;
    private final AuditService auditService;
    private final ObjectMapper objectMapper;

    public EditorialService(
            MezmurRepository mezmurRepository,
            CategoryRepository categoryRepository,
            AlbumRepository albumRepository,
            LanguageRepository languageRepository,
            ArtistRepository artistRepository,
            RevisionRepository revisionRepository,
            ContributionRepository contributionRepository,
            ContentChangeEventRepository changeEventRepository,
            CatalogService catalogService,
            AuditService auditService,
            ObjectMapper objectMapper) {
        this.mezmurRepository = mezmurRepository;
        this.categoryRepository = categoryRepository;
        this.albumRepository = albumRepository;
        this.languageRepository = languageRepository;
        this.artistRepository = artistRepository;
        this.revisionRepository = revisionRepository;
        this.contributionRepository = contributionRepository;
        this.changeEventRepository = changeEventRepository;
        this.catalogService = catalogService;
        this.auditService = auditService;
        this.objectMapper = objectMapper;
    }

    @Transactional(readOnly = true)
    public PageResponse<CatalogDtos.MezmurSummaryDto> listAdminMezmurs(WorkflowStatus status, int page, int size) {
        var pageable = PageRequest.of(page, Math.min(size, 100));
        return PageResponse.from(mezmurRepository.findForAdmin(status, pageable).map(catalogService::toSummaryDto));
    }

    @Transactional(readOnly = true)
    public CatalogDtos.MezmurDetailDto getAdminMezmur(UUID id) {
        Mezmur mezmur = mezmurRepository.findById(id)
                .filter(m -> !m.isDeleted())
                .orElseThrow(() -> new ResourceNotFoundException("Mezmur", id));
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto createDraft(CatalogDtos.UpsertMezmurRequest req, UserPrincipal actor) {
        if (mezmurRepository.existsBySlugIgnoreCase(req.slug())) {
            throw new ApiException(HttpStatus.CONFLICT, "SLUG_EXISTS", "Mezmur slug already exists: " + req.slug());
        }
        Category category = resolveCategory(req.categoryId());
        Mezmur mezmur = new Mezmur(req.slug(), req.primaryTitle(), category, actor.getId());
        applyDetails(mezmur, req);
        mezmurRepository.save(mezmur);
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_CREATED", "MEZMUR", mezmur.getId().toString(), mezmur.getSlug());
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto updateMezmur(UUID id, CatalogDtos.UpsertMezmurRequest req, UserPrincipal actor) {
        Mezmur mezmur = findActiveMezmur(id);
        mezmurRepository.findBySlugIgnoreCase(req.slug())
                .filter(other -> !other.getId().equals(id))
                .ifPresent(other -> {
                    throw new ApiException(HttpStatus.CONFLICT, "SLUG_EXISTS", "Mezmur slug already exists: " + req.slug());
                });
        applyDetails(mezmur, req);
        if (mezmur.getWorkflowStatus() == WorkflowStatus.PUBLISHED || mezmur.getWorkflowStatus() == WorkflowStatus.APPROVED) {
            mezmur.setWorkflowStatus(WorkflowStatus.DRAFT);
        }
        mezmurRepository.save(mezmur);
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_UPDATED", "MEZMUR", mezmur.getId().toString(), mezmur.getSlug());
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto submitForReview(UUID id, UserPrincipal actor) {
        Mezmur mezmur = findActiveMezmur(id);
        if (mezmur.getWorkflowStatus() != WorkflowStatus.DRAFT
                && mezmur.getWorkflowStatus() != WorkflowStatus.CHANGES_REQUESTED) {
            throw new BusinessRuleException("INVALID_WORKFLOW_TRANSITION", "Only DRAFT or CHANGES_REQUESTED Mezmurs can be submitted for review");
        }
        if (mezmur.getRenditions().isEmpty()) {
            throw new BusinessRuleException("MISSING_RENDITIONS", "At least one language rendition is required before review");
        }
        mezmur.setWorkflowStatus(WorkflowStatus.SUBMITTED_FOR_REVIEW);
        mezmur.setRejectionReason(null);
        mezmurRepository.save(mezmur);
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_SUBMITTED_REVIEW", "MEZMUR", id.toString(), null);
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto startReview(UUID id, UserPrincipal actor) {
        Mezmur mezmur = findActiveMezmur(id);
        if (mezmur.getWorkflowStatus() != WorkflowStatus.SUBMITTED_FOR_REVIEW) {
            throw new BusinessRuleException("INVALID_WORKFLOW_TRANSITION", "Mezmur must be SUBMITTED_FOR_REVIEW to start review");
        }
        mezmur.setWorkflowStatus(WorkflowStatus.UNDER_REVIEW);
        mezmurRepository.save(mezmur);
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_UNDER_REVIEW", "MEZMUR", id.toString(), null);
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto approve(UUID id, UserPrincipal actor) {
        Mezmur mezmur = findActiveMezmur(id);
        if (mezmur.getWorkflowStatus() != WorkflowStatus.SUBMITTED_FOR_REVIEW
                && mezmur.getWorkflowStatus() != WorkflowStatus.UNDER_REVIEW) {
            throw new BusinessRuleException("INVALID_WORKFLOW_TRANSITION", "Mezmur must be in review to be approved");
        }
        mezmur.setWorkflowStatus(WorkflowStatus.APPROVED);
        mezmur.setRejectionReason(null);
        mezmurRepository.save(mezmur);
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_APPROVED", "MEZMUR", id.toString(), null);
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto reject(UUID id, String reason, UserPrincipal actor) {
        Mezmur mezmur = findActiveMezmur(id);
        if (mezmur.getWorkflowStatus() != WorkflowStatus.SUBMITTED_FOR_REVIEW
                && mezmur.getWorkflowStatus() != WorkflowStatus.UNDER_REVIEW) {
            throw new BusinessRuleException("INVALID_WORKFLOW_TRANSITION", "Mezmur must be in review to be rejected");
        }
        mezmur.setWorkflowStatus(WorkflowStatus.REJECTED);
        mezmur.setRejectionReason(reason);
        mezmurRepository.save(mezmur);
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_REJECTED", "MEZMUR", id.toString(), reason);
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto requestChanges(UUID id, String reason, UserPrincipal actor) {
        Mezmur mezmur = findActiveMezmur(id);
        if (mezmur.getWorkflowStatus() != WorkflowStatus.SUBMITTED_FOR_REVIEW
                && mezmur.getWorkflowStatus() != WorkflowStatus.UNDER_REVIEW) {
            throw new BusinessRuleException("INVALID_WORKFLOW_TRANSITION", "Mezmur must be in review to request changes");
        }
        mezmur.setWorkflowStatus(WorkflowStatus.CHANGES_REQUESTED);
        mezmur.setRejectionReason(reason);
        mezmurRepository.save(mezmur);
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_CHANGES_REQUESTED", "MEZMUR", id.toString(), reason);
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto withdraw(UUID id, UserPrincipal actor) {
        Mezmur mezmur = mezmurRepository.findByIdForUpdate(id)
                .orElseThrow(() -> new ResourceNotFoundException("Mezmur", id));
        boolean wasPublished = mezmur.getWorkflowStatus() == WorkflowStatus.PUBLISHED;
        mezmur.setWorkflowStatus(WorkflowStatus.WITHDRAWN);
        mezmurRepository.save(mezmur);

        if (wasPublished) {
            String tombstonePayload = serializeSnapshot(Map.of(
                    "id", mezmur.getId().toString(),
                    "deleted", true
            ));
            changeEventRepository.save(new ContentChangeEvent(
                    mezmur.getId(),
                    mezmur.getCurrentPublishedRevisionId(),
                    "TOMBSTONE",
                    tombstonePayload,
                    ChecksumUtil.sha256(tombstonePayload)
            ));
        }
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_WITHDRAWN", "MEZMUR", id.toString(), null);
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto publish(UUID id, String changeSummary, UserPrincipal actor) {
        Mezmur mezmur = mezmurRepository.findByIdForUpdate(id)
                .orElseThrow(() -> new ResourceNotFoundException("Mezmur", id));
        if (mezmur.getWorkflowStatus() != WorkflowStatus.APPROVED) {
            throw new BusinessRuleException("INVALID_WORKFLOW_TRANSITION", "Mezmur must be APPROVED before publishing");
        }
        int nextVersion = mezmur.getCurrentVersion() + 1;
        UUID revisionId = UUID.randomUUID();
        mezmur.markPublished(revisionId, nextVersion);
        mezmurRepository.save(mezmur);

        String snapshot = serializeSnapshot(catalogService.toDetailDto(mezmur));
        String checksum = ChecksumUtil.sha256(snapshot);

        Revision revision = new Revision(
                mezmur.getId(),
                nextVersion,
                mezmur.getCreatedBy(),
                actor.getId(),
                actor.getId(),
                snapshot,
                checksum,
                changeSummary != null && !changeSummary.isBlank() ? changeSummary : "Published revision " + nextVersion
        );
        revisionRepository.save(revision);
        mezmur.markPublished(revision.getId(), nextVersion);
        mezmurRepository.save(mezmur);

        // Emit synchronization change event in the exact same transaction
        changeEventRepository.save(new ContentChangeEvent(
                mezmur.getId(),
                revision.getId(),
                "UPSERT",
                snapshot,
                checksum
        ));

        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_PUBLISHED", "MEZMUR", id.toString(),
                "revision=" + nextVersion);
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional
    public void unpublishAndDelete(UUID id, UserPrincipal actor) {
        Mezmur mezmur = findActiveMezmur(id);
        mezmur.markDeleted();
        mezmurRepository.save(mezmur);

        String tombstonePayload = serializeSnapshot(Map.of(
                "id", mezmur.getId().toString(),
                "deleted", true
        ));
        String checksum = ChecksumUtil.sha256(tombstonePayload);
        changeEventRepository.save(new ContentChangeEvent(
                mezmur.getId(),
                mezmur.getCurrentPublishedRevisionId(),
                "TOMBSTONE",
                tombstonePayload,
                checksum
        ));
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_TOMBSTONED", "MEZMUR", id.toString(), null);
    }

    @Transactional
    public CatalogDtos.MezmurDetailDto rollbackToRevision(UUID mezmurId, UUID revisionId, UserPrincipal actor) {
        Mezmur mezmur = findActiveMezmur(mezmurId);
        Revision targetRev = revisionRepository.findByIdAndMezmurId(revisionId, mezmurId)
                .orElseThrow(() -> new ResourceNotFoundException("Revision", revisionId));

        int nextVersion = mezmur.getCurrentVersion() + 1;
        Revision newRevision = new Revision(
                mezmurId,
                nextVersion,
                mezmur.getCreatedBy(),
                actor.getId(),
                actor.getId(),
                targetRev.getContentSnapshot(),
                targetRev.getChecksum(),
                "Rollback to revision " + targetRev.getRevisionNumber()
        );
        revisionRepository.save(newRevision);
        mezmur.markPublished(newRevision.getId(), nextVersion);
        mezmurRepository.save(mezmur);

        changeEventRepository.save(new ContentChangeEvent(
                mezmurId,
                newRevision.getId(),
                "UPSERT",
                targetRev.getContentSnapshot(),
                targetRev.getChecksum()
        ));
        auditService.record(actor.getId(), actor.getUsername(), "MEZMUR_ROLLBACK", "MEZMUR", mezmurId.toString(),
                "targetRevision=" + targetRev.getRevisionNumber() + ", newRevision=" + nextVersion);
        return catalogService.toDetailDto(mezmur);
    }

    @Transactional(readOnly = true)
    public List<EditorialDtos.RevisionDto> listRevisions(UUID mezmurId) {
        return revisionRepository.findByMezmurIdOrderByRevisionNumberDesc(mezmurId).stream()
                .map(r -> new EditorialDtos.RevisionDto(
                        r.getId(), r.getMezmurId(), r.getRevisionNumber(),
                        r.getAuthorId(), r.getReviewerId(), r.getPublisherId(),
                        r.getPublishedAt(), r.getChecksum(), r.getChangeSummary(),
                        r.getContentSnapshot()))
                .toList();
    }

    @Transactional
    public EditorialDtos.ContributionDto submitContribution(EditorialDtos.CreateContributionRequest req, UserPrincipal actor) {
        Contribution contribution = new Contribution(
                actor.getId(), req.mezmurId(), req.title(), req.languageCode(), req.lyricText(), req.sourceInfo());
        contributionRepository.save(contribution);
        auditService.record(actor.getId(), actor.getUsername(), "CONTRIBUTION_SUBMITTED", "CONTRIBUTION",
                contribution.getId().toString(), req.title());
        return toContributionDto(contribution);
    }

    @Transactional(readOnly = true)
    public List<EditorialDtos.ContributionDto> myContributions(UserPrincipal actor) {
        return contributionRepository.findBySubmittedByOrderByCreatedAtDesc(actor.getId()).stream()
                .map(this::toContributionDto).toList();
    }

    @Transactional(readOnly = true)
    public PageResponse<EditorialDtos.ContributionDto> listContributions(ContributionStatus status, int page, int size) {
        var pageable = PageRequest.of(page, Math.min(size, 100));
        var result = status != null
                ? contributionRepository.findByStatusOrderByCreatedAtDesc(status, pageable)
                : contributionRepository.findAllByOrderByCreatedAtDesc(pageable);
        return PageResponse.from(result.map(this::toContributionDto));
    }

    @Transactional
    public EditorialDtos.ContributionDto reviewContribution(UUID id, EditorialDtos.ReviewContributionRequest req, UserPrincipal actor) {
        Contribution contribution = contributionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Contribution", id));
        contribution.review(req.status(), req.reviewNotes(), actor.getId());
        contributionRepository.save(contribution);
        auditService.record(actor.getId(), actor.getUsername(), "CONTRIBUTION_REVIEWED", "CONTRIBUTION",
                id.toString(), "status=" + req.status());
        return toContributionDto(contribution);
    }

    private Mezmur findActiveMezmur(UUID id) {
        return mezmurRepository.findById(id)
                .filter(m -> !m.isDeleted())
                .orElseThrow(() -> new ResourceNotFoundException("Mezmur", id));
    }

    private Category resolveCategory(UUID categoryId) {
        if (categoryId == null) return null;
        return categoryRepository.findById(categoryId)
                .orElseThrow(() -> new ResourceNotFoundException("Category", categoryId));
    }

    private Album resolveAlbum(UUID albumId) {
        if (albumId == null) return null;
        return albumRepository.findById(albumId)
                .orElseThrow(() -> new ResourceNotFoundException("Album", albumId));
    }

    private void applyDetails(Mezmur mezmur, CatalogDtos.UpsertMezmurRequest req) {
        mezmur.updateMetadata(
                req.slug(),
                req.primaryTitle(),
                req.alternativeTitle(),
                req.description(),
                resolveCategory(req.categoryId()),
                resolveAlbum(req.albumId()),
                req.sourceAttribution(),
                req.copyrightNote(),
                req.canCopyShare(),
                req.featured()
        );

        boolean hadChildren = !mezmur.getArtists().isEmpty() || !mezmur.getRenditions().isEmpty();
        mezmur.getArtists().clear();
        mezmur.getRenditions().clear();
        if (hadChildren) {
            // Flush orphan deletions before re-inserting so unique constraints
            // (uq_mezmur_artist, uq_mezmur_language_type) are not violated by Hibernate insert ordering.
            mezmurRepository.flush();
        }
        if (req.artists() != null) {
            for (CatalogDtos.MezmurArtistRef ref : req.artists()) {
                Artist artist = artistRepository.findById(ref.artistId())
                        .orElseThrow(() -> new ResourceNotFoundException("Artist", ref.artistId()));
                mezmur.getArtists().add(new MezmurArtist(mezmur, artist, ref.roleLabel()));
            }
        }

        for (CatalogDtos.UpsertRenditionRequest rReq : req.renditions()) {
            Language language = languageRepository.findByCodeIgnoreCase(rReq.languageCode())
                    .orElseThrow(() -> new ResourceNotFoundException("Language", rReq.languageCode()));
            MezmurRendition rendition = new MezmurRendition(
                    mezmur,
                    language,
                    rReq.renditionType(),
                    rReq.title(),
                    rReq.subtitle(),
                    rReq.verified()
            );
            for (CatalogDtos.UpsertLyricSectionRequest sReq : rReq.sections()) {
                rendition.getSections().add(new LyricSection(
                        rendition,
                        sReq.sectionNumber(),
                        sReq.sectionType(),
                        sReq.textContent(),
                        sReq.displayOrder()
                ));
            }
            mezmur.getRenditions().add(rendition);
        }
    }

    private String serializeSnapshot(Object value) {
        try {
            return objectMapper.writeValueAsString(value);
        } catch (JsonProcessingException e) {
            throw new IllegalStateException("Failed to serialize snapshot", e);
        }
    }

    private EditorialDtos.ContributionDto toContributionDto(Contribution c) {
        return new EditorialDtos.ContributionDto(
                c.getId(), c.getSubmittedBy(), c.getMezmurId(), c.getTitle(),
                c.getLanguageCode(), c.getLyricText(), c.getSourceInfo(),
                c.getStatus(), c.getReviewNotes(), c.getReviewedBy(),
                c.getCreatedAt(), c.getUpdatedAt()
        );
    }
}
