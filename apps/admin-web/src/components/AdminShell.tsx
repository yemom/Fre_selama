"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { usePathname, useRouter } from "next/navigation";
import {
  BookOpen,
  CheckSquare,
  FileText,
  History,
  LayoutDashboard,
  LogOut,
  MessageSquarePlus,
  Tags,
  Users,
} from "lucide-react";
import { FreSelamaEmblem } from "./FreSelamaEmblem";
import {
  api,
  clearSession,
  getStoredUser,
  isAdminUser,
} from "@/services/apiClient";
import type { UserSummary } from "@/types/api";

const NAV_ITEMS = [
  { href: "/dashboard", label: "Overview", icon: LayoutDashboard },
  { href: "/mezmurs", label: "Mezmur Library", icon: BookOpen },
  { href: "/categories", label: "Categories", icon: Tags },
  { href: "/review-queue", label: "Review Queue", icon: CheckSquare },
  { href: "/revisions", label: "Revisions", icon: FileText },
  { href: "/contributions", label: "Contributions", icon: MessageSquarePlus },
  { href: "/users", label: "Users", icon: Users },
  { href: "/roles", label: "Roles", icon: FileText },
  { href: "/audit-logs", label: "Audit & Sync", icon: History },
  { href: "/settings", label: "Settings", icon: FileText },
];

export function AdminShell({ children }: { children: React.ReactNode }) {
  const pathname = usePathname();
  const router = useRouter();
  const [user, setUser] = useState<UserSummary | null>(null);
  const [ready, setReady] = useState(false);

  useEffect(() => {
    let active = true;
    const stored = getStoredUser();
    if (!isAdminUser(stored)) {
      clearSession();
      router.replace("/login");
      return;
    }
    setUser(stored);
    setReady(true);

    api
      .me()
      .then((fresh) => {
        if (!active) return;
        if (!isAdminUser(fresh)) {
          clearSession();
          router.replace("/login");
        } else {
          setUser(fresh);
        }
      })
      .catch(() => {
        if (!active) return;
        clearSession();
        router.replace("/login");
      });

    return () => {
      active = false;
    };
  }, [router]);

  if (!ready) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-[var(--bg-parchment)] text-[var(--text-muted)]">
        Loading ፍሬ ሰላማ Admin...
      </div>
    );
  }

  async function handleLogout() {
    await api.logout();
    router.replace("/login");
  }

  return (
    <div className="min-h-screen flex bg-[var(--bg-parchment)]">
      {/* Sidebar */}
      <aside className="w-64 shrink-0 bg-[var(--manuscript-indigo)] text-[#F5EBD4] flex flex-col border-r border-[#192A46]">
        <div className="p-5 flex items-center gap-3 border-b border-white/10">
          <FreSelamaEmblem className="w-10 h-10 shrink-0" />
          <div>
            <div className="text-base font-bold tracking-wide ethiopic-serif">ፍሬ ሰላማ ሰ/ት ቤት</div>
            <div className="text-xs text-[#E3C982]">Fre Selama Super Admin</div>
          </div>
        </div>

        <nav className="flex-1 p-3 space-y-1">
          {NAV_ITEMS.map((item) => {
            const Icon = item.icon;
            const active =
              item.href === "/"
                ? pathname === "/"
                : pathname.startsWith(item.href);
            return (
              <Link
                key={item.href}
                href={item.href}
                className={`flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm transition-colors ${
                  active
                    ? "bg-[#C49A42] text-[#1A1612] font-semibold"
                    : "text-[#F5EBD4]/85 hover:bg-white/10"
                }`}
              >
                <Icon className="w-4 h-4 shrink-0" />
                <span>{item.label}</span>
              </Link>
            );
          })}
        </nav>

        <div className="p-4 border-t border-white/10 text-xs">
          <div className="font-semibold truncate">{user?.fullName}</div>
          <div className="text-[#F5EBD4]/70 truncate">{user?.email}</div>
          <div className="mt-1 flex flex-wrap gap-1">
            {user?.roles.map((r) => (
              <span
                key={r}
                className="px-1.5 py-0.5 rounded bg-white/10 text-[#E3C982] text-[10px]"
              >
                {r}
              </span>
            ))}
          </div>
          <button
            onClick={handleLogout}
            className="mt-3 w-full flex items-center justify-center gap-2 py-2 rounded-lg bg-white/10 hover:bg-white/20 text-xs font-medium transition-colors cursor-pointer"
          >
            <LogOut className="w-3.5 h-3.5" />
            Sign Out
          </button>
        </div>
      </aside>

      {/* Main content */}
      <main className="flex-1 min-w-0 p-6 lg:p-8 overflow-y-auto">
        {children}
      </main>
    </div>
  );
}

export function StatusBadge({ status }: { status: string }) {
  const styles: Record<string, string> = {
    DRAFT: "bg-stone-200 text-stone-800",
    SUBMITTED_FOR_REVIEW: "bg-amber-100 text-amber-900",
    UNDER_REVIEW: "bg-sky-100 text-sky-900",
    CHANGES_REQUESTED: "bg-orange-100 text-orange-900",
    APPROVED: "bg-emerald-100 text-emerald-900",
    PUBLISHED: "bg-[#263C63] text-[#F5EBD4]",
    WITHDRAWN: "bg-stone-400 text-white",
    PENDING: "bg-amber-100 text-amber-900",
    REJECTED: "bg-[#B95135] text-white",
  };
  return (
    <span
      className={`inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium ${
        styles[status] ?? "bg-stone-200 text-stone-800"
      }`}
    >
      {status.replaceAll("_", " ")}
    </span>
  );
}


