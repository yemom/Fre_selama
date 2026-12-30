"use client";

import React, { useEffect, useState } from "react";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { AuditLogDto, SyncAnalyticsDto } from "@/types/api";

export default function AuditAndSyncPage() {
  const [logs, setLogs] = useState<AuditLogDto[]>([]);
  const [analytics, setAnalytics] = useState<SyncAnalyticsDto | null>(null);

  useEffect(() => {
    api.listAuditLogs(0).then((res) => setLogs(res.items)).catch(() => null);
    api.getSyncAnalytics().then(setAnalytics).catch(() => null);
  }, []);

  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-6">
        <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
          Audit Logs & Synchronization Analytics
        </h1>

        {analytics && (
          <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-4">
              <div className="text-xs text-[var(--text-muted)]">Latest Cursor</div>
              <div className="text-xl font-bold">{analytics.latestCursor}</div>
            </div>
            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-4">
              <div className="text-xs text-[var(--text-muted)]">Change Events</div>
              <div className="text-xl font-bold">{analytics.totalChangeEvents}</div>
            </div>
            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-4">
              <div className="text-xs text-[var(--text-muted)]">Synced Devices</div>
              <div className="text-xl font-bold">{analytics.registeredDevices}</div>
            </div>
            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-4">
              <div className="text-xs text-[var(--text-muted)]">Published Mezmurs</div>
              <div className="text-xl font-bold">{analytics.publishedMezmurs}</div>
            </div>
          </div>
        )}

        <div className="bg-white border border-[var(--border-sand)] rounded-xl overflow-hidden">
          <table className="w-full text-left text-sm">
            <thead className="bg-[var(--surface-parchment)] text-xs uppercase">
              <tr>
                <th className="px-4 py-3">Timestamp</th>
                <th className="px-4 py-3">Actor</th>
                <th className="px-4 py-3">Action</th>
                <th className="px-4 py-3">Entity</th>
                <th className="px-4 py-3">Details</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[var(--border-sand)]">
              {logs.map((l) => (
                <tr key={l.id}>
                  <td className="px-4 py-2.5 text-xs text-[var(--text-muted)]">
                    {new Date(l.createdAt).toLocaleString()}
                  </td>
                  <td className="px-4 py-2.5 text-xs">{l.actorEmail ?? "system"}</td>
                  <td className="px-4 py-2.5 font-medium text-xs">{l.action}</td>
                  <td className="px-4 py-2.5 text-xs">{l.entityType}</td>
                  <td className="px-4 py-2.5 text-xs text-[var(--text-muted)]">
                    {l.details ?? "—"}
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


