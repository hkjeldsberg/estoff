-- estoff seed data: run after schema.sql
-- 4 topics for the first implementation pass: Aspartam, Frøoljer, Karragenan, LDL/HDL

-- ============================================================
-- 1. Aspartam (E951)
-- ============================================================
INSERT INTO estoff.topics
    (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES (
    'aspartam',
    'Aspartam (E951)',
    'E951',
    'Søtning',
    'Kunstig søtstoff, ca. 200 ganger søtere enn sukker. Brukt i lightbrus, sukkerfri tyggegummi og en rekke "light"-produkter.',
    'green',
    'Godkjent av EFSA innenfor et akseptabelt daglig inntak (ADI) på 40 mg/kg kroppsvekt. Normalt forbruk, selv av storforbrukere av lightbrus, ligger langt under grensen.',
    'C14H18N2O5'
);

INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'aspartam'), 'Fenylalanin', 'ca. 50%', 'Essensiell aminosyre, byggestein i protein. Personer med den arvelige sykdommen fenylketonuri (PKU) må begrense inntaket.', 'Finnes naturlig i kjøtt, egg og melk, i langt større mengder enn det som frigjøres fra aspartam.'),
    ((SELECT id FROM estoff.topics WHERE slug = 'aspartam'), 'Aspartatsyre', 'ca. 40%', 'Ikke-essensiell aminosyre som inngår i normal proteinsyntese i kroppen.', 'Finnes naturlig i avokado og asparges.'),
    ((SELECT id FROM estoff.topics WHERE slug = 'aspartam'), 'Metanol', 'ca. 10%', 'Brytes videre ned til svært små mengder formaldehyd og maursyre, som kroppen normalt håndterer via samme enzymveier som ved alkoholinntak.', 'Finnes naturlig i frukt og grønnsaker. Et glass tomatjuice inneholder opptil 5 ganger mer metanol enn en tilsvarende mengde aspartamsøtet brus.');

INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'aspartam'), '40 mg/kg kroppsvekt', 'Bokser Pepsi Max (0,33 l) for en person på 70 kg', 14, 'bokser per dag', 'Tilsvarer rundt 4-5 liter Pepsi Max hver eneste dag, over tid, for å nå ADI.');

INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'aspartam'), 'Scientific Opinion on the re-evaluation of aspartame (E 951) as a food additive', 'EFSA ANS Panel', 'EFSA Journal', 2013, 'https://www.efsa.europa.eu/en/efsajournal/pub/3496'),
    ((SELECT id FROM estoff.topics WHERE slug = 'aspartam'), 'Søtstoffer', NULL, 'Mattilsynet', 2023, 'https://www.mattilsynet.no/mat-og-vann/tilsetningsstoffer-i-mat/sotstoffer');

-- ============================================================
-- 2. Frøoljer
-- ============================================================
INSERT INTO estoff.topics
    (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES (
    'froeoljer',
    'Frøoljer (solsikke-, mais- og soyaolje)',
    NULL,
    'Fett & Oljer',
    'Planteoljer med høyt innhold av det flerumettede omega-6-fettet linolsyre. Mye brukt i prosessert mat, sauser og til steking/frityr.',
    'yellow',
    'Trygt i normale mengder som del av et variert kosthold. Bekymringen gjelder gjentatt oppvarming til høy temperatur og en kost med skjevt forhold mellom omega-6 og omega-3, ikke frøolje i seg selv.',
    'C18H32O2'
);

INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'froeoljer'), 'Linolsyre (omega-6)', 'ca. 50-60% av fettsyrene', 'Flerumettet fettsyre som inngår i cellemembraner og signalstoffer, men som lettere oksideres ved oppvarming enn mettet og enumettet fett.', 'Finnes naturlig i nøtter, frø og fjærfe.'),
    ((SELECT id FROM estoff.topics WHERE slug = 'froeoljer'), 'Oljesyre (omega-9)', 'ca. 20-30%', 'Enumettet fettsyre som er mer stabil ved oppvarming enn flerumettet fett.', 'Finnes naturlig i olivenolje og avokado.'),
    ((SELECT id FROM estoff.topics WHERE slug = 'froeoljer'), 'Oksideringsprodukter (aldehyder)', 'øker med gjentatt oppvarming', 'Dannes når flerumettet fett varmes gjentatte ganger til høy temperatur. Mistenkes å virke betennelsesfremmende i store mengder.', 'Dannes tilsvarende i all flerumettet olje som gjenbrukes til frityrsteking, uavhengig av kilde.');

INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'froeoljer'), 'Ingen fastsatt ADI; anbefalt omega-6:omega-3-forhold under ca. 4:1', 'Liter solsikkeolje gjenbrukt til frityrsteking', 1, 'liter gjenbrukt gjentatte ganger', 'Det er gjentatt oppvarming av samme olje over tid, kombinert med lavt omega-3-inntak, som er bekymringen, ikke mengden i én enkelt matrett.');

INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'froeoljer'), 'Scientific Opinion on Dietary Reference Values for fats', 'EFSA NDA Panel', 'EFSA Journal', 2010, 'https://www.efsa.europa.eu/en/efsajournal/pub/1461'),
    ((SELECT id FROM estoff.topics WHERE slug = 'froeoljer'), 'Dietary Fats and Cardiovascular Disease: A Presidential Advisory From the American Heart Association', 'Sacks FM, et al.', 'Circulation', 2017, 'https://doi.org/10.1161/CIR.0000000000000510');

