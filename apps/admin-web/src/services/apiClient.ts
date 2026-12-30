import type {
  AccountStatus,
  ArtistDto,
  AuditLogDto,
  AuthResponse,
  CategoryDto,
  ContributionDto,
  LanguageDto,
  MezmurDetailDto,
  MezmurSummaryDto,
  PageResponse,
  PermissionDto,
  RevisionDto,
  SyncAnalyticsDto,
  UserSummary,
  WorkflowStatus,
} from "@/types/api";

const USER_KEY = "fs_admin_user";

const ADMIN_ROLES = new Set(["SUPER_ADMIN", "REVIEWER", "EDITOR"]);

export function isAdminUser(user: UserSummary | null): boolean {
  if (!user || !user.active) return false;
  return user.roles.some((r) => ADMIN_ROLES.has(r));
}

export function getStoredUser(): UserSummary | null {
  if (typeof window === "undefined") return null;
  const raw = localStorage.getItem(USER_KEY);
  if (!raw) return null;
  try {
    return JSON.parse(raw) as UserSummary;
  } catch {
    return null;
  }
}

export function setStoredUser(user: UserSummary | null) {
  if (typeof window === "undefined") return;
  if (!user) {
    localStorage.removeItem(USER_KEY);
  } else {
    localStorage.setItem(USER_KEY, JSON.stringify(user));
  }
}

export function saveSession(auth: AuthResponse) {
  setStoredUser(auth.user);
}

export function clearSession() {
  if (typeof window === "undefined") return;
  localStorage.removeItem(USER_KEY);
}

async function request<T>(path: string, init: RequestInit = {}): Promise<T> {
  const headers = new Headers(init.headers);
  if (!headers.has("Content-Type") && init.body) {
    headers.set("Content-Type", "application/json");
  }

  const url = path.startsWith("/api/") ? path : `/api/proxy${path}`;
  const res = await fetch(url, {
    ...init,
    headers,
    credentials: "include",
  });

  if (res.status === 401 && typeof window !== "undefined") {
    clearSession();
    if (window.location.pathname !== "/login" && path !== "/api/auth/login") {
      window.location.replace("/login");
    }
  }

  if (!res.ok) {
    const body = await res.json().catch(() => ({}));
    throw new Error(body.message || `Request failed (${res.status})`);
  }

  if (res.status === 204) return undefined as T;
  return (await res.json()) as T;
}

