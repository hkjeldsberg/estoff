import type { BreakdownComponent } from "@/lib/types";

export function Testimonies({ components }: { components: BreakdownComponent[] }) {
  const witnesses = components.filter((c) => c.natural_sources_comparison);
  if (witnesses.length === 0) return null;

  return (
    <div className="testimonies">
      {witnesses.map((c) => (
        <div key={c.id} className="testimony">
          <b>Vitne: {c.component_name}</b>
          {c.natural_sources_comparison}
        </div>
      ))}
    </div>
  );
}
