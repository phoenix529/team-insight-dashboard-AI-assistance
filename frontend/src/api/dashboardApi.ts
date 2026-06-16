import { apiClient as api } from "./apiClient";
import type {
  ActivityWeek,
  AuthUser,
  CompletionWeek,
  FleetMember,
  FleetMemberApi,
  Insight,
  KpiResponse,
  PeriodKey,
  SkillCoverage,
  TrendingCourse,
} from "../types/dashboard";

type DashboardQueryParams = {
  period?: PeriodKey;
  startDate?: string;
  endDate?: string;
};

const PERIOD_MAP: Record<PeriodKey, string> = {
  month: "this_month",
  quarter: "this_quarter",
  ytd: "ytd",
  custom: "custom",
};

export function toApiParams(params: DashboardQueryParams): Record<string, string> {
  const apiParams: Record<string, string> = {};
  if (params.period) {
    apiParams.period = PERIOD_MAP[params.period];
  }
  if (params.startDate) {
    apiParams.start = params.startDate;
  }
  if (params.endDate) {
    apiParams.end = params.endDate;
  }
  return apiParams;
}

export type AssistantChatMessage = {
  role: "user" | "assistant";
  content: string;
};

export type AssistantContext = {
  kpis: Record<string, number>;
  activity: ActivityWeek[];
  fleet: FleetMember[];
  insights: Insight[];
  skills: SkillCoverage[];
};

type AssistantChatRequest = {
  message: string;
  history?: AssistantChatMessage[];
  context?: AssistantContext;
};

export type AssistantChatResponse = {
  reply: string;
  model?: string;
  provider?: string;
};

export const login = async (
  email: string,
  password: string,
): Promise<{ token: string; user: AuthUser }> => {
  const { data } = await api.post("/auth/login", {
    email,
    password,
    device_name: "dashboard-web",
  });
  return data;
};

export const getMe = async (signal?: AbortSignal): Promise<AuthUser> => {
  const { data } = await api.get("/auth/me", { signal });
  return data.user;
};

export const logout = async (): Promise<void> => {
  await api.post("/auth/logout");
};

export const getKpis = async (
  params: DashboardQueryParams = {},
  signal?: AbortSignal,
): Promise<KpiResponse> => {
  const { data } = await api.get("/dashboard/kpis", { params: toApiParams(params), signal });
  return data;
};

// All list endpoints share the same `{ data: T[] }` envelope.
const getList =
  <T>(path: string) =>
  async (params: DashboardQueryParams = {}, signal?: AbortSignal): Promise<T[]> => {
    const { data } = await api.get<{ data: T[] }>(path, { params: toApiParams(params), signal });
    return data.data ?? [];
  };

export const getActivity = getList<ActivityWeek>("/dashboard/activity");

export const getSkills = getList<SkillCoverage>("/dashboard/skills");

export const getCompletion = getList<CompletionWeek>("/dashboard/completion");

export const getTrending = getList<TrendingCourse>("/dashboard/trending");

export const getInsights = getList<Insight>("/dashboard/insights");

export const getFleet = async (
  params: DashboardQueryParams = {},
  signal?: AbortSignal,
): Promise<FleetMember[]> => {
  const { data } = await api.get<{ data: FleetMemberApi[] }>("/dashboard/fleet", { params: toApiParams(params), signal });
  return (data.data ?? []).map(
    (item: FleetMemberApi): FleetMember => ({
      id: item.id,
      type: item.type === "ai" ? "ai" : "human",
      name: item.name,
      role: item.role,
      status: item.status,
      tasks: item.tasks_completed,
    }),
  );
};

export const getPreferences = async (
  signal?: AbortSignal,
): Promise<Record<string, string>> => {
  const { data } = await api.get("/preferences", { signal });
  return data.data ?? {};
};

export const savePreference = async (
  widget: string,
  viewType: string,
): Promise<void> => {
  await api.put(`/preferences/${widget}`, { view_type: viewType });
};

export const askAssistant = async (payload: AssistantChatRequest) => {
  const { data } = await api.post<AssistantChatResponse>("/assistant/chat", payload);
  return data;
};
