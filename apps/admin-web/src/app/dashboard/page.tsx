"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { AdminShell, StatusBadge } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { MezmurSummaryDto, SyncAnalyticsDto } from "@/types/api";
import { BookOpen, CheckCircle2, RefreshCw, Smartphone } from "lucide-react";

export default function DashboardPage() {
  const [analytics, setAnalytics] = useState<SyncAnalyticsDto | null>(null);
  const [recentMezmurs, setRecentMezmurs] = useState<MezmurSummaryDto[]>([]);
  const [pendingCount, setPendingCount] = useState<number>(0);

  useEffect(() => {
    api.getSyncAnalytics().then(setAnalytics).catch(() => null);
    api
      .listMezmurs(undefined, 0, 8)
      .then((res) => setRecentMezmurs(res.items))
      .catch(() => null);
    api
      .listMezmurs("SUBMITTED_FOR_REVIEW", 0, 1)
      .then((res) => setPendingCount(res.totalElements))
      .catch(() => null);
  }, []);

  return (
    <AdminShell>
      <div className="max-w-6xl mx-auto space-y-6">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div>
            <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
              Editorial & Sync Overview
            </h1>
            <p className="text-sm text-[var(--text-muted)]">
              Manage ፍሬ ሰላማ ሰ/ት ቤት Mezmur lyrics, review workflow, and offline sync.
            </p>
          </div>
          <Link
            href="/mezmurs/new"
            className="px-4 py-2 rounded-lg bg-[var(--manuscript-indigo)] text-white text-sm font-semibold hover:bg-[var(--manuscript-indigo-dark)] transition-colors"
          >
            + New Mezmur
          </Link>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
          <StatCard
            label="Published Mezmurs"
            value={analytics?.publishedMezmurs ?? "—"}
            icon={<BookOpen className="w-5 h-5 text-[var(--manuscript-indigo)]" />}
          />
          <StatCard
            label="Pending Review"
            value={pendingCount}
            icon={<CheckCircle2 className="w-5 h-5 text-[#C49A42]" />}
          />
          <StatCard
            label="Latest Sync Cursor"
            value={analytics?.latestCursor ?? 0}
            icon={<RefreshCw className="w-5 h-5 text-[var(--manuscript-indigo)]" />}
          />
          <StatCard
            label="Synced Devices"
            value={analytics?.registeredDevices ?? 0}
            icon={<Smartphone className="w-5 h-5 text-[#B95135]" />}
          />
        </div>

        <div className="bg-white border border-[var(--border-sand)] rounded-xl overflow-hidden">
          <div className="px-5 py-4 border-b border-[var(--border-sand)] flex items-center justify-between">
            <h2 className="font-semibold text-[var(--text-charcoal)]">
              Recent Mezmur Activity
            </h2>
            <Link
              href="/mezmurs"
              className="text-sm text-[var(--manuscript-indigo)] hover:underline"
            >
              View all
            </Link>
          </div>
          <div className="divide-y divide-[var(--border-sand)]">
            {recentMezmurs.length === 0 ? (
              <div className="p-6 text-sm text-[var(--text-muted)]">
                No Mezmurs yet. Create your first Mezmur draft to begin.
              </div>
            ) : (
              recentMezmurs.map((m) => (
                <Link
                  key={m.id}
                  href={`/mezmurs/${m.id}`}
                  className="flex items-center justify-between px-5 py-3.5 hover:bg-[var(--bg-parchment)]/60 transition-colors"
                >
                  <div>
                    <div className="font-medium text-[var(--text-charcoal)]">
                      {m.primaryTitle}
                    </div>
                    <div className="text-xs text-[var(--text-muted)] mt-0.5">
                      {m.category?.nativeName ?? "Uncategorized"} · v{m.currentVersion} ·{" "}
                      {m.availableLanguages.join(", ").toUpperCase()}
                    </div>
                  </div>
                  <StatusBadge status={m.workflowStatus} />
                </Link>
              ))
            )}
          </div>
        </div>
      </div>
    </AdminShell>
  );
}

function StatCard({
  label,
  value,
  icon,
}: {
  label: string;
  value: string | number;
  icon: React.ReactNode;
}) {
  return (
    <div className="bg-white border border-[var(--border-sand)] rounded-xl p-5 flex items-center justify-between">
      <div>
        <div className="text-xs font-medium text-[var(--text-muted)] uppercase tracking-wider">
          {label}
        </div>
        <div className="text-2xl font-bold mt-1 text-[var(--text-charcoal)]">
          {value}
        </div>
      </div>
      <div className="p-3 rounded-lg bg-[var(--surface-parchment)]">{icon}</div>
    </div>
  );
}
