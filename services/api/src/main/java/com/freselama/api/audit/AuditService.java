package com.freselama.api.audit;

import com.freselama.api.common.dto.PageResponse;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

@Service
public class AuditService {
    private final AuditLogRepository auditLogRepository;

    public AuditService(AuditLogRepository auditLogRepository) {
        this.auditLogRepository = auditLogRepository;
    }

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void record(UUID actorId, String actorEmail, String action, String entityType, String entityId, String details) {
        auditLogRepository.save(new AuditLog(actorId, actorEmail, action, entityType, entityId, details, null));
    }

    @Transactional
    public void recordInTransaction(UUID actorId, String actorEmail, String action, String entityType, String entityId, String details) {
        auditLogRepository.save(new AuditLog(actorId, actorEmail, action, entityType, entityId, details, null));
    }

    @Transactional(readOnly = true)
    public PageResponse<AuditLog> list(String entityType, int page, int size) {
        var pageable = PageRequest.of(page, Math.min(size, 100));
        var result = (entityType != null && !entityType.isBlank())
                ? auditLogRepository.findByEntityTypeOrderByCreatedAtDesc(entityType, pageable)
                : auditLogRepository.findAllByOrderByCreatedAtDesc(pageable);
        return PageResponse.from(result);
    }

    @Transactional(readOnly = true)
    public PageResponse<AuditLog> listForUser(UUID userId, int page, int size) {
        var pageable = PageRequest.of(page, Math.min(size, 100));
        return PageResponse.from(
                auditLogRepository.findByActorIdOrEntityIdOrderByCreatedAtDesc(userId, userId.toString(), pageable));
    }
}
