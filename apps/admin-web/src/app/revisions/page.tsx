"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { MezmurSummaryDto } from "@/types/api";

export default function RevisionsExplorerPage() {
  const [published, setPublished] = useState<MezmurSummaryDto[]>([]);

  useEffect(() => {
    api
      .listMezmurs("PUBLISHED", 0, 50)
      .then((res) => setPublished(res.items))
      .catch(() => null);
  }, []);

  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-5">
        <div>
          <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
            Published Revision History
          </h1>
          <p className="text-sm text-[var(--text-muted)]">
            Select a published Mezmur to inspect immutable SHA-256 revision snapshots or republish an earlier version.
          </p>
        </div>

        <div className="bg-white border border-[var(--border-sand)] rounded-xl divide-y divide-[var(--border-sand)]">
          {published.length === 0 ? (
            <div className="p-6 text-sm text-[var(--text-muted)]">
              No published Mezmurs yet.
            </div>
          ) : (
            published.map((m) => (
              <div
                key={m.id}
                className="p-4 flex items-center justify-between gap-4"
              >
                <div>
                  <div className="font-semibold">{m.primaryTitle}</div>
                  <div className="text-xs text-[var(--text-muted)]">
                    Current Revision: v{m.currentVersion} · Updated{" "}
                    {new Date(m.updatedAt).toLocaleString()}
                  </div>
                </div>
                <Link
                  href={`/mezmurs/${m.id}`}
                  className="px-3 py-1.5 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold"
                >
                  Inspect Revisions
                </Link>
              </div>
            ))
          )}
        </div>
      </div>
    </AdminShell>
  );
}
