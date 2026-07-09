-- estoff seed data, part 2: the remaining topics.
-- Run after schema.sql and seed.sql. Idempotent: each block deletes its own
-- topic by slug first (cascades to child rows) before re-inserting.
ALTER TABLE estoff.topics ADD COLUMN IF NOT EXISTS main_takeaway TEXT;

-- ============================================================
-- Acesulfam K (E950)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'acesulfam-k';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('acesulfam-k', 'Acesulfam K (E950)', 'E950', 'Søtning',
  'Kunstig søtstoff, ca. 200 ganger søtere enn sukker. Ofte blandet med aspartam eller sukralose i lettbrus og sukkerfrie produkter.',
  'Acesulfam K er kroppens «gjennomgangsgjest»: det absorberes, men brytes ikke ned og skilles ut praktisk talt uendret i urinen. Det lagres ikke og gir ingen kalorier. For å nå den akseptable grensen må man drikke urealistisk mye lettbrus daglig. Diskusjonen om mulig påvirkning på tarmflora bygger foreløpig på dyrestudier med svært høye doser.',
  'green',
  'Godkjent av EFSA med ADI på 9 mg/kg kroppsvekt. Stoffet skilles ut nesten uendret i urinen og lagres ikke i kroppen. EFSA vurderte i 2018 at det ikke er helsefare ved normalt inntak.',
  'C4H4KNO4S');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Acesulfamion', 'ca. 100 %', 'Absorberes, men brytes ikke ned i kroppen. Passerer uendret gjennom blodet og skilles ut via nyrene. Gir derfor null kalorier.', 'Ingen naturlig matkilde; utelukkende et syntetisk søtstoff.'),
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Kalium', 'spormengde', 'Mineralet i saltformen. Mengden per porsjon er ubetydelig sammenlignet med daglig kaliuminntak fra vanlig mat.', 'Finnes naturlig i banan, potet og de fleste grønnsaker i langt større mengder.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), '9 mg/kg kroppsvekt', 'Bokser lettbrus (0,33 l) for en person på 70 kg', 20, 'bokser per dag', 'Krever et vedvarende, urealistisk høyt daglig inntak for å nå ADI.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Re-evaluation of acesulfame K (E 950) as food additive', 'EFSA ANS Panel', 'EFSA Journal', 2018, 'https://www.efsa.europa.eu/en/efsajournal/pub/5335'),
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Effects of the Artificial Sweetener Acesulfame-Potassium on the Gut Microbiome', 'Bian X, et al.', 'PLOS ONE', 2017, 'https://doi.org/10.1371/journal.pone.0178426'),
  ((SELECT id FROM estoff.topics WHERE slug='acesulfam-k'), 'Søtstoffer i mat og drikke', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no/mat-og-vann/tilsetningsstoffer-i-mat/sotstoffer');

-- ============================================================
-- Sukralose (E955)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'sukralose';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('sukralose', 'Sukralose (E955)', 'E955', 'Søtning',
  'Kunstig søtstoff laget av sukker der tre hydroksylgrupper er byttet ut med klor. Ca. 600 ganger søtere enn sukker.',
  'Sukralose er kaloriløst og godkjent, og det meste passerer ufordøyd gjennom kroppen. To forbehold er verdt å kjenne til: det bør ikke brukes til steking og baking, fordi oppheting over ca. 120 °C kan danne uønskede klorforbindelser, og nyere studier ser på mulig påvirkning på tarmflora og blodsukkerregulering. Til kald drikke regnes det som trygt i vanlige mengder.',
  'yellow',
  'Godkjent av EFSA og JECFA (ADI 15 mg/kg) og ikke-kalorisk. Føre-var-flagget skyldes at oppheting til høy temperatur kan danne uønskede klorforbindelser, og at enkelte studier antyder påvirkning på tarmflora og glukoserespons. Ved normal, kald bruk er det ikke påvist helseskade.',
  'C12H19Cl3O8');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Uendret sukralose', 'ca. 85 %', 'Størstedelen absorberes ikke og passerer gjennom tarmen. Brytes ikke ned til kalorier.', 'Ingen naturlig kilde; et klorert sukkerderivat.'),
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Klorerte nedbrytningsprodukter', 'dannes ved høy varme', 'Ved steking og baking over ca. 120 °C kan sukralose brytes ned til klorforbindelser man bør unngå å innta i mengde. Derfor bør sukralose ikke brukes til matlaging på høy varme.', 'Dannes ikke ved normal, kald bruk i drikke.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), '15 mg/kg kroppsvekt', 'Porsjoner sukralosesøtet drikke for en person på 70 kg', 40, 'porsjoner per dag', 'Hovedrådet er å ikke bruke sukralose til steking og baking, ikke å frykte mengden i kald drikke.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Sucralose Affects Glycemic and Hormonal Responses to an Oral Glucose Load', 'Pepino MY, et al.', 'Diabetes Care', 2013, 'https://doi.org/10.2337/dc12-2221'),
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Opinion on sucralose (E 955) in the context of the re-evaluation programme', 'EFSA', 'EFSA Journal', 2022, 'https://www.efsa.europa.eu/en'),
  ((SELECT id FROM estoff.topics WHERE slug='sukralose'), 'Formation of chloropropanols and related compounds when heating sucralose', 'Rahn A, Yaylayan VA', 'Food Chemistry', 2010, 'https://doi.org/10.1016/j.foodchem.2010.05.047');

