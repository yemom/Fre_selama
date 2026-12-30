import { describe, it, expect } from "vitest";
import React from "react";
import { render, screen } from "@testing-library/react";
import "@testing-library/jest-dom";
import { StatusBadge } from "../src/components/AdminShell";

describe("AdminShell StatusBadge", () => {
  it("renders workflow status labels cleanly", () => {
    render(<StatusBadge status="SUBMITTED_FOR_REVIEW" />);
    expect(screen.getByText("SUBMITTED FOR REVIEW")).toBeInTheDocument();
  });
});
