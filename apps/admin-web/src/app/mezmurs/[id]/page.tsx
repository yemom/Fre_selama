"use client";

import React, { useCallback, useEffect, useState } from "react";
import { useParams, useRouter } from "next/navigation";
import { AdminShell, StatusBadge } from "@/components/AdminShell";
import { MezmurEditorForm } from "@/components/MezmurEditorForm";
import { api } from "@/services/apiClient";
import type { MezmurDetailDto, RevisionDto, UserSummary } from "@/types/api";
import { getStoredUser } from "@/services/apiClient";

export default function MezmurDetailPage() {
  const { id } = useParams<{ id: string }>();
  const router = useRouter();
  const [mezmur, setMezmur] = useState<MezmurDetailDto | null>(null);
  const [revisions, setRevisions] = useState<RevisionDto[]>([]);
  const [rejectReason, setRejectReason] = useState("");
  const [publishSummary, setPublishSummary] = useState("");
  const [actionError, setActionError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [user, setUser] = useState<UserSummary | null>(null);

  function can(permission: string) {
    return user?.roles.includes("SUPER_ADMIN") === true || user?.permissions.includes(permission) === true;
  }

  const load = useCallback(async () => {
    const [m, revs] = await Promise.all([
      api.getMezmur(id),
      api.listRevisions(id),
    ]);
    setMezmur(m);
    setRevisions(revs);
  }, [id]);

  useEffect(() => {
    setUser(getStoredUser());
    load();
  }, [load]);

  async function runAction(fn: () => Promise<unknown>) {
    setActionError(null);
    setBusy(true);
    try {
      await fn();
      await load();
    } catch (err) {
      setActionError(err instanceof Error ? err.message : "Action failed");
    } finally {
      setBusy(false);
    }
  }

  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-6">
        {!mezmur ? (
          <div className="text-sm text-[var(--text-muted)]">Loading Mezmur...</div>
        ) : (
          <>
            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-6 space-y-4">
              <div className="flex flex-wrap items-start justify-between gap-4">
                <div>
                  <div className="flex items-center gap-3">
                    <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
                      {mezmur.primaryTitle}
                    </h1>
                    <StatusBadge status={mezmur.workflowStatus} />
                  </div>
                  <p className="text-xs text-[var(--text-muted)] mt-1">
                    Slug: {mezmur.slug} · Published Revision: v{mezmur.currentVersion}
                  </p>
                  {mezmur.rejectionReason && (
                    <div className="mt-2 p-2.5 rounded-lg bg-[#B95135]/10 text-[#B95135] text-xs">
                      <strong>Rejection Reason:</strong> {mezmur.rejectionReason}
                    </div>
                  )}
                </div>

                <div className="flex flex-wrap gap-2">
                  {(mezmur.workflowStatus === "DRAFT" ||
                    mezmur.workflowStatus === "CHANGES_REQUESTED") && (can("MEZMUR_CREATE") || can("MEZMUR_EDIT")) && (
                    <button
                      disabled={busy}
                      onClick={() => runAction(() => api.submitReview(mezmur.id))}
                      className="px-3.5 py-2 rounded-lg bg-amber-600 text-white text-xs font-semibold hover:bg-amber-700 cursor-pointer"
                    >
                      Submit for Review
                    </button>
                  )}
                  {mezmur.workflowStatus === "SUBMITTED_FOR_REVIEW" && can("MEZMUR_REVIEW") && (
                    <button
                      disabled={busy}
                      onClick={() => runAction(() => api.startReview(mezmur.id))}
                      className="px-3.5 py-2 rounded-lg bg-sky-700 text-white text-xs font-semibold hover:bg-sky-800 cursor-pointer"
                    >
                      Start Review
                    </button>
                  )}
                  {(mezmur.workflowStatus === "SUBMITTED_FOR_REVIEW" ||
                    mezmur.workflowStatus === "UNDER_REVIEW") && can("MEZMUR_REVIEW") && (
                    <button
                      disabled={busy}
                      onClick={() => runAction(() => api.approveMezmur(mezmur.id))}
                      className="px-3.5 py-2 rounded-lg bg-emerald-700 text-white text-xs font-semibold hover:bg-emerald-800 cursor-pointer"
                    >
                      Approve
                    </button>
                  )}
                  {mezmur.workflowStatus === "APPROVED" && can("MEZMUR_PUBLISH") && (
                    <div className="flex items-center gap-2">
                      <input
                        value={publishSummary}
                        onChange={(e) => setPublishSummary(e.target.value)}
                        placeholder="Change summary (optional)"
                        className="px-2.5 py-1.5 rounded-lg border border-[var(--border-sand)] text-xs"
                      />
                      <button
                        disabled={busy}
                        onClick={() =>
                          runAction(() =>
                            api.publishMezmur(mezmur.id, publishSummary)
                          )
                        }
                        className="px-4 py-2 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold hover:bg-[var(--deep-indigo)] cursor-pointer"
                      >
                        Publish & Emit Sync Event
                      </button>
                    </div>
                  )}
                  {can("MEZMUR_PUBLISH") && mezmur.workflowStatus === "PUBLISHED" && <button
                    disabled={busy}
                    onClick={async () => {
                      await api.deleteMezmur(mezmur.id);
                      router.push("/mezmurs");
                    }}
                    className="px-3 py-2 rounded-lg border border-[#B95135] text-[#B95135] text-xs font-semibold hover:bg-[#B95135]/10 cursor-pointer"
                  >
                    Unpublish / Tombstone
                  </button>}
                </div>
              </div>

              {(mezmur.workflowStatus === "SUBMITTED_FOR_REVIEW" ||
                mezmur.workflowStatus === "UNDER_REVIEW") && can("MEZMUR_REVIEW") && (
                <div className="flex items-center gap-2 pt-2 border-t border-[var(--border-sand)]">
                  <input
                    value={rejectReason}
                    onChange={(e) => setRejectReason(e.target.value)}
                    placeholder="Reason for rejection..."
                    className="flex-1 px-3 py-1.5 rounded-lg border border-[var(--border-sand)] text-xs"
                  />
                  <button
                    disabled={busy || !rejectReason.trim()}
                    onClick={() =>
                      runAction(() =>
                        api.requestChangesMezmur(mezmur.id, rejectReason)
                      )
                    }
                    className="px-3 py-1.5 rounded-lg bg-amber-700 text-white text-xs font-semibold disabled:opacity-50 cursor-pointer"
                  >
                    Request Changes
                  </button>
                  <button
                    disabled={busy || !rejectReason.trim()}
                    onClick={() =>
                      runAction(() => api.rejectMezmur(mezmur.id, rejectReason))
                    }
                    className="px-3 py-1.5 rounded-lg bg-[#B95135] text-white text-xs font-semibold disabled:opacity-50 cursor-pointer"
                  >
                    Reject
                  </button>
                </div>
              )}

              {actionError && (
                <div className="p-2.5 rounded bg-[#B95135]/10 text-[#B95135] text-xs">
                  {actionError}
                </div>
              )}
            </div>

            {(mezmur.workflowStatus === "DRAFT" || mezmur.workflowStatus === "CHANGES_REQUESTED") && can("MEZMUR_EDIT") && (
              <MezmurEditorForm initial={mezmur} onSaved={(updated) => { setMezmur(updated); load(); }} />
            )}

            {/* Immutable Revision History */}
            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-6 space-y-3">
              <h2 className="font-semibold text-lg text-[var(--manuscript-indigo)]">
                Immutable Revision History
              </h2>
              {revisions.length === 0 ? (
                <p className="text-sm text-[var(--text-muted)]">
                  No published revisions yet.
                </p>
              ) : (
                <div className="divide-y divide-[var(--border-sand)]">
                  {revisions.map((rev) => (
                    <div
                      key={rev.id}
                      className="py-3 flex flex-wrap items-center justify-between gap-3 text-sm"
                    >
                      <div>
                        <div className="font-semibold">
                          Revision v{rev.revisionNumber} —{" "}
                          <span className="font-normal text-[var(--text-muted)]">
                            {rev.changeSummary || "Published"}
                          </span>
                        </div>
                        <div className="text-xs text-[var(--text-muted)]">
                          {new Date(rev.publishedAt).toLocaleString()} · SHA-256:{" "}
                          <code className="text-[11px]">
                            {rev.checksum.slice(0, 16)}…
                          </code>
                        </div>
                      </div>
                      {can("MEZMUR_PUBLISH") && (
                        <button
                          disabled={busy}
                          onClick={() =>
                            runAction(() =>
                              api.rollbackRevision(mezmur.id, rev.id)
                            )
                          }
                          className="px-3 py-1.5 rounded-lg border border-[var(--border-sand)] text-xs font-medium hover:bg-[var(--surface-parchment)] cursor-pointer"
                        >
                          Republish This Snapshot
                        </button>
                      )}
                    </div>
                  ))}
                </div>
              )}
            </div>
          </>
        )}
      </div>
    </AdminShell>
  );
}