-- ============================================================
-- Natriumcyklamat (E952)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'natriumcyklamat';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('natriumcyklamat', 'Natriumcyklamat (E952)', 'E952', 'Søtning',
  'Kunstig søtstoff, ca. 30–50 ganger søtere enn sukker. Brukes i søtningstabletter og enkelte leskedrikker. Forbudt i USA, men godkjent i EU.',
  'Cyklamat er et godt eksempel på hvordan land kan tolke de samme dataene ulikt: forbudt i USA siden 1970, men vurdert som trygt og fortsatt godkjent i EU. Den europeiske grensen (ADI) er satt relativt lavt, fordi tarmbakteriene hos enkelte mennesker omdanner en del cyklamat til stoffet cykloheksylamin. Grensen nås likevel bare ved svært høyt inntak.',
  'yellow',
  'Godkjent i EU med en relativt lav ADI (7 mg/kg). Føre-var fordi tarmbakterier hos enkelte omdanner cyklamat til cykloheksylamin, og fordi ADI nås lettere enn for andre søtstoffer. Det er ikke påvist kreftrisiko hos mennesker ved godkjent bruk.',
  'C6H12NNaO3S');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), 'Cyklamat', 'hovedandel', 'Størstedelen skilles ut uendret. Absorberes dårlig hos de fleste.', 'Ingen naturlig kilde.'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), 'Cykloheksylamin', 'varierer med tarmflora', 'Enkelte personers tarmbakterier omdanner en del cyklamat til dette stoffet, som er grunnlaget for den lave ADI-verdien.', 'Dannes kun via mikrobiell omdanning i tarmen, ikke fra mat direkte.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), '7 mg/kg kroppsvekt', 'Søtningstabletter for en person på 70 kg', 25, 'tabletter per dag', 'ADI nås lettere enn for de fleste andre søtstoffer, men fortsatt langt over normalt bruk.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), 'Revised opinion on cyclamic acid and its sodium and calcium salts', 'EFSA', 'EFSA Journal', 2000, 'https://www.efsa.europa.eu/en'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), 'Cyclamate intake and cyclohexylamine excretion are not related to male fertility in humans', 'Bopp BA, et al.', 'Regulatory Toxicology and Pharmacology', 1986, 'https://doi.org/10.1016/0273-2300(86)90014-4'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumcyklamat'), 'Søtstoffer i mat og drikke', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no/mat-og-vann/tilsetningsstoffer-i-mat/sotstoffer');

-- ============================================================
-- Xylitol (E967)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'xylitol';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('xylitol', 'Xylitol (E967)', 'E967', 'Sukkeralkoholer',
  'Sukkeralkohol med omtrent samme søthet som sukker, men lavere kaloriinnhold. Brukes i sukkerfri tyggegummi og pastiller – og er faktisk tannvennlig.',
  'Xylitol er en av de få søtstoffene med en dokumentert helsefordel: det hemmer bakteriene som gir hull i tennene, og brukes derfor bevisst i tyggegummi. For mennesker er hovedulempen praktisk – større mengder trekker vann inn i tarmen og gir luft og løs mage. Den viktige advarselen gjelder hunder: selv små mengder xylitol er akutt giftig for hund og kan være livstruende.',
  'yellow',
  'Trygt for mennesker i moderate mengder og faktisk gunstig for tannhelsen. Føre-var fordi større mengder gir osmotisk diaré og luftplager. NB: xylitol er akutt giftig for hunder – hold sukkerfrie produkter utenfor rekkevidde.',
  'C5H12O5');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Xylitol (uabsorbert andel)', 'ca. 50 %', 'Den delen som ikke absorberes trekker vann inn i tarmen (osmotisk effekt) og fermenteres av tarmbakterier – derav gass og løs mage ved store mengder.', 'Finnes naturlig i bjørkebark, jordbær, blomkål og plommer.'),
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Xylitol (absorbert andel)', 'ca. 50 %', 'Metaboliseres i leveren nesten uavhengig av insulin, derfor lav blodsukkerpåvirkning. Gir omtrent 40 % færre kalorier enn sukker.', 'Kroppen produserer også små mengder xylitol selv i normalt stoffskifte.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Ingen fastsatt ADI; toleransegrense ca. 0,5–1 g/kg', 'Pakker sukkerfri tyggegummi for løs mage hos voksen', 20, 'pakker på kort tid', 'Plagene er ubehagelige, men forbigående. Den reelle faren gjelder hunder, der selv små mengder kan være livstruende.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Statement on the safety of xylitol and other polyols', 'EFSA', 'EFSA Journal', 2011, 'https://www.efsa.europa.eu/en'),
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Xylitol in preventing dental caries: A systematic review and meta-analyses', 'Riley P, et al. (Cochrane)', 'Cochrane Database of Systematic Reviews', 2015, 'https://doi.org/10.1002/14651858.CD010743.pub2'),
  ((SELECT id FROM estoff.topics WHERE slug='xylitol'), 'Xylitol er giftig for hund', NULL, 'Mattilsynet', 2022, 'https://www.mattilsynet.no');

