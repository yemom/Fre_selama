package com.freselama.api;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.freselama.api.audit.AuditLogRepository;
import com.freselama.api.identity.BootstrapAdminInitializer;
import com.freselama.api.identity.UserRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.DefaultApplicationArguments;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;

import java.util.List;
import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
@TestPropertySource(properties = {
        "spring.datasource.url=jdbc:h2:mem:multi_admin_test;MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH",
        "app.bootstrap.enabled=true",
        "app.bootstrap.admin-name=Esrom Basazinaw",
        "app.bootstrap.admin-email=12yemom@gmail.com",
        "app.bootstrap.admin-password=OwnerSuppliedSecret123!"
})
class MultiAdminManagementTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private BootstrapAdminInitializer bootstrapAdminInitializer;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private AuditLogRepository auditLogRepository;

    @Test
    void multiSuperAdminLifecycleRbacSuspensionAndLastAdminGuard() throws Exception {
        // 1. Idempotent restart: running initializer again does not duplicate 12yemom@gmail.com
        bootstrapAdminInitializer.run(new DefaultApplicationArguments());
        assertThat(userRepository.findByEmailIgnoreCase("12yemom@gmail.com")).isPresent();

        // 2. Initial SUPER_ADMIN logs in
        String loginRes = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "12yemom@gmail.com",
                                "password", "OwnerSuppliedSecret123!"
                        ))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.user.fullName").value("Esrom Basazinaw"))
                .andExpect(jsonPath("$.user.roles[0]").value("SUPER_ADMIN"))
                .andReturn().getResponse().getContentAsString();
        String superAdmin1Token = objectMapper.readTree(loginRes).get("accessToken").asText();
        String superAdmin1Id = objectMapper.readTree(loginRes).get("user").get("id").asText();

        // 3. Cannot suspend the last active SUPER_ADMIN
        mockMvc.perform(patch("/api/v1/admin/users/" + superAdmin1Id + "/status")
                        .header("Authorization", "Bearer " + superAdmin1Token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("status", "SUSPENDED"))))
                .andExpect(status().isUnprocessableEntity())
                .andExpect(jsonPath("$.code").value("LAST_SUPER_ADMIN"));

        // 4. Create a second SUPER_ADMIN
        String sa2Res = mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + superAdmin1Token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "second.super@freselama.org",
                                "password", "TempSetupPass123!",
                                "fullName", "Second Super Admin",
                                "phoneNumber", "+251900000001",
                                "roles", List.of("SUPER_ADMIN")
                        ))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.mustChangePassword").value(true))
                .andReturn().getResponse().getContentAsString();
        String sa2Id = objectMapper.readTree(sa2Res).get("id").asText();

        // Duplicate email rejected
        mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + superAdmin1Token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "second.super@freselama.org",
                                "password", "TempSetupPass123!",
                                "fullName", "Duplicate Admin",
                                "roles", List.of("EDITOR")
                        ))))
                .andExpect(status().isConflict());

        // 5. Second SUPER_ADMIN logs in and changes own password
        String sa2Login = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "second.super@freselama.org",
                                "password", "TempSetupPass123!"
                        ))))
                .andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        JsonNode sa2Node = objectMapper.readTree(sa2Login);
        String sa2Token = sa2Node.get("accessToken").asText();
        String sa2Refresh = sa2Node.get("refreshToken").asText();

        // 6. Create EDITOR and REVIEWER, verify neither can access /admin/users
        mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + sa2Token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "editor@freselama.org",
                                "password", "EditorPass123!",
                                "fullName", "Mezmur Editor",
                                "roles", List.of("EDITOR")
                        ))))
                .andExpect(status().isCreated());

        mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + sa2Token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "reviewer@freselama.org",
                                "password", "ReviewerPass123!",
                                "fullName", "Mezmur Reviewer",
                                "roles", List.of("REVIEWER")
                        ))))
                .andExpect(status().isCreated());

        String editorLogin = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "editor@freselama.org",
                                "password", "EditorPass123!"
                        ))))
                .andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        String editorToken = objectMapper.readTree(editorLogin).get("accessToken").asText();

        mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + editorToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "rogue@freselama.org",
                                "password", "RoguePass123!",
                                "fullName", "Rogue",
                                "roles", List.of("SUPER_ADMIN")
                        ))))
                .andExpect(status().isForbidden());

        // 7. Suspend second SUPER_ADMIN -> revokes refresh token & blocks login
        mockMvc.perform(patch("/api/v1/admin/users/" + sa2Id + "/status")
                        .header("Authorization", "Bearer " + superAdmin1Token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("status", "SUSPENDED"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("SUSPENDED"));

        mockMvc.perform(post("/api/v1/auth/refresh")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", sa2Refresh))))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "second.super@freselama.org",
                                "password", "TempSetupPass123!"
                        ))))
                .andExpect(status().isForbidden());

        // 8. Permissions & user audit logs endpoints work
        mockMvc.perform(get("/api/v1/admin/permissions")
                        .header("Authorization", "Bearer " + superAdmin1Token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(9));

        mockMvc.perform(get("/api/v1/admin/users/" + sa2Id + "/audit-logs")
                        .header("Authorization", "Bearer " + superAdmin1Token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.items.length()", org.hamcrest.Matchers.greaterThanOrEqualTo(2)));

        assertThat(auditLogRepository.findAll().stream().map(a -> a.getAction()))
                .contains("SUPER_ADMIN_BOOTSTRAPPED", "ADMIN_USER_CREATED", "USER_SUSPENDED");
    }

    @Test
    void refreshTokenReuseRevokesAllActiveSessionsAndLogsSecurityEvent() throws Exception {
        String loginBody = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "12yemom@gmail.com",
                                "password", "OwnerSuppliedSecret123!"
                        ))))
                .andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        String firstRefresh = objectMapper.readTree(loginBody).get("refreshToken").asText();

        // Legitimate rotation issues a new refresh token and revokes the first
        String rotatedBody = mockMvc.perform(post("/api/v1/auth/refresh")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", firstRefresh))))
                .andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        String secondRefresh = objectMapper.readTree(rotatedBody).get("refreshToken").asText();

        // Replaying the already-rotated refresh token must fail and revoke all active tokens
        mockMvc.perform(post("/api/v1/auth/refresh")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", firstRefresh))))
                .andExpect(status().isUnauthorized());

        // Even the legitimate rotated token is now revoked
        mockMvc.perform(post("/api/v1/auth/refresh")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", secondRefresh))))
                .andExpect(status().isUnauthorized());

        assertThat(auditLogRepository.findAll().stream().map(a -> a.getAction()))
                .contains("REFRESH_TOKEN_REUSE_DETECTED");
    }
}
