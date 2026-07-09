import { notFound } from "next/navigation";
import Link from "next/link";
import { getTopicDetail } from "@/lib/queries";
import { getMoleculeModel } from "@/lib/molecules";
import { RiskBadgeLarge } from "@/components/RiskBadge";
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
  const adi = thresholds[0]?.adi_value;

  return (
    <div className="flex-1 pb-10">
      <div className="topnav">
        <span className="wordmark">ESTOFF — STOFFOVERSIKT</span>
        <span className="archiveinfo">
          <Link href="/" className="pagelink" style={{ marginLeft: 0 }}>Forside</Link>
        </span>
      </div>

      <div className="breadcrumb">
        <Link href="/">Forside</Link> / {topic.category}
        {topic.e_number ? ` / ${topic.e_number}` : ""}
      </div>

      <div className="casehead">
        <div className="docketno">
          {topic.e_number ? `E-NUMMER ${topic.e_number} · ` : ""}
          {topic.category.toUpperCase()}
        </div>
        <div className="casetitle">{topic.name}</div>
        <div className="caseq">{topic.short_description}</div>
      </div>

      <div className="verdictwrap">
        <RiskBadgeLarge rating={topic.safety_rating} subtitle={adi ? `ADI ${adi}` : undefined} />
      </div>

      {topic.main_takeaway && (
        <div className="section">
          <div className="takeaway">
            <div className="takeaway-label">Kort oppsummert</div>
            <p>{topic.main_takeaway}</p>
          </div>
        </div>
      )}

      <div className="section">
        <div className="sectitle">Vurdering</div>
        <p style={{ maxWidth: 760, fontSize: 15.5, lineHeight: 1.65 }}>
          {topic.safety_rationale_short}
        </p>
      </div>

      {breakdown.length > 0 && (
        <div className="section">
          <div className="sectitle">Biologisk nedbrytning</div>
          <BreakdownSection components={breakdown} />
        </div>
      )}

      {breakdown.some((c) => c.natural_sources_comparison) && (
        <div className="section">
          <div className="sectitle">Hvor finnes det ellers?</div>
          <Testimonies components={breakdown} />
        </div>
      )}

      {thresholds.length > 0 && (
        <div className="section">
          <div className="sectitle">Hvor mye skal til?</div>
          <ThresholdCalculator thresholds={thresholds} />
        </div>
      )}

      {molecule && (
        <div className="section">
          <div className="sectitle">Kjemisk struktur</div>
          <MoleculeViewer model={molecule} />
        </div>
      )}

      {references.length > 0 && (
        <div className="section">
          <div className="sectitle">Referanser</div>
          <ReferencesList references={references} />
        </div>
      )}

      <footer className="archive-footer">
        Estoff · faktabasert oversikt over mat og tilsetningsstoffer · 2026
      </footer>
    </div>
  );
}
