package com.freselama.api.editorial;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface ContributionRepository extends JpaRepository<Contribution, UUID> {
    List<Contribution> findBySubmittedByOrderByCreatedAtDesc(UUID submittedBy);
    Page<Contribution> findAllByOrderByCreatedAtDesc(Pageable pageable);
    Page<Contribution> findByStatusOrderByCreatedAtDesc(ContributionStatus status, Pageable pageable);
}
