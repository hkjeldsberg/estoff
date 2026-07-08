"use client";

import { useMemo, useState } from "react";
import { Search } from "lucide-react";
import type { Topic } from "@/lib/types";
import { TopicCard } from "./TopicCard";

export function SearchableGrid({ topics }: { topics: Topic[] }) {
  const [query, setQuery] = useState("");

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return topics;
    return topics.filter(
      (t) =>
        t.name.toLowerCase().includes(q) ||
        (t.e_number ?? "").toLowerCase().includes(q) ||
        t.category.toLowerCase().includes(q)
    );
  }, [topics, query]);

  return (
    <div>
      <div
        className="mb-8 flex max-w-md items-center gap-2 rounded border px-3 py-2"
        style={{ borderColor: "var(--hair)", background: "var(--paper)" }}
      >
        <Search size={16} style={{ color: "var(--ink-soft)" }} />
        <input
          type="text"
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Søk på navn eller E-nummer …"
          className="w-full bg-transparent text-sm outline-none"
        />
      </div>

      {filtered.length === 0 ? (
        <p className="text-sm" style={{ color: "var(--ink-soft)" }}>
          Ingen temaer matcher søket ditt.
        </p>
      ) : (
        <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
          {filtered.map((t) => (
            <TopicCard key={t.id} topic={t} />
          ))}
        </div>
      )}
    </div>
  );
}
