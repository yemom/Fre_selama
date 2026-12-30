package com.freselama.api;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.freselama.api.audit.AuditLogRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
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
        "app.bootstrap.admin-name=Boot Admin",
        "app.bootstrap.admin-email=bootadmin@freselama.org",
        "app.bootstrap.admin-password=BootAdminPassword123!"
})
class SuperAdminAuthSecurityTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private AuditLogRepository auditLogRepository;

    @Test
    void superAdminBootstrapLoginCreateAdminAndAuditTrail() throws Exception {
        // 1. Public registration creates USER only and cannot access admin endpoints
        String regBody = mockMvc.perform(post("/api/v1/auth/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "ordinary@freselama.org",
                                "password", "UserPass123!",
                                "fullName", "Ordinary User"
                        ))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.user.roles[0]").value("USER"))
                .andReturn().getResponse().getContentAsString();
        String userToken = objectMapper.readTree(regBody).get("accessToken").asText();

        mockMvc.perform(get("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isForbidden());

        mockMvc.perform(get("/api/v1/admin/dashboard")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isForbidden());

        // 2. Wrong password fails and records USER_LOGIN_FAILED
        mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "bootadmin@freselama.org",
                                "password", "WrongPassword!"
                        ))))
                .andExpect(status().isUnauthorized());

        // 3. Bootstrapped SUPER_ADMIN logs in
        String loginBody = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "bootadmin@freselama.org",
                                "password", "BootAdminPassword123!"
                        ))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.user.roles[0]").value("SUPER_ADMIN"))
                .andReturn().getResponse().getContentAsString();
        JsonNode loginNode = objectMapper.readTree(loginBody);
        String adminAccess = loginNode.get("accessToken").asText();
        String adminRefresh = loginNode.get("refreshToken").asText();

        mockMvc.perform(get("/api/v1/admin/dashboard")
                        .header("Authorization", "Bearer " + adminAccess))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.languagesCount").value(5));

        // 4. SUPER_ADMIN creates a second administrator via /api/v1/admin/users
        mockMvc.perform(post("/api/v1/admin/users")
                        .header("Authorization", "Bearer " + adminAccess)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "secondadmin@freselama.org",
                                "password", "SecondAdmin123!",
                                "fullName", "Second Admin",
                                "roles", List.of("SUPER_ADMIN")
                        ))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.roles[0]").value("SUPER_ADMIN"));

        // 5. Refresh token rotation & logout revocation
        String refreshBody = mockMvc.perform(post("/api/v1/auth/refresh")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", adminRefresh))))
                .andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        String rotatedRefresh = objectMapper.readTree(refreshBody).get("refreshToken").asText();

        mockMvc.perform(post("/api/v1/auth/logout")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", rotatedRefresh))))
                .andExpect(status().isNoContent());

        mockMvc.perform(post("/api/v1/auth/refresh")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", rotatedRefresh))))
                .andExpect(status().isUnauthorized());

        // 6. Verify audit log actions were recorded
        List<String> actions = auditLogRepository.findAll().stream().map(a -> a.getAction()).toList();
        assertThat(actions).contains(
                "SUPER_ADMIN_BOOTSTRAPPED",
                "USER_LOGIN_FAILED",
                "USER_LOGIN",
                "ADMIN_USER_CREATED",
                "TOKEN_REFRESHED",
                "USER_LOGOUT"
        );
    }
}
