export function firstNameOf(
  name: string | null | undefined,
  fallback = "there",
): string {
  const trimmed = name?.trim() ?? "";
  return trimmed.split(/\s+/)[0] || fallback;
}

export function initialsOf(
  name: string | null | undefined,
  fallback = "?",
): string {
  const trimmed = name?.trim() ?? "";
  return (
    trimmed
      .split(/\s+/)
      .filter(Boolean)
      .slice(0, 2)
      .map((part) => part[0])
      .join("")
      .toUpperCase() || fallback
  );
}
