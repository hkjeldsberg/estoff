import { getAllTopics } from "@/lib/queries";
import { SearchableGrid } from "@/components/SearchableGrid";

// Data comes from Supabase at request time; no point prerendering statically.
export const dynamic = "force-dynamic";

export default async function Home() {
  const topics = await getAllTopics();

  return (
    <div className="mx-auto w-full max-w-6xl flex-1 px-6 py-16">
      <header className="mb-12 max-w-2xl border-b pb-10" style={{ borderColor: "var(--hair)" }}>
        <div className="font-mono text-xs uppercase tracking-widest" style={{ color: "var(--ink-soft)" }}>
          Mat · biologi · kildekritikk
        </div>
        <h1 className="mt-4 font-serif text-4xl font-black leading-[0.98] sm:text-5xl">
          estoff
        </h1>
        <p className="mt-4 text-base" style={{ color: "var(--ink-soft)" }}>
          Kontroversielle tilsetningsstoffer og matdebatter, brutt ned til biologi og
          målbare mengder — med norske referanser.
        </p>
      </header>

      <SearchableGrid topics={topics} />
    </div>
  );
}
