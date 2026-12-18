import CnLaw.Syntax.Article

/-! Compatibility for already published Lean declaration names, not part of
the authored provision or the source-based review identity. -/

open CnLaw.Syntax in
legacy_formalized_names CnLaw.Semantics.Constitution.StateInstitutions.article1 [
  article1 := article1Formalization,
  stateNature := constitutionalStateNatureComponents,
  fundamentalSystem := fundamentalSystemComponents,
  partyLeadership := partyLeadershipComponents,
  prohibitUndermine := fundamentalSystemProhibitionComponents
]
