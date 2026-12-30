package com.freselama.api;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

import java.util.List;
import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
@TestPropertySource(properties = {
        "app.bootstrap.admin-email=superadmin@freselama.org",
        "app.bootstrap.admin-password=StrongAdminPassword123!"
})
class EditorialAndSyncIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Test
    void fullEditorialWorkflowAndIncrementalSync() throws Exception {
        // 1. Mobile user registration cannot access admin endpoints
        String registerJson = objectMapper.writeValueAsString(Map.of(
                "email", "user1@freselama.org",
                "password", "Password123!",
                "fullName", "Mobile User",
                "preferredLanguage", "am"
        ));
        MvcResult regResult = mockMvc.perform(post("/api/v1/auth/register")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(registerJson))
                .andExpect(status().isCreated())
                .andReturn();
        String userToken = objectMapper.readTree(regResult.getResponse().getContentAsString())
                .get("accessToken").asText();

        mockMvc.perform(get("/api/v1/admin/mezmurs")
                        .header("Authorization", "Bearer " + userToken))
                .andExpect(status().isForbidden());

        // 2. Super Admin login
        String loginJson = objectMapper.writeValueAsString(Map.of(
                "email", "superadmin@freselama.org",
                "password", "StrongAdminPassword123!"
        ));
        MvcResult loginRes = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(loginJson))
                .andExpect(status().isOk())
                .andReturn();
        String adminToken = objectMapper.readTree(loginRes.getResponse().getContentAsString())
                .get("accessToken").asText();

        // 3. Create multilingual Mezmur draft
        String createPayload = objectMapper.writeValueAsString(Map.of(
                "slug", "sibhat-le-ab",
                "primaryTitle", "ስብሐት ለአብ",
                "categoryId", "44444444-4444-4444-4444-444444444401",
                "sourceAttribution", "Traditional EOTC",
                "canCopyShare", true,
                "featured", true,
                "renditions", List.of(
                        Map.of(
                                "languageCode", "am",
                                "renditionType", "ORIGINAL",
                                "title", "ስብሐት ለአብ",
                                "verified", true,
                                "sections", List.of(
                                        Map.of("sectionNumber", 1, "sectionType", "VERSE",
                                                "textContent", "ስብሐት ለአብ ስብሐት ለወልድ ስብሐት ለመንፈስ ቅዱስ", "displayOrder", 1)
                                )
                        ),
                        Map.of(
                                "languageCode", "en",
                                "renditionType", "TRANSLATION",
                                "title", "Glory to the Father",
                                "verified", true,
                                "sections", List.of(
                                        Map.of("sectionNumber", 1, "sectionType", "VERSE",
                                                "textContent", "Glory to the Father, Glory to the Son, Glory to the Holy Spirit", "displayOrder", 1)
                                )
                        )
                )
        ));

        MvcResult createdRes = mockMvc.perform(post("/api/v1/admin/mezmurs")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(createPayload))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.workflowStatus").value("DRAFT"))
                .andReturn();

        String mezmurId = objectMapper.readTree(createdRes.getResponse().getContentAsString())
                .get("id").asText();

        // Draft must not be visible in public catalog yet
        mockMvc.perform(get("/api/v1/mezmurs/" + mezmurId))
                .andExpect(status().isNotFound());

        // 4. Cannot publish directly from DRAFT
        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/publish")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isUnprocessableEntity());

        // 5. Submit -> Start Review -> Approve -> Publish
        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/submit-review")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.workflowStatus").value("SUBMITTED_FOR_REVIEW"));

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/start-review")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.workflowStatus").value("UNDER_REVIEW"));

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/approve")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.workflowStatus").value("APPROVED"));

        // Capture baseline sync cursor before publishing
        MvcResult baseManifest = mockMvc.perform(get("/api/v1/sync/manifest"))
                .andExpect(status().isOk())
                .andReturn();
        long baselineCursor = objectMapper.readTree(baseManifest.getResponse().getContentAsString())
                .get("latestCursor").asLong();

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/publish")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.workflowStatus").value("PUBLISHED"))
                .andExpect(jsonPath("$.currentVersion").value(1));

        // 6. Verify sync cursor and change event
        MvcResult syncRes = mockMvc.perform(get("/api/v1/sync/changes?after=" + baselineCursor + "&limit=50")
                        .header("X-Device-Id", "test-device-01"))
                .andExpect(status().isOk())
                .andReturn();

        JsonNode syncJson = objectMapper.readTree(syncRes.getResponse().getContentAsString());
        assertThat(syncJson.get("changes").size()).isEqualTo(1);
        long cursor1 = syncJson.get("nextCursor").asLong();
        assertThat(cursor1).isGreaterThan(baselineCursor);

        // Idempotent incremental poll returns 0 changes
        mockMvc.perform(get("/api/v1/sync/changes?after=" + cursor1 + "&limit=50"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.changes.length()").value(0));

        // 7. Verify immutable revision history exists
        mockMvc.perform(get("/api/v1/admin/mezmurs/" + mezmurId + "/revisions")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(1));

        // 8. Tombstone emit on unpublish/delete
        mockMvc.perform(delete("/api/v1/admin/mezmurs/" + mezmurId)
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isNoContent());

        mockMvc.perform(get("/api/v1/sync/changes?after=" + cursor1 + "&limit=50"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.changes.length()").value(1))
                .andExpect(jsonPath("$.changes[0].eventType").value("TOMBSTONE"));
    }
}
