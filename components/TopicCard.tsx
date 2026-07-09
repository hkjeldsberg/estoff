import Link from "next/link";
import type { Topic } from "@/lib/types";
import { RiskBadgeSmall } from "./RiskBadge";

export function TopicCard({ topic }: { topic: Topic }) {
  return (
    <Link href={`/tema/${topic.slug}`} className="card">
      <span className="folder-tab">{topic.category.toUpperCase()}</span>
      <div className="casenum">{topic.e_number ?? "Uten E-nummer"}</div>
      <div className="cardname">{topic.name}</div>
      <RiskBadgeSmall rating={topic.safety_rating} />
    </Link>
  );
}