export const api = {
  login: async (email: string, password: string): Promise<AuthResponse> => {
    const data = await request<{ user: UserSummary }>("/api/auth/login", {
      method: "POST",
      body: JSON.stringify({ email, password }),
    });
    setStoredUser(data.user);
    return {
      accessToken: "",
      refreshToken: "",
      expiresInMs: 0,
      user: data.user,
    };
  },
  me: async (): Promise<UserSummary> => {
    const user = await request<UserSummary>("/api/auth/me");
    setStoredUser(user);
    return user;
  },
  logout: async () => {
    clearSession();
    await fetch("/api/auth/logout", {
      method: "POST",
      credentials: "include",
    }).catch(() => undefined);
  },

  // Mezmurs & Workflow
  listMezmurs: (status?: WorkflowStatus, page = 0, size = 25) => {
    const params = new URLSearchParams({
      page: String(page),
      size: String(size),
    });
    if (status) params.set("status", status);
    return request<PageResponse<MezmurSummaryDto>>(
      `/admin/mezmurs?${params.toString()}`
    );
  },
  getMezmur: (id: string) => request<MezmurDetailDto>(`/admin/mezmurs/${id}`),
  createMezmur: (payload: unknown) =>
    request<MezmurDetailDto>("/admin/mezmurs", {
      method: "POST",
      body: JSON.stringify(payload),
    }),
  updateMezmur: (id: string, payload: unknown) =>
    request<MezmurDetailDto>(`/admin/mezmurs/${id}`, {
      method: "PUT",
      body: JSON.stringify(payload),
    }),
  submitReview: (id: string) =>
    request<MezmurDetailDto>(`/admin/mezmurs/${id}/submit-review`, {
      method: "POST",
    }),
  startReview: (id: string) =>
    request<MezmurDetailDto>(`/admin/mezmurs/${id}/start-review`, {
      method: "POST",
    }),
  approveMezmur: (id: string) =>
    request<MezmurDetailDto>(`/admin/mezmurs/${id}/approve`, {
      method: "POST",
    }),
  rejectMezmur: (id: string, reason: string) =>
    request<MezmurDetailDto>(`/admin/mezmurs/${id}/reject`, {
      method: "POST",
      body: JSON.stringify({ reason }),
    }),
  requestChangesMezmur: (id: string, reason: string) =>
    request<MezmurDetailDto>(`/admin/mezmurs/${id}/request-changes`, {
      method: "POST",
      body: JSON.stringify({ reason }),
    }),
  withdrawMezmur: (id: string) =>
    request<MezmurDetailDto>(`/admin/mezmurs/${id}/withdraw`, {
      method: "POST",
    }),
  publishMezmur: (id: string, changeSummary?: string) =>
    request<MezmurDetailDto>(`/admin/mezmurs/${id}/publish`, {
      method: "POST",
      body: JSON.stringify({ changeSummary }),
    }),
  deleteMezmur: (id: string) =>
    request<void>(`/admin/mezmurs/${id}`, { method: "DELETE" }),
  listRevisions: (id: string) =>
    request<RevisionDto[]>(`/admin/mezmurs/${id}/revisions`),
  rollbackRevision: (mezmurId: string, revisionId: string) =>
    request<MezmurDetailDto>(
      `/admin/mezmurs/${mezmurId}/revisions/${revisionId}/rollback`,
      { method: "POST" }
    ),

  // Taxonomy
  listLanguages: () => request<LanguageDto[]>("/admin/languages"),
  createLanguage: (payload: unknown) =>
    request<LanguageDto>("/admin/languages", {
      method: "POST",
      body: JSON.stringify(payload),
    }),
  listCategories: () => request<CategoryDto[]>("/admin/categories"),
  createCategory: (payload: unknown) =>
    request<CategoryDto>("/admin/categories", {
      method: "POST",
      body: JSON.stringify(payload),
    }),
  updateCategory: (id: string, payload: unknown) =>
    request<CategoryDto>(`/admin/categories/${id}`, {
      method: "PUT",
      body: JSON.stringify(payload),
    }),
  deleteCategory: (id: string) =>
    request<void>(`/admin/categories/${id}`, { method: "DELETE" }),
  listArtists: () => request<ArtistDto[]>("/admin/artists"),
  createArtist: (payload: unknown) =>
    request<ArtistDto>("/admin/artists", {
      method: "POST",
      body: JSON.stringify(payload),
    }),

  // Contributions
  listContributions: (page = 0) =>
    request<PageResponse<ContributionDto>>(
      `/admin/contributions?page=${page}&size=25`
    ),
  reviewContribution: (
    id: string,
    status: "APPROVED" | "REJECTED" | "UNDER_REVIEW",
    reviewNotes: string
  ) =>
    request<ContributionDto>(`/admin/contributions/${id}/review`, {
      method: "POST",
      body: JSON.stringify({ status, reviewNotes }),
    }),

  // Users, Audit & Sync Analytics
  listUsers: (params?: { q?: string; role?: string; status?: AccountStatus }) => {
    const sp = new URLSearchParams();
    if (params?.q) sp.set("q", params.q);
    if (params?.role) sp.set("role", params.role);
    if (params?.status) sp.set("status", params.status);
    const qs = sp.toString();
    return request<UserSummary[]>(`/admin/users${qs ? `?${qs}` : ""}`);
  },
  getUser: (id: string) => request<UserSummary>(`/admin/users/${id}`),
  listRoles: () => request<unknown[]>("/admin/roles"),
  updateRole: (
    id: string,
    payload: { description?: string; permissionCodes: string[] }
  ) =>
    request<unknown>(`/admin/roles/${id}`, {
      method: "PUT",
      body: JSON.stringify(payload),
    }),
  listPermissions: () => request<PermissionDto[]>("/admin/permissions"),
  deleteUser: (id: string) =>
    request<void>(`/admin/users/${id}`, { method: "DELETE" }),
  createAdminUser: (payload: {
    email: string;
    password: string;
    fullName: string;
    phoneNumber?: string;
    preferredLanguage?: string;
    status?: AccountStatus;
    roles: string[];
  }) =>
    request<UserSummary>("/admin/users", {
      method: "POST",
      body: JSON.stringify(payload),
    }),
  updateAdminUser: (
    id: string,
    payload: {
      fullName: string;
      phoneNumber?: string;
      preferredLanguage?: string;
      roles: string[];
    }
  ) =>
    request<UserSummary>(`/admin/users/${id}`, {
      method: "PUT",
      body: JSON.stringify(payload),
    }),
  updateUserStatus: (id: string, status: AccountStatus) =>
    request<UserSummary>(`/admin/users/${id}/status`, {
      method: "PATCH",
      body: JSON.stringify({ status }),
    }),
  resetUserPassword: (id: string, temporaryPassword: string) =>
    request<void>(`/admin/users/${id}/reset-password`, {
      method: "POST",
      body: JSON.stringify({ temporaryPassword }),
    }),
  getUserAuditLogs: (id: string, page = 0) =>
    request<PageResponse<AuditLogDto>>(
      `/admin/users/${id}/audit-logs?page=${page}&size=30`
    ),
  updateUserRoles: (id: string, roles: string[], active: boolean) =>
    request<UserSummary>(`/admin/users/${id}/roles`, {
      method: "PUT",
      body: JSON.stringify({ roles, active }),
    }),
  listAuditLogs: (page = 0) =>
    request<PageResponse<AuditLogDto>>(`/admin/audit-logs?page=${page}&size=30`),
  getSyncAnalytics: () => request<SyncAnalyticsDto>("/admin/sync/analytics"),
};


