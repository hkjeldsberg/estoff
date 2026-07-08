import { Circle } from "lucide-react";
import type { HarmThreshold } from "@/lib/types";

const MAX_ICONS = 40;

export function ThresholdCalculator({ thresholds }: { thresholds: HarmThreshold[] }) {
  if (thresholds.length === 0) return null;

  return (
    <div className="flex flex-col gap-6">
      {thresholds.map((t) => {
        const iconCount = Math.min(Math.round(t.amount_needed_value), MAX_ICONS);
        return (
          <div
            key={t.id}
            className="rounded border p-6"
            style={{ borderColor: "var(--hair)", background: "var(--paper)" }}
          >
            {t.adi_value && (
              <div className="font-mono text-xs uppercase tracking-widest" style={{ color: "var(--ink-soft)" }}>
                ADI: {t.adi_value}
              </div>
            )}
            <p className="mt-2 font-serif text-2xl font-semibold">
              {t.amount_needed_value} {t.amount_needed_unit}
            </p>
            <p className="mt-1 text-sm" style={{ color: "var(--ink-soft)" }}>
              {t.norwegian_food_reference}
            </p>
            <div className="mt-4 flex flex-wrap gap-1.5">
              {Array.from({ length: Math.max(iconCount, 1) }).map((_, i) => (
                <Circle key={i} size={16} fill="var(--ink)" style={{ color: "var(--ink)" }} />
              ))}
            </div>
            {t.context_note && (
              <p className="mt-4 text-sm" style={{ color: "var(--ink-soft)" }}>
                {t.context_note}
              </p>
            )}
          </div>
        );
      })}
    </div>
  );
}
