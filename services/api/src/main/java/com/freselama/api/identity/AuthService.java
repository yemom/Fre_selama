package com.freselama.api.identity;

import com.freselama.api.audit.AuditService;
import com.freselama.api.common.exception.ApiException;
import com.freselama.api.common.exception.BusinessRuleException;
import com.freselama.api.common.exception.ResourceNotFoundException;
import com.freselama.api.common.util.ChecksumUtil;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.SecureRandom;
import java.time.Instant;
import java.util.Base64;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;

@Service
public class AuthService {
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PermissionRepository permissionRepository;
    private final RefreshTokenRepository refreshTokenRepository;
    private final PasswordEncoder passwordEncoder;
    private final AuthenticationManager authenticationManager;
    private final JwtService jwtService;
    private final AuditService auditService;

    public AuthService(
            UserRepository userRepository,
            RoleRepository roleRepository,
            PermissionRepository permissionRepository,
            RefreshTokenRepository refreshTokenRepository,
            PasswordEncoder passwordEncoder,
            AuthenticationManager authenticationManager,
            JwtService jwtService,
            AuditService auditService) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.permissionRepository = permissionRepository;
        this.refreshTokenRepository = refreshTokenRepository;
        this.passwordEncoder = passwordEncoder;
        this.authenticationManager = authenticationManager;
        this.jwtService = jwtService;
        this.auditService = auditService;
    }

    @Transactional
    public AuthDtos.AuthResponse register(AuthDtos.RegisterRequest req) {
        if (userRepository.existsByEmailIgnoreCase(req.email())) {
            throw new ApiException(HttpStatus.CONFLICT, "EMAIL_EXISTS", "Email is already registered");
        }
        Role userRole = roleRepository.findByName("USER")
                .orElseThrow(() -> new IllegalStateException("Default USER role missing"));

        User user = new User(
                req.email(),
                passwordEncoder.encode(req.password()),
                req.fullName(),
                req.preferredLanguage()
        );
        user.getRoles().add(userRole);
        userRepository.save(user);

        auditService.record(user.getId(), user.getEmail(), "USER_REGISTERED", "USER", user.getId().toString(), null);
        return issueTokens(user);
    }

    @Transactional
    public AuthDtos.AuthResponse login(AuthDtos.LoginRequest req) {
        String normalizedEmail = req.email().trim().toLowerCase();
        try {
            authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(normalizedEmail, req.password())
            );
        } catch (AuthenticationException ex) {
            auditService.record(null, normalizedEmail, "USER_LOGIN_FAILED", "USER", null, "Invalid credentials or locked account");
            throw ex;
        }
        User user = userRepository.findByEmailIgnoreCase(normalizedEmail)
                .orElseThrow(() -> new ResourceNotFoundException("User", normalizedEmail));
        if (!user.isActive()) {
            auditService.record(user.getId(), user.getEmail(), "USER_LOGIN_FAILED", "USER", user.getId().toString(), "Account status=" + user.getStatus());
            throw new ApiException(HttpStatus.FORBIDDEN, "ACCOUNT_DISABLED", "Account is " + user.getStatus().name().toLowerCase());
        }
        auditService.record(user.getId(), user.getEmail(), "USER_LOGIN", "USER", user.getId().toString(), null);
        return issueTokens(user);
    }

    @Transactional(noRollbackFor = ApiException.class)
    public AuthDtos.AuthResponse refresh(AuthDtos.RefreshRequest req) {
        String tokenHash = ChecksumUtil.sha256(req.refreshToken());
        RefreshToken existing = refreshTokenRepository.findByTokenHash(tokenHash)
                .orElseThrow(() -> new ApiException(HttpStatus.UNAUTHORIZED, "INVALID_REFRESH_TOKEN", "Invalid refresh token"));

        if (existing.isRevoked()) {
            // Refresh-token reuse detection: revoke all active sessions for this user
            User compromisedUser = existing.getUser();
            refreshTokenRepository.revokeAllActiveByUserId(compromisedUser.getId());
            auditService.record(compromisedUser.getId(), compromisedUser.getEmail(),
                    "REFRESH_TOKEN_REUSE_DETECTED", "USER", compromisedUser.getId().toString(),
                    "All active refresh tokens revoked due to reuse of rotated token");
            throw new ApiException(HttpStatus.UNAUTHORIZED, "EXPIRED_REFRESH_TOKEN", "Refresh token is expired or revoked");
        }
        if (existing.getExpiresAt().isBefore(Instant.now())) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "EXPIRED_REFRESH_TOKEN", "Refresh token is expired or revoked");
        }
        existing.revoke();
        refreshTokenRepository.save(existing);

        User user = existing.getUser();
        if (!user.isActive()) {
            throw new ApiException(HttpStatus.FORBIDDEN, "ACCOUNT_DISABLED", "Account is " + user.getStatus().name().toLowerCase());
        }
        auditService.record(user.getId(), user.getEmail(), "TOKEN_REFRESHED", "USER", user.getId().toString(), null);
        return issueTokens(user);
    }

    @Transactional
    public void logout(AuthDtos.LogoutRequest req) {
        String tokenHash = ChecksumUtil.sha256(req.refreshToken());
        refreshTokenRepository.findByTokenHash(tokenHash).ifPresent(token -> {
            token.revoke();
            refreshTokenRepository.save(token);
            User user = token.getUser();
            auditService.record(user.getId(), user.getEmail(), "USER_LOGOUT", "USER", user.getId().toString(), null);
        });
    }

    @Transactional
    public void changeOwnPassword(AuthDtos.ChangePasswordRequest req, UserPrincipal actor) {
        User user = userRepository.findById(actor.getId())
                .orElseThrow(() -> new ResourceNotFoundException("User", actor.getId()));
        if (!passwordEncoder.matches(req.currentPassword(), user.getPasswordHash())) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "INVALID_PASSWORD", "Current password is incorrect");
        }
        user.updatePassword(passwordEncoder.encode(req.newPassword()), false);
        userRepository.save(user);
        refreshTokenRepository.revokeAllActiveByUserId(user.getId());
        auditService.record(user.getId(), user.getEmail(), "PASSWORD_CHANGED", "USER", user.getId().toString(), null);
    }

    @Transactional(readOnly = true)
    public List<AuthDtos.UserSummary> listUsers(String q, String role, AccountStatus status) {
        String qNorm = (q != null && !q.isBlank()) ? q.trim() : null;
        String roleNorm = (role != null && !role.isBlank()) ? role.trim().toUpperCase() : null;
        return userRepository.searchUsers(qNorm, roleNorm, status).stream()
                .map(this::toSummary)
                .toList();
    }

    @Transactional(readOnly = true)
    public AuthDtos.UserSummary getUser(UUID id) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("User", id));
        return toSummary(user);
    }

    @Transactional
    public AuthDtos.UserSummary createAdminUser(AuthDtos.CreateAdminUserRequest req, UserPrincipal actor) {
        if (userRepository.existsByEmailIgnoreCase(req.email())) {
            throw new ApiException(HttpStatus.CONFLICT, "EMAIL_EXISTS", "Email is already registered");
        }
        List<String> roleNames = (req.roles() == null || req.roles().isEmpty()) ? List.of("EDITOR") : req.roles();
        ensureActorCanAssignRoles(actor, roleNames);

        User user = new User(
                req.email(),
                passwordEncoder.encode(req.password()),
                req.fullName(),
                req.preferredLanguage()
        );
        user.updateProfile(req.fullName(), req.phoneNumber(), req.preferredLanguage());
        if (req.status() != null) {
            user.setStatus(req.status());
        }
        user.updatePassword(user.getPasswordHash(), true);
        user.setRoles(resolveRoles(roleNames));
        userRepository.save(user);

        auditService.record(actor.getId(), actor.getUsername(), "ADMIN_USER_CREATED", "USER",
                user.getId().toString(), "roles=" + roleNames + ", status=" + user.getStatus());
        return toSummary(user);
    }

    @Transactional
    public AuthDtos.UserSummary updateAdminUser(UUID userId, AuthDtos.UpdateAdminUserRequest req, UserPrincipal actor) {
        User target = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User", userId));

        target.updateProfile(req.fullName(), req.phoneNumber(), req.preferredLanguage());
        if (req.roles() != null && !req.roles().isEmpty()) {
            ensureActorCanAssignRoles(actor, req.roles());
            boolean wasSuperAdmin = hasRole(target, "SUPER_ADMIN");
            boolean willBeSuperAdmin = req.roles().contains("SUPER_ADMIN");
            if (wasSuperAdmin && !willBeSuperAdmin && target.isActive() && userRepository.countActiveSuperAdmins() <= 1) {
                throw new BusinessRuleException("LAST_SUPER_ADMIN", "Cannot remove SUPER_ADMIN role from the last active SUPER_ADMIN");
            }
            target.setRoles(resolveRoles(req.roles()));
        }
        userRepository.save(target);
        auditService.record(actor.getId(), actor.getUsername(), "ADMIN_USER_UPDATED", "USER",
                target.getId().toString(), "roles=" + target.getRoles().stream().map(Role::getName).toList());
        return toSummary(target);
    }

    @Transactional
    public AuthDtos.UserSummary updateUserStatus(UUID userId, AccountStatus newStatus, UserPrincipal actor) {
        User target = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User", userId));

        boolean isTargetSuperAdmin = hasRole(target, "SUPER_ADMIN");
        if (isTargetSuperAdmin && target.isActive() && newStatus != AccountStatus.ACTIVE
                && userRepository.countActiveSuperAdmins() <= 1) {
            throw new BusinessRuleException("LAST_SUPER_ADMIN",
                    "Cannot suspend or deactivate the last active SUPER_ADMIN");
        }

        target.setStatus(newStatus);
        userRepository.save(target);
        if (newStatus != AccountStatus.ACTIVE) {
            refreshTokenRepository.revokeAllActiveByUserId(target.getId());
        }

        String action = switch (newStatus) {
            case ACTIVE -> "USER_ACTIVATED";
            case SUSPENDED -> "USER_SUSPENDED";
            case DEACTIVATED -> "USER_DEACTIVATED";
        };
        auditService.record(actor.getId(), actor.getUsername(), action, "USER", target.getId().toString(),
                "status=" + newStatus);
        return toSummary(target);
    }

    @Transactional
    public void adminResetPassword(UUID userId, String temporaryPassword, UserPrincipal actor) {
        User target = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User", userId));
        target.updatePassword(passwordEncoder.encode(temporaryPassword), true);
        userRepository.save(target);
        refreshTokenRepository.revokeAllActiveByUserId(target.getId());
        auditService.record(actor.getId(), actor.getUsername(), "ADMIN_PASSWORD_RESET", "USER",
                target.getId().toString(), "Temporary password set; active tokens revoked");
    }

    @Transactional
    public AuthDtos.UserSummary updateUserRoles(UUID userId, AuthDtos.UpdateUserRolesRequest req, UserPrincipal actor) {
        User target = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User", userId));

        if (req.roles() != null) {
            ensureActorCanAssignRoles(actor, req.roles());
            boolean wasSuperAdmin = hasRole(target, "SUPER_ADMIN");
            boolean willBeSuperAdmin = req.roles().contains("SUPER_ADMIN");
            if (wasSuperAdmin && !willBeSuperAdmin && target.isActive() && userRepository.countActiveSuperAdmins() <= 1) {
                throw new BusinessRuleException("LAST_SUPER_ADMIN", "Cannot remove SUPER_ADMIN role from the last active SUPER_ADMIN");
            }
            target.setRoles(resolveRoles(req.roles()));
        }
        if (req.active() != null) {
            if (hasRole(target, "SUPER_ADMIN") && target.isActive() && !req.active()
                    && userRepository.countActiveSuperAdmins() <= 1) {
                throw new BusinessRuleException("LAST_SUPER_ADMIN", "Cannot deactivate the last active SUPER_ADMIN");
            }
            target.setActive(req.active());
            if (!req.active()) {
                refreshTokenRepository.revokeAllActiveByUserId(target.getId());
            }
        }
        userRepository.save(target);
        auditService.record(actor.getId(), actor.getUsername(), "USER_ROLES_UPDATED", "USER", target.getId().toString(),
                "roles=" + target.getRoles().stream().map(Role::getName).toList() + ", status=" + target.getStatus());
        return toSummary(target);
    }

    @Transactional
    public void deleteAdminUser(UUID userId, UserPrincipal actor) {
        if (actor.getId().equals(userId)) {
            throw new BusinessRuleException("SELF_DELETE_FORBIDDEN", "You cannot delete your own active administrator account");
        }
        User target = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User", userId));
        if (hasRole(target, "SUPER_ADMIN") && target.isActive() && userRepository.countActiveSuperAdmins() <= 1) {
            throw new BusinessRuleException("LAST_SUPER_ADMIN", "Cannot delete the last active SUPER_ADMIN");
        }
        refreshTokenRepository.revokeAllActiveByUserId(target.getId());
        userRepository.delete(target);
        auditService.record(actor.getId(), actor.getUsername(), "ADMIN_USER_DELETED", "USER",
                userId.toString(), "email=" + target.getEmail());
    }

    @Transactional
    public Role updateRole(UUID roleId, AuthDtos.UpdateRoleRequest req, UserPrincipal actor) {
        Role role = roleRepository.findById(roleId)
                .orElseThrow(() -> new ResourceNotFoundException("Role", roleId));
        if ("SUPER_ADMIN".equals(role.getName()) && !req.permissionCodes().contains("USER_MANAGE")) {
            throw new BusinessRuleException("SUPER_ADMIN_PERMISSION_REQUIRED", "SUPER_ADMIN must retain USER_MANAGE permission");
        }
        Set<Permission> updatedPermissions = new HashSet<>();
        for (String code : req.permissionCodes()) {
            Permission permission = permissionRepository.findByCode(code)
                    .orElseThrow(() -> new ResourceNotFoundException("Permission", code));
            updatedPermissions.add(permission);
        }
        if (req.description() != null) {
            role.setDescription(req.description().trim());
        }
        role.setPermissions(updatedPermissions);
        Role saved = roleRepository.save(role);
        auditService.record(actor.getId(), actor.getUsername(), "ROLE_UPDATED", "ROLE",
                role.getId().toString(), "role=" + role.getName() + ", permissions=" + req.permissionCodes());
        return saved;
    }

    private void ensureActorCanAssignRoles(UserPrincipal actor, List<String> roleNames) {
        boolean actorIsSuperAdmin = actor.getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_SUPER_ADMIN"));
        if (!actorIsSuperAdmin && roleNames.contains("SUPER_ADMIN")) {
            throw new AccessDeniedException("Only SUPER_ADMIN can assign the SUPER_ADMIN role");
        }
    }

    private Set<Role> resolveRoles(List<String> roleNames) {
        Set<Role> resolved = new HashSet<>();
        for (String roleName : roleNames) {
            Role role = roleRepository.findByName(roleName)
                    .orElseThrow(() -> new ResourceNotFoundException("Role", roleName));
            resolved.add(role);
        }
        return resolved;
    }

    private boolean hasRole(User user, String roleName) {
        return user.getRoles().stream().anyMatch(r -> r.getName().equals(roleName));
    }

    private AuthDtos.AuthResponse issueTokens(User user) {
        UserPrincipal principal = new UserPrincipal(user);
        String accessToken = jwtService.generateAccessToken(principal);

        byte[] rawBytes = new byte[48];
        SECURE_RANDOM.nextBytes(rawBytes);
        String rawRefresh = Base64.getUrlEncoder().withoutPadding().encodeToString(rawBytes);
        String hash = ChecksumUtil.sha256(rawRefresh);
        refreshTokenRepository.save(new RefreshToken(
                user,
                hash,
                Instant.now().plusMillis(jwtService.getRefreshExpirationMs())
        ));

        return new AuthDtos.AuthResponse(
                accessToken,
                rawRefresh,
                jwtService.getAccessExpirationMs(),
                toSummary(user)
        );
    }

    public AuthDtos.UserSummary toSummary(User user) {
        List<String> roles = user.getRoles().stream().map(Role::getName).sorted().toList();
        List<String> permissions = user.getRoles().stream()
                .flatMap(r -> r.getPermissions().stream())
                .map(Permission::getCode)
                .distinct()
                .sorted()
                .toList();
        return new AuthDtos.UserSummary(
                user.getId(),
                user.getEmail(),
                user.getFullName(),
                user.getPhoneNumber(),
                user.getPreferredLanguage(),
                user.isActive(),
                user.getStatus(),
                user.isMustChangePassword(),
                roles,
                permissions,
                user.getCreatedAt(),
                user.getUpdatedAt()
        );
    }
}