-- ============================================================
-- Erythritol (E968)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'erythritol';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('erythritol', 'Erythritol (E968)', 'E968', 'Sukkeralkoholer',
  'Sukkeralkohol med nesten null kalorier. Tåles bedre i magen enn andre sukkeralkoholer fordi mesteparten absorberes og skilles ut i urinen.',
  'Erythritol har lenge vært «snille» blant sukkeralkoholene: nesten kaloriløst, snilt mot magen og uten blodsukkereffekt. I 2023 kom en studie som koblet høye blodnivåer av erythritol til flere hjerte- og karhendelser. Det er viktig å forstå at dette foreløpig er en observert sammenheng, ikke en bevist årsak – og kroppen lager også erythritol selv. Feltet er under aktiv forskning; inntil videre er moderasjon et fornuftig utgangspunkt.',
  'yellow',
  'Regnes som trygt av EFSA og gir mindre magebesvær enn andre sukkeralkoholer. Føre-var-flagg etter nyere observasjonsstudier som antyder mulig kobling mellom høye blodnivåer og hjerte- og karhendelser – foreløpig uavklart om sammenhengen er årsak eller markør.',
  'C4H10O4');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Erythritol (absorbert)', 'ca. 90 %', 'Nesten alt absorberes i tynntarmen og skilles ut uendret i urinen – derfor lite magebesvær og ingen blodsukkereffekt.', 'Finnes naturlig i pærer, druer, meloner og fermentert mat som soyasaus.'),
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Erythritol (uabsorbert)', 'ca. 10 %', 'Den lille resten fermenteres i tykktarmen. Gir sjelden plager i normale mengder.', 'Kroppen danner også selv erythritol fra glukose via pentosefosfatveien.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Ingen numerisk ADI (ansett trygt); toleranse ca. 0,66 g/kg', 'Poser sukkerfritt godteri før magebesvær hos voksen', 15, 'poser på kort tid', 'Toleransen er høyere enn for xylitol og sorbitol. Hjerte- og kar-signalet fra 2023 er basert på observasjon, ikke bevist årsak.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'The artificial sweetener erythritol and cardiovascular event risk', 'Witkowski M, et al.', 'Nature Medicine', 2023, 'https://doi.org/10.1038/s41591-023-02223-9'),
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Scientific Opinion on the safety of the proposed extension of use of erythritol (E 968)', 'EFSA ANS Panel', 'EFSA Journal', 2015, 'https://www.efsa.europa.eu/en'),
  ((SELECT id FROM estoff.topics WHERE slug='erythritol'), 'Biotechnological production and applications of erythritol', 'Moon HJ, et al.', 'Applied Microbiology and Biotechnology', 2010, 'https://doi.org/10.1007/s00253-010-2755-4');

