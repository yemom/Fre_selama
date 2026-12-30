"use client";

import React, { useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { AccountStatus } from "@/types/api";

export default function NewAdminUserPage() {
  const router = useRouter();
  const [fullName, setFullName] = useState("");
  const [email, setEmail] = useState("");
  const [phoneNumber, setPhoneNumber] = useState("");
  const [password, setPassword] = useState("");
  const [role, setRole] = useState("EDITOR");
  const [status, setStatus] = useState<AccountStatus>("ACTIVE");
  const [confirmedSuperAdmin, setConfirmedSuperAdmin] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    if (role === "SUPER_ADMIN" && !confirmedSuperAdmin) {
      setError(
        "Please confirm that this account will receive full SUPER_ADMIN privileges."
      );
      return;
    }
    setError(null);
    setSaving(true);
    try {
      const created = await api.createAdminUser({
        fullName,
        email,
        phoneNumber: phoneNumber.trim() || undefined,
        password,
        preferredLanguage: "am",
        status,
        roles: [role],
      });
      router.push(`/users/${created.id}`);
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to create user");
      setSaving(false);
    }
  }

  return (
    <AdminShell>
      <div className="max-w-2xl mx-auto space-y-5">
        <div className="flex items-center justify-between">
          <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
            Create Administrator Account
          </h1>
          <Link href="/users" className="text-sm hover:underline">
            Back to Users
          </Link>
        </div>

        <form
          onSubmit={handleSubmit}
          className="bg-white border border-[var(--border-sand)] rounded-xl p-6 space-y-4"
        >
          {error && (
            <div className="p-3 rounded-lg bg-[#B95135]/10 text-[#B95135] text-sm">
              {error}
            </div>
          )}

          <div>
            <label className="block text-xs font-semibold mb-1">Full Name *</label>
            <input
              required
              value={fullName}
              onChange={(e) => setFullName(e.target.value)}
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
            />
          </div>

          <div>
            <label className="block text-xs font-semibold mb-1">
              Email Address *
            </label>
            <input
              required
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
            />
          </div>

          <div>
            <label className="block text-xs font-semibold mb-1">
              Phone Number (optional)
            </label>
            <input
              value={phoneNumber}
              onChange={(e) => setPhoneNumber(e.target.value)}
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
            />
          </div>

          <div>
            <label className="block text-xs font-semibold mb-1">
              Initial Temporary Password (min 8 chars) *
            </label>
            <input
              required
              minLength={8}
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] text-sm"
            />
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label className="block text-xs font-semibold mb-1">Role *</label>
              <select
                value={role}
                onChange={(e) => {
                  setRole(e.target.value);
                  setConfirmedSuperAdmin(false);
                }}
                className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] bg-white text-sm"
              >
                <option value="SUPER_ADMIN">SUPER_ADMIN</option>
                <option value="REVIEWER">REVIEWER</option>
                <option value="EDITOR">EDITOR</option>
                <option value="USER">USER</option>
              </select>
            </div>
            <div>
              <label className="block text-xs font-semibold mb-1">
                Account Status
              </label>
              <select
                value={status}
                onChange={(e) => setStatus(e.target.value as AccountStatus)}
                className="w-full px-3 py-2 rounded-lg border border-[var(--border-sand)] bg-white text-sm"
              >
                <option value="ACTIVE">ACTIVE</option>
                <option value="SUSPENDED">SUSPENDED</option>
              </select>
            </div>
          </div>

          {role === "SUPER_ADMIN" && (
            <div className="p-3.5 rounded-lg bg-[#7B111B]/10 border border-[#7B111B]/30 space-y-2">
              <div className="text-xs font-semibold text-[#7B111B]">
                Full Administrative Privileges Warning
              </div>
              <p className="text-xs text-[var(--text-charcoal)]">
                A SUPER_ADMIN can create/suspend other administrators, publish Mezmurs, and view all audit logs.
              </p>
              <label className="flex items-center gap-2 text-xs font-medium">
                <input
                  type="checkbox"
                  checked={confirmedSuperAdmin}
                  onChange={(e) => setConfirmedSuperAdmin(e.target.checked)}
                />
                I confirm granting full SUPER_ADMIN privileges to this account.
              </label>
            </div>
          )}

          <button
            type="submit"
            disabled={saving}
            className="w-full py-2.5 rounded-lg bg-[#7B111B] text-[#FFF9EC] text-sm font-semibold hover:bg-[#570D18] disabled:opacity-60 cursor-pointer"
          >
            {saving ? "Creating Account..." : "Create Administrator"}
          </button>
        </form>
      </div>
    </AdminShell>
  );
}
