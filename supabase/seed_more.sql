-- estoff seed data, part 2: the remaining PRD topics.
-- Run after schema.sql and seed.sql. Safe to re-run: each block deletes its
-- own topic by slug first (cascades to child rows) before re-inserting.

-- Helper pattern per topic:
--   DELETE FROM estoff.topics WHERE slug = '...';  -- cascades to children
--   INSERT INTO estoff.topics (...);
--   INSERT INTO estoff.breakdown_components (...);
--   INSERT INTO estoff.harm_thresholds (...);
--   INSERT INTO estoff.references (...);

-- ============================================================
-- Acesulfam K (E950)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'acesulfam-k';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('acesulfam-k', 'Acesulfam K (E950)', 'E950', 'Søtning',
  'Kunstig søtstoff, ca. 200 ganger søtere enn sukker. Ofte blandet med aspartam eller sukralose i lightbrus og sukkerfrie produkter.',
  'green',
  'Godkjent av EFSA med ADI på 9 mg/kg kroppsvekt. Skilles ut praktisk talt uendret i urinen og lagres ikke i kroppen.',
  'C4H4KNO4S');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Acesulfamion', 'ca. 100%', 'Absorberes, men brytes ikke ned i kroppen. Passerer uendret gjennom blodet og skilles ut via nyrene.', 'Ingen naturlig matkilde; utelukkende et syntetisk søtstoff.'),
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Kalium', 'spormengde', 'Mineralet i saltformen. Mengden per porsjon er ubetydelig sammenlignet med daglig kaliuminntak fra mat.', 'Finnes naturlig i banan, potet og de fleste grønnsaker i langt større mengder.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), '9 mg/kg kroppsvekt', 'Bokser lightbrus (0,33 l) for en person på 70 kg', 20, 'bokser per dag', 'Krever et vedvarende, urealistisk høyt daglig inntak for å nå ADI.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Re-evaluation of acesulfame K (E 950) as food additive', 'EFSA ANS Panel', 'EFSA Journal', 2018, 'https://www.efsa.europa.eu/en/efsajournal/pub/5335'),
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Søtstoffer', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no/mat-og-vann/tilsetningsstoffer-i-mat/sotstoffer');

-- ============================================================
-- Sukralose (E955)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'sukralose';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('sukralose', 'Sukralose (E955)', 'E955', 'Søtning',
  'Kunstig søtstoff laget av sukker der tre hydroksylgrupper er byttet ut med klor. Ca. 600 ganger søtere enn sukker.',
  'yellow',
  'Godkjent av EFSA (ADI 15 mg/kg) og ikke-kalorisk. Føre-var-flagg fordi oppheting til høy temperatur (steking/baking) kan danne uønskede klorforbindelser, og enkelte studier antyder påvirkning på tarmflora.',
  'C12H19Cl3O8');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Uendret sukralose', 'ca. 85%', 'Størstedelen absorberes ikke og passerer gjennom tarmen. Brytes ikke ned til kalorier.', 'Ingen naturlig kilde; klorert sukkerderivat.'),
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Klorerte nedbrytningsprodukter', 'dannes ved høy varme', 'Ved steking over ca. 120 °C kan sukralose brytes ned til klorforbindelser som man bør unngå å innta i mengde.', 'Dannes ikke ved normal kald bruk i drikke.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), '15 mg/kg kroppsvekt', 'Porsjoner sukralosesøtet drikke for en person på 70 kg', 40, 'porsjoner per dag', 'Hovedrådet er å unngå å bruke sukralose til steking og baking, ikke å frykte mengden i kald drikke.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Assessment of the safety of sucralose', 'EFSA', 'EFSA Journal', 2000, 'https://www.efsa.europa.eu/en'),
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Sucralose Affects Glycemic and Hormonal Responses to an Oral Glucose Load', 'Pepino MY, et al.', 'Diabetes Care', 2013, 'https://doi.org/10.2337/dc12-2221');