-- ============================================================
-- Sorbitol (E420)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'sorbitol';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('sorbitol', 'Sorbitol (E420)', 'E420', 'Sukkeralkoholer',
  'Sukkeralkohol brukt som søtstoff og fuktighetsbevarer i sukkerfritt godteri, pastiller og tannkrem. Absorberes tregt og har en tydelig avførende effekt.',
  'Sorbitol er den mest lakserende av de vanlige sukkeralkoholene – det er grunnen til at svisker virker på magen, siden de er naturlig rike på sorbitol. Selve stoffet er trygt, men effekten er merkbar: i EU må produkter med over 10 % sorbitol merkes med at de «kan virke avførende ved stort inntak». For de fleste er dette en praktisk ulempe, ikke en helsefare.',
  'yellow',
  'Trygt tilsetningsstoff, men den mest lakserende av de vanlige sukkeralkoholene. Advarselen «kan virke avførende ved stort inntak» er lovpålagt i EU ved over 10 %. Ingen kjent risiko utover magebesvær ved store mengder.',
  'C6H14O6');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Sorbitol (uabsorbert)', 'stor andel', 'Absorberes langsomt og ufullstendig. Trekker vann inn i tarmen og fermenteres – gir gass, oppblåsthet og løs mage ved mengde.', 'Finnes naturlig i plommer, epler, pærer og tørket frukt (og er grunnen til at svisker virker avførende).'),
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Sorbitol (absorbert)', 'mindre andel', 'Omdannes i leveren til fruktose og deretter glukose. Beskjeden blodsukkereffekt.', 'Kroppen danner selv sorbitol fra glukose via polyolveien.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Ingen numerisk ADI; plager typisk fra ca. 20–50 g/dag', 'Sukkerfrie pastiller før avførende effekt hos voksen', 10, 'pastiller på kort tid', 'Effekten er ufarlig, men merkbar. Følsomme personer merker den ved lavere mengder.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Re-evaluation of sorbitol (E 420) as a food additive', 'EFSA ANS Panel', 'EFSA Journal', 2019, 'https://www.efsa.europa.eu/en'),
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Sorbitol intolerance: an unappreciated cause of functional gastrointestinal complaints', 'Jain NK, et al.', 'Gastroenterology', 1985, 'https://doi.org/10.1016/S0016-5085(85)80006-8'),
  ((SELECT id FROM estoff.topics WHERE slug='sorbitol'), 'Tilsetningsstoffer: sukkeralkoholer', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no');

-- ============================================================
-- Maltodekstrin
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'maltodekstrin';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('maltodekstrin', 'Maltodekstrin', NULL, 'Fyll- og Karbohydrater',
  'Et lettfordøyelig karbohydrat framstilt fra stivelse (ofte mais eller potet). Brukes som fyllstoff, fortykning og bærestoff i sportsdrikker og prosessert mat.',
  'Maltodekstrin er ikke giftig – det er ren, rask energi, kjemisk nært vanlig stivelse. Poenget er ikke sikkerhet, men at det ofte har høyere glykemisk indeks enn rent sukker og dermed gir raske blodsukkertopper. Det gjør det nyttig i sportsdrikker, men mindre gunstig når det snikes inn som fyllstoff i mye prosessert mat. Relevant særlig for personer med diabetes og for tannhelsen.',
  'yellow',
  'Ikke giftig – det er ren, rask energi. Føre-var fordi den glykemiske indeksen ofte er høyere enn rent sukker, noe som gir raske blodsukkertopper ved stort inntak. Enkelte studier ser også på mulig effekt på tarmflora.',
  '(C6H10O5)n');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'Glukosekjeder', 'hoveddel', 'Kort kjede av glukoseenheter som spaltes raskt av fordøyelsesenzymer til ren glukose i tarmen.', 'Samme byggestein som i vanlig stivelse fra brød, ris og potet.'),
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'Glukose', 'sluttprodukt', 'Tas opp i blodet og gir rask energi. Høy glykemisk indeks betyr rask blodsukkerstigning.', 'Identisk med glukosen kroppen får fra all annen stivelse og sukker.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'Ingen ADI (regnes som næringsstoff)', 'Halvlitere sportsdrikke som tilsvarende blodsukkerbelastning', 3, 'flasker på kort tid', 'Poenget er ikke toksisitet, men at maltodekstrin er raskt tilgjengelig sukker – relevant ved diabetes og for tannhelse.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'International tables of glycemic index and glycemic load values: 2008', 'Atkinson FS, et al.', 'Diabetes Care', 2008, 'https://doi.org/10.2337/dc08-1239'),
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'Dietary emulsifiers and the microbiome: a review of maltodextrin effects', 'Laudisi F, et al.', 'Cellular and Molecular Gastroenterology and Hepatology', 2019, 'https://doi.org/10.1016/j.jcmgh.2018.09.002'),
  ((SELECT id FROM estoff.topics WHERE slug='maltodekstrin'), 'Karbohydrater i kostholdet', NULL, 'Helsedirektoratet', 2016, 'https://www.helsedirektoratet.no');

-- ============================================================
-- Dekstrose (druesukker)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'dekstrose';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('dekstrose', 'Dekstrose (druesukker)', NULL, 'Fyll- og Karbohydrater',
  'Ren glukose, ofte utvunnet fra mais- eller potetstivelse. Brukes i sportsprodukter, godteri og som bakehjelpemiddel. Kroppens foretrukne energikilde.',
  'Dekstrose er rett og slett glukose – selve drivstoffet alle cellene dine går på. Som stoff er det fullstendig ufarlig, og «druesukker» høres sunnere ut enn det egentlig er. De eneste hensynene er de samme som for alt fritt sukker: mengde, blodsukker og tannhelse. WHO anbefaler å holde fritt sukker under 10 % av energiinntaket.',
  'green',
  'Fullstendig ufarlig som stoff – dette er selve glukosen alle celler går på. Eneste hensyn er de samme som for alt sukker: mengde, tannhelse og blodsukker. «Druesukker» er ikke sunnere enn annet sukker.',
  'C6H12O6');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='dekstrose'), 'Glukose', 'ca. 100 %', 'Tas direkte opp i blodet uten videre spalting. Cellenes primære drivstoff, regulert av insulin.', 'Identisk med glukosen i frukt, honning og all stivelsesmat etter fordøyelse.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='dekstrose'), 'Ingen ADI (næringsstoff)', 'Ss druesukker tilsvarende ett måltids karbohydrater', 12, 'ss på kort tid', 'Ingen giftgrense. «Grensen» er den generelle anbefalingen om å begrense fritt sukker til under 10 % av energiinntaket.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='dekstrose'), 'Guideline: Sugars intake for adults and children', NULL, 'WHO', 2015, 'https://www.who.int/publications/i/item/9789241549028'),
  ((SELECT id FROM estoff.topics WHERE slug='dekstrose'), 'Glukose', NULL, 'Store norske leksikon (snl.no)', 2023, 'https://snl.no/glukose'),
  ((SELECT id FROM estoff.topics WHERE slug='dekstrose'), 'Råd om sukker', NULL, 'Helsedirektoratet', 2016, 'https://www.helsedirektoratet.no');

