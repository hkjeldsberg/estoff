import { getAllTopics } from "@/lib/queries";
import { SearchableGrid } from "@/components/SearchableGrid";

// Data comes from Supabase at request time; no point prerendering statically.
export const dynamic = "force-dynamic";

export default async function Home() {
  const topics = await getAllTopics();

  return (
    <div className="flex-1 pb-20">
      <div className="topnav">
        <span className="wordmark">ESTOFF — SAKSREGISTER</span>
        <span className="archiveinfo">Arkiv nr. 2026-0714</span>
      </div>

      <SearchableGrid topics={topics} />

      <footer className="archive-footer">
        * &quot;Skyldig&quot; betyr her: minimer inntaket / hold deg under grensen — ikke bevist
        akutt giftig ved normalt inntak. Arkivert av Estoff Rettsredaksjon, 2026.
      </footer>
    </div>
  );
}
