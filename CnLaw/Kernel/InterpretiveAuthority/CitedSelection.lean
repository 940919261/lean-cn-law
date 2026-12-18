import CnLaw.Kernel.InterpretiveAuthority.DefaultSelection
import CnLaw.Kernel.InterpretiveCitation

/-! # Selection from an exact citation

The catalogue locates source declarations. This adapter rechecks authority at
the query date; a cached catalogue verification is not a case judgment. -/

namespace CnLaw.InterpretiveAuthority

/-- The caller supplies the exact target and the evidence of case-specific
coverage. The readings are formalizations of the instrument's own wording,
not alternatives for the citing provision. -/
def AuthoritativeTermCitation.assessFor (citation : AuthoritativeTermCitation)
    (target : ExactInterpretiveTarget) (readings : List ReadingValue)
    (policy : CompetencePolicy)
    (covers : InterpretiveAuthorization → Nat → Context → Prop)
    (day : Nat) (context : Context)
    (coverage : Coverage (covers citation.instrument.expected day context)) :
    SourceAssessment (ApplicableSource policy covers day context ReadingValue) ReadingValue :=
  let origin := citation.instrument.reading.source
  if origin.provision.registeredKey?.isSome && citation.tokenCount != 0 &&
      decide (origin ≠ citation.target.source) &&
      citation.target.matches target.source target.firstToken target.tokenCount then
    (SourceReadings.mk citation.instrument.expected readings).assess policy covers day context coverage
  else .outsideOrNonbinding

end CnLaw.InterpretiveAuthority