-- ============================================================
-- Natriumnitritt (E250)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'natriumnitritt';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('natriumnitritt', 'Natriumnitritt (E250)', 'E250', 'Konservering & Tekstur',
  'Konserveringsmiddel i spekemat, bacon og pølser. Hindrer vekst av botulismebakterien og gir kjøttet rød farge og karakteristisk smak.',
  'Nitritt er et ekte dilemma: det beskytter mot den livsfarlige botulismebakterien, men under steking og i magen kan det danne nitrosaminer, som er kreftfremkallende. WHO/IARC klassifiserer bearbeidet kjøtt som kreftfremkallende for mennesker (gruppe 1). Nitritt fra grønnsaker som rødbete gir mindre bekymring, fordi de mangler kjøttets aminer og ofte inneholder C-vitamin som demper reaksjonen. Rådet er nøkternt: gjør bearbeidet kjøtt til unntak, ikke hverdagsmat.',
  'red',
  'Nødvendig mot livsfarlig botulisme, men under steking og i magen kan nitritt danne nitrosaminer, som er kreftfremkallende. WHO/IARC klassifiserer bearbeidet kjøtt som kreftfremkallende (gruppe 1). Anbefalingen er å minimere inntaket av bearbeidet kjøtt over tid.',
  'NaNO2');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Nitritt', 'tilsatt mengde', 'Hemmer bakterievekst og stabiliserer fargen. En andel omdannes videre i kroppen.', 'Finnes også naturlig, og dannes fra nitrat i grønnsaker som rødbete og spinat – men uten kjøttets aminer.'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Nitrosaminer', 'dannes ved høy varme / i magen', 'Dannes når nitritt reagerer med aminer fra kjøtt, særlig ved steking på høy temperatur. Flere er dokumentert kreftfremkallende.', 'Dannes i mindre grad fra nitrat i grønnsaker, fordi disse mangler kjøttets aminer og ofte inneholder C-vitamin som hemmer reaksjonen.'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Nitrogenmonoksid (NO)', 'delvis', 'En del nitritt omdannes til NO, som har en normal fysiologisk rolle i å utvide blodårene.', 'Kroppen danner NO selv fra aminosyren arginin.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), '0,07 mg nitritt/kg kroppsvekt', 'Gram bearbeidet kjøtt per dag knyttet til ca. 18 % økt tarmkreftrisiko (WHO)', 50, 'gram bearbeidet kjøtt per dag', 'Handler ikke om akutt dose, men om at daglig inntak av bearbeidet kjøtt over tid øker kreftrisikoen. Anbefaling: gjør det til unntak, ikke hverdagsmat.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Carcinogenicity of consumption of red and processed meat', 'Bouvard V, et al. (IARC)', 'The Lancet Oncology', 2015, 'https://doi.org/10.1016/S1470-2045(15)00444-1'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Re-evaluation of potassium nitrite (E 249) and sodium nitrite (E 250) as food additives', 'EFSA ANS Panel', 'EFSA Journal', 2017, 'https://www.efsa.europa.eu/en/efsajournal/pub/4786'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Bearbeidet kjøtt og kreft', NULL, 'Kreftforeningen', 2022, 'https://www.kreftforeningen.no'),
  ((SELECT id FROM estoff.topics WHERE slug='natriumnitritt'), 'Nitritt og nitrat i mat', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no');

-- ============================================================
-- Glyfosat (Roundup)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'glyfosat';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('glyfosat', 'Glyfosat (Roundup)', NULL, 'Miljø & Landbruk',
  'Verdens mest brukte ugressmiddel. Debatten står mellom kreftmistanke hos mennesker og en langt tydeligere effekt på vannmiljø, jordliv og biologisk mangfold.',
  'Glyfosat er et av de mest polariserte temaene i mattrygghet: IARC kaller det «trolig kreftfremkallende», mens EFSA og de fleste myndigheter mener rester i mat er lite sannsynlig helsefarlige ved normalt kosthold. For å nå den akseptable grensen fra kostrester må man spise urealistiske mengder mat. Det tydeligste problemet er trolig ikke resten på tallerkenen din, men bruksdosene ute i felt – effekten på vann, jordliv og pollinatorer.',
  'red',
  'EFSA vurderer rester i mat som lite sannsynlig helsefarlige ved normalt kosthold, mens IARC klassifiserer stoffet som «trolig kreftfremkallende» (gruppe 2A). De to konklusjonene spriker delvis fordi de vurderer ulike ting (fare vs. reell eksponering). Det tydeligste problemet er trolig miljøet – vann, jord og pollinatorer – ikke resten på tallerkenen.',
  'C3H8NO5P');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Glyfosat', 'virkestoff', 'Blokkerer et enzym (EPSPS) i shikimatveien som planter og enkelte mikrober har, men som mennesker mangler helt.', 'Ingen naturlig matkilde; et industrielt framstilt ugressmiddel.'),
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'AMPA (nedbrytningsprodukt)', 'i miljøet', 'Glyfosat brytes ned til AMPA av jordbakterier. AMPA er mer tungt nedbrytbart og finnes ofte igjen i vassdrag.', 'Finnes igjen i overflatevann og jord, ikke i nevneverdig grad i selve maten.'),
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Effekt på tarmflora (hypotese)', 'omdiskutert', 'Fordi enkelte tarmbakterier også har shikimatveien, er det foreslått at glyfosat kan påvirke tarmfloraen – foreløpig ikke avklart hos mennesker.', 'Shikimatveien finnes hos bakterier, sopp og planter, men ikke i menneskeceller.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'ADI 0,5 mg/kg kroppsvekt (EFSA)', 'Kilo norsk brød per dag for å nå ADI ved typiske restnivåer', 100, 'kilo brød per dag', 'For å nå ADI fra kostrester må man spise urealistiske mengder. Miljøbelastningen skjer derimot ved bruksdosene ute i felt, ikke i kroppen din.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Some organophosphate insecticides and herbicides (glyphosate)', 'IARC Working Group', 'IARC Monographs vol. 112', 2017, 'https://publications.iarc.fr/549'),
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Peer review of the pesticide risk assessment of the active substance glyphosate', 'EFSA', 'EFSA Journal', 2023, 'https://www.efsa.europa.eu/en/efsajournal/pub/8419'),
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Glyphosate and the environment: fate, effects and monitoring', 'Székács A, Darvas B', 'Frontiers in Environmental Science', 2018, 'https://doi.org/10.3389/fenvs.2018.00078'),
  ((SELECT id FROM estoff.topics WHERE slug='glyfosat'), 'Plantevernmidler og miljø', NULL, 'Miljødirektoratet', 2023, 'https://www.miljodirektoratet.no');

