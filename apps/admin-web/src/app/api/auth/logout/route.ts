import { NextResponse } from "next/server";
import {
  clearAuthCookies,
  getBackendApiBase,
  readAuthCookies,
} from "@/lib/serverAuth";

export async function POST() {
  const { refreshToken } = await readAuthCookies();
  if (refreshToken) {
    await fetch(`${getBackendApiBase()}/auth/logout`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ refreshToken }),
      cache: "no-store",
    }).catch(() => undefined);
  }

  const res = NextResponse.json({ ok: true }, { status: 200 });
  clearAuthCookies(res);
  return res;
}
