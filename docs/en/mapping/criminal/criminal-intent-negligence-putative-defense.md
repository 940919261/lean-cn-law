# Formalization Mapping: Criminal Law Arts. 14–15 (Intent, Negligence & Putative Defense)

- **Module Path**: `CnLaw/Semantics/Criminal/GeneralProvisions/IntentAndNegligence.lean`
- **Namespace**: `CnLaw.Semantics.Criminal.GeneralProvisions.IntentAndNegligence`
- **Primary Source**: Criminal Law of the PRC (`cn_08_001`, effective 2024-03-01), Arts. 14–15
- **Non-Overlap Note**: Intentionally excludes Art. 13 (open PR #4742) and Art. 16 force majeure/accident (open PR #4741).

## I. Rule and Theorem Mapping

| Articles | Core Models & Theorems | Legal Meaning & Verification Scope |
| :--- | :--- | :--- |
| Art. 14 | `art14IntentionalCrime`, `art14ClassifyIntent`, `art14_intent_iff_and_kinds` | Distinguishes direct intent (desire) and indirect intent (acceptance); returns `none` conservatively when undetermined without negation |
| Art. 15(1)–(2) | `art15NegligenceConduct`, `art15NegligenceCriminalLiability`, `art15_negligence_and_statutory_gate_iff` | Inadvertent and overconfident negligence; excludes criminal liability absolutely when no statutory negligence provision exists |
| Putative Defense | `putativeDefenseIntentNegationLiability`, `putativeDefenseStrictCulpabilityLiability`, `putative_defense_disagree_and_unavoidable_converge` | Uses `DisagreeOn` to witness divergence between intent-negation and strict-culpability readings on avoidable putative defense without a negligence statute, and convergence to acquittal when unavoidable |

## II. Scope & Three-Valued Semantics Statement

- This module formalizes the statutory text of Arts. 14–15 and contrasts two doctrinal readings of putative self-defense without taking a unilateral legislative stance.
- Three-valued strong Kleene predicates return negated only when a required element is explicitly negated; where no element is negated and at least one required fact remains undetermined, the result remains undetermined.
