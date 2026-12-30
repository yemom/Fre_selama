package com.freselama.api.catalog;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface LanguageRepository extends JpaRepository<Language, UUID> {
    Optional<Language> findByCodeIgnoreCase(String code);
    List<Language> findByActiveTrueOrderByDisplayOrderAsc();
}
