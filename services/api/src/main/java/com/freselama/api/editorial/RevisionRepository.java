package com.freselama.api.editorial;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface RevisionRepository extends JpaRepository<Revision, UUID> {
    List<Revision> findByMezmurIdOrderByRevisionNumberDesc(UUID mezmurId);
    Optional<Revision> findByIdAndMezmurId(UUID id, UUID mezmurId);
    Optional<Revision> findTopByMezmurIdOrderByRevisionNumberDesc(UUID mezmurId);
}
