"use client";

import React, { useEffect, useState } from "react";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { PermissionDto } from "@/types/api";

interface RoleItem {
  id: string;
  name: string;
  description?: string;
  permissions: { id: string; code: string; description?: string }[];
}

export default function RolesPage() {
  const [roles, setRoles] = useState<RoleItem[]>([]);
  const [allPermissions, setAllPermissions] = useState<PermissionDto[]>([]);
  const [editingRoleId, setEditingRoleId] = useState<string | null>(null);
  const [editDescription, setEditDescription] = useState("");
  const [selectedCodes, setSelectedCodes] = useState<string[]>([]);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  async function load() {
    setError(null);
    try {
      const [roleList, permList] = await Promise.all([
        api.listRoles(),
        api.listPermissions(),
      ]);
      setRoles(roleList as RoleItem[]);
      setAllPermissions(permList);
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to load roles");
    }
  }

  useEffect(() => {
    load();
  }, []);

  function startEdit(role: RoleItem) {
    setError(null);
    setEditingRoleId(role.id);
    setEditDescription(role.description ?? "");
    setSelectedCodes(role.permissions.map((p) => p.code));
  }

  function togglePermission(code: string) {
    setSelectedCodes((prev) =>
      prev.includes(code) ? prev.filter((c) => c !== code) : [...prev, code]
    );
  }

  async function saveRole(role: RoleItem) {
    setSaving(true);
    setError(null);
    try {
      await api.updateRole(role.id, {
        description: editDescription,
        permissionCodes: selectedCodes,
      });
      setEditingRoleId(null);
      await load();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to update role");
    } finally {
      setSaving(false);
    }
  }

  async function clearPermissions(role: RoleItem) {
    if (
      !window.confirm(
        `Remove all assigned permissions from role "${role.name}"?`
      )
    ) {
      return;
    }
    setError(null);
    try {
      await api.updateRole(role.id, {
        description: role.description,
        permissionCodes: [],
      });
      await load();
    } catch (err) {
      setError(
        err instanceof Error ? err.message : "Failed to clear permissions"
      );
    }
  }

  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-5">
        <div>
          <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
            Roles & Permissions
          </h1>
          <p className="text-sm text-[var(--text-muted)]">
            Server-enforced RBAC roles and granular permissions.
          </p>
        </div>

        {error && (
          <div className="p-3 rounded-lg bg-[#B95135]/10 text-[#B95135] text-sm">
            {error}
          </div>
        )}

        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          {roles.map((r) => {
            const isEditing = editingRoleId === r.id;
            return (
              <div
                key={r.id}
                className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-3"
              >
                <div className="flex items-start justify-between gap-3">
                  <div>
                    <div className="font-bold text-[var(--manuscript-indigo)]">
                      {r.name}
                    </div>
                    {r.description && !isEditing && (
                      <div className="text-xs text-[var(--text-muted)] mt-0.5">
                        {r.description}
                      </div>
                    )}
                  </div>
                  {!isEditing && (
                    <div className="flex items-center gap-3">
                      <button
                        type="button"
                        onClick={() => startEdit(r)}
                        className="text-xs font-semibold text-[var(--manuscript-indigo)] hover:underline cursor-pointer"
                      >
                        Edit
                      </button>
                      {r.name !== "SUPER_ADMIN" && r.permissions.length > 0 && (
                        <button
                          type="button"
                          onClick={() => clearPermissions(r)}
                          className="text-xs font-semibold text-[#B95135] hover:underline cursor-pointer"
                        >
                          Clear
                        </button>
                      )}
                    </div>
                  )}
                </div>

                {isEditing ? (
                  <div className="space-y-3 pt-1">
                    <input
                      value={editDescription}
                      onChange={(e) => setEditDescription(e.target.value)}
                      placeholder="Role description"
                      className="w-full px-3 py-1.5 rounded-lg border border-[var(--border-sand)] text-xs"
                    />
                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-1.5">
                      {allPermissions.map((p) => (
                        <label
                          key={p.id}
                          className="flex items-center gap-2 text-xs font-mono cursor-pointer"
                        >
                          <input
                            type="checkbox"
                            checked={selectedCodes.includes(p.code)}
                            onChange={() => togglePermission(p.code)}
                          />
                          <span>{p.code}</span>
                        </label>
                      ))}
                    </div>
                    <div className="flex items-center gap-2">
                      <button
                        type="button"
                        disabled={saving}
                        onClick={() => saveRole(r)}
                        className="px-3 py-1.5 rounded-lg bg-[var(--manuscript-indigo)] text-white text-xs font-semibold cursor-pointer"
                      >
                        {saving ? "Saving..." : "Save"}
                      </button>
                      <button
                        type="button"
                        onClick={() => setEditingRoleId(null)}
                        className="px-3 py-1.5 rounded-lg border border-[var(--border-sand)] text-xs font-semibold cursor-pointer"
                      >
                        Cancel
                      </button>
                    </div>
                  </div>
                ) : (
                  <div className="flex flex-wrap gap-1.5">
                    {r.permissions.length === 0 ? (
                      <span className="text-xs text-[var(--text-muted)]">
                        Public & contribution access only
                      </span>
                    ) : (
                      r.permissions.map((p) => (
                        <span
                          key={p.id}
                          className="px-2 py-0.5 rounded bg-[var(--surface-parchment)] text-xs font-mono"
                        >
                          {p.code}
                        </span>
                      ))
                    )}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </div>
    </AdminShell>
  );
}
