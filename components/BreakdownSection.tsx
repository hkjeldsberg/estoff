import type { BreakdownComponent } from "@/lib/types";

const EXHIBIT_LETTERS = "ABCDEFGH";

export function BreakdownSection({ components }: { components: BreakdownComponent[] }) {
  if (components.length === 0) return null;

  return (
    <div className="exhibits">
      {components.map((c, i) => (
        <div key={c.id} className="exhibit">
          <span className="tag">EXHIBIT {EXHIBIT_LETTERS[i] ?? i + 1}</span>
          <h4>{c.component_name}</h4>
          <p>{c.biological_role}</p>
          {c.percentage_or_ratio && (
            <p style={{ marginTop: 8, opacity: 0.6 }}>{c.percentage_or_ratio}</p>
          )}
        </div>
      ))}
    </div>
  );
}
