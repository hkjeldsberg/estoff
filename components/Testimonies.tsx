import type { BreakdownComponent } from "@/lib/types";

export function Testimonies({ components }: { components: BreakdownComponent[] }) {
  const sources = components.filter((c) => c.natural_sources_comparison);
  if (sources.length === 0) return null;

  return (
    <div className="testimonies">
      {sources.map((c) => (
        <div key={c.id} className="testimony">
          <b>{c.component_name}</b>
          {c.natural_sources_comparison}
        </div>
      ))}
    </div>
  );
}
