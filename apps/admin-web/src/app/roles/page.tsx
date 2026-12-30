"use client";

import React, { useEffect, useState } from "react";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";

interface RoleItem {
  id: string;
  name: string;
  description?: string;
  permissions: { id: string; code: string; description?: string }[];
}

export default function RolesPage() {
  const [roles, setRoles] = useState<RoleItem[]>([]);

  useEffect(() => {
    api
      .listRoles()
      .then((res) => setRoles(res as RoleItem[]))
      .catch(() => null);
  }, []);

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

        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          {roles.map((r) => (
            <div
              key={r.id}
              className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-3"
            >
              <div>
                <div className="font-bold text-[var(--manuscript-indigo)]">
                  {r.name}
                </div>
                {r.description && (
                  <div className="text-xs text-[var(--text-muted)] mt-0.5">
                    {r.description}
                  </div>
                )}
              </div>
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
            </div>
          ))}
        </div>
      </div>
    </AdminShell>
  );
}
