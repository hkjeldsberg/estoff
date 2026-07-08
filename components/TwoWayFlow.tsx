import type { BreakdownComponent } from "@/lib/types";

const COLORS = ["var(--risk-red)", "var(--risk-green)"];
const TINTS = ["var(--risk-red-tint)", "var(--risk-green-tint)"];

export function TwoWayFlow({
  lanes,
  poleLeft,
  poleRight,
}: {
  lanes: BreakdownComponent[];
  poleLeft: string;
  poleRight: string;
}) {
  return (
    <div className="overflow-hidden rounded border" style={{ borderColor: "var(--hair)", background: "var(--paper)" }}>
      <div
        className="flex justify-between border-b border-dashed px-6 py-3 font-mono text-xs uppercase tracking-widest"
        style={{ borderColor: "var(--hair)" }}
      >
        <span>{poleLeft}</span>
        <span>{poleRight}</span>
      </div>
      {lanes.map((lane, i) => {
        const reverse = i % 2 === 1;
        return (
          <div
            key={lane.id}
            className="p-6"
            style={i > 0 ? { borderTop: "1px dashed var(--hair)" } : undefined}
          >
            <div
              className="mb-3 flex items-center gap-2 font-mono text-xs uppercase tracking-widest"
              style={{ color: COLORS[i % COLORS.length] }}
            >
              <span
                className="inline-block h-2.5 w-2.5 rounded-full"
                style={{ background: COLORS[i % COLORS.length] }}
              />
              {lane.component_name}
            </div>
            <div
              className="flex h-14 items-center justify-between rounded-full px-4"
              style={{
                background: TINTS[i % TINTS.length],
                flexDirection: reverse ? "row-reverse" : "row",
              }}
            >
              <span
                className="rounded-full border bg-white px-3 py-1.5 font-mono text-xs"
                style={{ borderColor: COLORS[i % COLORS.length], color: COLORS[i % COLORS.length] }}
              >
                {poleLeft}
              </span>
              <span className="font-mono text-xs uppercase tracking-widest" style={{ color: "var(--ink-soft)" }}>
                {reverse ? `« ${lane.percentage_or_ratio ?? ""}` : `${lane.percentage_or_ratio ?? ""} »`}
              </span>
              <span
                className="rounded-full border bg-white px-3 py-1.5 font-mono text-xs"
                style={{ borderColor: COLORS[i % COLORS.length], color: COLORS[i % COLORS.length] }}
              >
                {poleRight}
              </span>
            </div>
            <p className="mt-3 max-w-2xl text-sm" style={{ color: "var(--ink-soft)" }}>
              {lane.biological_role}
            </p>
            {lane.natural_sources_comparison && (
              <p className="mt-2 text-sm" style={{ color: "var(--ink-soft)" }}>
                {lane.natural_sources_comparison}
              </p>
            )}
          </div>
        );
      })}
    </div>
  );
}
