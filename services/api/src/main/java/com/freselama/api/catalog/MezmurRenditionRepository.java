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
          AND (:languageCode IS NULL OR LOWER(r.language.code) = LOWER(:languageCode))
          AND (:q IS NULL OR LOWER(r.title) LIKE LOWER(CONCAT('%', :q, '%'))
               OR LOWER(m.primaryTitle) LIKE LOWER(CONCAT('%', :q, '%'))
               OR LOWER(s.textContent) LIKE LOWER(CONCAT('%', :q, '%')))
    """)
    Page<MezmurRendition> searchPublishedLyrics(
            @Param("languageCode") String languageCode,
            @Param("q") String q,
            Pageable pageable);
}
