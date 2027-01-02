# Hainan FTP Non-Customs Area Three-Tier Anti-Drug Bridge Mapping

- **Module path**: `CnLaw/Semantics/Administrative/HainanFtp/AntiDrugThreeTierBridge.lean`
- **Namespace**: `CnLaw.Semantics.Administrative.HainanFtp.AntiDrugThreeTierBridge`
- **Reused modules**: `HainanFtp.{AntiDrug, SanwuVessels}`, `DrugControl.{Definitions, Precursors, Treatment}`, `Criminal.GeneralProvisions.NarcoticsOffences`

## 1. Core Bridge Chains and Theorem Mapping

| Bridge Chain | Models and Theorems | Verified Conclusion and Boundary |
| :--- | :--- | :--- |
| 1 mg trafficking vs. possession gap & temp-control isolation | `venueAndSubstanceThreeTierRoute`, `non_customs_one_mg_gap_and_temp_control_isolation` | Verifies port/non-customs/maritime inspection matrix; 1 mg of state-controlled heroin triggers Art. 347 referral while simple possession below 10,000 mg falls back to administrative control; provincial temporary-monitoring substances stay outside Art. 347; undetermined facts remain `.undeterminedRoute` |
| Courier logistics & Sanwu vessel dual track | `carrierNarcoticsDualTrack`, `carrier_and_sanwu_narcotics_dual_track` | Bridges Hainan Art. 53 (RMB 200k–500k) and Sanwu vessel definition; no knowledge stays administrative, knowing ≥ 1 mg routes to Art. 347, undetermined mens rea stays `.undeterminedMensRea` |
| Precursor chemical three-tier loop | `precursorThreeTierRoute`, `precursor_three_tier_and_art347_accomplice_jump` | Hainan Art. 25 identically bridges Drug Control Law Art. 2(2); ephedrine 999 g stays administrative, 1,000 g triggers Art. 350, and knowing drug manufacture at 500 g jumps to Art. 347 accomplice |
| 3-year non-criminal administrative control alignment | `nonCriminalThreeYearControlCheck`, `three_year_admin_control_and_drug_control_bridge` | Uses exact 36 calendar months (no 1,095-day approximation), aligning Drug Control Law Art. 33 with Hainan Arts. 44/47/48 boundaries |

## 2. Scope Declaration

- Adds no duplicate national coverage shard and does not replace case-specific substance testing, purity appraisal, or mens rea fact finding.
