import { NextRequest, NextResponse } from "next/server";
import {
  clearAuthCookies,
  getBackendApiBase,
  readAuthCookies,
  rotateRefreshToken,
  setAuthCookies,
} from "@/lib/serverAuth";
import type { AuthResponse } from "@/types/api";

async function forward(
  req: NextRequest,
  context: { params: Promise<{ path: string[] }> }
) {
  const { path } = await context.params;
  const joined = path.join("/");
  if (!joined.startsWith("admin/")) {
    return NextResponse.json({ message: "Forbidden proxy path" }, { status: 403 });
  }

  const { accessToken, refreshToken } = await readAuthCookies();
  if (!accessToken && !refreshToken) {
    return NextResponse.json({ message: "Not authenticated" }, { status: 401 });
  }

  const search = req.nextUrl.search || "";
  const targetUrl = `${getBackendApiBase()}/${joined}${search}`;
  const bodyText =
    req.method === "GET" || req.method === "HEAD" ? undefined : await req.text();

  const callBackend = (token: string) =>
    fetch(targetUrl, {
      method: req.method,
      headers: {
        Authorization: `Bearer ${token}`,
        "Content-Type": req.headers.get("content-type") || "application/json",
      },
      body: bodyText,
      cache: "no-store",
    });

  let rotatedAuth: AuthResponse | null = null;
  let activeAccess = accessToken;

  if (!activeAccess && refreshToken) {
    rotatedAuth = await rotateRefreshToken(refreshToken);
    activeAccess = rotatedAuth?.accessToken ?? null;
  }

  if (!activeAccess) {
    const expired = NextResponse.json({ message: "Session expired" }, { status: 401 });
    clearAuthCookies(expired);
    return expired;
  }

  let backendRes = await callBackend(activeAccess);

  if (backendRes.status === 401 && refreshToken && !rotatedAuth) {
    rotatedAuth = await rotateRefreshToken(refreshToken);
    if (!rotatedAuth) {
      const expired = NextResponse.json({ message: "Session expired" }, { status: 401 });
      clearAuthCookies(expired);
      return expired;
    }
    backendRes = await callBackend(rotatedAuth.accessToken);
  }

  if (backendRes.status === 204) {
    const emptyRes = new NextResponse(null, { status: 204 });
    if (rotatedAuth) setAuthCookies(emptyRes, rotatedAuth);
    return emptyRes;
  }

  const text = await backendRes.text();
  const nextRes = new NextResponse(text, {
    status: backendRes.status,
    headers: {
      "Content-Type":
        backendRes.headers.get("content-type") || "application/json",
    },
  });
  if (rotatedAuth) {
    setAuthCookies(nextRes, rotatedAuth);
  }
  return nextRes;
}

export const GET = forward;
export const POST = forward;
export const PUT = forward;
export const PATCH = forward;
export const DELETE = forward;
