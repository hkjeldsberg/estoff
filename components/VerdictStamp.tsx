import type { SafetyRating } from "@/lib/types";

const VERDICT: Record<SafetyRating, { label: string; cls: "g" | "y" | "r" }> = {
  green: { label: "FRIFUNNET", cls: "g" },
  yellow: { label: "VILKÅRSDOM", cls: "y" },
  red: { label: "SKYLDIG*", cls: "r" },
};

export function VerdictStampSmall({ rating }: { rating: SafetyRating }) {
  const v = VERDICT[rating];
  return <div className={`stamp-sm ${v.cls}`}>{v.label}</div>;
}

export function VerdictStampLarge({
  rating,
  subtitle,
}: {
  rating: SafetyRating;
  subtitle?: string | null;
}) {
  const v = VERDICT[rating];
  return (
    <div className={`stamp-lg ${v.cls}`}>
      {v.label}
      {subtitle && <br />}
      {subtitle && <span style={{ fontSize: 12, fontWeight: 400 }}>{subtitle}</span>}
    </div>
  );
}
