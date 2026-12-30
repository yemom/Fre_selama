package com.freselama.api.catalog;

import com.freselama.api.identity.UserPrincipal;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/admin")
@PreAuthorize("hasAuthority('TAXONOMY_MANAGE') or hasRole('SUPER_ADMIN')")
public class AdminTaxonomyController {
    private final CatalogService catalogService;

    public AdminTaxonomyController(CatalogService catalogService) {
        this.catalogService = catalogService;
    }

    @GetMapping("/languages")
    public List<CatalogDtos.LanguageDto> listAllLanguages() {
        return catalogService.listAllLanguages();
    }

    @PostMapping("/languages")
    @ResponseStatus(HttpStatus.CREATED)
    public CatalogDtos.LanguageDto createLanguage(
            @Valid @RequestBody CatalogDtos.UpsertLanguageRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return catalogService.createLanguage(request, actor);
    }

    @PutMapping("/languages/{id}")
    public CatalogDtos.LanguageDto updateLanguage(
            @PathVariable UUID id,
            @Valid @RequestBody CatalogDtos.UpsertLanguageRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return catalogService.updateLanguage(id, request, actor);
    }

    @GetMapping("/categories")
    public List<CatalogDtos.CategoryDto> listAllCategories() {
        return catalogService.listAllCategories();
    }

    @PostMapping("/categories")
    @ResponseStatus(HttpStatus.CREATED)
    public CatalogDtos.CategoryDto createCategory(
            @Valid @RequestBody CatalogDtos.UpsertCategoryRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return catalogService.createCategory(request, actor);
    }

    @PutMapping("/categories/{id}")
    public CatalogDtos.CategoryDto updateCategory(
            @PathVariable UUID id,
            @Valid @RequestBody CatalogDtos.UpsertCategoryRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return catalogService.updateCategory(id, request, actor);
    }

    @DeleteMapping("/categories/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void deleteCategory(
            @PathVariable UUID id,
            @AuthenticationPrincipal UserPrincipal actor) {
        catalogService.deleteCategory(id, actor);
    }

    @GetMapping("/artists")
    public List<CatalogDtos.ArtistDto> listAllArtists() {
        return catalogService.listAllArtists();
    }

    @PostMapping("/artists")
    @ResponseStatus(HttpStatus.CREATED)
    public CatalogDtos.ArtistDto createArtist(
            @Valid @RequestBody CatalogDtos.UpsertArtistRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return catalogService.createArtist(request, actor);
    }

    @PutMapping("/artists/{id}")
    public CatalogDtos.ArtistDto updateArtist(
            @PathVariable UUID id,
            @Valid @RequestBody CatalogDtos.UpsertArtistRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return catalogService.updateArtist(id, request, actor);
    }

    @GetMapping("/albums")
    public List<CatalogDtos.AlbumDto> listAllAlbums() {
        return catalogService.listAllAlbums();
    }

    @PostMapping("/albums")
    @ResponseStatus(HttpStatus.CREATED)
    public CatalogDtos.AlbumDto createAlbum(
            @Valid @RequestBody CatalogDtos.UpsertAlbumRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return catalogService.createAlbum(request, actor);
    }

    @PutMapping("/albums/{id}")
    public CatalogDtos.AlbumDto updateAlbum(
            @PathVariable UUID id,
            @Valid @RequestBody CatalogDtos.UpsertAlbumRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return catalogService.updateAlbum(id, request, actor);
    }
}
