"use client";

import React, { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { FreSelamaEmblem } from "@/components/FreSelamaEmblem";
import {
  api,
  clearSession,
  getStoredUser,
  isAdminUser,
  saveSession,
} from "@/services/apiClient";

export default function LoginPage() {
  const router = useRouter();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    const existing = getStoredUser();
    if (isAdminUser(existing)) {
      router.replace("/dashboard");
    }
  }, [router]);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    setLoading(true);
    try {
      const auth = await api.login(email, password);
      if (!isAdminUser(auth.user)) {
        clearSession();
        setError(
          "Access denied. Active SUPER_ADMIN, REVIEWER, or EDITOR role required."
        );
        setLoading(false);
        return;
      }
      saveSession(auth);
      router.replace("/dashboard");
    } catch (err) {
      setError(err instanceof Error ? err.message : "Authentication failed");
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="min-h-screen flex items-center justify-center bg-[var(--bg-parchment)] p-4">
      <div className="w-full max-w-md bg-white border border-[var(--border-sand)] rounded-2xl shadow-sm p-8">
        <div className="flex flex-col items-center text-center mb-6">
          <FreSelamaEmblem className="w-16 h-16 mb-3" />
          <h1 className="text-2xl font-bold text-[var(--manuscript-indigo)] ethiopic-serif">
            ፍሬ ሰላማ ሰ/ት ቤት
          </h1>
          <p className="text-sm text-[var(--text-muted)] mt-1">
            Fre Selama Super Admin & Editorial Portal
          </p>
        </div>

        {error && (
          <div
            role="alert"
            className="mb-4 p-3 rounded-lg bg-[#B95135]/10 border border-[#B95135]/30 text-[#B95135] text-sm"
          >
            {error}
          </div>
        )}

        <form onSubmit={handleSubmit} className="space-y-4">
          <div>
            <label
              htmlFor="email"
              className="block text-sm font-medium text-[var(--text-charcoal)] mb-1"
            >
              Email Address
            </label>
            <input
              id="email"
              type="email"
              required
              autoComplete="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="admin@freselama.org"
              className="w-full px-3.5 py-2.5 rounded-lg border border-[var(--border-sand)] bg-[var(--bg-parchment)]/40 focus:outline-none focus:ring-2 focus:ring-[var(--manuscript-indigo)]"
            />
          </div>

          <div>
            <label
              htmlFor="password"
              className="block text-sm font-medium text-[var(--text-charcoal)] mb-1"
            >
              Password
            </label>
            <input
              id="password"
              type="password"
              required
              autoComplete="current-password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              className="w-full px-3.5 py-2.5 rounded-lg border border-[var(--border-sand)] bg-[var(--bg-parchment)]/40 focus:outline-none focus:ring-2 focus:ring-[var(--manuscript-indigo)]"
            />
          </div>

          <button
            type="submit"
            disabled={loading}
            className="w-full py-2.5 rounded-lg bg-[var(--manuscript-indigo)] hover:bg-[var(--manuscript-indigo-dark)] text-white font-semibold transition-colors disabled:opacity-60 cursor-pointer"
          >
            {loading ? "Signing in..." : "Sign In"}
          </button>
        </form>
      </div>
    </div>
  );
}
