export type PeriodKey = "month" | "quarter" | "ytd" | "custom";

export type ThemeMode = "dark" | "light";

export type CustomRange = {
	startDate: string;
	endDate: string;
};

export type AuthUser = {
	id: number;
	name: string;
	email: string;
	role: string;
	team_id: number | null;
	team: string | null;
};

export type KpiDelta = {
	display: string;
	value: number;
	percent: number | null;
	direction: "up" | "down" | "flat";
	sentiment: "good" | "bad" | "neutral";
};

export type KpiTile = {
	key: string;
	label: string;
	format: "integer" | "percent" | "hours" | "thousands";
	value: number;
	previous: number;
	delta: KpiDelta;
};

export type KpiResponse = {
	period: {
		key: string;
		label: string;
		current_start: string;
		current_end: string;
		previous_start: string;
		previous_end: string;
	};
	kpis: KpiTile[];
};

export type ActivityWeek = {
	week: string;
	sessions: number;
	completions: number;
	assessments: number;
};

export type SkillCoverage = {
	skill: string;
	coverage: number;
};

export type CompletionWeek = {
	week: string;
	human: number;
	ai: number;
};

export type TrendingCourse = {
	title: string;
	enrollments: number;
};

export type FleetMemberApi = {
	id: string;
	type: "human" | "ai";
	name: string;
	role: string;
	status: string;
	tasks_completed: number | null;
};

export type FleetMember = {
	id: string;
	type: "human" | "ai";
	name: string;
	role: string;
	status: string;
	tasks: number | null;
};

export type InsightSeverity = "high" | "medium" | "low";

export type InsightDetail = {
	columns: string[];
	rows: string[][];
};

export type Insight = {
	id: string;
	category: string;
	severity: InsightSeverity;
	title: string;
	message: string;
	action: string;
	detail: InsightDetail;
};
