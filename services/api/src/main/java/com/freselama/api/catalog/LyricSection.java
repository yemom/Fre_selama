package com.freselama.api.catalog;

import jakarta.persistence.*;
import java.util.UUID;

@Entity
@Table(name = "lyric_sections")
public class LyricSection {
    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "rendition_id")
    private MezmurRendition rendition;

    @Column(name = "section_number", nullable = false)
    private int sectionNumber;

    @Enumerated(EnumType.STRING)
    @Column(name = "section_type", nullable = false, length = 32)
    private SectionType sectionType = SectionType.VERSE;

    @Column(name = "text_content", nullable = false, columnDefinition = "TEXT")
    private String textContent;

    @Column(name = "display_order", nullable = false)
    private int displayOrder;

    protected LyricSection() {}

    public LyricSection(MezmurRendition rendition, int sectionNumber, SectionType sectionType, String textContent, int displayOrder) {
        this.id = UUID.randomUUID();
        this.rendition = rendition;
        this.sectionNumber = sectionNumber;
        this.sectionType = sectionType != null ? sectionType : SectionType.VERSE;
        this.textContent = textContent;
        this.displayOrder = displayOrder;
    }

    public UUID getId() { return id; }
    public MezmurRendition getRendition() { return rendition; }
    public int getSectionNumber() { return sectionNumber; }
    public SectionType getSectionType() { return sectionType; }
    public String getTextContent() { return textContent; }
    public int getDisplayOrder() { return displayOrder; }
}
