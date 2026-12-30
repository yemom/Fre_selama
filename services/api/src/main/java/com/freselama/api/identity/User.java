package com.freselama.api.identity;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.HashSet;
import java.util.Set;
import java.util.UUID;

@Entity
@Table(name = "users")
public class User {
    @Id
    private UUID id;

    @Column(nullable = false, unique = true, length = 255)
    private String email;

    @Column(name = "password_hash", nullable = false)
    private String passwordHash;

    @Column(name = "full_name", nullable = false, length = 150)
    private String fullName;

    @Column(name = "phone_number", length = 32)
    private String phoneNumber;

    @Column(name = "preferred_language", nullable = false, length = 16)
    private String preferredLanguage = "am";

    @Column(name = "is_active", nullable = false)
    private boolean active = true;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 32)
    private AccountStatus status = AccountStatus.ACTIVE;

    @Column(name = "must_change_password", nullable = false)
    private boolean mustChangePassword = false;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
            name = "user_roles",
            joinColumns = @JoinColumn(name = "user_id"),
            inverseJoinColumns = @JoinColumn(name = "role_id")
    )
    private Set<Role> roles = new HashSet<>();

    protected User() {}

    public User(String email, String passwordHash, String fullName, String preferredLanguage) {
        this.id = UUID.randomUUID();
        this.email = email.trim().toLowerCase();
        this.passwordHash = passwordHash;
        this.fullName = fullName.trim();
        this.preferredLanguage = preferredLanguage != null ? preferredLanguage : "am";
        this.active = true;
        this.status = AccountStatus.ACTIVE;
        this.mustChangePassword = false;
        this.createdAt = Instant.now();
        this.updatedAt = Instant.now();
    }

    public UUID getId() { return id; }
    public String getEmail() { return email; }
    public String getPasswordHash() { return passwordHash; }
    public String getFullName() { return fullName; }
    public String getPhoneNumber() { return phoneNumber; }
    public String getPreferredLanguage() { return preferredLanguage; }
    public boolean isActive() { return active && status == AccountStatus.ACTIVE; }
    public AccountStatus getStatus() { return status; }
    public boolean isMustChangePassword() { return mustChangePassword; }
    public Instant getCreatedAt() { return createdAt; }
    public Instant getUpdatedAt() { return updatedAt; }
    public Set<Role> getRoles() { return roles; }

    public void setActive(boolean active) {
        this.active = active;
        this.status = active ? AccountStatus.ACTIVE : AccountStatus.DEACTIVATED;
        this.updatedAt = Instant.now();
    }

    public void setStatus(AccountStatus status) {
        this.status = status;
        this.active = (status == AccountStatus.ACTIVE);
        this.updatedAt = Instant.now();
    }

    public void updateProfile(String fullName, String phoneNumber, String preferredLanguage) {
        if (fullName != null && !fullName.isBlank()) {
            this.fullName = fullName.trim();
        }
        this.phoneNumber = (phoneNumber != null && !phoneNumber.isBlank()) ? phoneNumber.trim() : null;
        if (preferredLanguage != null && !preferredLanguage.isBlank()) {
            this.preferredLanguage = preferredLanguage.trim();
        }
        this.updatedAt = Instant.now();
    }

    public void updatePassword(String newPasswordHash, boolean mustChangePassword) {
        this.passwordHash = newPasswordHash;
        this.mustChangePassword = mustChangePassword;
        this.updatedAt = Instant.now();
    }

    public void setRoles(Set<Role> roles) {
        this.roles = roles;
        this.updatedAt = Instant.now();
    }
}
