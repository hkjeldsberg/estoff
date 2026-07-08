Her er et omfattende produktkravdokument (PRD) og en teknisk spesifikasjon for nettstedet. Dokumentet er strukturert profesjonelt og skrevet på norsk, klart for utvikling.

---

# Produktkravdokument (PRD) & Teknisk Spesifikasjon

## 1. Oversikt og Målsetning

Målet med prosjektet er å skape en ekstremt enkel, oversiktlig og vitenskapelig fundert nettside som avmystifiserer kontroversielle matstoffer, tilsetningsstoffer og helsedebatter. Ved å bryte ned emnene til ren biologi og målbare mengder (f.eks. *"Hvor mange X må du spise for at det skal være skadelig?"*), skal siden motvirke fryktretorikk og gi brukeren faktabasert innsikt basert på reelle risikovurderinger og norske referanser.

Inspirasjonen er hentet fra *dynomight.net/aspartame/*, men sidene skal være kortere, mer poengterte, og visuelt rike med kjemiske/biologiske visualiseringer.

---

## 2. Brukergrensesnitt (UI) & Designfilosofi

Applikasjonen skal ha et minimalistisk og "clean" uttrykk (UX Pro Max/Frontend-fokus) med lynrask navigasjon.

### 2.1 Hovedside (Dashboard / Grid)

* **Layout:** Et responsivt grid-system (CSS Grid/Flexbox).
* **Kort (Cards):** Hvert tema representeres av et kort som inneholder:
* Navn på stoffet/temaet (f.eks. "Aspartam (E951)").
* En minimalistisk 2D/3D-representasjon av molekylet, eller et ikon/miniatyrbilde som representerer emnet.
* En subtil visuell risikofargeindikator (se punkt 3.3).


* **Søk og Filtrering:** Enkel søkelinje øverst for å filtrere på navn eller E-nummer.

### 2.2 Temasider (Dykksider)

Hvert emne har en dedikert, kortfattet underside strukturert i faste seksjoner:

1. **Overskrift & Kjernekonklusjon:** Hva er dette, og er det egentlig farlig?
2. **Risikoindikator:** Tydelig visuell måler (f.eks. Grønn / Gul / Rød).
3. **Biologisk Nedbrytning (The Breakdown):** Hva skjer i kroppen? Hva spaltes molekylet til?
4. **Alternative Kilder:** Hvor finnes de samme nedbrutte molekylene naturlig? (F.eks. metanol i epler).
5. **Den Kritiske Grensen (Mengdeberegning):** Hvor mye må du innta i løpet av én dag for å nå ADI (Akseptabelt Daglig Inntak) eller toksisk nivå, omregnet til gjenkjennbare, norske matvarer (f.eks. antall bokser Pepsi Max, kilo norvegia-ost, eller pakker med riskaker).
6. **Medier & Visualisering:** Plass til kjemiske strukturer, animasjoner av biologiske prosesser (f.eks. hvordan karragenan interagerer med tarmveggen), eller signalveier.
7. **Referanser:** Nederst på siden med direkte lenker til PubMed, EFSA, eller Mattilsynet.

---

## 3. Funksjonelle Krav

### 3.1 Liste over initielle temaer og stoffer

Siden skal dekke følgende kjerneområder, inndelt etter type:

| Kategori | Tema / Stoff | Norsk sammenligningsgrunnlag / Fokus |
| --- | --- | --- |
| **Søtning** | Aspartam, Acesulfam K, Sukralose, Natriumcyklamat | Pepsi Max, Fun Light, tyggegummi. Fokus på tarmflora og nedbrytning til aminosyrer/metanol. |
| **Sukkeralkoholer** | Xylitol, Erythritol, Sorbitol | Sukkerfritt godteri, pastiller. Fokus på osmotisk effekt i tarmen (gass/diaré). |
| **Fyll- og Karbohydrater** | Maltodekstrin, Dekstrose | Sportsdrikker, prosessert mat. Effekt på blodsukker (glykemisk indeks). |
| **Konservering & Tekstur** | Natriumnitritt, Karragenan | Spekemat/pølser (nitrosaminer), sjokomelk/probiotisk yoghurt (tarmslimhinne). |
| **Fett & Oljer** | LDL vs HDL (Mettet vs umettet), Frøoljer | Smør vs margarin, rapsolje vs solsikkeolje. Oksidering under oppvarming. |
| **Miljø & Landbruk** | Glyfosat (Roundup), Tungmetaller i fisk, Solkrem | Grenseverdier i norsk laks, sprøytemiddelrester i korn vs økologisk. Solkrem vs UV-stråling/D-vitamin. |
| **Overordnet** | Tarmfloraens betydning, Økologisk vs Ikke-økologisk | Generelle prinsipper og samlesider. |

### 3.2 Biologisk nedbrytning & Alternative kilder (Eksempel)

For **Aspartam (E951)** skal siden vise at det brytes ned i tarmen til:

* *Aspartatsyre* (aminosyre)
* *Fenylalanin* (essensiell aminosyre)
* *Metanol* (i ekstremt små mengder)
* *Sammenligning:* Vise at et glass appelsinjuice eller et halvt norsk eple frigjør betydelig mer metanol i kroppen enn en boks brus søtet med aspartam.

### 3.3 Bevissthets- og Risikoindikator (Awareness Indicator)

En ensartet fargemerket status som forteller brukeren hvordan de bør forholde seg til stoffet:

* 🟢 **Trygt / Ingen bekymring:** Ingen påvist helserisiko ved normale eller høye inntak (f.eks. Aspartam innenfor ADI).
* 🟡 **Føre-var / Moderasjon:** Trygt i små mengder, men kan gi milde plager (f.eks. sukkeralkoholer som gir oppblåst mage), eller stoffer med pågående debatt hvor man bør unngå ekstremt inntak (f.eks. høyt inntak av frøoljer med mye Omega-6 eller karragenan ved sensitiv tarm).
* 🔴 **Unngå / Hold deg under grensen:** Stoffer der man aktivt bør minimere inntaket på grunn av akkumulering eller dokumentert toksisitet (f.eks. tungmetaller i fet fisk for gravide, eller høyt inntak av nitritt i prosessert kjøtt).

### 3.4 Mengdeberegneren (Toksisitetskonvertering)

Hvert stoff skal ha en visuell kalkulator eller fast grafikk som oversetter milligram per kilo kroppsvekt til gjenkjennbare volum:

* *Eksempel:* For at en person på 70 kg skal nå ADI for aspartam, må vedkommende drikke rundt **4-5 liter (eller 12-15 bokser) Pepsi Max** *hver eneste dag* over tid.
* *Eksempel:* Hvor mange kilo norske brød må du spise hver dag for å nå faregrensen for glyfosat-rester?

---

## 4. Teknisk Spesifikasjon og Databasestruktur

### 4.1 Arkitektur

* **Frontend:** Next.js (App Router) eller React med Tailwind CSS for et lynraskt og responsivt UI.
* **Visualiseringer:** React Three Fiber (Three.js) for 3D-molekyler, eller lette Lottie-animasjoner/SVG-animasjoner for biologiske baner (pathways).
* **Database:** Supabase (PostgreSQL).

### 4.2 Supabase Database Schema: `estoff`

Vi oppretter et eget database-skjema kalt `estoff` for å holde dataene strukturerte og dynamiske.

```sql
-- Opprett skjemaet
CREATE SCHEMA IF NOT EXISTS estoff;

-- Tabell for hovedtemaene / stoffene
CREATE TABLE estoff.topics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    slug VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    e_number VARCHAR(50), -- Kan være NULL for temaer som f.eks. "Frøoljer"
    category VARCHAR(100) NOT NULL,
    short_description TEXT NOT NULL,
    safety_rating VARCHAR(20) CHECK (safety_rating IN ('green', 'yellow', 'red')),
    safety_rationale_short TEXT NOT NULL,
    chemical_formula VARCHAR(100),
    thumbnail_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Tabell for biologiske komponenter (nedbrytningen)
CREATE TABLE estoff.breakdown_components (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID REFERENCES estoff.topics(id) ON DELETE CASCADE,
    component_name VARCHAR(255) NOT NULL,
    percentage_or_ratio VARCHAR(50), -- f.eks "10%" eller "ca. 50% av molekylet"
    biological_role TEXT NOT NULL,
    natural_sources_comparison TEXT -- Beskrivelse av hvor ellers dette finnes (f.eks. "Epler, bananer")
);

-- Tabell for mengdeberegninger (Det praktiske eksempelet)
CREATE TABLE estoff.harm_thresholds (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID REFERENCES estoff.topics(id) ON DELETE CASCADE,
    adi_value VARCHAR(100), -- F.eks "40 mg/kg kroppsvekt"
    norwegian_food_reference VARCHAR(255) NOT NULL, -- F.eks "Pepsi Max bokser (0.33l)"
    amount_needed_value NUMERIC NOT NULL, -- F.eks 15
    amount_needed_unit VARCHAR(50) NOT NULL, -- F.eks "bokser" eller "kilo"
    context_note TEXT -- Ytterligere forklaring
);

-- Tabell for vitenskapelige referanser
CREATE TABLE estoff.references (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID REFERENCES estoff.topics(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    authors VARCHAR(255),
    journal_or_organization VARCHAR(255) NOT NULL, -- F.eks "EFSA", "The Lancet"
    pub_year INT,
    url TEXT NOT NULL
);

```

---

## 5. Eksempel på Datainnhold (Konseptvalidering)

For å sikre at datamodellen fungerer, her er et virtuelt eksempel på hvordan dataene for **Aspartam** vil se ut når de hentes fra Supabase:

* **Topic:** Aspartam (E951) | Kategori: Søtning | Status: `green`
* **Breakdown Components:**
* *Fenylalanin:* Essensiell aminosyre. Finnes naturlig i: Kjøtt, egg, melk (i langt større mengder).
* *Aspartatsyre:* Aminosyre. Finnes naturlig i: Avokado, asparges.
* *Metanol:* Alkoholforbindelse. Finnes naturlig i: Frukt og grønnsaker (f.eks. tomatsaft har opptil 5 ganger mer metanol enn samme mengde aspartamsøtet brus).


* **Harm Threshold:** ADI: 40 mg/kg | Referanse: "Bokser Pepsi Max for en person på 70kg" | Verdi: 14 | Enhet: "bokser per dag".

---

## 6. Neste Steg i Utviklingen

1. **Sette opp Supabase:** Kjør SQL-skriptet over i Supabase SQL Editor for å opprette `estoff`-skjemaet.
2. **Mocke opp data:** Legg inn de første 3–4 mest populære stoffene (Aspartam, Frøoljer, Karragenan) i databasen.
3. **Frontend Boilerplate:** Etablere et Next.js-prosjekt med Tailwind CSS, og bygge Grid-layoutet for forsiden.
4. **Sette opp API-rutene:** Lage enkle Fetch-spørringer mot Supabase for å populere temasidene dynamisk basert på URL-ens `slug`.

## 7. Extra
- Deler av LDL-HDL emnet har begynt å ta form i dokumentene inne i docs/-mappen. Bruk disse som utgangspunkt / inspirasjon for dette temaet.