package com.freselama.api.editorial;

import com.freselama.api.catalog.CatalogDtos;
import com.freselama.api.catalog.WorkflowStatus;
import com.freselama.api.common.dto.PageResponse;
import com.freselama.api.identity.UserPrincipal;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/admin/mezmurs")
public class AdminMezmurController {
    private final EditorialService editorialService;

    public AdminMezmurController(EditorialService editorialService) {
        this.editorialService = editorialService;
    }

    @GetMapping
    @PreAuthorize("hasAnyAuthority('MEZMUR_CREATE','MEZMUR_EDIT','MEZMUR_REVIEW','MEZMUR_PUBLISH') or hasRole('SUPER_ADMIN')")
    public PageResponse<CatalogDtos.MezmurSummaryDto> list(
            @RequestParam(required = false) WorkflowStatus status,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return editorialService.listAdminMezmurs(status, page, size);
    }

    @GetMapping("/{id}")
    @PreAuthorize("hasAnyAuthority('MEZMUR_CREATE','MEZMUR_EDIT','MEZMUR_REVIEW','MEZMUR_PUBLISH') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto get(@PathVariable UUID id) {
        return editorialService.getAdminMezmur(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    @PreAuthorize("hasAuthority('MEZMUR_CREATE') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto create(
            @Valid @RequestBody CatalogDtos.UpsertMezmurRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.createDraft(request, actor);
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasAuthority('MEZMUR_EDIT') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto update(
            @PathVariable UUID id,
            @Valid @RequestBody CatalogDtos.UpsertMezmurRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.updateMezmur(id, request, actor);
    }

    @PostMapping("/{id}/submit-review")
    @PreAuthorize("hasAnyAuthority('MEZMUR_CREATE','MEZMUR_EDIT') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto submitReview(
            @PathVariable UUID id,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.submitForReview(id, actor);
    }

    @PostMapping("/{id}/start-review")
    @PreAuthorize("hasAuthority('MEZMUR_REVIEW') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto startReview(
            @PathVariable UUID id,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.startReview(id, actor);
    }

    @PostMapping("/{id}/approve")
    @PreAuthorize("hasAuthority('MEZMUR_REVIEW') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto approve(
            @PathVariable UUID id,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.approve(id, actor);
    }

    @PostMapping("/{id}/reject")
    @PreAuthorize("hasAuthority('MEZMUR_REVIEW') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto reject(
            @PathVariable UUID id,
            @Valid @RequestBody EditorialDtos.RejectRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.reject(id, request.reason(), actor);
    }

    @PostMapping("/{id}/request-changes")
    @PreAuthorize("hasAuthority('MEZMUR_REVIEW') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto requestChanges(
            @PathVariable UUID id,
            @Valid @RequestBody EditorialDtos.RejectRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.requestChanges(id, request.reason(), actor);
    }

    @PostMapping("/{id}/withdraw")
    @PreAuthorize("hasAuthority('MEZMUR_WITHDRAW') or hasAuthority('MEZMUR_PUBLISH') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto withdraw(
            @PathVariable UUID id,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.withdraw(id, actor);
    }

    @PostMapping("/{id}/publish")
    @PreAuthorize("hasAuthority('MEZMUR_PUBLISH') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto publish(
            @PathVariable UUID id,
            @RequestBody(required = false) EditorialDtos.PublishRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        String summary = request != null ? request.changeSummary() : null;
        return editorialService.publish(id, summary, actor);
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @PreAuthorize("hasAuthority('MEZMUR_PUBLISH') or hasRole('SUPER_ADMIN')")
    public void delete(
            @PathVariable UUID id,
            @AuthenticationPrincipal UserPrincipal actor) {
        editorialService.unpublishAndDelete(id, actor);
    }

    @GetMapping("/{id}/revisions")
    @PreAuthorize("hasAnyAuthority('MEZMUR_CREATE','MEZMUR_EDIT','MEZMUR_REVIEW','MEZMUR_PUBLISH') or hasRole('SUPER_ADMIN')")
    public List<EditorialDtos.RevisionDto> revisions(@PathVariable UUID id) {
        return editorialService.listRevisions(id);
    }

    @PostMapping("/{id}/revisions/{revisionId}/rollback")
    @PreAuthorize("hasAuthority('MEZMUR_PUBLISH') or hasRole('SUPER_ADMIN')")
    public CatalogDtos.MezmurDetailDto rollback(
            @PathVariable UUID id,
            @PathVariable UUID revisionId,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.rollbackToRevision(id, revisionId, actor);
    }
}
