package com.freselama.api.catalog;

import com.freselama.api.audit.AuditService;
import com.freselama.api.common.dto.PageResponse;
import com.freselama.api.common.exception.ApiException;
import com.freselama.api.common.exception.ResourceNotFoundException;
import com.freselama.api.identity.UserPrincipal;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
public class CatalogService {
    private final LanguageRepository languageRepository;
    private final CategoryRepository categoryRepository;
    private final ArtistRepository artistRepository;
    private final AlbumRepository albumRepository;
    private final MezmurRepository mezmurRepository;
    private final MezmurRenditionRepository renditionRepository;
    private final AuditService auditService;

    public CatalogService(
            LanguageRepository languageRepository,
            CategoryRepository categoryRepository,
            ArtistRepository artistRepository,
            AlbumRepository albumRepository,
            MezmurRepository mezmurRepository,
            MezmurRenditionRepository renditionRepository,
            AuditService auditService) {
        this.languageRepository = languageRepository;
        this.categoryRepository = categoryRepository;
        this.artistRepository = artistRepository;
        this.albumRepository = albumRepository;
        this.mezmurRepository = mezmurRepository;
        this.renditionRepository = renditionRepository;
        this.auditService = auditService;
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.LanguageDto> listActiveLanguages() {
        return languageRepository.findByActiveTrueOrderByDisplayOrderAsc().stream()
                .map(this::toDto).toList();
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.LanguageDto> listAllLanguages() {
        return languageRepository.findAll(Sort.by("displayOrder")).stream()
                .map(this::toDto).toList();
    }

    @Transactional
    public CatalogDtos.LanguageDto createLanguage(CatalogDtos.UpsertLanguageRequest req, UserPrincipal actor) {
        if (languageRepository.findByCodeIgnoreCase(req.code()).isPresent()) {
            throw new ApiException(HttpStatus.CONFLICT, "LANGUAGE_EXISTS", "Language code already exists");
        }
        Language lang = new Language(req.code(), req.name(), req.nativeName(), req.scriptType(), req.rtl(), req.displayOrder());
        languageRepository.save(lang);
        auditService.record(actor.getId(), actor.getUsername(), "LANGUAGE_CREATED", "LANGUAGE", lang.getId().toString(), lang.getCode());
        return toDto(lang);
    }

    @Transactional
    public CatalogDtos.LanguageDto updateLanguage(UUID id, CatalogDtos.UpsertLanguageRequest req, UserPrincipal actor) {
        Language lang = languageRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Language", id));
        lang.update(req.name(), req.nativeName(), req.scriptType(), req.rtl(), req.active(), req.displayOrder());
        languageRepository.save(lang);
        auditService.record(actor.getId(), actor.getUsername(), "LANGUAGE_UPDATED", "LANGUAGE", lang.getId().toString(), lang.getCode());
        return toDto(lang);
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.CategoryDto> listActiveCategories() {
        return categoryRepository.findByActiveTrueOrderByDisplayOrderAsc().stream()
                .map(this::toDto).toList();
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.CategoryDto> listAllCategories() {
        return categoryRepository.findAll(Sort.by("displayOrder")).stream()
                .map(this::toDto).toList();
    }

    @Transactional
    public CatalogDtos.CategoryDto createCategory(CatalogDtos.UpsertCategoryRequest req, UserPrincipal actor) {
        if (categoryRepository.findBySlugIgnoreCase(req.slug()).isPresent()) {
            throw new ApiException(HttpStatus.CONFLICT, "CATEGORY_EXISTS", "Category slug already exists");
        }
        Category cat = new Category(req.slug(), req.name(), req.nativeName(), req.description(), req.displayOrder(), req.parentId());
        categoryRepository.save(cat);
        auditService.record(actor.getId(), actor.getUsername(), "CATEGORY_CREATED", "CATEGORY", cat.getId().toString(), cat.getSlug());
        return toDto(cat);
    }

    @Transactional
    public CatalogDtos.CategoryDto updateCategory(UUID id, CatalogDtos.UpsertCategoryRequest req, UserPrincipal actor) {
        Category cat = categoryRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Category", id));
        cat.update(req.slug(), req.name(), req.nativeName(), req.description(), req.displayOrder(), req.active(), req.parentId());
        categoryRepository.save(cat);
        auditService.record(actor.getId(), actor.getUsername(), "CATEGORY_UPDATED", "CATEGORY", cat.getId().toString(), cat.getSlug());
        return toDto(cat);
    }

    @Transactional
    public void deleteCategory(UUID id, UserPrincipal actor) {
        Category cat = categoryRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Category", id));
        long assignedCount = mezmurRepository.countByCategoryIdAndDeletedFalse(id);
        if (assignedCount > 0) {
            throw new ApiException(HttpStatus.CONFLICT, "CATEGORY_IN_USE",
                    "Cannot delete category with " + assignedCount + " assigned Mezmur(s). Reassign them first.");
        }
        categoryRepository.delete(cat);
        auditService.record(actor.getId(), actor.getUsername(), "CATEGORY_DELETED", "CATEGORY", id.toString(), cat.getSlug());
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.ArtistDto> listActiveArtists() {
        return artistRepository.findByActiveTrueOrderByNameAsc().stream()
                .map(this::toDto).toList();
    }

    @Transactional(readOnly = true)
    public CatalogDtos.ArtistDto getArtist(UUID id) {
        Artist artist = artistRepository.findById(id)
                .filter(Artist::isActive)
                .orElseThrow(() -> new ResourceNotFoundException("Artist", id));
        return toDto(artist);
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.ArtistDto> listAllArtists() {
        return artistRepository.findAll(Sort.by("name")).stream()
                .map(this::toDto).toList();
    }

    @Transactional
    public CatalogDtos.ArtistDto createArtist(CatalogDtos.UpsertArtistRequest req, UserPrincipal actor) {
        Artist artist = new Artist(req.name(), req.nativeName(), req.biography(), req.profileImageUrl(), req.primaryLanguage(), req.attribution());
        artistRepository.save(artist);
        auditService.record(actor.getId(), actor.getUsername(), "ARTIST_CREATED", "ARTIST", artist.getId().toString(), artist.getName());
        return toDto(artist);
    }

    @Transactional
    public CatalogDtos.ArtistDto updateArtist(UUID id, CatalogDtos.UpsertArtistRequest req, UserPrincipal actor) {
        Artist artist = artistRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Artist", id));
        artist.update(req.name(), req.nativeName(), req.biography(), req.profileImageUrl(), req.primaryLanguage(), req.attribution(), req.active());
        artistRepository.save(artist);
        auditService.record(actor.getId(), actor.getUsername(), "ARTIST_UPDATED", "ARTIST", artist.getId().toString(), artist.getName());
        return toDto(artist);
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.AlbumDto> listActiveAlbums() {
        return albumRepository.findByActiveTrueOrderByTitleAsc().stream()
                .map(this::toDto).toList();
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.AlbumDto> listAllAlbums() {
        return albumRepository.findAll(Sort.by("title")).stream()
                .map(this::toDto).toList();
    }

    @Transactional(readOnly = true)
    public CatalogDtos.AlbumDto getAlbum(UUID id) {
        Album album = albumRepository.findById(id)
                .filter(Album::isActive)
                .orElseThrow(() -> new ResourceNotFoundException("Album", id));
        return toDto(album);
    }

    @Transactional
    public CatalogDtos.AlbumDto createAlbum(CatalogDtos.UpsertAlbumRequest req, UserPrincipal actor) {
        Artist artist = req.artistId() != null
                ? artistRepository.findById(req.artistId()).orElseThrow(() -> new ResourceNotFoundException("Artist", req.artistId()))
                : null;
        Album album = new Album(req.title(), req.description(), req.coverImageUrl(), req.releaseYear(), artist);
        albumRepository.save(album);
        auditService.record(actor.getId(), actor.getUsername(), "ALBUM_CREATED", "ALBUM", album.getId().toString(), album.getTitle());
        return toDto(album);
    }

    @Transactional
    public CatalogDtos.AlbumDto updateAlbum(UUID id, CatalogDtos.UpsertAlbumRequest req, UserPrincipal actor) {
        Album album = albumRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Album", id));
        Artist artist = req.artistId() != null
                ? artistRepository.findById(req.artistId()).orElseThrow(() -> new ResourceNotFoundException("Artist", req.artistId()))
                : null;
        album.update(req.title(), req.description(), req.coverImageUrl(), req.releaseYear(), artist, req.active());
        albumRepository.save(album);
        auditService.record(actor.getId(), actor.getUsername(), "ALBUM_UPDATED", "ALBUM", album.getId().toString(), album.getTitle());
        return toDto(album);
    }

    @Transactional(readOnly = true)
    public PageResponse<CatalogDtos.MezmurSummaryDto> listPublishedMezmurs(
            UUID categoryId, Boolean featured, String languageCode, String q, int page, int size) {
        var pageable = PageRequest.of(page, Math.min(size, 100), Sort.by(Sort.Direction.DESC, "updatedAt"));
        var result = mezmurRepository.searchPublished(categoryId, featured, languageCode, q, pageable)
                .map(this::toSummaryDto);
        return PageResponse.from(result);
    }

    @Transactional(readOnly = true)
    public CatalogDtos.MezmurDetailDto getPublishedMezmur(UUID id) {
        Mezmur mezmur = mezmurRepository.findById(id)
                .filter(m -> !m.isDeleted() && m.getWorkflowStatus() == WorkflowStatus.PUBLISHED)
                .orElseThrow(() -> new ResourceNotFoundException("Mezmur", id));
        return toDetailDto(mezmur);
    }

    @Transactional(readOnly = true)
    public List<CatalogDtos.RenditionDto> getPublishedRenditions(UUID mezmurId) {
        Mezmur mezmur = mezmurRepository.findById(mezmurId)
                .filter(m -> !m.isDeleted() && m.getWorkflowStatus() == WorkflowStatus.PUBLISHED)
                .orElseThrow(() -> new ResourceNotFoundException("Mezmur", mezmurId));
        return mezmur.getRenditions().stream().map(this::toRenditionDto).toList();
    }

    @Transactional(readOnly = true)
    public CatalogDtos.RenditionDto getPublishedRendition(UUID renditionId) {
        MezmurRendition r = renditionRepository.findById(renditionId)
                .filter(rend -> !rend.getMezmur().isDeleted()
                        && rend.getMezmur().getWorkflowStatus() == WorkflowStatus.PUBLISHED)
                .orElseThrow(() -> new ResourceNotFoundException("MezmurRendition", renditionId));
        return toRenditionDto(r);
    }

    @Transactional(readOnly = true)
    public PageResponse<CatalogDtos.RenditionDto> searchPublishedLyrics(String q, String languageCode, int page, int size) {
        var pageable = PageRequest.of(page, Math.min(size, 100));
        return PageResponse.from(renditionRepository.searchPublishedLyrics(languageCode, q, pageable)
                .map(this::toRenditionDto));
    }

    public CatalogDtos.LanguageDto toDto(Language l) {
        return new CatalogDtos.LanguageDto(
                l.getId(), l.getCode(), l.getName(), l.getNativeName(),
                l.getScriptType(), l.isRtl(), l.isActive(), l.getDisplayOrder());
    }

    public CatalogDtos.CategoryDto toDto(Category c) {
        if (c == null) return null;
        return new CatalogDtos.CategoryDto(
                c.getId(), c.getSlug(), c.getName(), c.getNativeName(),
                c.getDescription(), c.getDisplayOrder(), c.isActive(), c.getParentId());
    }

    public CatalogDtos.ArtistDto toDto(Artist a) {
        return new CatalogDtos.ArtistDto(
                a.getId(), a.getName(), a.getNativeName(), a.getBiography(),
                a.getProfileImageUrl(), a.getPrimaryLanguage(), a.getAttribution(), a.isActive());
    }

    public CatalogDtos.AlbumDto toDto(Album a) {
        if (a == null) return null;
        return new CatalogDtos.AlbumDto(
                a.getId(), a.getTitle(), a.getDescription(), a.getCoverImageUrl(),
                a.getReleaseYear(),
                a.getArtist() != null ? a.getArtist().getId() : null,
                a.getArtist() != null ? a.getArtist().getName() : null,
                a.getWorkflowStatus(), a.isActive());
    }

    public CatalogDtos.RenditionDto toRenditionDto(MezmurRendition r) {
        return new CatalogDtos.RenditionDto(
                r.getId(),
                r.getLanguage().getCode(),
                r.getLanguage().getName(),
                r.getLanguage().getNativeName(),
                r.getRenditionType(),
                r.getTitle(),
                r.getSubtitle(),
                r.getPublicationVersion(),
                r.isVerified(),
                r.getSections().stream()
                        .map(s -> new CatalogDtos.LyricSectionDto(
                                s.getId(), s.getSectionNumber(), s.getSectionType(),
                                s.getTextContent(), s.getDisplayOrder()))
                        .toList());
    }

    public CatalogDtos.MezmurSummaryDto toSummaryDto(Mezmur m) {
        List<String> langs = m.getRenditions().stream()
                .map(r -> r.getLanguage().getCode())
                .distinct()
                .toList();
        return new CatalogDtos.MezmurSummaryDto(
                m.getId(), m.getSlug(), m.getPrimaryTitle(), m.getAlternativeTitle(),
                toDto(m.getCategory()), toDto(m.getAlbum()),
                m.getWorkflowStatus(), m.getCurrentVersion(), m.isCanCopyShare(),
                m.isFeatured(), langs, m.getUpdatedAt());
    }

    public CatalogDtos.MezmurDetailDto toDetailDto(Mezmur m) {
        List<CatalogDtos.MezmurArtistDto> artistDtos = m.getArtists().stream()
                .map(ma -> new CatalogDtos.MezmurArtistDto(
                        ma.getArtist().getId(),
                        ma.getArtist().getName(),
                        ma.getArtist().getNativeName(),
                        ma.getRoleLabel()))
                .toList();

        List<CatalogDtos.RenditionDto> renditionDtos = m.getRenditions().stream()
                .map(this::toRenditionDto)
                .toList();

        return new CatalogDtos.MezmurDetailDto(
                m.getId(), m.getSlug(), m.getPrimaryTitle(), m.getAlternativeTitle(),
                m.getDescription(), toDto(m.getCategory()), toDto(m.getAlbum()),
                m.getWorkflowStatus(), m.getCurrentVersion(), m.getCurrentPublishedRevisionId(),
                m.getSourceAttribution(), m.getCopyrightNote(), m.isCanCopyShare(), m.isFeatured(),
                m.getRejectionReason(), artistDtos, renditionDtos, m.getCreatedAt(), m.getUpdatedAt());
    }
}
