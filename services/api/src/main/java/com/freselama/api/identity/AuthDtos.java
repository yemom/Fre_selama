package com.freselama.api.identity;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

public final class AuthDtos {
    private AuthDtos() {}

    public record RegisterRequest(
            @NotBlank @Email String email,
            @NotBlank @Size(min = 8, max = 128) String password,
            @NotBlank @Size(min = 2, max = 150) String fullName,
            String preferredLanguage
    ) {}

    public record LoginRequest(
            @NotBlank @Email String email,
            @NotBlank String password
    ) {}

    public record RefreshRequest(
            @NotBlank String refreshToken
    ) {}

    public record LogoutRequest(
            @NotBlank String refreshToken
    ) {}

    public record ChangePasswordRequest(
            @NotBlank String currentPassword,
            @NotBlank @Size(min = 8, max = 128) String newPassword
    ) {}

    public record AuthResponse(
            String accessToken,
            String refreshToken,
            long expiresInMs,
            UserSummary user
    ) {}

    public record UserSummary(
            UUID id,
            String email,
            String fullName,
            String phoneNumber,
            String preferredLanguage,
            boolean active,
            AccountStatus status,
            boolean mustChangePassword,
            List<String> roles,
            List<String> permissions,
            Instant createdAt,
            Instant updatedAt
    ) {}

    public record UpdateUserRolesRequest(
            List<String> roles,
            Boolean active
    ) {}

    public record CreateAdminUserRequest(
            @NotBlank @Email String email,
            @NotBlank @Size(min = 8, max = 128) String password,
            @NotBlank @Size(min = 2, max = 150) String fullName,
            @Size(max = 32) String phoneNumber,
            String preferredLanguage,
            AccountStatus status,
            List<String> roles
    ) {}

    public record UpdateAdminUserRequest(
            @NotBlank @Size(min = 2, max = 150) String fullName,
            @Size(max = 32) String phoneNumber,
            String preferredLanguage,
            List<String> roles
    ) {}

    public record UpdateUserStatusRequest(
            @NotNull AccountStatus status
    ) {}

    public record AdminResetPasswordRequest(
            @NotBlank @Size(min = 8, max = 128) String temporaryPassword
    ) {}

    public record UpdateRoleRequest(
            @Size(max = 255) String description,
            @NotNull List<String> permissionCodes
    ) {}
}
