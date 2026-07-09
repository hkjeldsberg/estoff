import type { SafetyRating } from "@/lib/types";

const RATING: Record<SafetyRating, { label: string; cls: "g" | "y" | "r" }> = {
  green: { label: "TRYGT", cls: "g" },
  yellow: { label: "MODERASJON", cls: "y" },
  red: { label: "BEGRENS", cls: "r" },
};

export function RiskBadgeSmall({ rating }: { rating: SafetyRating }) {
  const v = RATING[rating];
  return <div className={`stamp-sm ${v.cls}`}>{v.label}</div>;
}

export function RiskBadgeLarge({
  rating,
  subtitle,
}: {
  rating: SafetyRating;
  subtitle?: string | null;
}) {
  const v = RATING[rating];
  return (
    <div className={`stamp-lg ${v.cls}`}>
      {v.label}
      {subtitle && <br />}
      {subtitle && <span style={{ fontSize: 12, fontWeight: 400 }}>{subtitle}</span>}
    </div>
  );
}
