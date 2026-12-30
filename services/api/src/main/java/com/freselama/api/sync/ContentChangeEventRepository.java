package com.freselama.api.sync;

import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ContentChangeEventRepository extends JpaRepository<ContentChangeEvent, Long> {
    @Query("SELECT COALESCE(MAX(e.cursorId), 0) FROM ContentChangeEvent e")
    long findLatestCursor();

    @Query("SELECT e FROM ContentChangeEvent e WHERE e.cursorId > :after ORDER BY e.cursorId ASC")
    List<ContentChangeEvent> findChangesAfter(@Param("after") long after, Pageable pageable);
}
