# Content updates

## 2026-10-19 — source review of all 18 topics

Every topic and reference was rechecked against sources published since the content was written (July 2026). The check also looked for newer evaluations that the original text had missed. All changes are in `supabase/seed.sql` and `supabase/seed_more.sql`. To publish them, re-run both files in the Supabase SQL editor (`seed.sql` first). Both files are idempotent.

No safety ratings were changed. New and corrected DOIs were checked against Crossref metadata, and new web URLs were checked to return HTTP 200.

### Substantive changes (new regulatory decisions or studies)

| Topic | What changed | Source |
|---|---|---|
| **Acesulfam K** | EFSA raised the ADI from 9 to 15 mg/kg bw (2025). The threshold went from 20 to ~33 cans of lettbrus/day for a 70 kg person. The old "EFSA 2018" reference pointed to an unrelated animal-feed opinion. | EFSA 2025, doi:10.2903/j.efsa.2025.9317 |
| **Sukralose** | EFSA re-evaluation published Feb 2026: ADI 15 mg/kg confirmed and no genotoxicity concern. EFSA could **not** conclude on safe use in baked goods because chlorinated compounds form when it is heated. BfR repeated its advice not to heat it above 120 °C (Feb 2026). A 2026 meta-analysis of RCTs found no significant effect on gut microbiota. | EFSA 2026 (doi:10.2903/j.efsa.2026.9854); BfR 15/2026; Wulandari 2026 |
| **Aspartam** | EFSA reaffirmed the 40 mg/kg ADI in its E962 re-evaluation (Sep 2026). A large US cohort (2026) found a weak cancer association with no dose-response. | EFSA 2026 (doi:10.2903/j.efsa.2026.10259); Zhu 2026 J Nutr |
| **Natriumcyklamat** | EFSA started a re-evaluation in 2026, with an opinion expected around June 2027. The text now says this. | EFSA FAF plenary, July 2026 |
| **Erythritol** | EFSA set an ADI of 0.5 g/kg (2023; the text previously said "no numerical ADI"). Added a 2024 platelet study and a Sep 2026 AJCN analysis suggesting blood erythritol is partly a metabolic marker. | EFSA 2023 (doi:10.2903/j.efsa.2023.8430); Witkowski 2024 ATVB; Heianza 2026 AJCN |
| **Xylitol** | Added the 2024 European Heart Journal finding (prothrombotic, higher CV risk) and new cohort data presented at ESC Congress (Aug 2026). The ESC data are **not yet peer-reviewed** and are flagged as such. A counter-view review (2025) is also added. EFSA's xylitol re-evaluation is still ongoing. | Witkowski 2024 EHJ; Wölnerhanssen 2025 Cardiovasc Res |
| **Sorbitol** | EFSA's re-evaluation is still ongoing; the cited "EFSA 2019 re-evaluation" does not exist and was removed. Added a 2025 observational CHD signal. | EFSA plenary July 2026; Heianza 2025 EJPC |
| **Natriumnitritt** | EU lowered the maximum nitrite added to meat to 80 mg/kg; this applies from 9 Oct 2025, in Norway too. EFSA's 2023 opinion found a health concern from nitrosamines. A 2026 NutriNet-Santé cohort (BMJ) linked nitrite to prostate cancer. | Reg. (EU) 2023/2108; EFSA 2023 (doi:10.2903/j.efsa.2023.7884); Hasenböhler 2026 BMJ |
| **Glyfosat** | Added the EU renewal to 2033 and the 2025 Ramazzini rat study (BfR calls for detailed analysis). Also added the Dec 2025 retraction of the Williams et al. (2000) safety review over Monsanto ghostwriting. | Panzacchi 2025; BfR 2025; Retraction Watch |
| **Karragenan** | The ADI now shows EFSA's 2018 *temporary* ADI of 75 mg/kg; the text previously said "not quantified". The threshold was recalculated to ~10 l/day at 0.05 % addition. Added a 2024 RCT: no overall effect, but an inflammation signal in overweight participants. | EFSA 2018; Wagner 2024 BMC Med |
| **LDL/HDL** | Added the ESC/EAS 2025 focused update and the US ACC/AHA 2026 guideline: measure Lp(a) once. Lp(a)HORIZON (pelacarsen) missed its primary endpoint (Sep 2026), so the text does not imply that lowering Lp(a) is proven to help. | ESC/EAS 2025; ACC/AHA 2026 |
| **Frøoljer** | New Norwegian kostråd (2024, NNR 2023) still recommend plant oils over butter. Added a JAMA IM 2025 cohort (plant oils linked to lower mortality). Mentioned the US 2025–2030 dietary guidelines and the cardiology criticism of them. Removed the "omega-6:omega-3 < 4:1" threshold, which has no official source. | Helsedirektoratet 2024; NNR 2023; Zhang 2025 |
| **Økologisk** | Mattilsynet's 2024 data show more exceedances than in 2023, almost all in imports from outside the EEA. EFSA 2024 EU report: 98.8 % of samples were within limits. Added the Poulia 2025 systematic review. | Mattilsynet 2025; EFSA 2026 (doi:10.2903/j.efsa.2026.10054); Poulia 2025 |
| **Solkrem** | Added the EU UV-filter restrictions (BP-3, octocrylene, homosalate) and the 4-MBC ban (2025). | Reg. (EU) 2022/1176, 2024/996 |
| **Tarmflora** | Added the 2025 international consensus advising against consumer microbiome tests. | Porcari 2025 Lancet Gastro Hep |
| **Dekstrose** | 2024 kostråd: glucose explicitly counts as added sugar; keep added + free sugar <10 E%, "helst lavere". Added EFSA 2022 (no safe upper level). | Helsedirektoratet 2024; EFSA 2022 |
| **Maltodekstrin** | Made clear that the gut-barrier signals come from animal and cell studies only. GI tables updated to the 2021 edition. | Atkinson 2021 AJCN |
| **Tungmetaller i fisk** | No new Norwegian advice. VKM 2022 still applies. Links only. | — |

