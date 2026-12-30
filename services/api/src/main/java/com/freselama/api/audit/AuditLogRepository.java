package com.freselama.api.audit;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AuditLogRepository extends JpaRepository<AuditLog, java.util.UUID> {
    boolean existsByActionAndEntityType(String action, String entityType);
    boolean existsByAction(String action);
    Page<AuditLog> findAllByOrderByCreatedAtDesc(Pageable pageable);
    Page<AuditLog> findByEntityTypeOrderByCreatedAtDesc(String entityType, Pageable pageable);
    Page<AuditLog> findByActorIdOrEntityIdOrderByCreatedAtDesc(java.util.UUID actorId, String entityId, Pageable pageable);
}
