import { notFound } from "next/navigation";
import Link from "next/link";
import { getTopicDetail } from "@/lib/queries";
import { getMoleculeModel } from "@/lib/molecules";
import { VerdictStampLarge } from "@/components/VerdictStamp";
import { BreakdownSection } from "@/components/BreakdownSection";
import { Testimonies } from "@/components/Testimonies";
import { MoleculeViewer } from "@/components/MoleculeViewer";
import { ThresholdCalculator } from "@/components/ThresholdCalculator";
import { ReferencesList } from "@/components/ReferencesList";

// Data comes from Supabase at request time; no point prerendering statically.
export const dynamic = "force-dynamic";

export default async function TopicPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const detail = await getTopicDetail(slug);
  if (!detail) notFound();

  const { topic, breakdown, thresholds, references } = detail;
  const molecule = getMoleculeModel(slug);
  const caseName = topic.name.replace(/\s*\(.*\)\s*$/, "");
  const adi = thresholds[0]?.adi_value;

  return (
    <div className="flex-1 pb-10">
      <div className="topnav">
        <span className="wordmark">ESTOFF — SAKSREGISTER</span>
        <span className="archiveinfo">
          Arkiv nr. 2026-0714 · <Link href="/" className="pagelink" style={{ marginLeft: 0 }}>Forside</Link>
        </span>
      </div>

      <div className="breadcrumb">
        <Link href="/">Arkiv</Link> / {topic.category} / Sak nr. {topic.e_number ?? "—"}
      </div>

      <div className="casehead">
        <div className="docketno">SAK NR. {topic.e_number ?? "—"} — INNLEVERT 2026</div>
        <div className="casetitle">Den norske stat mot {caseName}</div>
        <div className="caseq">{topic.safety_rationale_short}</div>
      </div>

      <div className="verdictwrap">
        <VerdictStampLarge rating={topic.safety_rating} subtitle={adi ? `innenfor ADI ${adi}` : undefined} />
      </div>

      {breakdown.length > 0 && (
        <div className="section">
          <div className="sectitle">Bevisføring: Nedbrytning i kroppen</div>
          <BreakdownSection components={breakdown} />
        </div>
      )}

      {breakdown.some((c) => c.natural_sources_comparison) && (
        <div className="section">
          <div className="sectitle">Vitneforklaringer: Alternative kilder</div>
          <Testimonies components={breakdown} />
        </div>
      )}

      {thresholds.length > 0 && (
        <div className="section">
          <div className="sectitle">Bevis: Den kritiske grense</div>
          <ThresholdCalculator thresholds={thresholds} />
        </div>
      )}

      {molecule && (
        <div className="section">
          <div className="sectitle">Exhibit: Kjemisk struktur</div>
          <MoleculeViewer model={molecule} />
        </div>
      )}

      {references.length > 0 && (
        <div className="section">
          <div className="sectitle">Rettskilder</div>
          <ReferencesList references={references} />
        </div>
      )}

      <div className="sig">— Rettens kjennelse, Estoff Tingrett</div>

      <footer className="archive-footer">Estoff Rettsredaksjon © 2026</footer>
    </div>
  );
}
