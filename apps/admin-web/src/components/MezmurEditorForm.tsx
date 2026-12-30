"use client";

import React, { useEffect, useState } from "react";
import Image from "next/image";
import { useRouter } from "next/navigation";
import { api, getStoredUser } from "@/services/apiClient";
import type {
  ArtistDto,
  CategoryDto,
  LanguageDto,
  MezmurDetailDto,
  RenditionDto,
  RenditionType,
  SectionType,
} from "@/types/api";
import { ArrowDown, ArrowUp, Plus, Trash2 } from "lucide-react";

const SECTION_TYPES: SectionType[] = [
  "INTRO",
  "VERSE",
  "CHORUS",
  "REFRAIN",
  "RESPONSE",
  "BRIDGE",
  "DOXOLOGY",
  "OUTRO",
  "OTHER",
];
const RENDITION_TYPES: RenditionType[] = [
  "ORIGINAL",
  "TRANSLATION",
  "TRANSLITERATION",
];

interface Props {
  initial?: MezmurDetailDto;
  onSaved?: (saved: MezmurDetailDto) => void;
}

export function MezmurEditorForm({ initial, onSaved }: Props) {
  const router = useRouter();
  const [languages, setLanguages] = useState<LanguageDto[]>([]);
  const [categories, setCategories] = useState<CategoryDto[]>([]);
  const [artists, setArtists] = useState<ArtistDto[]>([]);

  const [primaryTitle, setPrimaryTitle] = useState(initial?.primaryTitle ?? "");
  const [alternativeTitle, setAlternativeTitle] = useState(initial?.alternativeTitle ?? "");
  const [description, setDescription] = useState(initial?.description ?? "");
  const [slug, setSlug] = useState(initial?.slug ?? "");
  const [categoryId, setCategoryId] = useState(initial?.category?.id ?? "");
  const [selectedArtistId, setSelectedArtistId] = useState(
    initial?.artists?.[0]?.artistId ?? ""
  );
  const [sourceAttribution, setSourceAttribution] = useState(
    initial?.sourceAttribution ?? ""
  );
  const [copyrightNote, setCopyrightNote] = useState(
    initial?.copyrightNote ?? ""
  );
  const [canCopyShare, setCanCopyShare] = useState(
    initial?.canCopyShare ?? true
  );
  const [featured, setFeatured] = useState(initial?.featured ?? false);

  const [renditions, setRenditions] = useState<RenditionDto[]>(
    initial?.renditions?.length
      ? initial.renditions
      : [
          {
            languageCode: "am",
            renditionType: "ORIGINAL",
            title: "",
            subtitle: "",
            verified: false,
            sections: [
              {
                sectionNumber: 1,
                sectionType: "VERSE",
                textContent: "",
                displayOrder: 1,
              },
            ],
          },
        ]
  );

  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [step, setStep] = useState(0);
  const [previewRenditionIndex, setPreviewRenditionIndex] = useState(0);
  const [categoryFormOpen, setCategoryFormOpen] = useState(false);
  const [newCategoryNative, setNewCategoryNative] = useState("");
  const [newCategoryName, setNewCategoryName] = useState("");
  const [newCategorySlug, setNewCategorySlug] = useState("");
  const [creatingCategory, setCreatingCategory] = useState(false);
  const [canManageTaxonomy, setCanManageTaxonomy] = useState(false);
  const [canPublish, setCanPublish] = useState(false);

  useEffect(() => {
    const user = getStoredUser();
    setCanManageTaxonomy(user?.roles.includes("SUPER_ADMIN") === true || user?.permissions.includes("TAXONOMY_MANAGE") === true);
    setCanPublish(user?.roles.includes("SUPER_ADMIN") === true || user?.permissions.includes("MEZMUR_PUBLISH") === true);
    Promise.all([
      api.listLanguages(),
      api.listCategories(),
      api.listArtists(),
    ]).then(([langs, cats, arts]) => {
      setLanguages(langs.filter((language) => language.active));
      setCategories(cats.filter((category) => category.active));
      setArtists(arts.filter((artist) => artist.active));
    }).catch((err: unknown) => setError(err instanceof Error ? err.message : "Could not load publishing data"));
  }, []);

  async function createCategory() {
    setCreatingCategory(true);
    setError(null);
    try {
      const category = await api.createCategory({
        slug: newCategorySlug.trim(),
        name: newCategoryName.trim(),
        nativeName: newCategoryNative.trim(),
        displayOrder: categories.length + 1,
        active: true,
      });
      setCategories((current) => [...current, category]);
      setCategoryId(category.id);
      setCategoryFormOpen(false);
      setNewCategoryNative("");
      setNewCategoryName("");
      setNewCategorySlug("");
    } catch (err) {
      setError(err instanceof Error ? err.message : "Could not create category");
    } finally {
      setCreatingCategory(false);
    }
  }

  function addRendition() {
    setRenditions((prev) => [
      ...prev,
      {
        languageCode: "en",
        renditionType: "TRANSLATION",
        title: primaryTitle || "",
        subtitle: "",
        verified: false,
        sections: [
          {
            sectionNumber: 1,
            sectionType: "VERSE",
            textContent: "",
            displayOrder: 1,
          },
        ],
      },
    ]);
  }

  function addSection(rIdx: number) {
    setRenditions((prev) =>
      prev.map((r, i) => {
        if (i !== rIdx) return r;
        const nextNum = r.sections.length + 1;
        return {
          ...r,
          sections: [
            ...r.sections,
            {
              sectionNumber: nextNum,
              sectionType: "VERSE",
              textContent: "",
              displayOrder: nextNum,
            },
          ],
        };
      })
    );
  }

  function removeSection(rIdx: number, sIdx: number) {
    setRenditions((prev) =>
      prev.map((r, i) => {
        if (i !== rIdx) return r;
        const filtered = r.sections
          .filter((_, idx) => idx !== sIdx)
          .map((s, idx) => ({
            ...s,
            sectionNumber: idx + 1,
            displayOrder: idx + 1,
          }));
        return { ...r, sections: filtered };
      })
    );
  }

  function moveSection(rIdx: number, sIdx: number, direction: -1 | 1) {
    setRenditions((prev) => prev.map((rendition, index) => {
      if (index !== rIdx) return rendition;
      const target = sIdx + direction;
      if (target < 0 || target >= rendition.sections.length) return rendition;
      const sections = [...rendition.sections];
      [sections[sIdx], sections[target]] = [sections[target], sections[sIdx]];
      return { ...rendition, sections: sections.map((section, order) => ({ ...section, sectionNumber: order + 1, displayOrder: order + 1 })) };
    }));
  }

  function continueStep() {
    setError(null);
    if (step === 0 && !categoryId) return setError("Select or create a category before continuing.");
    if (step === 0 && !primaryTitle.trim()) return setError("Enter the primary Mezmur title before continuing.");
    if (step === 1 && renditions.some((r) => r.sections.length === 0 || r.sections.some((section) => !section.textContent.trim()))) {
      return setError("Each language rendition needs non-empty lyric sections before preview.");
    }
    setStep((current) => Math.min(2, current + 1));
  }

  async function saveMezmur(publishNow: boolean) {
    setError(null);
    if (!primaryTitle.trim()) return setError("Enter a Mezmur title first.");
    if (!categoryId) return setError("Choose a category before saving this Mezmur.");
    if (renditions.length === 0 || renditions.some((r) => r.sections.length === 0 || r.sections.some((section) => !section.textContent.trim()))) {
      return setError("Add at least one non-empty lyric section to every rendition.");
    }
    setSaving(true);
    const payload = {
      slug:
        slug.trim() ||
        primaryTitle
          .trim()
          .toLowerCase()
          .replace(/[^a-z0-9]+/g, "-")
          .replace(/(^-|-$)/g, "") ||
        `mezmur-${Date.now()}`,
      primaryTitle,
      alternativeTitle: alternativeTitle || null,
      description: description || null,
      categoryId: categoryId || null,
      sourceAttribution: sourceAttribution || null,
      copyrightNote: copyrightNote || null,
      canCopyShare,
      featured,
      artists: selectedArtistId
        ? [{ artistId: selectedArtistId, roleLabel: "ZEMARI" }]
        : [],
      renditions: renditions.map((r) => ({
        ...r,
        title: r.title.trim() || primaryTitle.trim(),
      })),
    };

    try {
      let saved = initial
        ? await api.updateMezmur(initial.id, payload)
        : await api.createMezmur(payload);

      if (publishNow && canPublish) {
        if (saved.workflowStatus === "DRAFT" || saved.workflowStatus === "CHANGES_REQUESTED") {
          saved = await api.submitReview(saved.id);
        }
        if (saved.workflowStatus === "SUBMITTED_FOR_REVIEW") {
          saved = await api.startReview(saved.id);
        }
        if (saved.workflowStatus === "UNDER_REVIEW") {
          saved = await api.approveMezmur(saved.id);
        }
        if (saved.workflowStatus === "APPROVED") {
          saved = await api.publishMezmur(saved.id, initial ? "Updated and published by Super Admin" : "Initial publication");
        }
      }

      if (onSaved) {
        onSaved(saved);
      } else {
        router.push(`/mezmurs/${saved.id}`);
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to save Mezmur");
    } finally {
      setSaving(false);
    }
  }

  async function handleSave(e: React.FormEvent) {
    e.preventDefault();
    await saveMezmur(canPublish);
  }

  const previewRendition = renditions[Math.min(previewRenditionIndex, Math.max(0, renditions.length - 1))];
  const selectedCategory = categories.find((category) => category.id === categoryId);
  const selectedArtist = artists.find((artist) => artist.id === selectedArtistId);

  return (
    <form onSubmit={handleSave} className="space-y-6">
      {error && (
        <div className="p-3 rounded-lg bg-[#B95135]/10 border border-[#B95135]/30 text-[#B95135] text-sm">
          {error}
        </div>
      )}

      <ol className="grid grid-cols-3 gap-2" aria-label="Publishing steps">
        {["Category & details", "Lyrics & languages", "Preview & save"].map((label, index) => (
          <li key={label}>
            <button type="button" onClick={() => setStep(index)} className={`w-full rounded-xl border px-3 py-3 text-left text-xs sm:text-sm ${step === index ? "border-[var(--manuscript-indigo)] bg-[var(--manuscript-indigo)] text-white" : "border-[var(--border-sand)] bg-white text-[var(--text-muted)]"}`}>
              <span className="block text-[10px] uppercase tracking-wider opacity-70">Step {index + 1}</span>
              <span className="font-semibold">{label}</span>
            </button>
          </li>
        ))}
      </ol>

      {step === 0 && <div className="bg-white border border-[var(--border-sand)] rounded-xl p-6 space-y-4">
        <h2 className="font-semibold text-lg text-[var(--manuscript-indigo)]">
          Step 1 · Category and Mezmur information
        </h2>
        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label className="block text-xs font-medium mb-1">
              Primary Title *
            </label>
            <input
              required
              value={primaryTitle}
              onChange={(e) => setPrimaryTitle(e.target.value)}
              placeholder="e.g., ስብሐት ለአብ"
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)]"
            />
          </div>
          <div>
            <label className="block text-xs font-medium mb-1">Slug *</label>
            <input
              required
              value={slug}
              onChange={(e) => setSlug(e.target.value)}
              placeholder="sibhat-le-ab"
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)]"
            />
          </div>
          <div>
            <label className="block text-xs font-medium mb-1">Category *</label>
            <select
              required
              value={categoryId}
              onChange={(e) => setCategoryId(e.target.value)}
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] bg-white"
            >
              <option value="">Select category...</option>
              {categories.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.nativeName} — {c.name}
                </option>
              ))}
            </select>
            {canManageTaxonomy && <button type="button" onClick={() => setCategoryFormOpen((open) => !open)} className="mt-2 text-xs font-semibold text-[var(--manuscript-indigo)] hover:underline">
              {categoryFormOpen ? "Close quick category form" : "+ Create category"}
            </button>}
            {categoryFormOpen && <div className="mt-3 rounded-lg border border-[var(--border-sand)] bg-[var(--bg-parchment)]/60 p-3 grid gap-2 sm:grid-cols-2">
              <input required value={newCategoryNative} onChange={(e) => setNewCategoryNative(e.target.value)} placeholder="Native name · ምስጋና" className="px-3 py-2 rounded-lg border border-[var(--border-sand)]" />
              <input required value={newCategoryName} onChange={(e) => { const value = e.target.value; setNewCategoryName(value); setNewCategorySlug(value.toLowerCase().trim().replace(/[^a-z0-9]+/g, "-").replace(/(^-|-$)/g, "")); }} placeholder="English name · Praise" className="px-3 py-2 rounded-lg border border-[var(--border-sand)]" />
              <input required value={newCategorySlug} onChange={(e) => setNewCategorySlug(e.target.value)} placeholder="URL slug · praise" className="px-3 py-2 rounded-lg border border-[var(--border-sand)] sm:col-span-2" />
              <button disabled={creatingCategory || !newCategoryNative.trim() || !newCategoryName.trim() || !newCategorySlug.trim()} type="button" onClick={createCategory} className="rounded-lg bg-[var(--manuscript-indigo)] px-3 py-2 text-xs font-semibold text-white disabled:opacity-50">{creatingCategory ? "Creating…" : "Create and select category"}</button>
            </div>}
          </div>
          <div>
            <label className="block text-xs font-medium mb-1">Alternative title</label>
            <input value={alternativeTitle} onChange={(e) => setAlternativeTitle(e.target.value)} placeholder="Optional title or spelling" className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)]" />
          </div>
          <div>
            <label className="block text-xs font-medium mb-1">Description</label>
            <textarea rows={3} value={description} onChange={(e) => setDescription(e.target.value)} placeholder="Context for editors and readers" className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)]" />
          </div>
          <div>
            <label className="block text-xs font-medium mb-1">
              Zemari / Artist
            </label>
            <select
              value={selectedArtistId}
              onChange={(e) => setSelectedArtistId(e.target.value)}
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] bg-white"
            >
              <option value="">Select artist (optional)...</option>
              {artists.map((a) => (
                <option key={a.id} value={a.id}>
                  {a.nativeName ? `${a.nativeName} (${a.name})` : a.name}
                </option>
              ))}
            </select>
          </div>
          <div>
            <label className="block text-xs font-medium mb-1">
              Source Attribution
            </label>
            <input
              value={sourceAttribution}
              onChange={(e) => setSourceAttribution(e.target.value)}
              placeholder="e.g., Traditional EOTC Hymnbook"
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)]"
            />
          </div>
          <div>
            <label className="block text-xs font-medium mb-1">
              Copyright / Rights Note
            </label>
            <input
              value={copyrightNote}
              onChange={(e) => setCopyrightNote(e.target.value)}
              placeholder="Permitted for non-commercial liturgical reading"
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)]"
            />
          </div>
        </div>
        <div className="flex flex-wrap gap-6 pt-2">
          <label className="flex items-center gap-2 text-sm">
            <input
              type="checkbox"
              checked={canCopyShare}
              onChange={(e) => setCanCopyShare(e.target.checked)}
            />
            Allow copy & share in mobile reader
          </label>
          <label className="flex items-center gap-2 text-sm">
            <input
              type="checkbox"
              checked={featured}
              onChange={(e) => setFeatured(e.target.checked)}
            />
            Featured on Home screen
          </label>
        </div>
      </div>}

      {/* Multilingual Renditions */}
      {step === 1 && <div className="space-y-4">
        <div className="flex items-center justify-between">
          <h2 className="font-semibold text-lg text-[var(--manuscript-indigo)]">
            Language Renditions & Lyric Sections
          </h2>
          <button
            type="button"
            onClick={addRendition}
            className="flex items-center gap-1.5 px-3 py-1.5 rounded-lg border border-[var(--manuscript-indigo)] text-[var(--manuscript-indigo)] text-xs font-semibold hover:bg-[var(--manuscript-indigo)]/5 cursor-pointer"
          >
            <Plus className="w-4 h-4" />
            Add Language Rendition
          </button>
        </div>

        {renditions.map((r, rIdx) => (
          <div
            key={rIdx}
            className="bg-white border border-[var(--border-sand)] rounded-xl p-6 space-y-4"
          >
            <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[var(--border-sand)] pb-3">
              <div className="flex flex-wrap gap-3">
                <select
                  value={r.languageCode}
                  onChange={(e) =>
                    setRenditions((prev) =>
                      prev.map((item, i) =>
                        i === rIdx
                          ? { ...item, languageCode: e.target.value }
                          : item
                      )
                    )
                  }
                  className="px-3 py-1.5 rounded-lg border border-[var(--border-sand)] bg-white text-sm"
                >
                  {languages.map((l) => (
                    <option key={l.code} value={l.code}>
                      {l.nativeName} ({l.name})
                    </option>
                  ))}
                </select>
                <select
                  value={r.renditionType}
                  onChange={(e) =>
                    setRenditions((prev) =>
                      prev.map((item, i) =>
                        i === rIdx
                          ? {
                              ...item,
                              renditionType: e.target.value as RenditionType,
                            }
                          : item
                      )
                    )
                  }
                  className="px-3 py-1.5 rounded-lg border border-[var(--border-sand)] bg-white text-sm"
                >
                  {RENDITION_TYPES.map((t) => (
                    <option key={t} value={t}>
                      {t}
                    </option>
                  ))}
                </select>
                <label className="flex items-center gap-1.5 text-xs">
                  <input
                    type="checkbox"
                    checked={r.verified}
                    onChange={(e) =>
                      setRenditions((prev) =>
                        prev.map((item, i) =>
                          i === rIdx
                            ? { ...item, verified: e.target.checked }
                            : item
                        )
                      )
                    }
                  />
                  Language Verified
                </label>
              </div>

              {renditions.length > 1 && (
                <button
                  type="button"
                  onClick={() =>
                    setRenditions((prev) => prev.filter((_, i) => i !== rIdx))
                  }
                  className="text-xs text-[#B95135] hover:underline cursor-pointer"
                >
                  Remove Rendition
                </button>
              )}
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
              <input
                required
                value={r.title}
                onChange={(e) =>
                  setRenditions((prev) =>
                    prev.map((item, i) =>
                      i === rIdx ? { ...item, title: e.target.value } : item
                    )
                  )
                }
                placeholder="Title in this language *"
                className="px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
              />
              <input
                value={r.subtitle ?? ""}
                onChange={(e) =>
                  setRenditions((prev) =>
                    prev.map((item, i) =>
                      i === rIdx ? { ...item, subtitle: e.target.value } : item
                    )
                  )
                }
                placeholder="Subtitle / liturgical note (optional)"
                className="px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
              />
            </div>

            <div className="space-y-3">
              {r.sections.map((s, sIdx) => (
                <div
                  key={sIdx}
                  className="p-3.5 rounded-lg bg-[var(--bg-parchment)]/70 border border-[var(--border-sand)] space-y-2"
                >
                  <div className="flex items-center justify-between gap-2">
                    <div className="flex items-center gap-2">
                      <span className="text-xs font-semibold text-[var(--text-muted)]">
                        Section {s.sectionNumber}
                      </span>
                      <select
                        value={s.sectionType}
                        onChange={(e) =>
                          setRenditions((prev) =>
                            prev.map((item, i) =>
                              i === rIdx
                                ? {
                                    ...item,
                                    sections: item.sections.map((sec, j) =>
                                      j === sIdx
                                        ? {
                                            ...sec,
                                            sectionType: e.target
                                              .value as SectionType,
                                          }
                                        : sec
                                    ),
                                  }
                                : item
                            )
                          )
                        }
                        className="px-2 py-1 rounded border border-[var(--border-sand)] bg-white text-xs"
                      >
                        {SECTION_TYPES.map((st) => (
                          <option key={st} value={st}>
                            {st}
                          </option>
                        ))}
                      </select>
                    </div>
                    <div className="flex items-center gap-1">
                      <button type="button" aria-label="Move section up" disabled={sIdx === 0} onClick={() => moveSection(rIdx, sIdx, -1)} className="rounded p-1 text-[var(--manuscript-indigo)] hover:bg-[var(--surface-parchment)] disabled:opacity-30"><ArrowUp className="h-3.5 w-3.5" /></button>
                      <button type="button" aria-label="Move section down" disabled={sIdx === r.sections.length - 1} onClick={() => moveSection(rIdx, sIdx, 1)} className="rounded p-1 text-[var(--manuscript-indigo)] hover:bg-[var(--surface-parchment)] disabled:opacity-30"><ArrowDown className="h-3.5 w-3.5" /></button>
                      {r.sections.length > 1 && (
                        <button type="button" aria-label="Remove section" onClick={() => removeSection(rIdx, sIdx)} className="text-[#B95135] p-1 hover:bg-[#B95135]/10 rounded cursor-pointer">
                          <Trash2 className="w-3.5 h-3.5" />
                        </button>
                      )}
                    </div>
                  </div>
                  <textarea
                    required
                    rows={3}
                    value={s.textContent}
                    onChange={(e) =>
                      setRenditions((prev) =>
                        prev.map((item, i) =>
                          i === rIdx
                            ? {
                                ...item,
                                sections: item.sections.map((sec, j) =>
                                  j === sIdx
                                    ? { ...sec, textContent: e.target.value }
                                    : sec
                                ),
                              }
                            : item
                        )
                      )
                    }
                    placeholder="Enter lyric lines..."
                    className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] bg-white text-sm leading-relaxed"
                  />
                </div>
              ))}

              <button
                type="button"
                onClick={() => addSection(rIdx)}
                className="text-xs font-medium text-[var(--manuscript-indigo)] hover:underline cursor-pointer"
              >
                + Add Lyric Section
              </button>
            </div>
          </div>
        ))}
      </div>}

      {step === 2 && <section className="rounded-xl border border-[var(--border-sand)] bg-[var(--surface-parchment)]/70 p-5 space-y-4">
        <div>
          <h2 className="text-lg font-semibold text-[var(--manuscript-indigo)]">Mobile reader preview</h2>
          <p className="mt-1 text-xs text-[var(--text-muted)]">Preview reflects the current draft. Save it before submitting for review.</p>
        </div>
        <div className="mx-auto w-full max-w-[390px] overflow-hidden rounded-[28px] border-[7px] border-[var(--deep-indigo)] bg-[var(--bg-parchment)] shadow-xl">
          <div className="flex items-center gap-3 bg-[var(--deep-indigo)] px-4 py-3 text-[var(--bg-parchment)]">
            <Image src="/branding/fre_selama_logo.webp" alt="Fre Selama emblem" width={34} height={34} className="rounded-full" /><div><div className="font-semibold">ፍሬ ሰላማ ሰ/ት ቤት</div><div className="text-[10px] opacity-75">DIGITAL MEZMUR BOOK</div></div>
          </div>
          <div className="space-y-4 p-5 text-[var(--text-charcoal)]">
            <div className="text-center">
              <div className="text-xs font-semibold uppercase tracking-wide text-[var(--vermilion)]">{selectedCategory?.nativeName || "Category"}</div>
              <h3 className="mt-2 text-xl font-bold text-[var(--deep-indigo)]">{primaryTitle || "Mezmur title"}</h3>
              {alternativeTitle && <p className="mt-1 text-xs text-[var(--text-muted)]">{alternativeTitle}</p>}
              {description && <p className="mt-2 text-sm text-[var(--text-muted)]">{description}</p>}
              {selectedArtist && <p className="mt-2 text-xs text-[var(--text-muted)]">{selectedArtist.nativeName || selectedArtist.name}</p>}
            </div>
            <div className="h-px bg-[var(--illuminated-gold)]" />
            {renditions.length > 1 && <div className="flex flex-wrap justify-center gap-1.5">
              {renditions.map((rendition, index) => <button key={`${rendition.languageCode}-${index}`} type="button" onClick={() => setPreviewRenditionIndex(index)} className={`rounded-full px-3 py-1.5 text-[10px] font-semibold ${previewRenditionIndex === index ? "bg-[var(--manuscript-indigo)] text-white" : "border border-[var(--border-sand)] bg-white text-[var(--text-muted)]"}`}>{languages.find((language) => language.code === rendition.languageCode)?.nativeName || rendition.languageCode} · {rendition.renditionType}</button>)}
            </div>}
            {previewRendition ? <div className="space-y-3">
                <div className="text-center text-[10px] font-semibold uppercase tracking-wider text-[var(--vermilion)]">{languages.find((language) => language.code === previewRendition.languageCode)?.nativeName || previewRendition.languageCode} · {previewRendition.renditionType}</div>
                {previewRendition.sections.map((section, sectionIndex) => (
                  <div key={`${section.displayOrder}-${sectionIndex}`} className="text-center">
                    <div className="mb-1 text-[10px] font-semibold uppercase tracking-wide text-[var(--text-muted)]">{section.sectionType} {section.sectionNumber}</div>
                    <p className="whitespace-pre-wrap font-serif text-base leading-[1.85]">{section.textContent || "Lyrics will appear here"}</p>
                  </div>
                ))}
              </div> : <p className="text-center text-sm text-[var(--text-muted)]">Add a language rendition to preview lyrics.</p>}
          </div>
        </div>
        <div className="text-center text-xs text-[var(--text-muted)]">Check the original language, section order, and each translation before saving.</div>
      </section>}

      <div className="flex items-center justify-between gap-3 border-t border-[var(--border-sand)] pt-4">
        <button type="button" disabled={step === 0} onClick={() => { setError(null); setStep((current) => Math.max(0, current - 1)); }} className="rounded-lg border border-[var(--border-sand)] px-4 py-2.5 text-sm font-medium text-[var(--text-charcoal)] disabled:opacity-40">Back</button>
        {step < 2 ? (
          <button type="button" onClick={continueStep} className="rounded-lg bg-[var(--manuscript-indigo)] px-5 py-2.5 text-sm font-semibold text-white hover:bg-[var(--deep-indigo)]">Continue</button>
        ) : (
          <div className="flex flex-wrap items-center gap-2.5">
            {canPublish && (
              <button
                type="button"
                disabled={saving}
                onClick={() => saveMezmur(false)}
                className="rounded-lg border border-[var(--border-sand)] bg-white px-4 py-2.5 text-sm font-medium text-[var(--text-charcoal)] hover:bg-[var(--surface-parchment)] disabled:opacity-60"
              >
                {saving ? "Saving…" : "Save as Draft"}
              </button>
            )}
            <button
              type="submit"
              disabled={saving}
              className="rounded-lg bg-[var(--manuscript-indigo)] px-5 py-2.5 text-sm font-semibold text-white hover:bg-[var(--deep-indigo)] disabled:opacity-60"
            >
              {saving
                ? canPublish
                  ? "Publishing…"
                  : "Saving…"
                : canPublish
                ? initial
                  ? "Save & Publish Mezmur"
                  : "Save & Post Mezmur"
                : initial
                ? "Save Draft Changes"
                : "Save Draft"}
            </button>
          </div>
        )}
      </div>
    </form>
  );
}