-- ============================================================
-- Natriumcyklamat (E952)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'natriumcyklamat';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('natriumcyklamat', 'Natriumcyklamat (E952)', 'E952', 'Søtning',
  'Kunstig søtstoff, ca. 30-50 ganger søtere enn sukker. Brukt i søtningstabletter og enkelte leskedrikker, forbudt i USA men godkjent i EU.',
  'yellow',
  'Godkjent i EU med en relativt lav ADI (7 mg/kg). Føre-var fordi tarmbakterier hos enkelte omdanner cyklamat til cykloheksylamin, og fordi ADI nås lettere enn for andre søtstoffer.',
  'C6H12NNaO3S');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), 'Cyklamat', 'hovedandel', 'Størstedelen skilles ut uendret. Absorberes dårlig hos de fleste.', 'Ingen naturlig kilde.'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), 'Cykloheksylamin', 'varierer med tarmflora', 'Enkelte personers tarmbakterier omdanner en del cyklamat til dette stoffet, som er grunnlaget for den lave ADI-verdien.', 'Dannes kun via mikrobiell omdanning i tarmen, ikke fra mat direkte.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), '7 mg/kg kroppsvekt', 'Søtningstabletter for en person på 70 kg', 25, 'tabletter per dag', 'ADI nås lettere enn for de fleste andre søtstoffer, men fortsatt langt over normalt bruk.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), 'Revised opinion on cyclamic acid and its sodium and calcium salts', 'EFSA', 'EFSA Journal', 2000, 'https://www.efsa.europa.eu/en');

-- ============================================================
-- Xylitol (E967)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'xylitol';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('xylitol', 'Xylitol (E967)', 'E967', 'Sukkeralkoholer',
  'Sukkeralkohol med omtrent samme søthet som sukker, men lavere kaloriinnhold. Brukt i sukkerfri tyggegummi og pastiller — og kjent for å være tannvennlig.',
  'yellow',
  'Trygt for mennesker i moderate mengder og faktisk gunstig for tenner. Føre-var fordi større mengder gir osmotisk diaré og luftplager. MERK: akutt giftig for hunder.',
  'C5H12O5');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Xylitol (uabsorbert andel)', 'ca. 50%', 'Den delen som ikke absorberes trekker vann inn i tarmen (osmotisk effekt) og fermenteres av tarmbakterier — derav gass og løs mage ved store mengder.', 'Finnes naturlig i bjørkebark, jordbær, blomkål og plommer.'),
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Xylitol (absorbert andel)', 'ca. 50%', 'Metaboliseres i leveren nesten uavhengig av insulin, derfor lav blodsukkerpåvirkning.', 'Kroppen produserer også små mengder xylitol selv i normal stoffskifte.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Ingen fastsatt ADI; toleransegrense ca. 0,5-1 g/kg', 'Pakker sukkerfri tyggegummi for løs mage hos voksen', 20, 'pakker på kort tid', 'Plagene er ubehagelige, men forbigående. Den reelle faren gjelder hunder, der selv små mengder kan være livstruende.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Xylitol, sweeteners and dental health', NULL, 'EFSA / Helsedirektoratet', 2011, 'https://www.efsa.europa.eu/en'),
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Xylitol toxicity in dogs', NULL, 'Mattilsynet', 2022, 'https://www.mattilsynet.no');

-- ============================================================
-- Erythritol (E968)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'erythritol';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('erythritol', 'Erythritol (E968)', 'E968', 'Sukkeralkoholer',
  'Sukkeralkohol med nesten null kalorier. Tåles bedre i magen enn andre sukkeralkoholer fordi mesteparten absorberes og skilles ut i urinen.',
  'yellow',
  'Regnes som trygt av EFSA og gir mindre magebesvær enn andre sukkeralkoholer. Føre-var-flagg etter nyere observasjonsstudier som antyder mulig kobling mellom høye blodnivåer og hjerte-/karhendelser — foreløpig uavklart årsakssammenheng.',
  'C4H10O4');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Erythritol (absorbert)', 'ca. 90%', 'Nesten alt absorberes i tynntarmen og skilles ut uendret i urinen — derfor lite magebesvær og null blodsukkereffekt.', 'Finnes naturlig i pærer, druer, meloner og fermentert mat som soyasaus.'),
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Erythritol (uabsorbert)', 'ca. 10%', 'Den lille resten fermenteres i tykktarmen. Gir sjelden plager i normale mengder.', 'Kroppen danner også selv små mengder erythritol fra glukose.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Ingen numerisk ADI (ansett trygt); toleranse ca. 0,66 g/kg', 'Poser sukkerfritt godteri før magebesvær hos voksen', 15, 'poser på kort tid', 'Toleransen er høyere enn for xylitol og sorbitol. Hjerte-/kar-signalet fra 2023 er basert på observasjon, ikke bevist årsak.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Scientific Opinion on the safety of erythritol (E 968)', 'EFSA ANS Panel', 'EFSA Journal', 2015, 'https://www.efsa.europa.eu/en'),
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'The artificial sweetener erythritol and cardiovascular event risk', 'Witkowski M, et al.', 'Nature Medicine', 2023, 'https://doi.org/10.1038/s41591-023-02223-9');

