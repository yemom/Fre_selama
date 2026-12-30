"use client";

import React, { useEffect, useState } from "react";
import { AdminShell } from "@/components/AdminShell";
import { api } from "@/services/apiClient";
import type { PermissionDto } from "@/types/api";

export default function PermissionsPage() {
  const [permissions, setPermissions] = useState<PermissionDto[]>([]);

  useEffect(() => {
    api.listPermissions().then(setPermissions).catch(() => null);
  }, []);

  return (
    <AdminShell>
      <div className="max-w-4xl mx-auto space-y-5">
        <div>
          <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
            System Permissions
          </h1>
          <p className="text-sm text-[var(--text-muted)]">
            Granular permissions enforced by Spring Boot @PreAuthorize guards.
          </p>
        </div>

        <div className="bg-white border border-[var(--border-sand)] rounded-xl divide-y divide-[var(--border-sand)]">
          {permissions.map((p) => (
            <div key={p.id} className="p-4 flex items-center justify-between">
              <div>
                <div className="font-mono text-sm font-semibold">{p.code}</div>
                <div className="text-xs text-[var(--text-muted)]">
                  {p.description}
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </AdminShell>
  );
}
