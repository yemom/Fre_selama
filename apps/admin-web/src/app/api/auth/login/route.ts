import { NextResponse } from "next/server";
import {
  clearAuthCookies,
  getBackendApiBase,
  isStaffUser,
  setAuthCookies,
} from "@/lib/serverAuth";
import type { AuthResponse } from "@/types/api";

export async function POST(req: Request) {
  try {
    const body = await req.json();
    const backendRes = await fetch(`${getBackendApiBase()}/auth/login`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(body),
      cache: "no-store",
    });

    const data = await backendRes.json().catch(() => ({}));
    if (!backendRes.ok) {
      return NextResponse.json(
        { message: data.message || "Invalid email or password" },
        { status: backendRes.status }
      );
    }

    const auth = data as AuthResponse;
    if (!isStaffUser(auth.user)) {
      const denied = NextResponse.json(
        {
          message:
            "Access denied. Ordinary USER accounts cannot access the Super Admin dashboard.",
        },
        { status: 403 }
      );
      clearAuthCookies(denied);
      return denied;
    }

    // Never return raw tokens to browser JavaScript; store them in HttpOnly cookies.
    const res = NextResponse.json({ user: auth.user }, { status: 200 });
    setAuthCookies(res, auth);
    return res;
  } catch {
    return NextResponse.json(
      { message: "Unable to reach authentication service" },
      { status: 502 }
    );
  }
}
