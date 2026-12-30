package com.freselama.api.catalog;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.UUID;

public interface MezmurRenditionRepository extends JpaRepository<MezmurRendition, UUID> {
    List<MezmurRendition> findByMezmurId(UUID mezmurId);

    @Query("""
        SELECT DISTINCT r FROM MezmurRendition r
        JOIN r.mezmur m
        LEFT JOIN r.sections s
        WHERE m.workflowStatus = com.freselama.api.catalog.WorkflowStatus.PUBLISHED
          AND m.deleted = false
          AND (CAST(:languageCode AS string) IS NULL OR LOWER(r.language.code) = LOWER(CAST(:languageCode AS string)))
          AND (CAST(:q AS string) IS NULL OR LOWER(r.title) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%'))
               OR LOWER(m.primaryTitle) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%'))
               OR LOWER(s.textContent) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%')))
    """)
    Page<MezmurRendition> searchPublishedLyrics(
            @Param("languageCode") String languageCode,
            @Param("q") String q,
            Pageable pageable);
}
