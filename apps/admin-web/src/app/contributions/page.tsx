"use client";

import React, { useEffect, useState } from "react";
import { AdminShell, StatusBadge } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { ContributionDto } from "@/types/api";

export default function ContributionsPage() {
  const [items, setItems] = useState<ContributionDto[]>([]);

  async function load() {
    const res = await api.listContributions(0);
    setItems(res.items);
  }

  useEffect(() => {
    load();
  }, []);

  async function handleReview(
    id: string,
    status: "APPROVED" | "REJECTED"
  ) {
    await api.reviewContribution(id, status, `Reviewed as ${status}`);
    await load();
  }

  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-5">
        <div>
          <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
            Community Contributions
          </h1>
          <p className="text-sm text-[var(--text-muted)]">
            Review lyrics and corrections submitted by mobile users.
          </p>
        </div>

        <div className="space-y-3">
          {items.length === 0 ? (
            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-6 text-sm text-[var(--text-muted)]">
              No community contributions submitted yet.
            </div>
          ) : (
            items.map((c) => (
              <div
                key={c.id}
                className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-2"
              >
                <div className="flex items-center justify-between">
                  <div className="font-semibold text-base">
                    {c.title}{" "}
                    <span className="text-xs font-normal text-[var(--text-muted)]">
                      ({c.languageCode.toUpperCase()})
                    </span>
                  </div>
                  <StatusBadge status={c.status} />
                </div>
                <pre className="whitespace-pre-wrap text-sm bg-[var(--bg-parchment)] p-3 rounded-lg border border-[var(--border-sand)]">
                  {c.lyricText}
                </pre>
                {c.sourceInfo && (
                  <div className="text-xs text-[var(--text-muted)]">
                    Source: {c.sourceInfo}
                  </div>
                )}
                {c.status === "PENDING" && (
                  <div className="flex gap-2 pt-2">
                    <button
                      onClick={() => handleReview(c.id, "APPROVED")}
                      className="px-3 py-1.5 rounded-lg bg-emerald-700 text-white text-xs font-semibold cursor-pointer"
                    >
                      Approve
                    </button>
                    <button
                      onClick={() => handleReview(c.id, "REJECTED")}
                      className="px-3 py-1.5 rounded-lg bg-[#B95135] text-white text-xs font-semibold cursor-pointer"
                    >
                      Reject
                    </button>
                  </div>
                )}
              </div>
            ))
          )}
        </div>
      </div>
    </AdminShell>
  );
}


