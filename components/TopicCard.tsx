import Link from "next/link";
import type { Topic } from "@/lib/types";

const RISK_COLOR = {
  green: "var(--risk-green)",
  yellow: "var(--risk-yellow)",
  red: "var(--risk-red)",
} as const;

const RISK_TINT = {
  green: "var(--risk-green-tint)",
  yellow: "var(--risk-yellow-tint)",
  red: "var(--risk-red-tint)",
} as const;

export function TopicCard({ topic }: { topic: Topic }) {
  return (
    <Link
      href={`/tema/${topic.slug}`}
      className="group flex flex-col gap-4 rounded border p-5 transition-colors hover:border-[var(--ink-soft)]"
      style={{ borderColor: "var(--hair)", background: "var(--paper)" }}
    >
      <div className="flex items-start justify-between gap-3">
        <div
          className="flex h-12 w-12 shrink-0 items-center justify-center rounded-full font-mono text-xs font-semibold"
          style={{ background: RISK_TINT[topic.safety_rating], color: RISK_COLOR[topic.safety_rating] }}
        >
          {topic.e_number ?? topic.name.slice(0, 2).toUpperCase()}
        </div>
        <span
          className="mt-1 h-2.5 w-2.5 shrink-0 rounded-full"
          style={{ background: RISK_COLOR[topic.safety_rating] }}
          title={topic.safety_rating}
        />
      </div>
      <div>
        <div className="font-mono text-[11px] uppercase tracking-widest" style={{ color: "var(--ink-soft)" }}>
          {topic.category}
        </div>
        <h2 className="mt-1 font-serif text-xl font-semibold group-hover:underline">{topic.name}</h2>
        <p className="mt-2 text-sm" style={{ color: "var(--ink-soft)" }}>
          {topic.short_description}
        </p>
      </div>
    </Link>
  );
}
