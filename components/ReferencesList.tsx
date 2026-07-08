import type { Reference } from "@/lib/types";

export function ReferencesList({ references }: { references: Reference[] }) {
  if (references.length === 0) return null;

  return (
    <ol className="flex flex-col gap-3">
      {references.map((r, i) => (
        <li key={r.id} className="flex gap-3 text-sm">
          <span className="font-mono text-xs" style={{ color: "var(--ink-soft)" }}>
            {String(i + 1).padStart(2, "0")}
          </span>
          <div>
            <a
              href={r.url}
              target="_blank"
              rel="noopener noreferrer"
              className="underline decoration-dotted underline-offset-2 hover:decoration-solid"
            >
              {r.title}
            </a>
            <div className="mt-0.5 text-xs" style={{ color: "var(--ink-soft)" }}>
              {[r.authors, r.journal_or_organization, r.pub_year].filter(Boolean).join(" · ")}
            </div>
          </div>
        </li>
      ))}
    </ol>
  );
}
