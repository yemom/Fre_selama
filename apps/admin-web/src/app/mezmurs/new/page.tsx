"use client";

import React from "react";
import Link from "next/link";
import { AdminShell } from "@/components/AdminShell";
import { MezmurEditorForm } from "@/components/MezmurEditorForm";

export default function NewMezmurPage() {
  return (
    <AdminShell>
      <div className="max-w-5xl mx-auto space-y-5">
        <div className="flex items-center justify-between">
          <div>
            <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)]">
              Create New Mezmur
            </h1>
            <p className="text-sm text-[var(--text-muted)]">
              Starts in DRAFT status. Add language renditions before submitting for review.
            </p>
          </div>
          <Link
            href="/mezmurs"
            className="text-sm text-[var(--manuscript-indigo)] hover:underline"
          >
            Back to Library
          </Link>
        </div>
        <MezmurEditorForm />
      </div>
    </AdminShell>
  );
}


