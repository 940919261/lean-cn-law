# Formalization Mapping: 2020 Guiding Opinions on Self-Defense (`Fa Fa [2020] No. 31`)

- **Module Path**: `CnLaw/Semantics/Criminal/GeneralProvisions/SelfDefenseGuidance2020.lean`
- **Namespace**: `CnLaw.Semantics.Criminal.GeneralProvisions.SelfDefenseGuidance2020`
- **Primary Source**: Joint Guiding Opinions on Lawfully Applying the System of Justifiable Defense (`Fa Fa [2020] No. 31`, issued 2020-08-28, 22 articles, pending key `fafa_2020_31`)
- **Cross-Law Bridges**: Criminal Law (`cn_08_001`) Art. 18 (`CriminalCapacityLeniency`), Art. 20 (`PersonalRightsAndSelfDefense`), Art. 21 (`CriminalNecessity`); Civil Code (`cn_03_001`) Art. 181 (`CivilCodeDefenses`)

## I. Rule and Theorem Mapping

| Articles | Core Models & Theorems | Legal Meaning & Verification Scope |
| :--- | :--- | :--- |
| Arts. 5–6 | `art5QualifiesUnlawfulInfringement`, `art6IsOngoingInfringement`, `art5_art6_iff` | Origin covers life, liberty, property, and public-safety violations; timing covers imminent danger, temporary interruption with continuation risk, and recoverable property pursuit |
| Art. 7 | `art7CounterattackAgainstIncapableAllowed`, `art7_retreat_gate_isomorphic_to_art21_necessity` | Proves structural isomorphism between Art. 7's no-alternative retreat gate against incapable assailants and Criminal Law Art. 21 necessity (`unavoidable`) |
| Arts. 8–10 | `art8_10ValidDefenseCharacter`, `art8_10_specs_and_prior_prep_irrelevant` | Excludes provocation and two abuses of defense; preserves defense character after conflict restarts; proves prior defense preparation is logically irrelevant |
| Arts. 13, 18 | `art13IsMajorHarm`, `art18GeneralDefenseFallbackBridge`, `art13_and_art18_core_theorems` | Excludes slight injury and below from major harm; proves failing special-defense prerequisites does not bar ordinary justifiable defense when limits are not clearly exceeded |
| Case Calibration | `eight_official_benchmark_cases_calibrated` | Calibrates 8 official benchmark cases including Guiding Cases Nos. 93 (Yu Huan), 144 (Zhang Namula), and 225 (Jiang Moumou) |

## II. Scope & Three-Valued Semantics Statement

- This module models statutory structures and cross-law interfaces from the official 2020 guiding opinions and does not replace judicial fact-finding on evaluative standards such as public common perception.
- Three-valued strong Kleene predicates return negated only when a required element is explicitly negated; where no element is negated and at least one required fact remains undetermined, the result remains undetermined.
