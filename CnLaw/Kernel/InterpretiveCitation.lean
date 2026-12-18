import CnLaw.Kernel.InterpretiveAuthority
import CnLaw.Kernel.LegalModel

/-! Exact typed citations attach authoritative instruments to one independently
registered target. Neither a title nor a proof about the instrument's authority
identifies a particular formalization of the cited wording. -/
namespace CnLaw.InterpretiveAuthority
open CnLaw.LawSource CnLaw.LegalModel

/-- Coordinates in the exact, cited edition's compiled source. A token span
alone has no meaning outside that source. -/
structure ExactInterpretiveTarget where
  source : SourceText
  firstToken : Nat
  tokenCount : Nat

def ExactInterpretiveTarget.matches (citation : ExactInterpretiveTarget)
    (source : SourceText) (first count : Nat) : Bool :=
  citation.source.provision.registeredKey?.isSome && citation.tokenCount != 0 &&
    decide (citation.source = source) && citation.firstToken == first && citation.tokenCount == count

/-- Authority is verified separately from the instrument's unresolved textual readings. -/
structure VerifiedInterpretiveCitation where
  basis : CnLaw.Interpretation.AuthorityBasis
  effectiveOn : Nat
  checkedOn : Nat

/-- Source-side adapter. The existing authority model checks competence and scope;
the typed citation ties the exact target to the instrument's own reading. -/
structure AuthoritativeTermCitation where
  instrument : LegalModel InterpretiveAuthorization
  target : ExactInterpretiveTarget
  /-- Coordinates in the instrument's quotation, not in the cited law. -/
  firstToken : Nat
  tokenCount : Nat
  policy : CompetencePolicy
  checkedOn : Nat
  cited : ∃ support ∈ instrument.reading.supporting, support.source = target.source ∧
    support.role = .relatedProvision

/-- Verification is for this recorded date and scope only. No decision about
current-case applicability or interpretation selection is made here. -/
def AuthoritativeTermCitation.verified? (citation : AuthoritativeTermCitation) :
    Option VerifiedInterpretiveCitation := do
  let origin := citation.instrument.reading.source
  let authority := citation.instrument.expected
  guard (origin.provision.registeredKey?.isSome && citation.tokenCount != 0 &&
    decide (origin ≠ citation.target.source))
  guard (bindingForConclusion citation.policy authority citation.checkedOn)
  return ⟨authority.basis, authority.publication.effectiveOn, citation.checkedOn⟩

end CnLaw.InterpretiveAuthority
