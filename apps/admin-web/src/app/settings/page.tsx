"use client";

import React from "react";
import { AdminShell } from "@/components/AdminShell";
import { getStoredUser } from "@/services/apiClient";

export default function AdminSettingsPage() {
  const user = getStoredUser();

  return (
    <AdminShell>
      <div className="max-w-4xl mx-auto space-y-5">
        <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
          Administration Settings
        </h1>

        <div className="bg-white border border-[var(--border-sand)] rounded-xl p-5 space-y-2 text-sm">
          <div className="font-semibold text-base">Signed-In Session</div>
          <div>Name: {user?.fullName}</div>
          <div>Email: {user?.email}</div>
          <div>Roles: {user?.roles.join(", ")}</div>
          <div>
            Backend API:{" "}
            <code>
              {process.env.NEXT_PUBLIC_API_BASE_URL ??
                "http://localhost:8080/api/v1"}
            </code>
          </div>
        </div>
      </div>
    </AdminShell>
  );
}
