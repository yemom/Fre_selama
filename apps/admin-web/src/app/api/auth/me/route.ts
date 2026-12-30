import { NextResponse } from "next/server";
import {
  clearAuthCookies,
  getBackendApiBase,
  isStaffUser,
  readAuthCookies,
  rotateRefreshToken,
  setAuthCookies,
} from "@/lib/serverAuth";
import type { UserSummary } from "@/types/api";

export async function GET() {
  const { accessToken, refreshToken } = await readAuthCookies();
  if (!accessToken && !refreshToken) {
    return NextResponse.json({ message: "Not authenticated" }, { status: 401 });
  }

  let currentAccess = accessToken;
  let rotatedAuth = null;

  if (currentAccess) {
    const meRes = await fetch(`${getBackendApiBase()}/auth/me`, {
      headers: { Authorization: `Bearer ${currentAccess}` },
      cache: "no-store",
    });
    if (meRes.ok) {
      const user = (await meRes.json()) as UserSummary;
      if (!isStaffUser(user)) {
        const denied = NextResponse.json({ message: "Forbidden" }, { status: 403 });
        clearAuthCookies(denied);
        return denied;
      }
      return NextResponse.json(user, { status: 200 });
    }
    if (meRes.status !== 401 && meRes.status !== 403) {
      return NextResponse.json(
        { message: "Authentication check failed" },
        { status: meRes.status }
      );
    }
  }

  if (refreshToken) {
    rotatedAuth = await rotateRefreshToken(refreshToken);
    if (rotatedAuth) {
      currentAccess = rotatedAuth.accessToken;
      const res = NextResponse.json(rotatedAuth.user, { status: 200 });
      setAuthCookies(res, rotatedAuth);
      return res;
    }
  }

  const unauthorized = NextResponse.json(
    { message: "Session expired" },
    { status: 401 }
  );
  clearAuthCookies(unauthorized);
  return unauthorized;
}
