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
        "app.bootstrap.admin-email=admin2@freselama.org",
        "app.bootstrap.admin-password=StrongAdminPassword123!"
})
class CatalogWorkflowAndSecurityTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Test
    void albumCategoryHierarchyAndWorkflowChangesRequestedWithdraw() throws Exception {
        String loginRes = mockMvc.perform(post("/api/v1/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "email", "admin2@freselama.org",
                                "password", "StrongAdminPassword123!"
                        ))))
                .andExpect(status().isOk())
                .andReturn().getResponse().getContentAsString();
        JsonNode authNode = objectMapper.readTree(loginRes);
        String adminToken = authNode.get("accessToken").asText();
        String refreshToken = authNode.get("refreshToken").asText();

        // Refresh token rotation: old token cannot be reused
        mockMvc.perform(post("/api/v1/auth/refresh")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", refreshToken))))
                .andExpect(status().isOk());

        mockMvc.perform(post("/api/v1/auth/refresh")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("refreshToken", refreshToken))))
                .andExpect(status().isUnauthorized());

        // Create Artist & Album
        String artistRes = mockMvc.perform(post("/api/v1/admin/artists")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "name", "Synthetic Zemari",
                                "nativeName", "ዘማሪ",
                                "primaryLanguage", "am",
                                "active", true
                        ))))
                .andExpect(status().isCreated())
                .andReturn().getResponse().getContentAsString();
        String artistId = objectMapper.readTree(artistRes).get("id").asText();

        String albumRes = mockMvc.perform(post("/api/v1/admin/albums")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "title", "Synthetic Hymn Collection",
                                "releaseYear", 2025,
                                "artistId", artistId,
                                "active", true
                        ))))
                .andExpect(status().isCreated())
                .andReturn().getResponse().getContentAsString();
        String albumId = objectMapper.readTree(albumRes).get("id").asText();

        // Public album endpoints work
        mockMvc.perform(get("/api/v1/albums/" + albumId))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.title").value("Synthetic Hymn Collection"));

        // Create Mezmur with REFRAIN section type, request-changes, resubmit, publish, then withdraw
        String mezmurRes = mockMvc.perform(post("/api/v1/admin/mezmurs")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "slug", "synthetic-refrain-mezmur",
                                "primaryTitle", "የሙከራ መዝሙር",
                                "alternativeTitle", "Synthetic Test Mezmur",
                                "albumId", albumId,
                                "canCopyShare", true,
                                "featured", false,
                                "renditions", List.of(Map.of(
                                        "languageCode", "am",
                                        "renditionType", "ORIGINAL",
                                        "title", "የሙከራ መዝሙር",
                                        "verified", true,
                                        "sections", List.of(Map.of(
                                                "sectionNumber", 1,
                                                "sectionType", "REFRAIN",
                                                "textContent", "የሙከራ ግጥም መስመር",
                                                "displayOrder", 1
                                        ))
                                ))
                        ))))
                .andExpect(status().isCreated())
                .andReturn().getResponse().getContentAsString();
        String mezmurId = objectMapper.readTree(mezmurRes).get("id").asText();

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/submit-review")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk());

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/request-changes")
                        .header("Authorization", "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("reason", "Check orthography"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.workflowStatus").value("CHANGES_REQUESTED"));

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/submit-review")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk());

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/approve")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk());

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/publish")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.workflowStatus").value("PUBLISHED"));

        // Public lyrics search
        mockMvc.perform(get("/api/v1/lyrics/search?q=የሙከራ"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.items.length()").value(1));

        // Withdraw emits TOMBSTONE
        MvcResult beforeWithdraw = mockMvc.perform(get("/api/v1/sync/manifest")).andReturn();
        long cursorBefore = objectMapper.readTree(beforeWithdraw.getResponse().getContentAsString())
                .get("latestCursor").asLong();

        mockMvc.perform(post("/api/v1/admin/mezmurs/" + mezmurId + "/withdraw")
                        .header("Authorization", "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.workflowStatus").value("WITHDRAWN"));

        MvcResult afterWithdraw = mockMvc.perform(get("/api/v1/sync/changes?after=" + cursorBefore))
                .andExpect(status().isOk())
                .andReturn();
        JsonNode changes = objectMapper.readTree(afterWithdraw.getResponse().getContentAsString()).get("changes");
        assertThat(changes.size()).isEqualTo(1);
        assertThat(changes.get(0).get("eventType").asText()).isEqualTo("TOMBSTONE");
    }
}
