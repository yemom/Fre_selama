package com.freselama.api.catalog;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

public final class CatalogDtos {
    private CatalogDtos() {}

    public record LanguageDto(
            UUID id,
            String code,
            String name,
            String nativeName,
            String scriptType,
            boolean rtl,
            boolean active,
            int displayOrder
    ) {}

    public record UpsertLanguageRequest(
            @NotBlank @Size(max = 16) String code,
            @NotBlank @Size(max = 100) String name,
            @NotBlank @Size(max = 100) String nativeName,
            String scriptType,
            boolean rtl,
            boolean active,
            int displayOrder
    ) {}

    public record CategoryDto(
            UUID id,
            String slug,
            String name,
            String nativeName,
            String description,
            int displayOrder,
            boolean active,
            UUID parentId
    ) {}

    public record UpsertCategoryRequest(
            @NotBlank @Size(max = 100) String slug,
            @NotBlank @Size(max = 150) String name,
            @NotBlank @Size(max = 150) String nativeName,
            String description,
            int displayOrder,
            boolean active,
            UUID parentId
    ) {}

    public record ArtistDto(
            UUID id,
            String name,
            String nativeName,
            String biography,
            String profileImageUrl,
            String primaryLanguage,
            String attribution,
            boolean active
    ) {}

    public record UpsertArtistRequest(
            @NotBlank @Size(max = 150) String name,
            @Size(max = 150) String nativeName,
            String biography,
            String profileImageUrl,
            String primaryLanguage,
            String attribution,
            boolean active
    ) {}

    public record AlbumDto(
            UUID id,
            String title,
            String description,
            String coverImageUrl,
            Integer releaseYear,
            UUID artistId,
            String artistName,
            WorkflowStatus workflowStatus,
            boolean active
    ) {}

    public record UpsertAlbumRequest(
            @NotBlank @Size(max = 255) String title,
            String description,
            String coverImageUrl,
            Integer releaseYear,
            UUID artistId,
            boolean active
    ) {}

    public record LyricSectionDto(
            UUID id,
            int sectionNumber,
            SectionType sectionType,
            String textContent,
            int displayOrder
    ) {}

    public record UpsertLyricSectionRequest(
            int sectionNumber,
            SectionType sectionType,
            @NotBlank String textContent,
            int displayOrder
    ) {}

    public record RenditionDto(
            UUID id,
            String languageCode,
            String languageName,
            String languageNativeName,
            RenditionType renditionType,
            String title,
            String subtitle,
            int publicationVersion,
            boolean verified,
            List<LyricSectionDto> sections
    ) {}

    public record UpsertRenditionRequest(
            @NotBlank String languageCode,
            RenditionType renditionType,
            @NotBlank @Size(max = 255) String title,
            @Size(max = 255) String subtitle,
            boolean verified,
            @NotEmpty @Valid List<UpsertLyricSectionRequest> sections
    ) {}

    public record MezmurArtistDto(
            UUID artistId,
            String name,
            String nativeName,
            String roleLabel
    ) {}

    public record MezmurArtistRef(
            UUID artistId,
            String roleLabel
    ) {}

    public record MezmurSummaryDto(
            UUID id,
            String slug,
            String primaryTitle,
            String alternativeTitle,
            CategoryDto category,
            AlbumDto album,
            WorkflowStatus workflowStatus,
            int currentVersion,
            boolean canCopyShare,
            boolean featured,
            List<String> availableLanguages,
            Instant updatedAt
    ) {}

    public record MezmurDetailDto(
            UUID id,
            String slug,
            String primaryTitle,
            String alternativeTitle,
            String description,
            CategoryDto category,
            AlbumDto album,
            WorkflowStatus workflowStatus,
            int currentVersion,
            UUID currentPublishedRevisionId,
            String sourceAttribution,
            String copyrightNote,
            boolean canCopyShare,
            boolean featured,
            String rejectionReason,
            List<MezmurArtistDto> artists,
            List<RenditionDto> renditions,
            Instant createdAt,
            Instant updatedAt
    ) {}

    public record UpsertMezmurRequest(
            @NotBlank @Size(max = 160) String slug,
            @NotBlank @Size(max = 255) String primaryTitle,
            @Size(max = 255) String alternativeTitle,
            String description,
            UUID categoryId,
            UUID albumId,
            String sourceAttribution,
            String copyrightNote,
            boolean canCopyShare,
            boolean featured,
            List<MezmurArtistRef> artists,
            @NotEmpty @Valid List<UpsertRenditionRequest> renditions
    ) {}
}
