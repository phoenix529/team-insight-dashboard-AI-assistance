import { describe, expect, it } from "vitest";

import { firstNameOf, initialsOf } from "./userDisplay";

describe("firstNameOf", () => {
  it("returns the first word of a full name", () => {
    expect(firstNameOf("John Doe")).toBe("John");
  });

  it("handles a single-word name", () => {
    expect(firstNameOf("Cher")).toBe("Cher");
  });

  it("falls back for null, undefined, empty, or whitespace-only names", () => {
    expect(firstNameOf(null)).toBe("there");
    expect(firstNameOf(undefined)).toBe("there");
    expect(firstNameOf("")).toBe("there");
    expect(firstNameOf("   ")).toBe("there");
  });

  it("accepts a custom fallback", () => {
    expect(firstNameOf("", "friend")).toBe("friend");
  });
});

describe("initialsOf", () => {
  it("uses the first two words' initials, uppercased", () => {
    expect(initialsOf("alice bob")).toBe("AB");
    expect(initialsOf("Alice Bob Carol")).toBe("AB");
  });

  it("handles a single-word name", () => {
    expect(initialsOf("Xavier")).toBe("X");
  });

  it("collapses surrounding and repeated whitespace", () => {
    expect(initialsOf("  Mary   Jane  ")).toBe("MJ");
  });

  it("falls back for empty or null names", () => {
    expect(initialsOf("")).toBe("?");
    expect(initialsOf(null)).toBe("?");
    expect(initialsOf(null, "NA")).toBe("NA");
  });
});