-- ============================================================
-- Sorbitol (E420)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'sorbitol';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('sorbitol', 'Sorbitol (E420)', 'E420', 'Sukkeralkoholer',
  'Sukkeralkohol brukt som søtstoff og fuktighetsbevarer i sukkerfritt godteri, pastiller og tannkrem. Absorberes tregt og har en tydelig avførende effekt.',
  'yellow',
  'Trygt tilsetningsstoff, men den mest lakserende av de vanlige sukkeralkoholene. Advarselen "kan virke avførende ved stort inntak" er lovpålagt i EU ved over 10 %.',
  'C6H14O6');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Sorbitol (uabsorbert)', 'stor andel', 'Absorberes langsomt og ufullstendig. Trekker vann inn i tarmen og fermenteres — gir gass, oppblåsthet og løs mage ved mengde.', 'Finnes naturlig i plommer, epler, pærer og tørket frukt (og er grunnen til at svisker virker avførende).'),
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Sorbitol (absorbert)', 'mindre andel', 'Omdannes i leveren til fruktose og deretter glukose. Beskjeden blodsukkereffekt.', 'Kroppen danner selv sorbitol fra glukose via polyolveien.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Ingen numerisk ADI; plager typisk fra ca. 20-50 g/dag', 'Sukkerfrie pastiller før avførende effekt hos voksen', 10, 'pastiller på kort tid', 'Effekten er ufarlig, men merkbar. Følsomme personer merker den ved lavere mengder.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Re-evaluation of sorbitol (E 420) as a food additive', 'EFSA ANS Panel', 'EFSA Journal', 2019, 'https://www.efsa.europa.eu/en');

-- ============================================================
-- Maltodekstrin
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'maltodekstrin';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('maltodekstrin', 'Maltodekstrin', NULL, 'Fyll- og Karbohydrater',
  'Et lettfordøyelig karbohydrat fremstilt fra stivelse (ofte mais eller potet). Brukt som fyllstoff, fortykning og bærestoff i sportsdrikker og prosessert mat.',
  'yellow',
  'Ikke giftig — det er ren, rask energi. Føre-var fordi den glykemiske indeksen ofte er høyere enn rent sukker, noe som gir raske blodsukkertopper ved stort inntak.',
  '(C6H10O5)n');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'Glukosekjeder', 'hoveddel', 'Kort kjede av glukoseenheter som spaltes raskt av fordøyelsesenzymer til ren glukose i tarmen.', 'Samme byggestein som i vanlig stivelse fra brød, ris og potet.'),
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'Glukose', 'sluttprodukt', 'Tas opp i blodet og gir rask energi. Høy glykemisk indeks betyr rask blodsukkerstigning.', 'Identisk med glukosen kroppen får fra all annen stivelse og sukker.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'Ingen ADI (regnes som næringsstoff)', 'Halvlitere sportsdrikke som blodsukkerbelastning tilsvarende', 3, 'flasker på kort tid', 'Poenget er ikke toksisitet, men at maltodekstrin er raskt tilgjengelig sukker — relevant ved diabetes og for tannhelse.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'International tables of glycemic index and glycemic load values', 'Atkinson FS, et al.', 'Diabetes Care', 2008, 'https://doi.org/10.2337/dc08-1239');

-- ============================================================
-- Dekstrose (druesukker)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'dekstrose';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('dekstrose', 'Dekstrose (druesukker)', NULL, 'Fyll- og Karbohydrater',
  'Ren glukose, ofte utvunnet fra mais- eller potetstivelse. Brukt i sportsprodukter, godteri og som bakehjelpemiddel. Kroppens foretrukne energikilde.',
  'green',
  'Fullstendig ufarlig som stoff — dette er selve glukosen alle celler går på. Eneste hensyn er samme som for alt sukker: mengde, tannhelse og blodsukker.',
  'C6H12O6');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='dekstrose'), 'Glukose', 'ca. 100%', 'Tas direkte opp i blodet uten videre spalting. Cellenes primære drivstoff, styrt av insulin.', 'Identisk med glukosen i frukt, honning og all stivelsesmat etter fordøyelse.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='dekstrose'), 'Ingen ADI (næringsstoff)', 'Ss druesukker tilsvarende ett måltids karbohydrater', 12, 'ss på kort tid', 'Ingen giftgrense. "Grensen" er den generelle anbefalingen om å begrense fritt sukker til under 10 % av energiinntaket.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='dekstrose'), 'Guideline: Sugars intake for adults and children', NULL, 'WHO', 2015, 'https://www.who.int/publications/i/item/9789241549028');

