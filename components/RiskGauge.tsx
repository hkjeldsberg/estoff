import type { SafetyRating } from "@/lib/types";

const CONFIG: Record<SafetyRating, { label: string; emoji: string; color: string; tint: string }> = {
  green: {
    label: "Trygt / ingen bekymring",
    emoji: "🟢",
    color: "var(--risk-green)",
    tint: "var(--risk-green-tint)",
  },
  yellow: {
    label: "Føre-var / moderasjon",
    emoji: "🟡",
    color: "var(--risk-yellow)",
    tint: "var(--risk-yellow-tint)",
  },
  red: {
    label: "Unngå / hold deg under grensen",
    emoji: "🔴",
    color: "var(--risk-red)",
    tint: "var(--risk-red-tint)",
  },
};

export function RiskGauge({
  rating,
  rationale,
}: {
  rating: SafetyRating;
  rationale: string;
}) {
  const config = CONFIG[rating];
  return (
    <div
      className="flex items-start gap-4 rounded border p-5"
      style={{ borderColor: "var(--hair)", background: config.tint }}
    >
      <span className="text-2xl leading-none">{config.emoji}</span>
      <div>
        <div
          className="font-mono text-xs uppercase tracking-widest"
          style={{ color: config.color }}
        >
          {config.label}
        </div>
        <p className="mt-2 text-sm" style={{ color: "var(--ink-soft)" }}>
          {rationale}
        </p>
      </div>
    </div>
  );
}
