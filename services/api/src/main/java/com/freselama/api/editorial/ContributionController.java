package com.freselama.api.editorial;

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
@RequestMapping("/api/v1")
public class ContributionController {
    private final EditorialService editorialService;

    public ContributionController(EditorialService editorialService) {
        this.editorialService = editorialService;
    }

    @PostMapping("/contributions")
    @ResponseStatus(HttpStatus.CREATED)
    public EditorialDtos.ContributionDto submit(
            @Valid @RequestBody EditorialDtos.CreateContributionRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.submitContribution(request, actor);
    }

    @GetMapping("/contributions/me")
    public List<EditorialDtos.ContributionDto> mine(@AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.myContributions(actor);
    }

    @GetMapping("/admin/contributions")
    @PreAuthorize("hasAuthority('MEZMUR_REVIEW') or hasRole('SUPER_ADMIN')")
    public PageResponse<EditorialDtos.ContributionDto> listAll(
            @RequestParam(required = false) ContributionStatus status,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return editorialService.listContributions(status, page, size);
    }

    @PostMapping("/admin/contributions/{id}/review")
    @PreAuthorize("hasAuthority('MEZMUR_REVIEW') or hasRole('SUPER_ADMIN')")
    public EditorialDtos.ContributionDto review(
            @PathVariable UUID id,
            @Valid @RequestBody EditorialDtos.ReviewContributionRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return editorialService.reviewContribution(id, request, actor);
    }
}
