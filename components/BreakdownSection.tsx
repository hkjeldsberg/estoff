import type { BreakdownComponent } from "@/lib/types";

export function BreakdownSection({ components }: { components: BreakdownComponent[] }) {
  if (components.length === 0) return null;

  return (
    <div className="grid gap-4 sm:grid-cols-2">
      {components.map((c) => (
        <div
          key={c.id}
          className="rounded border p-5"
          style={{ borderColor: "var(--hair)", background: "var(--paper)" }}
        >
          <div className="flex items-baseline justify-between gap-3">
            <h3 className="font-serif text-lg font-semibold">{c.component_name}</h3>
            {c.percentage_or_ratio && (
              <span className="font-mono text-xs" style={{ color: "var(--ink-soft)" }}>
                {c.percentage_or_ratio}
              </span>
            )}
          </div>
          <p className="mt-2 text-sm" style={{ color: "var(--ink-soft)" }}>
            {c.biological_role}
          </p>
          {c.natural_sources_comparison && (
            <p className="mt-3 text-sm">
              <span className="font-mono text-xs uppercase tracking-widest" style={{ color: "var(--ink-soft)" }}>
                Finnes også i:{" "}
              </span>
              {c.natural_sources_comparison}
            </p>
          )}
        </div>
      ))}
    </div>
  );
}