-- ============================================================
-- Tungmetaller i fisk
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'tungmetaller-i-fisk';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('tungmetaller-i-fisk', 'Tungmetaller i fisk', NULL, 'Miljø & Landbruk',
  'Kvikksølv (som metylkvikksølv) hoper seg opp i store rovfisk. Balansen står mellom fiskens sunne omega-3 og risikoen ved akkumulerte tungmetaller – særlig for gravide.',
  'For de aller fleste er fisk sunt og trygt, og fet fisk anbefales for omega-3. Nyansen gjelder metylkvikksølv, som hoper seg opp i store, gamle rovfisk og kan skade fosterets nervesystem. Derfor har Mattilsynet konkrete råd om at gravide og små barn bør begrense nettopp den store rovfisken (som stor kveite, brosme og gjedde) – ikke om å unngå fisk. Oppdrettslaks og annen fet fisk kan spises som normalt.',
  'red',
  'For de fleste er fisk sunt og trygt. Men metylkvikksølv akkumuleres i kroppen og kan skade fosterets nervesystem, derfor har Mattilsynet konkrete råd om å begrense stor rovfisk for gravide og små barn. Rådet er målrettet mot enkelte fiskeslag, ikke mot fisk generelt.',
  'CH3Hg+');
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Metylkvikksølv', 'i muskel', 'Bindes til protein i fiskekjøttet, absorberes nesten fullstendig og passerer både blod-hjerne- og morkakebarrieren. Skilles ut svært langsomt og hoper seg derfor opp.', 'Konsentreres oppover i næringskjeden – høyest i gammel, stor rovfisk som kveite, brosme og gjedde.'),
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Omega-3 (EPA/DHA)', 'motvekt', 'Samme fisk gir marine omega-3-fettsyrer som er gunstige for hjertet og for fosterets hjerneutvikling – derfor er rådet nyansert, ikke «unngå fisk».', 'Finnes rikelig i fet fisk som laks, makrell og sild, som samtidig er lave i kvikksølv.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'TWI 1,3 µg metylkvikksølv/kg kroppsvekt per uke', 'Måltider stor kveite per uke som grense for gravide (Mattilsynet)', 1, 'måltid stor rovfisk per uke (maks)', 'Rådet gjelder store rovfisk. Oppdrettslaks og annen fet fisk kan spises som normalt og anbefales for omega-3.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Kostråd om fisk – råd til gravide og ammende', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no'),
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Scientific Opinion on the risk for public health related to the presence of mercury and methylmercury in food', 'EFSA CONTAM Panel', 'EFSA Journal', 2012, 'https://www.efsa.europa.eu/en/efsajournal/pub/2985'),
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Nytte- og risikovurdering av fisk i norsk kosthold', 'VKM', 'Vitenskapskomiteen for mat og miljø', 2022, 'https://vkm.no'),
  ((SELECT id FROM estoff.topics WHERE slug='tungmetaller-i-fisk'), 'Guideline: fish consumption during pregnancy', NULL, 'WHO/FAO', 2011, 'https://www.who.int');

