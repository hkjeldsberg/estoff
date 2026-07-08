import Link from "next/link";
import type { Topic } from "@/lib/types";
import { VerdictStampSmall } from "./VerdictStamp";

export function TopicCard({ topic }: { topic: Topic }) {
  return (
    <Link href={`/tema/${topic.slug}`} className="card">
      <span className="folder-tab">{topic.category.toUpperCase()}</span>
      <div className="casenum">Sak nr. {topic.e_number ?? "—"}</div>
      <div className="cardname">{topic.name}</div>
      <VerdictStampSmall rating={topic.safety_rating} />
    </Link>
  );
}
