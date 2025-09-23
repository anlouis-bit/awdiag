export type PlanKey = "Launch" | "Grow" | "Dominate";

export interface PlanEntitlements {
	key: PlanKey;
	label: string;
	monthlyAllocation: number;
	topupPricePer10kUsd: number;
	rolloverPercent: number; // percent of unused tokens that can roll over at cycle end
	supportSlaHours: number;
}

export const PLANS: Record<PlanKey, PlanEntitlements> = {
	Launch: {
		key: "Launch",
		label: "Launch",
		monthlyAllocation: 12_000,
		topupPricePer10kUsd: 9.99,
		rolloverPercent: 0,
		supportSlaHours: 48,
	},
	Grow: {
		key: "Grow",
		label: "Grow",
		monthlyAllocation: 60_000,
		topupPricePer10kUsd: 7.99,
		rolloverPercent: 25,
		supportSlaHours: 24,
	},
	Dominate: {
		key: "Dominate",
		label: "Dominate",
		monthlyAllocation: 300_000,
		topupPricePer10kUsd: 5.99,
		rolloverPercent: 50,
		supportSlaHours: 24,
	},
};

export function getPlanByName(name: string | null | undefined): PlanEntitlements | null {
	if (!name) return null;
	return (PLANS as any)[name] ?? null;
}