-- ============================================================
-- Natriumnitritt (E250)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'natriumnitritt';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('natriumnitritt', 'Natriumnitritt (E250)', 'E250', 'Konservering & Tekstur',
  'Konserveringsmiddel i spekemat, bacon og pølser. Hindrer vekst av botulismebakterien og gir kjøttet rød farge og karakteristisk smak.',
  'red',
  'Nødvendig mot livsfarlig botulisme, men under steking og i magen kan nitritt danne nitrosaminer, som er kreftfremkallende. WHO klassifiserer bearbeidet kjøtt som kreftfremkallende (gruppe 1). Minimer inntaket.',
  'NaNO2');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Nitritt', 'tilsatt mengde', 'Hemmer bakterievekst og stabiliserer fargen. En andel omdannes videre i kroppen.', 'Finnes også naturlig, og dannes fra nitrat i grønnsaker som rødbete og spinat — men uten kjøttets aminer.'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Nitrosaminer', 'dannes ved høy varme/i magen', 'Dannes når nitritt reagerer med aminer fra kjøtt, særlig ved steking på høy temperatur. Flere er dokumentert kreftfremkallende.', 'Dannes i mindre grad ved nitrat fra grønnsaker fordi disse mangler kjøttets aminer og ofte inneholder C-vitamin som hemmer reaksjonen.'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Nitrogenmonoksid (NO)', 'delvis', 'En del nitritt omdannes til NO, som har en normal fysiologisk rolle i blodårene.', 'Kroppen danner NO selv fra aminosyren arginin.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), '0,07 mg nitritt/kg kroppsvekt', 'Gram bearbeidet kjøtt/dag knyttet til ca. 18 % økt tarmkreftrisiko (WHO)', 50, 'gram bearbeidet kjøtt per dag', 'Her handler det ikke om akutt dose, men om at daglig inntak av bearbeidet kjøtt over tid øker kreftrisiko. Anbefaling: gjør det til unntak, ikke hverdagsmat.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Carcinogenicity of consumption of red and processed meat', 'Bouvard V, et al. (IARC)', 'The Lancet Oncology', 2015, 'https://doi.org/10.1016/S1470-2045(15)00444-1'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Re-evaluation of potassium nitrite (E 249) and sodium nitrite (E 250)', 'EFSA ANS Panel', 'EFSA Journal', 2017, 'https://www.efsa.europa.eu/en/efsajournal/pub/4786');

-- ============================================================
-- Glyfosat (Roundup)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'glyfosat';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('glyfosat', 'Glyfosat (Roundup)', NULL, 'Miljø & Landbruk',
  'Verdens mest brukte ugressmiddel. Debatten står mellom kreftmistanke hos mennesker og den langt tydeligere effekten på vannmiljø, jordliv og biologisk mangfold.',
  'red',
  'EFSA vurderer rester i mat som lite sannsynlig helsefarlige ved normalt kosthold, mens IARC klassifiserer stoffet som "trolig kreftfremkallende". Det tydeligste problemet er trolig miljøet — vann, jord og pollinatorer — ikke resten på tallerkenen.',
  'C3H8NO5P');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Glyfosat', 'virkestoff', 'Blokkerer et enzym (EPSPS) i shikimat-veien som planter og enkelte mikrober har, men som mennesker mangler helt.', 'Ingen naturlig matkilde; industrielt fremstilt herbicid.'),
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'AMPA (nedbrytningsprodukt)', 'i miljøet', 'Glyfosat brytes ned til AMPA av jordbakterier. AMPA er mer persistent og finnes ofte igjen i vassdrag.', 'Finnes igjen i overflatevann og jord, ikke i nevneverdig grad i selve maten.'),
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Effekt på tarmflora (hypotese)', 'omdiskutert', 'Fordi enkelte tarmbakterier også har shikimat-veien, er det foreslått at glyfosat kan påvirke tarmfloraen — foreløpig ikke avklart hos mennesker.', 'Shikimat-veien finnes hos bakterier, sopp og planter, men ikke i menneskeceller.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'ADI 0,5 mg/kg kroppsvekt (EFSA)', 'Kilo norsk brød/dag for å nå ADI ved typiske restnivåer', 100, 'kilo brød per dag', 'For å nå ADI fra kostrester må man spise urealistiske mengder. Miljøbelastningen skjer derimot ved bruksdosene ute i felt, ikke i kroppen din.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Some organophosphate insecticides and herbicides (glyphosate)', 'IARC Working Group', 'IARC Monographs vol. 112', 2017, 'https://publications.iarc.fr/549'),
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Peer review of the pesticide risk assessment of glyphosate', 'EFSA', 'EFSA Journal', 2023, 'https://www.efsa.europa.eu/en/efsajournal/pub/8419');

