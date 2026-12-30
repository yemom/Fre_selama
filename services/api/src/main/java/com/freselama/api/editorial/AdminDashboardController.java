package com.freselama.api.editorial;

import com.freselama.api.catalog.*;
import com.freselama.api.sync.ContentChangeEventRepository;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/admin")
public class AdminDashboardController {
    private final MezmurRepository mezmurRepository;
    private final CategoryRepository categoryRepository;
    private final ArtistRepository artistRepository;
    private final LanguageRepository languageRepository;
    private final ContentChangeEventRepository changeEventRepository;

    public AdminDashboardController(
            MezmurRepository mezmurRepository,
            CategoryRepository categoryRepository,
            ArtistRepository artistRepository,
            LanguageRepository languageRepository,
            ContentChangeEventRepository changeEventRepository) {
        this.mezmurRepository = mezmurRepository;
        this.categoryRepository = categoryRepository;
        this.artistRepository = artistRepository;
        this.languageRepository = languageRepository;
        this.changeEventRepository = changeEventRepository;
    }

    @GetMapping("/dashboard")
    @PreAuthorize("hasAnyRole('SUPER_ADMIN','REVIEWER','EDITOR')")
    public DashboardStats getDashboardStats() {
        long total = mezmurRepository.countByDeletedFalse();
        long published = mezmurRepository.countByWorkflowStatusAndDeletedFalse(WorkflowStatus.PUBLISHED);
        long draft = mezmurRepository.countByWorkflowStatusAndDeletedFalse(WorkflowStatus.DRAFT);
        long pendingReview = mezmurRepository.countByWorkflowStatusAndDeletedFalse(WorkflowStatus.SUBMITTED_FOR_REVIEW)
                + mezmurRepository.countByWorkflowStatusAndDeletedFalse(WorkflowStatus.UNDER_REVIEW);
        long categories = categoryRepository.count();
        long artists = artistRepository.count();
        long languages = languageRepository.count();
        long latestCursor = changeEventRepository.findLatestCursor();
        return new DashboardStats(total, published, draft, pendingReview, categories, artists, languages, latestCursor);
    }

    public record DashboardStats(
            long totalMezmurs,
            long publishedMezmurs,
            long draftMezmurs,
            long pendingReviewMezmurs,
            long categoriesCount,
            long artistsCount,
            long languagesCount,
            long latestSyncCursor
    ) {}
}
