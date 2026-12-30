"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { AdminShell, StatusBadge } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { MezmurSummaryDto } from "@/types/api";

export default function ReviewQueuePage() {
  const [submitted, setSubmitted] = useState<MezmurSummaryDto[]>([]);
  const [underReview, setUnderReview] = useState<MezmurSummaryDto[]>([]);
  const [approved, setApproved] = useState<MezmurSummaryDto[]>([]);

  useEffect(() => {
    Promise.all([
      api.listMezmurs("SUBMITTED_FOR_REVIEW", 0, 50),
      api.listMezmurs("UNDER_REVIEW", 0, 50),
      api.listMezmurs("APPROVED", 0, 50),
    ]).then(([s, u, a]) => {
      setSubmitted(s.items);
      setUnderReview(u.items);
      setApproved(a.items);
    });
  }, []);

  const all = [...submitted, ...underReview, ...approved];

  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-5">
        <div>
          <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
            Editorial Review Queue
          </h1>
          <p className="text-sm text-[var(--text-muted)]">
            Verify theological accuracy, Ethiopic orthography, and attribution before publishing.
          </p>
        </div>

        <div className="bg-white border border-[var(--border-sand)] rounded-xl divide-y divide-[var(--border-sand)]">
          {all.length === 0 ? (
            <div className="p-6 text-sm text-[var(--text-muted)]">
              No Mezmurs currently awaiting review or publication.
            </div>
          ) : (
            all.map((m) => (
              <div
                key={m.id}
                className="p-4 flex items-center justify-between gap-4"
              >
                <div>
                  <div className="font-semibold">{m.primaryTitle}</div>
                  <div className="text-xs text-[var(--text-muted)]">
                    {m.category?.nativeName ?? "Uncategorized"} · Languages:{" "}
                    {m.availableLanguages.join(", ").toUpperCase()}
                  </div>
                </div>
                <div className="flex items-center gap-3">
                  <StatusBadge status={m.workflowStatus} />
                  <Link
                    href={`/mezmurs/${m.id}`}
                    className="px-3 py-1.5 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold"
                  >
                    Review
                  </Link>
                </div>
              </div>
            ))
          )}
        </div>
      </div>
    </AdminShell>
  );
}


