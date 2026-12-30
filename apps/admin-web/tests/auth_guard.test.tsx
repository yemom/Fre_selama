import { describe, it, expect } from "vitest";
import { isAdminUser } from "../src/services/apiClient";
import type { UserSummary } from "../src/types/api";

describe("Admin Authorization Guard", () => {
  const baseUser: UserSummary = {
    id: "u1",
    email: "user@freselama.org",
    fullName: "Test User",
    preferredLanguage: "am",
    active: true,
    status: "ACTIVE",
    roles: ["USER"],
    permissions: [],
  };

  it("blocks ordinary USER accounts from admin dashboard", () => {
    expect(isAdminUser(baseUser)).toBe(false);
    expect(isAdminUser(null)).toBe(false);
  });

  it("blocks disabled admin accounts", () => {
    expect(
      isAdminUser({ ...baseUser, active: false, roles: ["SUPER_ADMIN"] })
    ).toBe(false);
  });

  it("allows active SUPER_ADMIN, REVIEWER, and EDITOR accounts", () => {
    expect(isAdminUser({ ...baseUser, roles: ["SUPER_ADMIN"] })).toBe(true);
    expect(isAdminUser({ ...baseUser, roles: ["REVIEWER"] })).toBe(true);
    expect(isAdminUser({ ...baseUser, roles: ["EDITOR"] })).toBe(true);
  });
});
