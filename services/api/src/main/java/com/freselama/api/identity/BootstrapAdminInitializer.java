package com.freselama.api.identity;

import com.freselama.api.audit.AuditService;
import com.freselama.api.audit.AuditLogRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
public class BootstrapAdminInitializer implements ApplicationRunner {
    private static final Logger log = LoggerFactory.getLogger(BootstrapAdminInitializer.class);

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;
    private final AuditService auditService;
    private final AuditLogRepository auditLogRepository;
    private final boolean enabled;
    private final String adminName;
    private final String adminEmail;
    private final String adminPassword;

    public BootstrapAdminInitializer(
            UserRepository userRepository,
            RoleRepository roleRepository,
            PasswordEncoder passwordEncoder,
            AuditService auditService,
            AuditLogRepository auditLogRepository,
            @Value("${app.bootstrap.enabled:true}") boolean enabled,
            @Value("${app.bootstrap.admin-name:}") String adminName,
            @Value("${app.bootstrap.admin-email:}") String adminEmail,
            @Value("${app.bootstrap.admin-password:}") String adminPassword) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
        this.auditService = auditService;
        this.auditLogRepository = auditLogRepository;
        this.enabled = enabled;
        this.adminName = adminName;
        this.adminEmail = adminEmail;
        this.adminPassword = adminPassword;
    }

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (!enabled) {
            log.info("BootstrapAdminInitializer disabled (BOOTSTRAP_ADMIN_ENABLED=false).");
            return;
        }
        if (adminEmail == null || adminEmail.isBlank() || adminPassword == null || adminPassword.isBlank()
                || adminName == null || adminName.isBlank()) {
            throw new IllegalStateException("Bootstrap is enabled but BOOTSTRAP_ADMIN_NAME, EMAIL, and PASSWORD must be configured.");
        }
        Role superAdminRole = roleRepository.findByNameForUpdate("SUPER_ADMIN")
                .orElseThrow(() -> new IllegalStateException("SUPER_ADMIN role missing"));
        if (userRepository.existsByEmailIgnoreCase(adminEmail)) {
            log.info("BootstrapAdminInitializer skipped: initial SUPER_ADMIN already exists.");
            return;
        }
        if (auditLogRepository.existsByAction("SUPER_ADMIN_BOOTSTRAPPED")) {
            log.warn("Bootstrap skipped because an initial administrator was previously created. Use the documented recovery process to restore access.");
            return;
        }
        User admin = new User(adminEmail, passwordEncoder.encode(adminPassword), adminName.trim(), "am");
        admin.getRoles().add(superAdminRole);
        userRepository.save(admin);
        auditService.recordInTransaction(admin.getId(), "system", "SUPER_ADMIN_BOOTSTRAPPED", "BOOTSTRAP",
                "initial-super-admin", "Initial administrator created");
        log.info("Initial SUPER_ADMIN initialized. Set BOOTSTRAP_ADMIN_ENABLED=false after first run.");
    }
}
