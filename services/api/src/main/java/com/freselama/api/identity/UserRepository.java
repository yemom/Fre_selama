package com.freselama.api.identity;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface UserRepository extends JpaRepository<User, UUID> {
    Optional<User> findByEmailIgnoreCase(String email);
    boolean existsByEmailIgnoreCase(String email);

    @Query("""
        SELECT COUNT(DISTINCT u) FROM User u
        JOIN u.roles r
        WHERE r.name = 'SUPER_ADMIN'
          AND u.active = true
          AND u.status = com.freselama.api.identity.AccountStatus.ACTIVE
    """)
    long countActiveSuperAdmins();

    @Query("""
        SELECT DISTINCT u FROM User u
        LEFT JOIN u.roles r
        WHERE (CAST(:q AS string) IS NULL
               OR LOWER(u.fullName) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%'))
               OR LOWER(u.email) LIKE LOWER(CONCAT('%', CAST(:q AS string), '%')))
          AND (:roleName IS NULL OR r.name = :roleName)
          AND (:status IS NULL OR u.status = :status)
        ORDER BY u.createdAt DESC
    """)
    List<User> searchUsers(
            @Param("q") String q,
            @Param("roleName") String roleName,
            @Param("status") AccountStatus status);
}