-- ============================================================
-- Solkrem (bruke eller ikke?)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'solkrem';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('solkrem', 'Solkrem eller ikke?', NULL, 'Miljø & Landbruk',
  'Debatten mellom hudkreftbeskyttelse og bekymring for at solkrem blokkerer D-vitamin eller inneholder skadelige filtre. Hva veier tyngst?',
  'UV-stråling er en dokumentert kreftårsak (IARC gruppe 1), og solkrem beskytter effektivt mot solforbrenning og hudkreft. Nyansen er balanse, ikke frykt: kort soleksponering før påsmøring gir D-vitamin, mens solkrem deretter beskytter mot forbrenning. Mineralske filtre (sink/titan) regnes som trygge; enkelte kjemiske filtre som oksybenzon revurderes. Om vinteren i Norge lager huden uansett lite D-vitamin – da er kosthold og eventuelt tilskudd kilden.',
  'yellow',
  'UV-stråling er en dokumentert (gruppe 1) kreftårsak, og solkrem beskytter effektivt. Føre-var-nyansen gjelder balansen: nok sol til D-vitamin, samtidig som man unngår solforbrenning. Enkelte kjemiske filtre er under revurdering, mens mineralske (sink/titan) regnes som trygge.',
  NULL);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'UV-stråling (UVB/UVA)', 'eksponering', 'UVB skader DNA i hudceller direkte og er hoveddriveren bak hudkreft og hudens aldring. UVB starter samtidig D-vitaminsyntesen i huden.', 'Naturlig fra sola; ingen matkilde. D-vitamin kan alternativt fås fra fet fisk, tran og berikede produkter.'),
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Mineralske filtre (sinkoksid, titandioksid)', 'i mineralsk solkrem', 'Reflekterer og sprer UV-stråling fysisk på hudoverflaten. Absorberes i liten grad og regnes som trygge.', 'Sink og titan finnes naturlig som mineraler.'),
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Kjemiske UV-filtre', 'i kjemisk solkrem', 'Absorberer UV-energi. Enkelte (f.eks. oksybenzon) tas opp systemisk og er under revurdering av hensyn til hormonelle effekter og korallrev.', 'Ingen naturlig matkilde; syntetiske filtre.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Ingen ADI; D-vitaminbehov ca. 10–20 µg/dag', 'Minutter middagssol på armer og ben for D-vitamin (norsk sommer)', 15, 'minutter sol før påsmøring', 'Kort soleksponering før solkrem gir D-vitamin; deretter beskytter solkrem mot forbrenning. Om vinteren i Norge lager huden lite D-vitamin uansett – da er kosthold/tilskudd kilden.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Solar and ultraviolet radiation', 'IARC', 'IARC Monographs vol. 100D', 2012, 'https://publications.iarc.fr/121'),
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Råd om sol, UV og vitamin D', NULL, 'Helsedirektoratet / DSA', 2023, 'https://www.helsedirektoratet.no'),
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Sunscreens and Photoprotection', 'Gabros S, et al.', 'StatPearls / NCBI', 2023, 'https://www.ncbi.nlm.nih.gov/books/NBK537164/'),
  ((SELECT id FROM estoff.topics WHERE slug='solkrem'), 'Sol og hudkreft', NULL, 'Kreftforeningen', 2023, 'https://www.kreftforeningen.no');

