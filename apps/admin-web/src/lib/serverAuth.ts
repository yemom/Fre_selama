import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import type { AuthResponse, UserSummary } from "@/types/api";

export const ACCESS_COOKIE = "fs_access";
export const REFRESH_COOKIE = "fs_refresh";

const ACCESS_MAX_AGE_SECONDS = 15 * 60; // 15 minutes
const REFRESH_MAX_AGE_SECONDS = 30 * 24 * 60 * 60; // 30 days

export function getBackendApiBase(): string {
  return (
    process.env.API_INTERNAL_URL ||
    process.env.NEXT_PUBLIC_API_BASE_URL ||
    "http://localhost:8080/api/v1"
  ).replace(/\/$/, "");
}

export function isStaffUser(user?: UserSummary | null): boolean {
  if (!user || user.status !== "ACTIVE") return false;
  return user.roles.some(
    (r) => r === "SUPER_ADMIN" || r === "REVIEWER" || r === "EDITOR"
  );
}

function cookieBaseOptions(maxAge: number) {
  return {
    httpOnly: true,
    sameSite: "lax" as const,
    secure: process.env.NODE_ENV === "production",
    path: "/",
    maxAge,
  };
}

export function setAuthCookies(res: NextResponse, auth: AuthResponse): void {
  const accessMaxAge = auth.expiresInMs
    ? Math.max(60, Math.floor(auth.expiresInMs / 1000))
    : ACCESS_MAX_AGE_SECONDS;
  res.cookies.set(
    ACCESS_COOKIE,
    auth.accessToken,
    cookieBaseOptions(accessMaxAge)
  );
  res.cookies.set(
    REFRESH_COOKIE,
    auth.refreshToken,
    cookieBaseOptions(REFRESH_MAX_AGE_SECONDS)
  );
}

export function clearAuthCookies(res: NextResponse): void {
  res.cookies.set(ACCESS_COOKIE, "", cookieBaseOptions(0));
  res.cookies.set(REFRESH_COOKIE, "", cookieBaseOptions(0));
}

export async function readAuthCookies(): Promise<{
  accessToken: string | null;
  refreshToken: string | null;
}> {
  const store = await cookies();
  return {
    accessToken: store.get(ACCESS_COOKIE)?.value ?? null,
    refreshToken: store.get(REFRESH_COOKIE)?.value ?? null,
  };
}

export async function rotateRefreshToken(
  refreshToken: string
): Promise<AuthResponse | null> {
  const backendRes = await fetch(`${getBackendApiBase()}/auth/refresh`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ refreshToken }),
    cache: "no-store",
  });
  if (!backendRes.ok) {
    return null;
  }
  const auth = (await backendRes.json()) as AuthResponse;
  if (!isStaffUser(auth.user)) {
    return null;
  }
  return auth;
}