-- ============================================================
-- Tungmetaller i fisk
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'tungmetaller-i-fisk';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('tungmetaller-i-fisk', 'Tungmetaller i fisk', NULL, 'Miljø & Landbruk',
  'Kvikksølv (som metylkvikksølv) hoper seg opp i store rovfisk. Balansen står mellom fiskens sunne omega-3 og risikoen ved akkumulerte tungmetaller — særlig for gravide.',
  'red',
  'For de fleste er fisk sunt og trygt. Men metylkvikksølv akkumuleres i kroppen og kan skade fosterets nervesystem, derfor har Mattilsynet konkrete råd om å begrense stor rovfisk for gravide og små barn.',
  'CH3Hg+');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Metylkvikksølv', 'i muskel', 'Bindes til protein i fiskekjøttet, absorberes nesten fullstendig og passerer både blod-hjerne- og morkakebarrieren. Skilles ut svært langsomt.', 'Konsentreres oppover i næringskjeden — høyest i gammel, stor rovfisk som kveite, stor kveite, brosme og gjedde.'),
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Omega-3 (EPA/DHA)', 'motvekt', 'Samme fisk gir marine omega-3-fettsyrer som er gunstige for hjerte og fosterets hjerneutvikling — derfor er rådet nyansert, ikke "unngå fisk".', 'Finnes rikelig i fet fisk som laks, makrell og sild, som samtidig er lave i kvikksølv.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'TWI 1,3 µg metylkvikksølv/kg kroppsvekt per uke', 'Måltider stor kveite/uke som grense for gravide (Mattilsynet)', 1, 'måltid stor rovfisk per uke (maks)', 'Rådet gjelder store rovfisk. Oppdrettslaks og annen fet fisk kan spises som normalt og anbefales for omega-3.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Kostråd om fisk og gravide', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no'),
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Scientific Opinion on the risk for public health related to methylmercury in food', 'EFSA CONTAM Panel', 'EFSA Journal', 2012, 'https://www.efsa.europa.eu/en/efsajournal/pub/2985');

-- ============================================================
-- Solkrem (bruke eller ikke?)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'solkrem';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('solkrem', 'Solkrem eller ikke?', NULL, 'Miljø & Landbruk',
  'Debatten mellom hudkreftbeskyttelse og bekymring for at solkrem blokkerer D-vitamin eller inneholder skadelige filtre. Hva veier tyngst?',
  'yellow',
  'UV-stråling er en dokumentert (gruppe 1) kreftårsak, og solkrem beskytter effektivt. Føre-var-nyansen gjelder balansen: nok sol til D-vitamin, samtidig som man unngår solforbrenning. Enkelte kjemiske filtre er under revurdering, mens mineralske (sink/titan) regnes som trygge.',
  NULL);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'UV-stråling (UVB/UVA)', 'eksponering', 'UVB skader DNA i hudceller direkte og er hoveddriveren bak hudkreft og hudens aldring. UVB starter også D-vitaminsyntesen i huden.', 'Naturlig fra sola; ingen matkilde. D-vitamin kan alternativt fås fra fet fisk, tran og berikede produkter.'),
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Mineralske filtre (sinkoksid, titandioksid)', 'i mineralsk solkrem', 'Reflekterer og sprer UV-stråling fysisk på hudoverflaten. Absorberes i liten grad og regnes som trygge.', 'Sink og titan finnes naturlig som mineraler.'),
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Kjemiske UV-filtre', 'i kjemisk solkrem', 'Absorberer UV-energi. Enkelte (f.eks. oksybenzon) tas opp systemisk og er under revurdering av hensyn til hormonelle effekter og korallrev.', 'Ingen naturlig matkilde; syntetiske filtre.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Ingen ADI; D-vitaminbehov ca. 10-20 µg/dag', 'Minutter middagssol på armer/ben for D-vitamin (norsk sommer)', 15, 'minutter sol før påsmøring', 'Kort soleksponering før solkrem gir D-vitamin; deretter beskytter solkrem mot forbrenning. Om vinteren i Norge lager huden lite D-vitamin uansett — da er kosthold/tilskudd kilden.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Solar and ultraviolet radiation', 'IARC', 'IARC Monographs vol. 100D', 2012, 'https://publications.iarc.fr/121'),
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Råd om sol og D-vitamin', NULL, 'Helsedirektoratet', 2023, 'https://www.helsedirektoratet.no');

