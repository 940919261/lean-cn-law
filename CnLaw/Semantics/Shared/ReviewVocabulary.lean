import CnLaw.Syntax.Projection
import CnLaw.Kernel.TemporalOrganization
import CnLaw.Semantics.Shared.PoliticalConcepts
import CnLaw.Semantics.Shared.ActionVocabulary
import CnLaw.Semantics.Shared.LegalIdentityRelations
import CnLaw.Semantics.Shared.Qualifiers

/-! AI: Shared legal object names for the generic syntax review projection. -/
namespace CnLaw.Semantics.Shared

instance : CnLaw.Syntax.ReviewDomain CnLaw.Organization.TemporalOrganization :=
  ⟨"organization", "组织", "Organization", none⟩

instance : CnLaw.Syntax.ReviewDomain PoliticalConcepts.PoliticalSystemConcept :=
  ⟨"system", "政治制度", "Political system", none⟩

instance : CnLaw.Syntax.ReviewDomain ActionVocabulary.TemporalAction :=
  ⟨"action", "动作", "Action", none⟩

instance : CnLaw.Syntax.ReviewDomain LegalIdentityRelations.TemporalPersonStatus :=
  ⟨"qualifier", "个人身份", "Personal status", some .qualifier⟩

instance : CnLaw.Syntax.ReviewDomain Qualifiers.TemporalQualifier :=
  ⟨"qualifier", "限定词", "Qualifier", none⟩

instance {Subject Value : Type} :
    CnLaw.Syntax.ReviewDomain (CnLaw.Objects.PropertyAttribution Subject Value) :=
  ⟨"modification", "属性归属", "Property attribution", some .relation⟩

instance {Subject Left Right : Type} :
    CnLaw.Syntax.ReviewDomain (CnLaw.Objects.PropertyCoordination Subject Left Right) :=
  ⟨"coordination", "属性并列", "Property coordination", some .relation⟩

instance : CnLaw.Syntax.ReviewDomain CnLaw.Organization.OrganizationCategory :=
  ⟨"organizationType", "组织类别", "Organization category", some .propertyCategory⟩

instance : CnLaw.Syntax.ReviewDomain PoliticalConcepts.Ideology :=
  ⟨"ideology", "主义", "Ideology", none⟩

instance {Subject First Second : Type} {Rest : List Type} :
    CnLaw.Syntax.ReviewDomain (CnLaw.Objects.PropertyCoordinationGroup Subject First Second Rest) :=
  ⟨"coordination", "属性并列", "Property coordination", some .relation⟩

/-- AI: The same source check and case domain apply to both readings. Each
candidate supplies only its own identity condition and explanation. -/
def actorScopeWord {Instant Event : Type}
    (reading : CnLaw.LegalModel.ConceptReading)
    (basis : CnLaw.Interpretation.AuthorityBasis)
    (inForce : CnLaw.LawSource.SourceText →
      LegalIdentityRelations.DatedActorObservation Instant Event CnLaw.LawSource.SourceText → Prop)
    (domain :
      LegalIdentityRelations.DatedActorObservation Instant Event CnLaw.LawSource.SourceText → Prop)
    (text meaning : String) (branch : (CnLaw.Organization.OrgId ⊕ CnLaw.Objects.PersonId) → Prop)
    (alternatives : CnLaw.Syntax.NodeCompetition.Alternatives
      (String × LegalIdentityRelations.ActorIdentityScope))
    (general restricted : String × String) (facets : List CnLaw.LegalModel.ReviewScopeFacet) :
    CnLaw.Syntax.ClauseTree CnLaw.LegalModel.ReviewTypeBinding :=
  let candidate (scope : String × LegalIdentityRelations.ActorIdentityScope) (note : String × String) :=
    let narrow := scope.2.registrationIn.isSome || scope.2.nationalityOf.isSome
    CnLaw.LegalModel.unverifiedScopeReading
      { reading with
        conclusion := note.1
        scopeNote := note.2
        scopeEffect := if narrow then some .restricted else reading.scopeEffect
        methods := if narrow then [.literal, .systematic] else reading.methods
        assumptions := ["竞合候选，未由有权解释确认；仅审查变化的这一维度。"] }
      scope.1 [.literal, .systematic] basis
      (fun facts => branch facts.actor ∧ (facts.condition scope.2).establishedP)
      domain
  CnLaw.Syntax.ClauseTree.retainedCandidates
    (CnLaw.Syntax.ClauseTree.word
      { text
        category := ""
        explanation := meaning
        value := .alternativePolymorphicTerm ``LegalIdentityRelations.ActorIdentityScope.conditionAtInstant
        scopeFacets := facets })
    inForce (candidate alternatives.first general) (candidate alternatives.second restricted)

end CnLaw.Semantics.Shared
