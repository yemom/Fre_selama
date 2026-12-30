package com.freselama.api.catalog;

import com.freselama.api.common.dto.PageResponse;
import com.freselama.api.editorial.EditorialDtos;
import com.freselama.api.editorial.EditorialService;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1")
public class PublicCatalogController {
    private final CatalogService catalogService;
    private final EditorialService editorialService;

    public PublicCatalogController(CatalogService catalogService, EditorialService editorialService) {
        this.catalogService = catalogService;
        this.editorialService = editorialService;
    }

    @GetMapping("/mezmurs")
    public PageResponse<CatalogDtos.MezmurSummaryDto> listMezmurs(
            @RequestParam(required = false) UUID categoryId,
            @RequestParam(required = false) Boolean featured,
            @RequestParam(required = false) String languageCode,
            @RequestParam(required = false) String q,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return catalogService.listPublishedMezmurs(categoryId, featured, languageCode, q, page, size);
    }

    @GetMapping("/mezmurs/{id}")
    public CatalogDtos.MezmurDetailDto getMezmur(@PathVariable UUID id) {
        return catalogService.getPublishedMezmur(id);
    }

    @GetMapping("/mezmurs/{id}/renditions")
    public List<CatalogDtos.RenditionDto> getMezmurRenditions(@PathVariable UUID id) {
        return catalogService.getPublishedRenditions(id);
    }

    @GetMapping("/mezmurs/{id}/revisions")
    public List<EditorialDtos.RevisionDto> getMezmurRevisions(@PathVariable UUID id) {
        catalogService.getPublishedMezmur(id);
        return editorialService.listRevisions(id);
    }

    @GetMapping("/lyrics/{renditionId}")
    public CatalogDtos.RenditionDto getLyricRendition(@PathVariable UUID renditionId) {
        return catalogService.getPublishedRendition(renditionId);
    }

    @GetMapping("/lyrics/search")
    public PageResponse<CatalogDtos.RenditionDto> searchLyrics(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) String languageCode,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return catalogService.searchPublishedLyrics(q, languageCode, page, size);
    }

    @GetMapping("/categories")
    public List<CatalogDtos.CategoryDto> listCategories() {
        return catalogService.listActiveCategories();
    }

    @GetMapping("/categories/{id}/mezmurs")
    public PageResponse<CatalogDtos.MezmurSummaryDto> listCategoryMezmurs(
            @PathVariable UUID id,
            @RequestParam(required = false) String languageCode,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return catalogService.listPublishedMezmurs(id, null, languageCode, null, page, size);
    }

    @GetMapping("/artists")
    public List<CatalogDtos.ArtistDto> listArtists() {
        return catalogService.listActiveArtists();
    }

    @GetMapping("/artists/{id}")
    public CatalogDtos.ArtistDto getArtist(@PathVariable UUID id) {
        return catalogService.getArtist(id);
    }

    @GetMapping("/albums")
    public List<CatalogDtos.AlbumDto> listAlbums() {
        return catalogService.listActiveAlbums();
    }

    @GetMapping("/albums/{id}")
    public CatalogDtos.AlbumDto getAlbum(@PathVariable UUID id) {
        return catalogService.getAlbum(id);
    }

    @GetMapping("/languages")
    public List<CatalogDtos.LanguageDto> listLanguages() {
        return catalogService.listActiveLanguages();
    }
}