-- ============================================================
-- Tarmfloraens betydning (samleside)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'tarmflora';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('tarmflora', 'Tarmfloraens betydning', NULL, 'Overordnet',
  'De billioner av bakterier i tarmen påvirker fordøyelse, immunforsvar og trolig langt mer. En overordnet samleside om hvorfor tarmfloraen dukker opp i så mange matdebatter.',
  'Tarmfloraen er ikke et stoff å frykte, men et system å pleie. Det tydeligste, best dokumenterte grepet er kjedelig enkelt: spis variert og fiberrikt. Fiber fermenteres til kortkjedede fettsyrer som nærer tarmcellene og demper betennelse, og mangfold i kostholdet gir mangfold i mikrobiomet. Mye av det du ellers leser om tarmflora og enkelttilskudd er fortsatt forskning i tidlig fase – grunnmuren er kosten.',
  'green',
  'Ikke et stoff å frykte, men et system å pleie. En variert, fiberrik kost gir et robust mikrobiom. Det finnes ingen «grense» – dette er et prinsipp, ikke et tilsetningsstoff. Mye av forskningen er ung, så vær varsom med skråsikre enkeltløsninger.',
  NULL);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Kortkjedede fettsyrer (SCFA)', 'sluttprodukt av fiber', 'Tarmbakterier fermenterer løselig fiber til butyrat, acetat og propionat, som nærer tarmcellene og demper betennelse.', 'Produseres fra fiber i havre, bønner, løk, hvitløk og grønnsaker.'),
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Mikrobielt mangfold', 'nøkkelmål', 'Et variert mikrobiom er mer motstandsdyktig. Ensidig kost, unødig antibiotika og lite fiber reduserer mangfoldet.', 'Fremmes av fermentert mat (yoghurt, surkål, kefir) og et bredt utvalg planter.'),
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Tarmbarrieren', 'beskyttelse', 'En sunn flora og et intakt slimlag holder tarmveggen tett. Enkelte tilsetningsstoffer (emulgatorer, se karragenan) diskuteres for mulig påvirkning her.', 'Understøttes av fiber og SCFA framfor et bestemt kosttilskudd.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'The gut microbiota and host health: a new clinical frontier', 'Marchesi JR, et al.', 'Gut', 2016, 'https://doi.org/10.1136/gutjnl-2015-309990'),
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Influence of diet on the gut microbiome and implications for human health', 'Singh RK, et al.', 'Journal of Translational Medicine', 2017, 'https://doi.org/10.1186/s12967-017-1175-y'),
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Tarmflora (mikrobiota)', NULL, 'Store medisinske leksikon (sml.snl.no)', 2023, 'https://sml.snl.no/tarmflora'),
  ((SELECT id FROM estoff.topics WHERE slug='tarmflora'), 'Kostfiber og helse', NULL, 'Helsedirektoratet', 2016, 'https://www.helsedirektoratet.no');

-- ============================================================
-- Økologisk vs ikke-økologisk (samleside)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'okologisk-vs-ikke';
INSERT INTO estoff.topics (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES ('okologisk-vs-ikke', 'Økologisk vs. ikke-økologisk', NULL, 'Overordnet',
  'Er økologisk mat sunnere, tryggere eller bare dyrere? En overordnet gjennomgang av hva forskningen faktisk sier om ernæring, sprøytemiddelrester og miljø.',
  'For ren næring er forskjellene små og lite betydningsfulle for helsa – et variert kosthold betyr mer enn om enkeltvarene er økologiske. Økologisk mat har målbart færre sprøytemiddelrester, men konvensjonelle rester ligger normalt trygt under grenseverdiene i Norge. De tydeligste forskjellene handler om miljø og dyrevelferd. Økologisk er derfor mer et verdivalg enn et helsevalg.',
  'green',
  'For næringsinnhold er forskjellene små og lite betydningsfulle for helsa. Sprøytemiddelrester i konvensjonell mat ligger normalt trygt under grenseverdiene. De tydeligste forskjellene handler om miljø og dyrevelferd – et verdivalg mer enn et helsevalg.',
  NULL);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Næringsinnhold', 'liten forskjell', 'Store gjennomganger finner små og lite konsistente forskjeller i vitaminer og mineraler. Økologisk melk og kjøtt kan ha noe mer omega-3.', 'Et variert kosthold betyr mer for næringen enn om enkeltvarene er økologiske.'),
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Sprøytemiddelrester', 'lavere i økologisk', 'Økologisk mat har målbart færre rester, men konvensjonelle rester ligger normalt langt under de helsebaserte grenseverdiene i Norge.', 'Vasking og skrelling reduserer rester på konvensjonell frukt og grønt ytterligere.'),
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Miljø og dyrevelferd', 'tydeligst forskjell', 'Økologisk gir ofte høyere biologisk mangfold og strengere dyrevelferdskrav per areal, men lavere avling kan gi høyere arealbruk per kilo.', 'Handler om produksjonsmetode, ikke om noe som måles i selve maten.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Nutritional quality of organic foods: a systematic review', 'Dangour AD, et al.', 'American Journal of Clinical Nutrition', 2009, 'https://doi.org/10.3945/ajcn.2009.28041'),
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Are organic foods safer or healthier than conventional alternatives? A systematic review', 'Smith-Spangler C, et al.', 'Annals of Internal Medicine', 2012, 'https://doi.org/10.7326/0003-4819-157-5-201209040-00007'),
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Rester av plantevernmidler i næringsmidler', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no'),
  ((SELECT id FROM estoff.topics WHERE slug='okologisk-vs-ikke'), 'Sammenligning av økologisk og konvensjonell mat', 'VKM', 'Vitenskapskomiteen for mat og miljø', 2014, 'https://vkm.no');