-- ============================================================
-- 3. Karragenan (E407)
-- ============================================================
INSERT INTO estoff.topics
    (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES (
    'karragenan',
    'Karragenan (E407)',
    'E407',
    'Konservering & Tekstur',
    'Et polysakkarid utvunnet fra rødalger, brukt som fortykningsmiddel i sjokomelk, plantebaserte melkeerstatninger og probiotisk yoghurt.',
    'yellow',
    'Godkjent av EFSA som trygt ved normal bruk, men enkelte dyre- og cellestudier antyder at nedbrutt karragenan kan irritere tarmslimhinnen. Personer med sensitiv tarm eller IBD anbefales ofte å begrense inntaket.',
    '(C12H18O16S2)n'
);

INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'karragenan'), 'Kappa-/iota-karragenan (høymolekylært)', 'hovedformen i mat', 'Passerer stort sett ufordøyd gjennom tarmen og fungerer som kostfiber.', 'Finnes ikke naturlig i annen mat; utvinnes kun fra rødalger som Chondrus crispus.'),
    ((SELECT id FROM estoff.topics WHERE slug = 'karragenan'), 'Poligeenan (nedbrutt karragenan)', 'dannes kun ved sterk syre/varme', 'Mistenkes i dyre- og cellestudier for å kunne utløse en betennelsesreaksjon i tarmslimhinnen. Dette er ikke samme molekyl som tilsettes i mat.', 'Dannes ikke i vesentlig grad ved normal fordøyelse av karragenan av matkvalitet.'),
    ((SELECT id FROM estoff.topics WHERE slug = 'karragenan'), 'Galaktose og sulfaterte sukkerenheter', 'byggesteiner i kjeden', 'De grunnleggende sukkerenhetene molekylet er bygget opp av.', 'Finnes i andre alger og enkelte planteslimstoffer.');

INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'karragenan'), 'Ikke tallfestet av JECFA/EFSA; reguleres etter god produksjonspraksis', 'Liter sjokomelk eller probiotisk yoghurt', 3, 'liter per dag over lang tid', 'Debatten handler mer om individuell følsomhet enn total mengde: personer med IBD eller sensitiv tarm rådes ofte til å unngå karragenan uavhengig av dose.');

INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'karragenan'), 'Re-evaluation of carrageenan (E 407) and processed Eucheuma seaweed (E 407a) as food additives', 'EFSA ANS Panel', 'EFSA Journal', 2018, 'https://www.efsa.europa.eu/en/efsajournal/pub/5238'),
    ((SELECT id FROM estoff.topics WHERE slug = 'karragenan'), 'Carrageenan diet limits microbial richness and diversity and increases inflammation in mice', 'Tobacman JK, et al.', 'PharmaNutrition', 2016, 'https://doi.org/10.1016/j.phanu.2016.02.003');

-- ============================================================
-- 4. LDL og HDL (kolesteroltransport)
-- ============================================================
INSERT INTO estoff.topics
    (slug, name, e_number, category, short_description, safety_rating, safety_rationale_short, chemical_formula)
VALUES (
    'ldl-hdl-kolesterol',
    'LDL og HDL: to retninger i blodet',
    NULL,
    'Fett & Oljer',
    'LDL og HDL er ikke to typer kolesterol, men to transportpartikler som frakter det samme kolesterolet i motsatt retning i blodet.',
    'yellow',
    'Vedvarende høyt LDL over tid øker risiko for åreforkalkning, men kostkolesterol påvirker blodverdiene mindre enn fettkvalitet og fiberinntak gjør. Familiær hyperkolesterolemi og annen arvelig risiko bør følges opp av lege.',
    NULL
);

INSERT INTO estoff.breakdown_components (topic_id, component_name, percentage_or_ratio, biological_role, natural_sources_comparison)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'ldl-hdl-kolesterol'), 'LDL — forlengs transport', 'lever → vev', 'Frakter kolesterol fra leveren ut til cellene. Ved overskudd kan LDL trenge inn i og oksideres i åreveggen, der det starter plakkdannelse og åreforkalkning.', 'Bygges av kroppen selv via VLDL → IDL → LDL. Ingen matvare inneholder LDL-partikler direkte.'),
    ((SELECT id FROM estoff.topics WHERE slug = 'ldl-hdl-kolesterol'), 'HDL — omvendt transport', 'vev → lever', 'Samler overskuddskolesterol fra celler og åreveggen og frakter det tilbake til leveren, som skiller det ut som gallesyrer i tarmen.', 'Bygges av lever og tarm som et apoA-1-skall. Ingen matvare inneholder HDL-partikler direkte.');

INSERT INTO estoff.harm_thresholds (topic_id, adi_value, norwegian_food_reference, amount_needed_value, amount_needed_unit, context_note)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'ldl-hdl-kolesterol'), NULL, 'Gram løselig kostfiber (havre, bønner, linser) per dag', 7.5, 'gram per dag', 'Dette er ikke en toksisitetsgrense, men en anbefalt mengde: rundt 5-10 g løselig fiber daglig gir en målbar LDL-senkende effekt ved å binde gallesyrer i tarmen.');

INSERT INTO estoff.references (topic_id, title, authors, journal_or_organization, pub_year, url)
VALUES
    ((SELECT id FROM estoff.topics WHERE slug = 'ldl-hdl-kolesterol'), '2019 ESC/EAS Guidelines for the management of dyslipidaemias', 'Mach F, et al.', 'European Heart Journal', 2020, 'https://doi.org/10.1093/eurheartj/ehz455'),
    ((SELECT id FROM estoff.topics WHERE slug = 'ldl-hdl-kolesterol'), 'Dietary Fats and Cardiovascular Disease: A Presidential Advisory From the American Heart Association', 'Sacks FM, et al.', 'Circulation', 2017, 'https://doi.org/10.1161/CIR.0000000000000510');
