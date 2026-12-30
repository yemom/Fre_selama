"use client";

import React, { useCallback, useEffect, useState } from "react";
import Link from "next/link";
import { AdminShell, StatusBadge } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { AccountStatus, UserSummary } from "@/types/api";

const ROLE_OPTIONS = ["ALL", "SUPER_ADMIN", "REVIEWER", "EDITOR", "USER"];
const STATUS_OPTIONS: (AccountStatus | "ALL")[] = [
  "ALL",
  "ACTIVE",
  "SUSPENDED",
  "DEACTIVATED",
];

function RoleBadge({ role }: { role: string }) {
  const cls =
    role === "SUPER_ADMIN"
      ? "bg-[#7B111B] text-[#FFF9EC]"
      : role === "REVIEWER"
      ? "bg-[#173F32] text-[#FFF9EC]"
      : role === "EDITOR"
      ? "bg-[#C89B32] text-[#29231F]"
      : "bg-stone-200 text-stone-800";
  return (
    <span className={`px-2 py-0.5 rounded text-[11px] font-semibold ${cls}`}>
      {role}
    </span>
  );
}

export default function UsersPage() {
  const [users, setUsers] = useState<UserSummary[]>([]);
  const [q, setQ] = useState("");
  const [roleFilter, setRoleFilter] = useState("ALL");
  const [statusFilter, setStatusFilter] = useState<AccountStatus | "ALL">(
    "ALL"
  );
  const [error, setError] = useState<string | null>(null);

  const load = useCallback(async () => {
    setError(null);
    try {
      const list = await api.listUsers({
        q: q.trim() || undefined,
        role: roleFilter === "ALL" ? undefined : roleFilter,
        status: statusFilter === "ALL" ? undefined : statusFilter,
      });
      setUsers(list);
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to load users");
    }
  }, [q, roleFilter, statusFilter]);

  useEffect(() => {
    load();
  }, [load]);

  async function handleStatusChange(user: UserSummary, status: AccountStatus) {
    setError(null);
    try {
      await api.updateUserStatus(user.id, status);
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to update status");
    }
  }

  async function handleDeleteUser(user: UserSummary) {
    if (!window.confirm(`Delete user "${user.fullName} (${user.email})"?`)) {
      return;
    }
    setError(null);
    try {
      await api.deleteUser(user.id);
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to delete user");
    }
  }

  return (
    <AdminShell>
      <div className="max-w-6xl mx-auto space-y-5">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div>
            <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
              Users & Administrator Management
            </h1>
            <p className="text-sm text-[var(--text-muted)]">
              Manage Super Admins, Reviewers, Editors, account status, and security.
            </p>
          </div>
          <Link
            href="/users/new"
            className="px-4 py-2 rounded-lg bg-[#7B111B] text-[#FFF9EC] text-sm font-semibold hover:bg-[#570D18]"
          >
            + Create Administrator
          </Link>
        </div>

        <div className="flex flex-wrap gap-3 bg-white border border-[var(--border-sand)] rounded-xl p-4">
          <input
            value={q}
            onChange={(e) => setQ(e.target.value)}
            placeholder="Search by name or email..."
            className="flex-1 min-w-[220px] px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
          />
          <select
            value={roleFilter}
            onChange={(e) => setRoleFilter(e.target.value)}
            className="px-3 py-2 rounded-lg border border-[var(--border-sand)] bg-white text-sm"
          >
            {ROLE_OPTIONS.map((r) => (
              <option key={r} value={r}>
                Role: {r}
              </option>
            ))}
          </select>
          <select
            value={statusFilter}
            onChange={(e) =>
              setStatusFilter(e.target.value as AccountStatus | "ALL")
            }
            className="px-3 py-2 rounded-lg border border-[var(--border-sand)] bg-white text-sm"
          >
            {STATUS_OPTIONS.map((s) => (
              <option key={s} value={s}>
                Status: {s}
              </option>
            ))}
          </select>
        </div>

        {error && (
          <div className="p-3 rounded-lg bg-[#B95135]/10 text-[#B95135] text-sm">
            {error}
          </div>
        )}

        <div className="bg-white border border-[var(--border-sand)] rounded-xl overflow-hidden">
          <table className="w-full text-left text-sm">
            <thead className="bg-[var(--surface-parchment)] text-xs uppercase">
              <tr>
                <th className="px-5 py-3">Administrator / User</th>
                <th className="px-5 py-3">Roles</th>
                <th className="px-5 py-3">Status</th>
                <th className="px-5 py-3 text-right">Actions</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[var(--border-sand)]">
              {users.map((u) => (
                <tr key={u.id} className="hover:bg-[var(--bg-parchment)]/40">
                  <td className="px-5 py-3.5">
                    <div className="font-semibold">{u.fullName}</div>
                    <div className="text-xs text-[var(--text-muted)]">
                      {u.email}
                      {u.phoneNumber ? ` · ${u.phoneNumber}` : ""}
                    </div>
                  </td>
                  <td className="px-5 py-3.5">
                    <div className="flex flex-wrap gap-1.5">
                      {u.roles.map((r) => (
                        <RoleBadge key={r} role={r} />
                      ))}
                    </div>
                  </td>
                  <td className="px-5 py-3.5">
                    <StatusBadge status={u.status ?? (u.active ? "ACTIVE" : "DEACTIVATED")} />
                  </td>
                  <td className="px-5 py-3.5 text-right space-x-3">
                    <Link
                      href={`/users/${u.id}`}
                      className="text-xs font-semibold text-[var(--manuscript-indigo)] hover:underline"
                    >
                      Edit
                    </Link>
                    {(u.status === "ACTIVE" || (!u.status && u.active)) ? (
                      <button
                        onClick={() => handleStatusChange(u, "SUSPENDED")}
                        className="text-xs font-semibold text-amber-700 hover:underline cursor-pointer"
                      >
                        Suspend
                      </button>
                    ) : (
                      <button
                        onClick={() => handleStatusChange(u, "ACTIVE")}
                        className="text-xs font-semibold text-[#173F32] hover:underline cursor-pointer"
                      >
                        Activate
                      </button>
                    )}
                    <button
                      onClick={() => handleDeleteUser(u)}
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
