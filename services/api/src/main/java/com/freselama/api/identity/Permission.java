package com.freselama.api.identity;

import jakarta.persistence.*;
import java.util.UUID;

@Entity
@Table(name = "permissions")
public class Permission {
    @Id
    private UUID id;

    @Column(nullable = false, unique = true, length = 100)
    private String code;

    @Column(length = 255)
    private String description;

    protected Permission() {}

    public UUID getId() { return id; }
    public String getCode() { return code; }
    public String getDescription() { return description; }
}
