import type { Reference } from "@/lib/types";

export function ReferencesList({ references }: { references: Reference[] }) {
  if (references.length === 0) return null;

  return (
    <ul className="refs">
      {references.map((r) => (
        <li key={r.id}>
          {[r.authors, `"${r.title}"`, r.journal_or_organization, r.pub_year].filter(Boolean).join(" — ")}
          {". "}
          <a href={r.url} target="_blank" rel="noopener noreferrer">
            {new URL(r.url).hostname.replace(/^www\./, "")}
          </a>
        </li>
      ))}
    </ul>
  );
}
