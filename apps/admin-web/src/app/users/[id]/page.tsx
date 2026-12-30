"use client";

import React, { useCallback, useEffect, useState } from "react";
import Link from "next/link";
import { useParams } from "next/navigation";
import { AdminShell, StatusBadge } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { AccountStatus, AuditLogDto, UserSummary } from "@/types/api";

export default function UserDetailPage() {
  const { id } = useParams<{ id: string }>();
  const [user, setUser] = useState<UserSummary | null>(null);
  const [logs, setLogs] = useState<AuditLogDto[]>([]);
  const [fullName, setFullName] = useState("");
  const [phoneNumber, setPhoneNumber] = useState("");
  const [role, setRole] = useState("EDITOR");
  const [tempPassword, setTempPassword] = useState("");
  const [message, setMessage] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);

  const load = useCallback(async () => {
    const [u, audit] = await Promise.all([
      api.getUser(id),
      api.getUserAuditLogs(id).catch(() => ({ items: [] as AuditLogDto[] })),
    ]);
    setUser(u);
    setFullName(u.fullName);
    setPhoneNumber(u.phoneNumber ?? "");
    setRole(u.roles[0] ?? "USER");
    setLogs(audit.items);
  }, [id]);

  useEffect(() => {
    load().catch(() => null);
  }, [load]);

  async function saveProfile(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    setMessage(null);
    try {
      await api.updateAdminUser(id, {
        fullName,
        phoneNumber: phoneNumber.trim() || undefined,
        roles: [role],
      });
      setMessage("Administrator profile and role updated.");
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Update failed");
    }
  }

  async function changeStatus(status: AccountStatus) {
    setError(null);
    setMessage(null);
    try {
      await api.updateUserStatus(id, status);
      setMessage(`Account status set to ${status}.`);
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Status update failed");
    }
  }

  async function handleResetPassword(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    setMessage(null);
    try {
      await api.resetUserPassword(id, tempPassword);
      setTempPassword("");
      setMessage("Temporary password set and active sessions revoked.");
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Reset failed");
    }
  }

  return (
    <AdminShell>
      <div className="max-w-4xl mx-auto space-y-6">
        <div className="flex items-center justify-between">
          <div>
            <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
              {user?.fullName ?? "Administrator Details"}
            </h1>
            <p className="text-xs text-[var(--text-muted)]">{user?.email}</p>
          </div>
          <Link href="/users" className="text-sm hover:underline">
            Back to Users
          </Link>
        </div>

        {message && (
          <div className="p-3 rounded-lg bg-emerald-100 text-emerald-900 text-sm">
            {message}
          </div>
        )}
        {error && (
          <div className="p-3 rounded-lg bg-[#B95135]/10 text-[#B95135] text-sm">
            {error}
          </div>
        )}

        {user && (
          <>
            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-5 flex flex-wrap items-center justify-between gap-4">
              <div className="flex items-center gap-3">
                <span className="text-sm font-medium">Account Status:</span>
                <StatusBadge status={user.status ?? "ACTIVE"} />
              </div>
              <div className="flex flex-wrap gap-2">
                <button
                  onClick={() => changeStatus("ACTIVE")}
                  className="px-3 py-1.5 rounded-lg bg-[#173F32] text-white text-xs font-semibold cursor-pointer"
                >
                  Activate
                </button>
                <button
                  onClick={() => changeStatus("SUSPENDED")}
                  className="px-3 py-1.5 rounded-lg bg-amber-700 text-white text-xs font-semibold cursor-pointer"
                >
                  Suspend
                </button>
                <button
                  onClick={() => changeStatus("DEACTIVATED")}
                  className="px-3 py-1.5 rounded-lg bg-[#7B111B] text-white text-xs font-semibold cursor-pointer"
                >
                  Deactivate
                </button>
              </div>
            </div>

            <form
              onSubmit={saveProfile}
              className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-4"
            >
              <h2 className="font-semibold text-base">Profile & Role</h2>
              <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                <input
                  required
                  value={fullName}
                  onChange={(e) => setFullName(e.target.value)}
                  placeholder="Full Name"
                  className="px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
                />
                <input
                  value={phoneNumber}
                  onChange={(e) => setPhoneNumber(e.target.value)}
                  placeholder="Phone Number"
                  className="px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
                />
                <select
                  value={role}
                  onChange={(e) => setRole(e.target.value)}
                  className="px-3 py-2 rounded-lg border border-[var(--border-sand)] bg-white text-sm"
                >
                  <option value="SUPER_ADMIN">SUPER_ADMIN</option>
                  <option value="REVIEWER">REVIEWER</option>
                  <option value="EDITOR">EDITOR</option>
                  <option value="USER">USER</option>
                </select>
              </div>
              <button
                type="submit"
                className="px-4 py-2 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold cursor-pointer"
              >
                Save Changes
              </button>
            </form>

            <form
              onSubmit={handleResetPassword}
              className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-3"
            >
              <h2 className="font-semibold text-base">Reset Password</h2>
              <div className="flex flex-wrap gap-3">
                <input
                  required
                  minLength={8}
                  type="password"
                  value={tempPassword}
                  onChange={(e) => setTempPassword(e.target.value)}
                  placeholder="New temporary password (min 8 chars)"
                  className="flex-1 min-w-[240px] px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
                />
                <button
                  type="submit"
                  className="px-4 py-2 rounded-lg bg-[#7B111B] text-white text-xs font-semibold cursor-pointer"
                >
                  Set Temporary Password
                </button>
              </div>
            </form>

            <div className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-3">
              <h2 className="font-semibold text-base">Account Audit History</h2>
              {logs.length === 0 ? (
                <p className="text-sm text-[var(--text-muted)]">
                  No audit events recorded for this user.
                </p>
              ) : (
                <div className="divide-y divide-[var(--border-sand)] text-xs">
                  {logs.map((l) => (
                    <div key={l.id} className="py-2 flex justify-between gap-4">
                      <div>
                        <span className="font-semibold">{l.action}</span>{" "}
                        <span className="text-[var(--text-muted)]">
                          {l.details ?? ""}
                        </span>
                      </div>
                      <span className="text-[var(--text-muted)] shrink-0">
                        {new Date(l.createdAt).toLocaleString()}
                      </span>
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