-- ============================================================
-- Tarmfloraens betydning (samleside)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'tarmflora';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('tarmflora', 'Tarmfloraens betydning', NULL, 'Overordnet',
  'De billioner av bakterier i tarmen påvirker fordøyelse, immunforsvar og trolig langt mer. En overordnet samleside om hvorfor tarmfloraen dukker opp i så mange matdebatter.',
  'green',
  'Ikke et stoff å frykte, men et system å pleie. En variert, fiberrik kost gir et robust mikrobiom. Det finnes ingen "grense" — dette er et prinsipp, ikke et tilsetningsstoff.',
  NULL);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Kortkjedede fettsyrer (SCFA)', 'sluttprodukt av fiber', 'Tarmbakterier fermenterer løselig fiber til butyrat, acetat og propionat, som nærer tarmcellene og demper betennelse.', 'Produseres fra fiber i havre, bønner, løk, hvitløk og grønnsaker.'),
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Mikrobiell mangfold', 'nøkkelmål', 'Et variert mikrobiom er mer motstandsdyktig. Ensidig kost, unødig antibiotika og lite fiber reduserer mangfoldet.', 'Fremmes av fermentert mat (yoghurt, surkål, kefir) og et bredt utvalg planter.'),
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Tarmbarrieren', 'beskyttelse', 'En sunn flora og slimlag holder tarmveggen tett. Enkelte tilsetningsstoffer (emulgatorer, se karragenan) diskuteres for mulig påvirkning her.', 'Understøttes av fiber og SCFA fremfor et bestemt kosttilskudd.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'The gut microbiota and host health: a new clinical frontier', 'Marchesi JR, et al.', 'Gut', 2016, 'https://doi.org/10.1136/gutjnl-2015-309990'),
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Dietary fibre and the gut microbiota', NULL, 'Helsedirektoratet', 2022, 'https://www.helsedirektoratet.no');

-- ============================================================
-- Økologisk vs ikke-økologisk (samleside)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'okologisk-vs-ikke';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('okologisk-vs-ikke', 'Økologisk vs. ikke-økologisk', NULL, 'Overordnet',
  'Er økologisk mat sunnere, tryggere eller bare dyrere? En overordnet gjennomgang av hva forskningen faktisk sier om ernæring, sprøytemiddelrester og miljø.',
  'green',
  'For næringsinnhold er forskjellene små og lite betydningsfulle for helsa. Sprøytemiddelrester i konvensjonell mat ligger normalt trygt under grenseverdiene. De tydeligste forskjellene handler om miljø og dyrevelferd — et verdivalg mer enn et helsevalg.',
  NULL);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Næringsinnhold', 'liten forskjell', 'Store gjennomganger finner små og inkonsistente forskjeller i vitaminer og mineraler. Økologisk melk/kjøtt kan ha noe mer omega-3.', 'Et variert kosthold betyr mer for næringen enn om enkeltvarene er økologiske.'),
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Sprøytemiddelrester', 'lavere i økologisk', 'Økologisk mat har målbart færre rester, men konvensjonelle rester ligger normalt langt under helsebaserte grenseverdier i Norge.', 'Vasking og skrelling reduserer rester på konvensjonell frukt og grønt ytterligere.'),
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Miljø og dyrevelferd', 'tydeligst forskjell', 'Økologisk gir ofte høyere biologisk mangfold og strengere dyrevelferdskrav per areal, men lavere avling kan gi høyere arealbruk per kg.', 'Handler om produksjonsmetode, ikke om noe som måles i selve maten.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Nutritional quality of organic foods: a systematic review', 'Dangour AD, et al.', 'American Journal of Clinical Nutrition', 2009, 'https://doi.org/10.3945/ajcn.2009.28041'),
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Rester av plantevernmidler i næringsmidler', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no');
