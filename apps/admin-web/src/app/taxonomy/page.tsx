"use client";

import React, { useEffect, useState } from "react";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { ArtistDto, CategoryDto, LanguageDto } from "@/types/api";

export default function TaxonomyPage() {
  const [categories, setCategories] = useState<CategoryDto[]>([]);
  const [languages, setLanguages] = useState<LanguageDto[]>([]);
  const [artists, setArtists] = useState<ArtistDto[]>([]);

  const [catName, setCatName] = useState("");
  const [catNative, setCatNative] = useState("");
  const [catSlug, setCatSlug] = useState("");

  const [artistName, setArtistName] = useState("");
  const [artistNative, setArtistNative] = useState("");

  async function load() {
    const [cats, langs, arts] = await Promise.all([
      api.listCategories(),
      api.listLanguages(),
      api.listArtists(),
    ]);
    setCategories(cats);
    setLanguages(langs);
    setArtists(arts);
  }

  useEffect(() => {
    load();
  }, []);

  async function addCategory(e: React.FormEvent) {
    e.preventDefault();
    await api.createCategory({
      slug: catSlug,
      name: catName,
      nativeName: catNative,
      displayOrder: categories.length + 1,
      active: true,
    });
    setCatName("");
    setCatNative("");
    setCatSlug("");
    await load();
  }

  async function addArtist(e: React.FormEvent) {
    e.preventDefault();
    await api.createArtist({
      name: artistName,
      nativeName: artistNative,
      active: true,
    });
    setArtistName("");
    setArtistNative("");
    await load();
  }

  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-6">
        <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
          Categories, Languages & Artists
        </h1>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
          {/* Categories */}
          <div className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-4">
            <h2 className="font-semibold text-lg">Categories</h2>
            <form onSubmit={addCategory} className="space-y-2">
              <input
                required
                value={catNative}
                onChange={(e) => setCatNative(e.target.value)}
                placeholder="Native name (e.g., ምስጋና)"
                className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
              />
              <div className="flex gap-2">
                <input
                  required
                  value={catName}
                  onChange={(e) => setCatName(e.target.value)}
                  placeholder="English name"
                  className="flex-1 px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
                />
                <input
                  required
                  value={catSlug}
                  onChange={(e) => setCatSlug(e.target.value)}
                  placeholder="slug"
                  className="w-32 px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
                />
              </div>
              <button
                type="submit"
                className="px-4 py-1.5 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold cursor-pointer"
              >
                Add Category
              </button>
            </form>
            <ul className="divide-y divide-[var(--border-sand)] text-sm">
              {categories.map((c) => (
                <li key={c.id} className="py-2 flex justify-between">
                  <span>
                    {c.nativeName} ({c.name})
                  </span>
                  <code className="text-xs text-[var(--text-muted)]">
                    {c.slug}
                  </code>
                </li>
              ))}
            </ul>
          </div>

          {/* Artists */}
          <div className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-4">
            <h2 className="font-semibold text-lg">Zemari / Artists</h2>
            <form onSubmit={addArtist} className="space-y-2">
              <input
                required
                value={artistNative}
                onChange={(e) => setArtistNative(e.target.value)}
                placeholder="Ethiopic name (e.g., ሊቀ መዘምራን...)"
                className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
              />
              <input
                required
                value={artistName}
                onChange={(e) => setArtistName(e.target.value)}
                placeholder="Latin name"
                className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
              />
              <button
                type="submit"
                className="px-4 py-1.5 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold cursor-pointer"
              >
                Add Artist
              </button>
            </form>
            <ul className="divide-y divide-[var(--border-sand)] text-sm">
              {artists.map((a) => (
                <li key={a.id} className="py-2">
                  {a.nativeName ? `${a.nativeName} — ${a.name}` : a.name}
                </li>
              ))}
            </ul>
          </div>
        </div>

        {/* Languages */}
        <div className="bg-white border border-[var(--border-sand)] rounded-xl p-5">
          <h2 className="font-semibold text-lg mb-3">Supported Languages</h2>
          <div className="grid grid-cols-2 sm:grid-cols-5 gap-3">
            {languages.map((l) => (
              <div
                key={l.id}
                className="p-3 rounded-lg bg-[var(--bg-parchment)] border border-[var(--border-sand)]"
              >
                <div className="font-semibold">{l.nativeName}</div>
                <div className="text-xs text-[var(--text-muted)]">
                  {l.name} ({l.code})
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    </AdminShell>
  );
}


