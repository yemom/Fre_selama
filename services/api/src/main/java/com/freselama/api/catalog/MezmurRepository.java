package com.freselama.api.catalog;

import jakarta.persistence.LockModeType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface MezmurRepository extends JpaRepository<Mezmur, UUID> {
    Optional<Mezmur> findBySlugIgnoreCase(String slug);
    boolean existsBySlugIgnoreCase(String slug);

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("SELECT m FROM Mezmur m WHERE m.id = :id AND m.deleted = false")
    Optional<Mezmur> findByIdForUpdate(@Param("id") UUID id);

    List<Mezmur> findByAlbumIdAndWorkflowStatusAndDeletedFalse(UUID albumId, WorkflowStatus status);

    Page<Mezmur> findByWorkflowStatusAndDeletedFalse(WorkflowStatus status, Pageable pageable);

    @Query("""
        SELECT DISTINCT m FROM Mezmur m
        LEFT JOIN m.renditions r
        LEFT JOIN m.artists ma
        LEFT JOIN ma.artist a
        WHERE m.workflowStatus = com.freselama.api.catalog.WorkflowStatus.PUBLISHED
          AND m.deleted = false
          AND (:categoryId IS NULL OR m.category.id = :categoryId)
          AND (:featured IS NULL OR m.featured = :featured)
          AND (CAST(:languageCode AS string) IS NULL OR LOWER(r.language.code) = LOWER(CAST(:languageCode AS string)))
          AND (CAST(:q AS string) IS NULL OR LOWER(m.primaryTitle) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%'))
               OR LOWER(COALESCE(m.alternativeTitle, '')) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%'))
               OR LOWER(r.title) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%'))
               OR LOWER(COALESCE(a.name, '')) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%')))
    """)
    Page<Mezmur> searchPublished(
            @Param("categoryId") UUID categoryId,
            @Param("featured") Boolean featured,
            @Param("languageCode") String languageCode,
            @Param("q") String q,
            Pageable pageable);

    @Query("""
        SELECT m FROM Mezmur m
        WHERE m.deleted = false
          AND (:status IS NULL OR m.workflowStatus = :status)
        ORDER BY m.updatedAt DESC
    """)
    Page<Mezmur> findForAdmin(@Param("status") WorkflowStatus status, Pageable pageable);

    long countByWorkflowStatusAndDeletedFalse(WorkflowStatus status);
    long countByDeletedFalse();
    long countByCategoryIdAndDeletedFalse(UUID categoryId);
}
