# Formalization Mapping: 2015 Four-Ministry Opinion on Domestic Violence Crimes (`Fa Fa [2015] No. 4`)

- **Module Path**: `CnLaw/Semantics/Criminal/GeneralProvisions/DomesticViolenceCriminalOpinion2015.lean`
- **Namespace**: `CnLaw.Semantics.Criminal.GeneralProvisions.DomesticViolenceCriminalOpinion2015`
- **Primary Source**: *Joint Opinion on Handling Domestic Violence Criminal Cases* (`Fa Fa [2015] No. 4`, issued 2015-03-02, 25 items, pending key `fafa_2015_4`)
- **Bridged Modules**: `AbuseOfFamilyMembersCrime` (Criminal Law Art. 260), `PersonalRightsAndSelfDefense` (Criminal Law Art. 20)

## I. Rule and Theorem Mapping

| Items | Core Models & Theorems | Legal Meaning & Verification Scope |
| :--- | :--- | :--- |
| Items 6, 9 | `art6DvTrackRouting`, `art9ProxyProsecutionAllowed`, `art6_art9_verified` | Criminal/administrative/civil track routing and tiered proxy prosecution by relatives or procuratorates |
| Item 17 | `art17AbuseAggravatedCircumstances`, `art17AbuseVsIntentionalHarm`, `art17AbandonmentVsHomicide`, `art17_charge_boundaries_and_art260_bridge` | Bridges Art. 260 abuse thresholds and separates abuse vs. intentional injury/homicide and abandonment vs. intentional homicide |
| Items 19–20 | `art19DvSelfDefenseBridge`, `art20LongTermDvMitigation`, `art19_art20_verified` | Bridges Art. 20 self-defense/excessive defense and models "relatively minor circumstances" mitigation for long-term abuse victims |
| Items 21–23 | `art21_23ProtectiveMeasuresAndGuardianshipRevocation`, `art21_23_verified` | Notice to revoke abusive guardian's status and criminal escalation for violating protection orders |

## II. Scope & Three-Valued Semantics Statement

- Leaves open Anti-Domestic Violence Law PRs untouched and does not substitute for judicial fact-finding on cruelty, severity, or prior abuse history.
- In three-valued strong Kleene predicates, an undetermined input keeps the output undetermined only when it can still affect the result, rather than silently collapsing to negated (strong Kleene semantics is not a criminal standard of proof).
