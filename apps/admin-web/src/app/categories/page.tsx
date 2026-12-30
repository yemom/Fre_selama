"use client";

import React, { useEffect, useState } from "react";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { CategoryDto } from "@/types/api";

export default function CategoriesPage() {
  const [categories, setCategories] = useState<CategoryDto[]>([]);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [name, setName] = useState("");
  const [nativeName, setNativeName] = useState("");
  const [slug, setSlug] = useState("");
  const [description, setDescription] = useState("");
  const [displayOrder, setDisplayOrder] = useState(1);
  const [active, setActive] = useState(true);
  const [error, setError] = useState<string | null>(null);

  async function load() {
    const list = await api.listCategories();
    setCategories(list);
  }

  useEffect(() => {
    load().catch(() => null);
  }, []);

  function resetForm() {
    setEditingId(null);
    setName("");
    setNativeName("");
    setSlug("");
    setDescription("");
    setDisplayOrder(categories.length + 1);
    setActive(true);
  }

  function startEdit(c: CategoryDto) {
    setError(null);
    setEditingId(c.id);
    setNativeName(c.nativeName);
    setName(c.name);
    setSlug(c.slug);
    setDescription(c.description || "");
    setDisplayOrder(c.displayOrder);
    setActive(c.active);
  }

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    const payload = {
      slug:
        slug.trim() ||
        name
          .trim()
          .toLowerCase()
          .replace(/[^a-z0-9]+/g, "-") ||
        `cat-${Date.now()}`,
      name: name.trim(),
      nativeName: nativeName.trim(),
      description: description.trim() || null,
      displayOrder: editingId ? displayOrder : categories.length + 1,
      active: editingId ? active : true,
    };
    try {
      if (editingId) {
        await api.updateCategory(editingId, payload);
      } else {
        await api.createCategory(payload);
      }
      resetForm();
      await load();
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : editingId
          ? "Failed to update category"
          : "Failed to create category"
      );
    }
  }

  async function handleDelete(c: CategoryDto) {
    if (!window.confirm(`Delete category "${c.nativeName} (${c.name})"?`)) {
      return;
    }
    setError(null);
    try {
      await api.deleteCategory(c.id);
      if (editingId === c.id) resetForm();
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to delete category");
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
          onSubmit={handleSubmit}
          className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-3"
        >
          <div className="flex items-center justify-between">
            <h2 className="font-semibold text-base">
              {editingId ? "Edit Category" : "Create New Category"}
            </h2>
            {editingId && (
              <button
                type="button"
                onClick={resetForm}
                className="text-xs font-semibold text-[var(--text-muted)] hover:underline cursor-pointer"
              >
                Cancel Edit
              </button>
            )}
          </div>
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
          {editingId && (
            <div className="flex flex-wrap items-center gap-4 text-sm">
              <label className="flex items-center gap-2">
                <span className="text-xs text-[var(--text-muted)]">Order:</span>
                <input
                  type="number"
                  min={1}
                  value={displayOrder}
                  onChange={(e) => setDisplayOrder(Number(e.target.value) || 1)}
                  className="w-20 px-2 py-1 rounded border border-[var(--border-sand)] text-sm"
                />
              </label>
              <label className="flex items-center gap-2 cursor-pointer">
                <input
                  type="checkbox"
                  checked={active}
                  onChange={(e) => setActive(e.target.checked)}
                />
                <span className="text-xs font-medium">Active</span>
              </label>
            </div>
          )}
          <button
            type="submit"
            className="px-4 py-2 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold cursor-pointer"
          >
            {editingId ? "Save Category Changes" : "Add Category"}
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
                <th className="px-4 py-3 text-right">Actions</th>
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
                  <td className="px-4 py-3 text-right space-x-3">
                    <button
                      type="button"
                      onClick={() => startEdit(c)}
                      className="text-xs font-semibold text-[var(--manuscript-indigo)] hover:underline cursor-pointer"
                    >
                      Edit
                    </button>
                    <button
                      type="button"
                      onClick={() => handleDelete(c)}
                      className="text-xs font-semibold text-[#B95135] hover:underline cursor-pointer"
                    >
                      Delete
                    </button>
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
