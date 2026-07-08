"use client";

import { useMemo, useState } from "react";
import type { Topic } from "@/lib/types";
import { TopicCard } from "./TopicCard";

export function SearchableGrid({ topics }: { topics: Topic[] }) {
  const [query, setQuery] = useState("");
  const [category, setCategory] = useState<string | null>(null);

  const categories = useMemo(
    () => Array.from(new Set(topics.map((t) => t.category))),
    [topics]
  );

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    return topics.filter((t) => {
      const matchesCategory = !category || t.category === category;
      const matchesQuery =
        !q ||
        t.name.toLowerCase().includes(q) ||
        (t.e_number ?? "").toLowerCase().includes(q) ||
        t.category.toLowerCase().includes(q);
      return matchesCategory && matchesQuery;
    });
  }, [topics, query, category]);

  return (
    <div>
      <div className="tabs">
        <div className={`tab ${category === null ? "active" : ""}`} onClick={() => setCategory(null)}>
          Alle saker
        </div>
        {categories.map((c) => (
          <div
            key={c}
            className={`tab ${category === c ? "active" : ""}`}
            onClick={() => setCategory(c)}
          >
            {c}
          </div>
        ))}
      </div>

      <div className="searchwrap">
        <div className="searchbox">
          <input
            type="text"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Søk sak, stoff eller E-nummer …"
          />
          <span>⌕</span>
        </div>
      </div>

      {filtered.length === 0 ? (
        <p style={{ padding: "0 40px", fontSize: 14, opacity: 0.7 }}>
          Ingen saker matcher søket ditt.
        </p>
      ) : (
        <div className="grid">
          {filtered.map((t) => (
            <TopicCard key={t.id} topic={t} />
          ))}
        </div>
      )}
    </div>
  );
}
