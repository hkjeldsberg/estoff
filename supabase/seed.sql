-- estoff seed data, part 1: run after schema.sql.
-- Idempotent: each topic block deletes itself by slug (cascading to child
-- rows) before re-inserting, so this file is safe to re-run.
--
-- If you created the topics table before main_takeaway existed, this ALTER
-- adds the column to an existing database. Harmless on a fresh schema.
ALTER TABLE estoff.topics ADD COLUMN IF NOT EXISTS main_takeaway TEXT;

-- ============================================================
-- 1. Aspartam (E951)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'aspartam';
INSERT INTO estoff.topics
    (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES (
    'aspartam',
    'Aspartam (E951)',
    'E951',
    'Søtning',
    'Kunstig søtstoff, ca. 200 ganger søtere enn sukker. Brukes i lettbrus, sukkerfri tyggegummi og en rekke "light"-produkter.',
    'Aspartam er blant de grundigst undersøkte tilsetningsstoffene som finnes, og brytes ned til tre stoffer kroppen håndterer hver dag uansett: to aminosyrer og en bitteliten mengde metanol. For å nå den akseptable daglige grensen (ADI) må en voksen drikke over ti bokser lettbrus daglig – år etter år. Det eneste reelle unntaket er personer med den arvelige sykdommen fenylketonuri (PKU), som må begrense fenylalanin.',
    'green',
    'EFSA gjennomgikk i 2013 all tilgjengelig forskning og satte et akseptabelt daglig inntak (ADI) på 40 mg/kg kroppsvekt. Vanlig forbruk – også hos storforbrukere av lettbrus – ligger langt under grensen. WHO/IARC klassifiserte i 2023 aspartam som «mulig kreftfremkallende» (gruppe 2B, samme kategori som aloe vera-ekstrakt), men beholdt samtidig ADI-verdien uendret, fordi bevisene for reell risiko ved normalt inntak er svake. EFSA bekreftet ADI på 40 mg/kg på nytt i 2026. En stor amerikansk kohortstudie fra 2026 fant en svak sammenheng mellom aspartam og kreft, men uten at risikoen økte med mengden – forfatterne ber selv om forsiktig tolkning.',
    'C14H18N2O5'
);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Fenylalanin', 'ca. 50 % av molekylet', 'Essensiell aminosyre og byggestein i protein. Kroppen bruker den til å bygge egne proteiner og signalstoffer. Personer med fenylketonuri (PKU) mangler enzymet som bryter den ned og må begrense inntaket – derfor advarselen på pakningen.', 'Finnes naturlig i kjøtt, egg, melk og ost, i langt større mengder enn det som frigjøres fra aspartam. Et glass melk gir mer fenylalanin enn en boks lettbrus.'),
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Aspartatsyre', 'ca. 40 % av molekylet', 'Ikke-essensiell aminosyre som inngår i normal proteinomsetning og i kroppens energistoffskifte.', 'Finnes naturlig i avokado, asparges og de fleste proteinrike matvarer.'),
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Metanol', 'ca. 10 % av molekylet', 'Brytes videre ned til små mengder formaldehyd og maursyre, som kroppen håndterer via de samme enzymveiene den bruker på metanol fra frukt og grønnsaker. Mengdene fra aspartam er svært små.', 'Finnes naturlig i frukt og grønnsaker. Et glass tomatjuice inneholder opptil fem ganger mer metanol enn en tilsvarende mengde aspartamsøtet brus.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), '40 mg/kg kroppsvekt', 'Bokser Pepsi Max (0,33 l) for en person på 70 kg', 14, 'bokser per dag', 'Tilsvarer rundt 4–5 liter lettbrus hver eneste dag over tid for å nå ADI. De fleste ligger langt under.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Scientific Opinion on the re-evaluation of aspartame (E 951) as a food additive', 'EFSA ANS Panel', 'EFSA Journal', 2013, 'https://www.efsa.europa.eu/en/efsajournal/pub/3496'),
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Re-evaluation of salt of aspartame-acesulfame (E 962) as food additive', 'EFSA FAF Panel', 'EFSA Journal', 2026, 'https://doi.org/10.2903/j.efsa.2026.10259'),
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Association between Aspartame Consumption and Cancer Risk: Evidence from a Large Prospective Cohort', 'Zhu X, et al.', 'The Journal of Nutrition', 2026, 'https://doi.org/10.1016/j.tjnut.2026.101460'),
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Aspartame hazard and risk assessment', 'IARC / JECFA', 'WHO', 2023, 'https://www.who.int/news/item/14-07-2023-aspartame-hazard-and-risk-assessment-results-released'),
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Aspartame: A Safety Evaluation Based on Current Use Levels, Regulations, and Toxicological Data', 'Magnuson BA, et al.', 'Critical Reviews in Toxicology', 2007, 'https://doi.org/10.1080/10408440701516184'),
    ((SELECT id FROM estoff.topics WHERE slug='aspartam'), 'Søtstoffer i mat og drikke', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no/mat-og-drikke/matproduksjon/tilsatte-stoffer-i-mat/sotstoffer');

-- ============================================================
-- 2. Frøoljer
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'froeoljer';
INSERT INTO estoff.topics
    (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES (
    'froeoljer',
    'Frøoljer (solsikke-, mais- og soyaolje)',
    NULL,
    'Fett & Oljer',
    'Planteoljer med høyt innhold av det flerumettede omega-6-fettet linolsyre. Mye brukt i prosessert mat, sauser og til steking og frityr.',
    'Frøoljer er ikke «gift», slik enkelte hevder på nett. Store gjennomganger viser at det å bytte mettet fett med flerumettet fett fra planteoljer henger sammen med lavere LDL-kolesterol og mindre hjerte- og karsykdom. De rimelige forbeholdene handler om to ting: at olje som varmes opp gjentatte ganger (typisk frityr) danner uønskede oksidasjonsprodukter, og at et moderne kosthold ofte har mye omega-6 og lite omega-3. Bruk oljen normalt, ikke gjenbruk frityrfett i det uendelige, og få nok omega-3 fra fet fisk.',
    'yellow',
    'Trygt i normale mengder som del av et variert kosthold, og helsemyndighetene anbefaler å erstatte mettet fett med umettet. Føre-var-flagget gjelder gjentatt oppvarming til høy temperatur og et skjevt forhold mellom omega-6 og omega-3 – ikke frøolje i seg selv. Påstanden om at frøoljer er en hovedårsak til livsstilssykdom er ikke støttet av oppsummert forskning. De norske kostrådene fra 2024 (basert på NNR 2023) anbefaler fortsatt planteoljer framfor smør, og en stor kohortstudie fra 2025 fant lavere dødelighet ved høyt inntak av planteoljer. De nye amerikanske kostrådene (2026) har tonet ned rådet om å bytte mettet fett med flerumettet, men er kritisert av kardiologiske fagmiljøer for ikke å samsvare med forskningen på LDL.',
    'C18H32O2'
);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Linolsyre (omega-6)', 'ca. 50–60 % av fettsyrene', 'Livsnødvendig flerumettet fettsyre som inngår i cellemembraner og i produksjonen av signalstoffer. Oksideres lettere ved oppvarming enn mettet og enumettet fett.', 'Finnes naturlig i nøtter, frø, fjærfe og egg.'),
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Oljesyre (omega-9)', 'ca. 20–30 %', 'Enumettet fettsyre som er mer stabil ved oppvarming enn flerumettet fett og regnes som gunstig for hjerte- og karhelse.', 'Finnes naturlig i olivenolje, rapsolje og avokado.'),
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Oksidasjonsprodukter (aldehyder)', 'øker med gjentatt oppvarming', 'Dannes når flerumettet fett varmes gjentatte ganger til høy temperatur. Mistenkes å virke betennelsesfremmende i store mengder, og er hovedgrunnen til at frityrolje ikke bør gjenbrukes mange ganger.', 'Dannes tilsvarende i all flerumettet olje som gjenbrukes til frityr, uavhengig av kilde.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Ingen fastsatt ADI og ingen offisiell grense for forholdet mellom omega-6 og omega-3', 'Liter solsikkeolje gjenbrukt til frityr gang på gang', 1, 'liter gjenbrukt gjentatte ganger', 'Bekymringen er gjentatt oppvarming av samme olje over tid kombinert med lavt omega-3-inntak, ikke mengden i én enkelt matrett.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Dietary Fats and Cardiovascular Disease: A Presidential Advisory From the American Heart Association', 'Sacks FM, et al.', 'Circulation', 2017, 'https://doi.org/10.1161/CIR.0000000000000510'),
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Omega-6 fats for the primary and secondary prevention of cardiovascular disease', 'Hooper L, et al.', 'Cochrane Database of Systematic Reviews', 2018, 'https://doi.org/10.1002/14651858.CD011094.pub4'),
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Scientific Opinion on Dietary Reference Values for fats', 'EFSA NDA Panel', 'EFSA Journal', 2010, 'https://doi.org/10.2903/j.efsa.2010.1461'),
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Butter and Plant-Based Oils Intake and Mortality', 'Zhang Y, et al.', 'JAMA Internal Medicine', 2025, 'https://doi.org/10.1001/jamainternmed.2025.0205'),
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Kostråd for god helse og gode liv: Ha et variert kosthold, velg mest mat fra planteriket', NULL, 'Helsedirektoratet', 2024, 'https://www.helsedirektoratet.no/faglige-rad/kostradene-og-naeringsstoffer/kostrad-for-befolkningen/ha-et-variert-kosthold-velg-mest-mat-fra-planteriket-og-spis-med-glede'),
    ((SELECT id FROM estoff.topics WHERE slug='froeoljer'), 'Nordic Nutrition Recommendations 2023', 'Blomhoff R, et al.', 'Nordisk ministerråd', 2023, 'https://doi.org/10.6027/nord2023-003');

-- ============================================================
-- 3. Karragenan (E407)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'karragenan';
INSERT INTO estoff.topics
    (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES (
    'karragenan',
    'Karragenan (E407)',
    'E407',
    'Konservering & Tekstur',
    'Et polysakkarid utvunnet fra rødalger, brukt som fortyknings- og geleringsmiddel i sjokomelk, plantebaserte melkeerstatninger og enkelte yoghurter.',
    'Karragenan av matkvalitet passerer stort sett ufordøyd gjennom tarmen og er godkjent som trygt av EFSA. Mye av uroen stammer fra forsøk med «poligeenan» – en sterkt nedbrutt, kjemisk behandlet variant som ikke er den samme som brukes i mat. Signalet som er verdt å ta på alvor, er at enkelte med sensitiv tarm eller inflammatorisk tarmsykdom (IBD) rapporterer at de reagerer. For dem er det fornuftig å begrense inntaket; for de fleste andre er dette et lite problem.',
    'yellow',
    'Godkjent av EFSA som trygt ved normal bruk, men enkelte dyre- og cellestudier antyder at nedbrutt karragenan kan irritere tarmslimhinnen. EFSA påpekte i 2018 kunnskapshull om mengden lavmolekylært karragenan i mat. Personer med sensitiv tarm eller IBD anbefales ofte å begrense inntaket, mens det for befolkningen ellers ikke er påvist helseskade ved vanlig bruk. Grensen EFSA satte i 2018 (75 mg/kg) er fortsatt midlertidig i påvente av ny vurdering. En liten randomisert studie fra 2024 fant ingen samlet effekt på insulinfølsomhet, men tegn til mer betennelse og økt tarmgjennomtrengelighet hos overvektige deltakere – et funn som må bekreftes.',
    '(C12H18O16S2)n'
);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='karragenan'), 'Kappa-/iota-karragenan (høymolekylært)', 'hovedformen i mat', 'Store, tunge molekyler som stort sett passerer ufordøyd gjennom tarmen og virker som en form for kostfiber. Det er denne formen som er godkjent til bruk i mat.', 'Finnes ikke i annen vanlig mat; utvinnes fra rødalger som krusflik (Chondrus crispus).'),
    ((SELECT id FROM estoff.topics WHERE slug='karragenan'), 'Poligeenan (nedbrutt karragenan)', 'dannes kun ved sterk syre og varme i industri', 'Mye mindre molekyler som i dyre- og cellestudier er knyttet til betennelse i tarmslimhinnen. Dette er ikke stoffet som tilsettes maten, men brukes ofte feilaktig som «bevis» mot karragenan.', 'Dannes ikke i vesentlig grad ved normal fordøyelse av karragenan av matkvalitet.'),
    ((SELECT id FROM estoff.topics WHERE slug='karragenan'), 'Galaktose og sulfaterte sukkerenheter', 'byggesteiner i kjeden', 'De grunnleggende sukkerenhetene molekylet er bygget opp av. Sulfatgruppene gir karragenan dens gelerende egenskaper.', 'Galaktose finnes blant annet i melkesukker (laktose); sulfaterte sukkerarter finnes i andre alger og planteslim.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='karragenan'), 'Midlertidig ADI 75 mg/kg kroppsvekt (EFSA 2018)', 'Liter sjokomelk eller plantedrikk per dag for en person på 70 kg', 10, 'liter per dag', 'Anslått ut fra høy tilsetning (ca. 0,05 %, dvs. 500 mg per liter). Spørsmålet handler mer om individuell følsomhet enn om en fast dose: personer med IBD eller sensitiv tarm rådes ofte til å unngå karragenan uansett mengde.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='karragenan'), 'Re-evaluation of carrageenan (E 407) and processed Eucheuma seaweed (E 407a) as food additives', 'EFSA ANS Panel', 'EFSA Journal', 2018, 'https://www.efsa.europa.eu/en/efsajournal/pub/5238'),
    ((SELECT id FROM estoff.topics WHERE slug='karragenan'), 'Carrageenan and insulin resistance in humans: a randomised double-blind cross-over trial', 'Wagner R, et al.', 'BMC Medicine', 2024, 'https://doi.org/10.1186/s12916-024-03771-8'),
    ((SELECT id FROM estoff.topics WHERE slug='karragenan'), 'Review of harmful gastrointestinal effects of carrageenan in animal experiments', 'Tobacman JK', 'Environmental Health Perspectives', 2001, 'https://doi.org/10.1289/ehp.01109983'),
    ((SELECT id FROM estoff.topics WHERE slug='karragenan'), 'Food additive carrageenan: Part I & II — safety assessment', 'Weiner ML', 'Critical Reviews in Toxicology', 2014, 'https://doi.org/10.3109/10408444.2013.861798');

