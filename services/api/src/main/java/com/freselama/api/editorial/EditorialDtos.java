package com.freselama.api.editorial;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

import java.time.Instant;
import java.util.UUID;

public final class EditorialDtos {
    private EditorialDtos() {}

    public record RejectRequest(
            @NotBlank @Size(max = 1000) String reason
    ) {}

    public record PublishRequest(
            @Size(max = 500) String changeSummary
    ) {}

    public record RevisionDto(
            UUID id,
            UUID mezmurId,
            int revisionNumber,
            UUID authorId,
            UUID reviewerId,
            UUID publisherId,
            Instant publishedAt,
            String checksum,
            String changeSummary,
            String contentSnapshot
    ) {}

    public record CreateContributionRequest(
            UUID mezmurId,
            @NotBlank @Size(max = 255) String title,
            @NotBlank @Size(max = 16) String languageCode,
            @NotBlank String lyricText,
            @Size(max = 500) String sourceInfo
    ) {}

    public record ReviewContributionRequest(
            ContributionStatus status,
            String reviewNotes
    ) {}

    public record ContributionDto(
            UUID id,
            UUID submittedBy,
            UUID mezmurId,
            String title,
            String languageCode,
            String lyricText,
            String sourceInfo,
            ContributionStatus status,
            String reviewNotes,
            UUID reviewedBy,
            Instant createdAt,
            Instant updatedAt
    ) {}
}
