"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { AdminShell, StatusBadge } from "@/components/AdminShell";
import { api, getStoredUser } from "@/services/apiClient";
import type { MezmurSummaryDto, WorkflowStatus } from "@/types/api";

const STATUSES: (WorkflowStatus | "ALL")[] = [
  "ALL",
  "DRAFT",
  "SUBMITTED_FOR_REVIEW",
  "UNDER_REVIEW",
  "APPROVED",
  "PUBLISHED",
  "CHANGES_REQUESTED",
  "REJECTED",
  "WITHDRAWN",
];

export default function MezmursListPage() {
  const [statusFilter, setStatusFilter] = useState<WorkflowStatus | "ALL">("ALL");
  const [items, setItems] = useState<MezmurSummaryDto[]>([]);
  const [loading, setLoading] = useState(true);
  const [canCreate, setCanCreate] = useState(false);
  const [canDelete, setCanDelete] = useState(false);
  const [query, setQuery] = useState("");
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const user = getStoredUser();
    setCanCreate(user?.roles.includes("SUPER_ADMIN") === true || user?.permissions.includes("MEZMUR_CREATE") === true);
    setCanDelete(user?.roles.includes("SUPER_ADMIN") === true || user?.permissions.includes("MEZMUR_PUBLISH") === true);
  }, []);

  async function loadMezmurs() {
    setLoading(true);
    setError(null);
    try {
      const res = await api.listMezmurs(
        statusFilter === "ALL" ? undefined : statusFilter,
        0,
        50
      );
      setItems(res.items);
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to load Mezmurs");
    } finally {
      setLoading(false);
    }
  }

  useEffect(() => {
    loadMezmurs();
  }, [statusFilter]);

  async function handleDeleteMezmur(m: MezmurSummaryDto) {
    if (!window.confirm(`Delete / unpublish Mezmur "${m.primaryTitle}"?`)) {
      return;
    }
    setError(null);
    try {
      await api.deleteMezmur(m.id);
      await loadMezmurs();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to delete Mezmur");
    }
  }

  const visibleItems = items.filter((mezmur) => {
    const needle = query.trim().toLocaleLowerCase();
    if (!needle) return true;
    return [mezmur.primaryTitle, mezmur.slug, mezmur.category?.nativeName, mezmur.category?.name]
      .filter(Boolean)
      .some((value) => value!.toLocaleLowerCase().includes(needle));
  });

  return (
    <AdminShell>
      <div className="max-w-6xl mx-auto space-y-5">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div>
            <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
              Mezmur Library
            </h1>
            <p className="text-sm text-[var(--text-muted)]">
              Draft, review, approve, and publish multilingual Mezmur lyrics.
            </p>
          </div>
          {canCreate && <Link
            href="/mezmurs/new"
            className="px-4 py-2 rounded-lg bg-[var(--manuscript-indigo)] text-white text-sm font-semibold hover:bg-[var(--deep-indigo)]"
          >
            + Create Mezmur
          </Link>}
        </div>

        <div className="flex flex-wrap gap-2">
          {STATUSES.map((s) => (
            <button
              key={s}
              onClick={() => setStatusFilter(s)}
              className={`px-3 py-1.5 rounded-lg text-xs font-medium border transition-colors cursor-pointer ${
                statusFilter === s
                  ? "bg-[var(--manuscript-indigo)] text-white border-[var(--manuscript-indigo)]"
                  : "bg-white text-[var(--text-charcoal)] border-[var(--border-sand)] hover:bg-[var(--surface-parchment)]"
              }`}
            >
              {s.replaceAll("_", " ")}
            </button>
          ))}
        </div>

        <label className="block">
          <span className="mb-1 block text-xs font-semibold text-[var(--text-muted)]">Search by title, category, or slug</span>
          <input value={query} onChange={(event) => setQuery(event.target.value)} placeholder="Search Mezmur library…" className="w-full max-w-lg rounded-lg border border-[var(--border-sand)] bg-white px-3 py-2 text-sm outline-none focus:ring-2 focus:ring-[var(--manuscript-indigo)]/30" />
        </label>

        {error && (
          <div className="p-3 rounded-lg bg-[#B95135]/10 text-[#B95135] text-sm">
            {error}
          </div>
        )}

        <div className="bg-white border border-[var(--border-sand)] rounded-xl overflow-hidden">
          <table className="w-full text-left text-sm">
            <thead className="bg-[var(--surface-parchment)] text-[var(--text-charcoal)] text-xs uppercase">
              <tr>
                <th className="px-5 py-3">Title</th>
                <th className="px-5 py-3">Category</th>
                <th className="px-5 py-3">Languages</th>
                <th className="px-5 py-3">Status</th>
                <th className="px-5 py-3">Rev</th>
                <th className="px-5 py-3 text-right">Action</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[var(--border-sand)]">
              {loading ? (
                <tr>
                  <td colSpan={6} className="px-5 py-8 text-center text-[var(--text-muted)]">
                    Loading Mezmurs...
                  </td>
                </tr>
              ) : visibleItems.length === 0 ? (
                <tr>
                  <td colSpan={6} className="px-5 py-8 text-center text-[var(--text-muted)]">
                    No Mezmurs found for this filter.
                  </td>
                </tr>
              ) : (
                visibleItems.map((m) => (
                  <tr key={m.id} className="hover:bg-[var(--bg-parchment)]/50">
                    <td className="px-5 py-3.5 font-medium">{m.primaryTitle}</td>
                    <td className="px-5 py-3.5 text-[var(--text-muted)]">
                      {m.category ? `${m.category.nativeName} (${m.category.name})` : "—"}
                    </td>
                    <td className="px-5 py-3.5">
                      {m.availableLanguages.join(", ").toUpperCase()}
                    </td>
                    <td className="px-5 py-3.5">
                      <StatusBadge status={m.workflowStatus} />
                    </td>
                    <td className="px-5 py-3.5">v{m.currentVersion}</td>
                    <td className="px-5 py-3.5 text-right space-x-3">
                      <Link
                        href={`/mezmurs/${m.id}`}
                        className="text-xs font-semibold text-[var(--manuscript-indigo)] hover:underline"
                      >
                        Edit
                      </Link>
                      {canDelete && (
                        <button
                          type="button"
                          onClick={() => handleDeleteMezmur(m)}
                          className="text-xs font-semibold text-[#B95135] hover:underline cursor-pointer"
                        >
                          Delete
                        </button>
                      )}
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>
    </AdminShell>
  );
}


