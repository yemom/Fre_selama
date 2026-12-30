"use client";

import { useEffect } from "react";
import { useRouter } from "next/navigation";
import { getStoredUser, isAdminUser } from "@/services/apiClient";

export default function RootRedirectPage() {
  const router = useRouter();

  useEffect(() => {
    const user = getStoredUser();
    if (isAdminUser(user)) {
      router.replace("/dashboard");
    } else {
      router.replace("/login");
    }
  }, [router]);

  return (
    <div className="min-h-screen flex items-center justify-center bg-[var(--bg-parchment)] text-sm text-[var(--text-muted)]">
      Redirecting...
    </div>
  );
}