### Reference fixes (broken, wrong or placeholder)

- **Placeholder URLs removed.** 21 references pointed to bare home pages (efsa.europa.eu/en, mattilsynet.no, vkm.no, helsedirektoratet.no, kreftforeningen.no, who.int, miljodirektoratet.no). They now point to the specific documents.
- **Mattilsynet sweetener page** returned 404. It is now `/mat-og-drikke/matproduksjon/tilsatte-stoffer-i-mat/sotstoffer`.
- **Wrong DOIs:**
  - Rahn & Yaylayan 2010 pointed to a fish-oil paper.
  - The glyphosate EFSA 2023 link was wrong (now 8164).
  - "Bopp 1986" was a non-existent DOI; it is now Serra-Majem 2003, the paper that actually carries that title.
- **Wrong metadata:**
  - The Hooper 2018 title has been corrected.
  - Jain 1985 was in *Am J Gastroenterol*, not *Gastroenterology*.
  - The Laudisi 2019 title has been corrected.
  - The Székács 2018 title has been corrected.
  - The cyclamate ADI is from SCF 2000, not EFSA.
  - The "EFSA 2011 polyols statement" is in fact a health-claims opinion.
- **snl.no/glukose** returned 404. It is now sml.snl.no/glukose.
- **"Mattilsynet: xylitol giftig for hund"** does not exist. It is now Giftinformasjonen (helsenorge.no).
- Publication year set to NULL for web pages with no verifiable date.

### Watch list (found but not added to the site)

- **Glyfosat:** ECHA RAC reportedly concluded (Sep 2026) that the Ramazzini data do not change its "not carcinogenic" classification. So far this is reported only in press; the primary ECHA document has not been verified. EFSA's own evaluation is still ongoing.
- **Xylitol:** ESC 2026 cohort data (HR 1.57 CLSA, 1.18 EPIC-Norfolk). Waiting for the peer-reviewed paper.
- **EFSA re-evaluations due:** cyclamate (~June 2027) and the polyols xylitol, sorbitol and others (exposure assessment from 2027). Also due is the carrageenan follow-up that would confirm or replace the temporary ADI.
- **Mattilsynet** pesticide-residue report with 2025 data, expected around Dec 2026.
- **Rating review (editorial call):** the research suggests *glyfosat* could be yellow, since regulators and IARC still disagree and the environmental concern is the main issue. It also suggests *tungmetaller i fisk* is closer to yellow (targeted advice, not general risk). Both were left red.
