"use client";

import React, { useEffect, useState } from "react";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { CategoryDto } from "@/types/api";

export default function CategoriesPage() {
  const [categories, setCategories] = useState<CategoryDto[]>([]);
  const [name, setName] = useState("");
  const [nativeName, setNativeName] = useState("");
  const [slug, setSlug] = useState("");
  const [description, setDescription] = useState("");
  const [error, setError] = useState<string | null>(null);

  async function load() {
    const list = await api.listCategories();
    setCategories(list);
  }

  useEffect(() => {
    load().catch(() => null);
  }, []);

  async function handleCreate(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    try {
      await api.createCategory({
        slug:
          slug.trim() ||
          name
            .trim()
            .toLowerCase()
            .replace(/[^a-z0-9]+/g, "-"),
        name: name.trim(),
        nativeName: nativeName.trim(),
        description: description.trim() || null,
        displayOrder: categories.length + 1,
        active: true,
      });
      setName("");
      setNativeName("");
      setSlug("");
      setDescription("");
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to create category");
    }
  }

  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-6">
        <div>
          <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
            Category Management
          </h1>
          <p className="text-sm text-[var(--text-muted)]">
            Configure Mezmur categories, localized Ge&apos;ez/Amharic titles, and display order.
          </p>
        </div>

        <form
          onSubmit={handleCreate}
          className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-3"
        >
          <h2 className="font-semibold text-base">Create New Category</h2>
          {error && (
            <div className="p-2.5 rounded bg-[#B95135]/10 text-[#B95135] text-xs">
              {error}
            </div>
          )}
          <div className="grid grid-cols-1 md:grid-cols-3 gap-3">
            <input
              required
              value={nativeName}
              onChange={(e) => setNativeName(e.target.value)}
              placeholder="Localized Name (e.g., ምስጋና)"
              className="px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
            />
            <input
              required
              value={name}
              onChange={(e) => setName(e.target.value)}
              placeholder="English Name"
              className="px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
            />
            <input
              value={slug}
              onChange={(e) => setSlug(e.target.value)}
              placeholder="Slug (auto if blank)"
              className="px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
            />
          </div>
          <input
            value={description}
            onChange={(e) => setDescription(e.target.value)}
            placeholder="Description (optional)"
            className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
          />
          <button
            type="submit"
            className="px-4 py-2 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold cursor-pointer"
          >
            Add Category
          </button>
        </form>

        <div className="bg-white border border-[var(--border-sand)] rounded-xl overflow-hidden">
          <table className="w-full text-left text-sm">
            <thead className="bg-[var(--surface-parchment)] text-xs uppercase">
              <tr>
                <th className="px-4 py-3">Order</th>
                <th className="px-4 py-3">Localized</th>
                <th className="px-4 py-3">English Name</th>
                <th className="px-4 py-3">Slug</th>
                <th className="px-4 py-3">Status</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[var(--border-sand)]">
              {categories.map((c) => (
                <tr key={c.id}>
                  <td className="px-4 py-3">{c.displayOrder}</td>
                  <td className="px-4 py-3 font-medium">{c.nativeName}</td>
                  <td className="px-4 py-3">{c.name}</td>
                  <td className="px-4 py-3 text-xs text-[var(--text-muted)]">
                    {c.slug}
                  </td>
                  <td className="px-4 py-3">
                    {c.active ? "Active" : "Inactive"}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </AdminShell>
  );
}
