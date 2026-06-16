import styled from "styled-components";

const COLORS: Record<string, string> = {
  online: "var(--good)",
  idle: "var(--warn)",
  offline: "var(--text-faint)",
};

// The $ prefix marks a transient prop so styled-components doesn't forward it to the DOM.
export const StatusDot = styled.span<{ $status: string }>`
  display: inline-block;
  width: 8px;
  height: 8px;
  border-radius: 9999px;
  margin-right: 8px;
  flex: none;
  background: ${({ $status }) => COLORS[$status] ?? "var(--text-faint)"};
`;