-- ============================================================
-- 4. LDL og HDL (kolesteroltransport)
-- ============================================================
DELETE FROM estoff.topics WHERE slug = 'ldl-hdl-kolesterol';
INSERT INTO estoff.topics
    (slug, name, e_number, category, short_description, main_takeaway, safety_rating, safety_rationale_short, chemical_formula)
VALUES (
    'ldl-hdl-kolesterol',
    'LDL og HDL: to retninger i blodet',
    NULL,
    'Fett & Oljer',
    'LDL og HDL er ikke to typer kolesterol, men to transportpartikler som frakter det samme kolesterolet i motsatt retning i blodet.',
    'Vi spiser verken LDL eller HDL – kroppen bygger dem selv. Maten styrer først og fremst hvor mye LDL leveren produserer og hvor raskt den ryddes ut. Det som flytter LDL mest er å bytte mettet fett med umettet og å spise løselig fiber; kostkolesterol (som egg) betyr mindre enn man lenge trodde. Vedvarende høyt LDL over år er en reell risikofaktor for åreforkalkning, så dette er et emne der «moderasjon og bevissthet» er på sin plass – men uten den panikken enkeltmatvarer ofte får.',
    'yellow',
    'Vedvarende høyt LDL over tid øker risikoen for åreforkalkning og hjerte- og karsykdom, men kostkolesterol påvirker blodverdiene mindre enn fettkvalitet og fiberinntak gjør. Arvelige tilstander som familiær hyperkolesterolemi krever oppfølging hos lege. For folk flest handler det om kostmønster over tid, ikke om enkeltmatvarer. Nyere retningslinjer (ESC/EAS 2025, amerikanske ACC/AHA 2026) anbefaler å måle lipoprotein(a) minst én gang i livet, siden høye nivåer er arvelige og øker risikoen. Det er likevel ikke vist at legemidler som senker Lp(a) gir færre hjerteinfarkt – en stor studie bommet på hovedmålet i 2026. Svært høyt HDL er heller ikke nødvendigvis gunstig.',
    NULL
);
INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), 'LDL — forlengs transport', 'lever → vev', 'Frakter kolesterol fra leveren ut til cellene. Ved overskudd kan LDL trenge inn i og oksideres i åreveggen, der det starter plakkdannelse og åreforkalkning. Derav «det farlige».', 'Bygges av kroppen selv via VLDL → IDL → LDL. Ingen matvare inneholder LDL-partikler direkte.'),
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), 'HDL — omvendt transport', 'vev → lever', 'Samler overskuddskolesterol fra celler og åreveggen og frakter det tilbake til leveren, som skiller det ut som gallesyrer i tarmen. Derav «det gunstige».', 'Bygges av lever og tarm som et apoA-1-skall. Ingen matvare inneholder HDL-partikler direkte.');
INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), NULL, 'Gram løselig kostfiber (havre, bønner, linser) per dag', 7, 'gram per dag', 'Dette er ikke en giftgrense, men en anbefalt mengde: rundt 5–10 g løselig fiber daglig gir en målbar LDL-senkende effekt ved å binde gallesyrer i tarmen.');
INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url) VALUES
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), '2019 ESC/EAS Guidelines for the management of dyslipidaemias', 'Mach F, et al.', 'European Heart Journal', 2020, 'https://doi.org/10.1093/eurheartj/ehz455'),
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), '2025 Focused Update of the 2019 ESC/EAS Guidelines for the management of dyslipidaemias', 'ESC/EAS Task Force', 'European Heart Journal', 2025, 'https://doi.org/10.1093/eurheartj/ehaf190'),
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), '2026 ACC/AHA/Multisociety Guideline on the Management of Dyslipidemia', 'Blumenthal RS, Morris PB, et al.', 'Journal of the American College of Cardiology', 2026, 'https://doi.org/10.1016/j.jacc.2025.11.016'),
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), 'Dietary Fats and Cardiovascular Disease: A Presidential Advisory From the American Heart Association', 'Sacks FM, et al.', 'Circulation', 2017, 'https://doi.org/10.1161/CIR.0000000000000510'),
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), 'Kolesterol', NULL, 'Store medisinske leksikon (sml.snl.no)', 2023, 'https://sml.snl.no/kolesterol'),
    ((SELECT id FROM estoff.topics WHERE slug='ldl-hdl-kolesterol'), 'Kostråd for god helse og gode liv', NULL, 'Helsedirektoratet', 2024, 'https://www.helsedirektoratet.no/faglige-rad/kostradene-og-naeringsstoffer/kostrad-for-befolkningen');
