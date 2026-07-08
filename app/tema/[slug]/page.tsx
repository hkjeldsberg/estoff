import { notFound } from "next/navigation";
import Link from "next/link";
import { getTopicDetail } from "@/lib/queries";
import { getMoleculeModel } from "@/lib/molecules";
import { RiskGauge } from "@/components/RiskGauge";
import { BreakdownSection } from "@/components/BreakdownSection";
import { TwoWayFlow } from "@/components/TwoWayFlow";
import { MoleculeViewer } from "@/components/MoleculeViewer";
import { ThresholdCalculator } from "@/components/ThresholdCalculator";
import { ReferencesList } from "@/components/ReferencesList";

// Data comes from Supabase at request time; no point prerendering statically.
export const dynamic = "force-dynamic";

const TWO_WAY_FLOW_SLUGS = new Set(["ldl-hdl-kolesterol"]);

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
  const useTwoWayFlow = TWO_WAY_FLOW_SLUGS.has(slug) && breakdown.length >= 2;

  return (
    <div className="mx-auto w-full max-w-3xl flex-1 px-6 py-16">
      <Link
        href="/"
        className="font-mono text-xs uppercase tracking-widest"
        style={{ color: "var(--ink-soft)" }}
      >
        &larr; Alle temaer
      </Link>

      <header className="mt-6 border-b pb-8" style={{ borderColor: "var(--hair)" }}>
        <div className="font-mono text-xs uppercase tracking-widest" style={{ color: "var(--ink-soft)" }}>
          {topic.category}
          {topic.e_number ? ` · ${topic.e_number}` : ""}
        </div>
        <h1 className="mt-3 font-serif text-4xl font-black leading-[0.98] sm:text-5xl">
          {topic.name}
        </h1>
        <p className="mt-4 max-w-xl text-base" style={{ color: "var(--ink-soft)" }}>
          {topic.short_description}
        </p>
      </header>

      <section className="border-b py-10" style={{ borderColor: "var(--hair)" }}>
        <SectionHeading n="01" title="Risikoindikator" />
        <RiskGauge rating={topic.safety_rating} rationale={topic.safety_rationale_short} />
      </section>

      {molecule && (
        <section className="border-b py-10" style={{ borderColor: "var(--hair)" }}>
          <SectionHeading n="02" title="Molekylet" />
          <MoleculeViewer model={molecule} />
        </section>
      )}

      {breakdown.length > 0 && (
        <section className="border-b py-10" style={{ borderColor: "var(--hair)" }}>
          <SectionHeading n="03" title="Biologisk nedbrytning" />
          {useTwoWayFlow ? (
            <TwoWayFlow lanes={breakdown} poleLeft="Lever" poleRight="Vev og arterier" />
          ) : (
            <BreakdownSection components={breakdown} />
          )}
        </section>
      )}

      {thresholds.length > 0 && (
        <section className="border-b py-10" style={{ borderColor: "var(--hair)" }}>
          <SectionHeading n="04" title="Den kritiske grensen" />
          <ThresholdCalculator thresholds={thresholds} />
        </section>
      )}

      {references.length > 0 && (
        <section className="py-10">
          <SectionHeading n="05" title="Referanser" />
          <ReferencesList references={references} />
        </section>
      )}
    </div>
  );
}

function SectionHeading({ n, title }: { n: string; title: string }) {
  return (
    <div className="mb-6 flex items-baseline gap-3">
      <span className="font-mono text-xs" style={{ color: "var(--ink-soft)" }}>
        {n}
      </span>
      <h2 className="font-serif text-2xl font-semibold">{title}</h2>
    </div>
  );
}
