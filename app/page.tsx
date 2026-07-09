import { getAllTopics } from "@/lib/queries";
import { SearchableGrid } from "@/components/SearchableGrid";

// Data comes from Supabase at request time; no point prerendering statically.
export const dynamic = "force-dynamic";

export default async function Home() {
  const topics = await getAllTopics();

  return (
    <div className="flex-1 pb-20">
      <div className="topnav">
        <span className="wordmark">ESTOFF — STOFFOVERSIKT</span>
        <span className="archiveinfo">Kunnskap om mat og tilsetningsstoffer</span>
      </div>

      <SearchableGrid topics={topics} />

      <footer className="archive-footer">
        Fargekodene er en enkel pekepinn: <b>Trygt</b> = ingen påvist risiko ved normalt inntak ·{" "}
        <b>Moderasjon</b> = greit i vanlige mengder, men noe å være bevisst på ·{" "}
        <b>Begrens</b> = hold inntaket nede over tid. Estoff, 2026.
      </footer>
    </div>
  );
}
