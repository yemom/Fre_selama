package com.freselama.api.identity;

import com.freselama.api.audit.AuditLog;
import com.freselama.api.audit.AuditService;
import com.freselama.api.common.dto.PageResponse;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/admin")
public class UserAdminController {
    private final AuthService authService;
    private final RoleRepository roleRepository;
    private final PermissionRepository permissionRepository;
    private final AuditService auditService;

    public UserAdminController(
            AuthService authService,
            RoleRepository roleRepository,
            PermissionRepository permissionRepository,
            AuditService auditService) {
        this.authService = authService;
        this.roleRepository = roleRepository;
        this.permissionRepository = permissionRepository;
        this.auditService = auditService;
    }

    @GetMapping("/users")
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public List<AuthDtos.UserSummary> listUsers(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) String role,
            @RequestParam(required = false) AccountStatus status) {
        return authService.listUsers(q, role, status);
    }

    @GetMapping("/users/{id}")
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public AuthDtos.UserSummary getUser(@PathVariable UUID id) {
        return authService.getUser(id);
    }

    @PostMapping("/users")
    @ResponseStatus(HttpStatus.CREATED)
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public AuthDtos.UserSummary createAdminUser(
            @Valid @RequestBody AuthDtos.CreateAdminUserRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return authService.createAdminUser(request, actor);
    }

    @PutMapping("/users/{id}")
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public AuthDtos.UserSummary updateAdminUser(
            @PathVariable UUID id,
            @Valid @RequestBody AuthDtos.UpdateAdminUserRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return authService.updateAdminUser(id, request, actor);
    }

    @PatchMapping("/users/{id}/status")
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public AuthDtos.UserSummary updateUserStatus(
            @PathVariable UUID id,
            @Valid @RequestBody AuthDtos.UpdateUserStatusRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return authService.updateUserStatus(id, request.status(), actor);
    }

    @PostMapping("/users/{id}/reset-password")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public void resetPassword(
            @PathVariable UUID id,
            @Valid @RequestBody AuthDtos.AdminResetPasswordRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        authService.adminResetPassword(id, request.temporaryPassword(), actor);
    }

    @PutMapping("/users/{id}/roles")
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public AuthDtos.UserSummary updateUserRoles(
            @PathVariable UUID id,
            @RequestBody AuthDtos.UpdateUserRolesRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return authService.updateUserRoles(id, request, actor);
    }

    @DeleteMapping("/users/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public void deleteAdminUser(
            @PathVariable UUID id,
            @AuthenticationPrincipal UserPrincipal actor) {
        authService.deleteAdminUser(id, actor);
    }

    @GetMapping("/users/{id}/audit-logs")
    @PreAuthorize("hasAuthority('AUDIT_READ') or hasRole('SUPER_ADMIN')")
    public PageResponse<AuditLog> getUserAuditLogs(
            @PathVariable UUID id,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "30") int size) {
        return auditService.listForUser(id, page, size);
    }

    @GetMapping("/roles")
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public List<Role> listRoles() {
        return roleRepository.findAll();
    }

    @PutMapping("/roles/{id}")
    @PreAuthorize("hasRole('SUPER_ADMIN')")
    public Role updateRole(
            @PathVariable UUID id,
            @Valid @RequestBody AuthDtos.UpdateRoleRequest request,
            @AuthenticationPrincipal UserPrincipal actor) {
        return authService.updateRole(id, request, actor);
    }

    @GetMapping("/permissions")
    @PreAuthorize("hasAuthority('USER_MANAGE') or hasRole('SUPER_ADMIN')")
    public List<Permission> listPermissions() {
        return permissionRepository.findAll();
    }
}
