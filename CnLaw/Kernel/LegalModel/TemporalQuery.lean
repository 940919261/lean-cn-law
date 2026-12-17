import CnLaw.Kernel.LegalModel.EditionBindings

/-! Generic temporal classification and clause-query combinators. -/
namespace CnLaw.LegalModel
open LawSource

/-- AI: Only the law source is looked up by legal day; factual records keep the
case's original instant and their own precision. -/
def sourceEvidenceAt (validity : Provision → Option TemporalValidity.ProvisionWindow)
    (clock : TemporalValidity.EditionClock Instant)
    (source : SourceText) (instant : Instant) : Bool :=
  sourceInForce validity (clock.legalDay instant) source

/-- AI: A day-indexed legal property can be reviewed at the caller's real time.
Transport the period, not the recorded facts, identity, value or citations. -/
def TemporalProperty.withLegalClock
    (property : TemporalProperty TemporalValidity.Day Subject Key Value Source)
    (clock : TemporalValidity.EditionClock Instant) : TemporalProperty Instant Subject Key Value Source :=
  property.reindex clock.legalDay

/-- AI: Verify this exact day-indexed property and its source at the caller's instant. -/
def TemporalProperty.recordedAtWithLegalClock [DecidableEq Subject] [DecidableEq Key] [DecidableEq Value]
    (property : TemporalProperty TemporalValidity.Day Subject Key Value SourceText)
    (validity : Provision → Option TemporalValidity.ProvisionWindow)
    (clock : TemporalValidity.EditionClock Instant) (instant : Instant) : Prop :=
  let recorded := property.withLegalClock clock
  (Facts.verifiedAt [recorded] (sourceEvidenceAt validity clock) recorded.subject recorded.key instant).any
    (·.value == recorded.value) = true

/-- 只给某项归类查询提供解释、判据及其法源效力；不装入其他案件事实。 -/
structure ClassificationEvidence (Instant Key : Type) (Criterion : ConceptReading → Type) where
  readingsAt : Instant → Key → List ConceptReading
  classificationsAt : Instant → (key : Key) → (reading : ConceptReading) → List (Criterion reading)
  sourceValid : SourceText → Instant → Bool

/-- AI: One object is evaluated under an explicitly selected, source-checked
interpretation. Merely lacking observation of the object proves neither answer. -/
def ClassificationEvidence.judgesObjectAt {Instant Key Identity : Type}
    {Criterion : ConceptReading → Type} (evidence : ClassificationEvidence Instant Key Criterion)
    (observed : Instant → Identity → Prop) (key : Key)
    (choiceAt : Instant → Option (SelectedReading Criterion))
    (model : (reading : ConceptReading) → Criterion reading → LegalModel (Identity → Prop))
    (instant : Instant) (object : Identity) (answer : Bool) : Prop :=
  observed instant object ∧
    SelectedReading.holdsFor (choiceAt instant)
      ((evidence.readingsAt instant key).filter fun reading => evidence.sourceValid reading.source instant)
      (evidence.classificationsAt instant key)
      (fun reading criterion => evidence.sourceValid (model reading criterion).reading.source instant)
      (fun selection => (model selection.reading selection.classification).expected object ↔ answer = true)

/-- AI: Classify an identified object without presupposing that its legal
category or any relation applies. A caller supplies observations and the
chosen, dated interpretation independently. -/
structure ObjectClassificationQuery (Instant Concept Identity Subject Property : Type)
    (Criterion : ConceptReading → Type) where
  instant : Instant
  clock : TemporalValidity.EditionClock Instant
  object : Identity
  classification : ClassificationEvidence Instant Concept Criterion
  observed : Instant → Identity → Prop
  selectedAt : Concept → Instant → Option (SelectedReading Criterion)
  facts : Facts Instant Subject Property Identity

theorem ClassificationEvidence.judgesObjectAt_unique {Instant Key Identity : Type}
    {Criterion : ConceptReading → Type} (evidence : ClassificationEvidence Instant Key Criterion)
    (observed : Instant → Identity → Prop) (key : Key)
    (choiceAt : Instant → Option (SelectedReading Criterion))
    (model : (reading : ConceptReading) → Criterion reading → LegalModel (Identity → Prop))
    (instant : Instant) (object : Identity) {a b : Bool}
    (left : evidence.judgesObjectAt observed key choiceAt model instant object a)
    (right : evidence.judgesObjectAt observed key choiceAt model instant object b) : a = b := by
  obtain ⟨_, l, hl, _, _, _, el⟩ := left
  obtain ⟨_, r, hr, _, _, _, er⟩ := right
  cases Option.some.inj (hl.symm.trans hr)
  cases a <;> cases b <;> simp_all

/-- AI: Use the caller's chosen evidence to classify an object at the query
instant. A term index identifies the interpretation but does not supply evidence. -/
def ObjectClassificationQuery.classifiesAt
    (query : ObjectClassificationQuery Instant Concept Identity Subject Property Criterion)
    (model : (reading : ConceptReading) → Criterion reading → LegalModel (Identity → Prop))
    (concept : Concept) (object : Identity) (answer : Bool) : Prop :=
  query.classification.judgesObjectAt query.observed concept (query.selectedAt concept)
    model query.instant object answer

/-- AI: Resolve a sourced, uniquely designated object, then test the queried
identity. An invalid interval, unknown observation or unresolved designation
gives neither a positive nor a negative answer. -/
def ObjectClassificationQuery.judgesDesignationAt [DecidableEq Subject] [DecidableEq Property]
    [DecidableEq Identity]
    (query : ObjectClassificationQuery Instant Concept Identity Subject Property Criterion)
    (effective : Prop) (subject : Subject) (property : Property)
    (qualifies : Identity → Prop) (answer : Bool) : Prop :=
  effective ∧ query.observed query.instant query.object ∧
    ∃ actual : Identity,
      Facts.uniqueVerifiedValueAt query.facts query.classification.sourceValid
        subject property query.instant = some actual ∧
      qualifies actual ∧ (query.object = actual ↔ answer = true)

theorem ObjectClassificationQuery.judgesDesignationAt_unique [DecidableEq Subject]
    [DecidableEq Property] [DecidableEq Identity]
    (query : ObjectClassificationQuery Instant Concept Identity Subject Property Criterion)
    (effective : Prop) (subject : Subject) (property : Property)
    (qualifies : Identity → Prop) {a b : Bool}
    (left : query.judgesDesignationAt effective subject property qualifies a)
    (right : query.judgesDesignationAt effective subject property qualifies b) : a = b := by
  obtain ⟨_, _, l, hl, _, el⟩ := left
  obtain ⟨_, _, r, hr, _, er⟩ := right
  cases Option.some.inj (hl.symm.trans hr)
  cases a <;> cases b <;> simp_all

/-- AI: A typed interpretation is a reusable judgment, not an enum naming
a later article-specific dispatch function. -/
structure DatedInterpretation (Query : Type → Type) where
  judgesObjectAt : {Instant : Type} → Query Instant → Bool → Prop
  judgesObjectAt_unique : {Instant : Type} → (query : Query Instant) → {a b : Bool} →
    judgesObjectAt query a → judgesObjectAt query b → a = b

def ObjectClassificationQuery.interpretClassification
    (model : (reading : ConceptReading) → Criterion reading → LegalModel (Identity → Prop))
    (concept : Concept) :
    DatedInterpretation (fun instant => ObjectClassificationQuery instant Concept Identity Subject Property Criterion) :=
  ⟨fun query => query.classifiesAt model concept query.object,
    fun {_} query {_ _} left right => query.classification.judgesObjectAt_unique _ _ _ _ _ _ left right⟩

def ObjectClassificationQuery.interpretDesignation [DecidableEq Subject] [DecidableEq Property]
    [DecidableEq Identity]
    (window : TemporalValidity.ProvisionWindow) (subject : Subject) (property : Property)
    (qualifies : {Instant : Type} → ObjectClassificationQuery Instant Concept Identity Subject Property Criterion →
      Identity → Prop) :
    DatedInterpretation (fun instant => ObjectClassificationQuery instant Concept Identity Subject Property Criterion) :=
  ⟨fun query => query.judgesDesignationAt (window.inForceAt query.clock query.instant) subject property (qualifies query),
    fun {_} query {_ _} left right => query.judgesDesignationAt_unique _ _ _ _ left right⟩

/-- AI: The identity and instant of a classification and of an observed role must agree. -/
def ObjectClassificationQuery.agreesWithRecordedRoleAt [DecidableEq Identity]
    [DecidableEq Subject] [DecidableEq Property]
    (query : ObjectClassificationQuery Instant Concept Identity Subject Property Criterion)
    (window : TemporalValidity.ProvisionWindow)
    (interpretation : DatedInterpretation
      (fun instant => ObjectClassificationQuery instant Concept Identity Subject Property Criterion))
    (subject : Subject) (property : Property)
    (recorded : Facts Instant (Identity × Subject) Property Bool) (answer : Bool) : Prop :=
  window.inForceAt query.clock query.instant ∧ interpretation.judgesObjectAt query answer ∧
    Facts.uniqueVerifiedValueAt recorded query.classification.sourceValid
      (query.object, subject) property query.instant = some answer

/-- AI: A scoped object quantifier. The domain is a resolved predicate,
not missing evidence. Its body can bind another, possibly dependent, domain. -/
inductive ScopeQuantifier where
  | universal
  | existential
  deriving DecidableEq

/-- AI: Universal quantification guards the body; existential quantification
requires a witness satisfying both the domain and the body. -/
def ScopeQuantifier.holds (quantifier : ScopeQuantifier) {α : Type u}
    (domain body : α → Prop) : Prop :=
  match quantifier with
  | .universal => ∀ subject, domain subject → body subject
  | .existential => ∃ subject, domain subject ∧ body subject

/-- Quantify over the effective instants of the supplied source window. -/
def holdsDuring {Instant : Type} (window : TemporalValidity.ProvisionWindow)
    (clock : TemporalValidity.EditionClock Instant) (assertion : Instant → Prop) : Prop :=
  ∀ instant, window.statusAtInstant clock instant = .inForce → assertion instant

/-- AI: Read a typed field of a selected clause, retaining the verified source
and period. A missing record or a conflicting record is not a negative fact. -/
def Facts.recordedClausePropertyAt [DecidableEq Subject]
    (subject : Subject) (field : ClauseField Assertion Value) (instant : Instant)
    (assertionAt : Instant → Option Assertion) (subjectOf : Assertion → Subject)
    (period : Assertion → PropertyPeriod Instant)
    (readings : List ConceptReading) (sourceValid : SourceText → Instant → Bool) :
    Option (TemporalProperty Instant Subject Lean.Name Value SourceText) := do
  let assertion ← assertionAt instant
  let id := subjectOf assertion
  if subject != id then none else
    let records : Facts Instant Subject Lean.Name Value := readings.map fun reading =>
      ⟨id, field.name, field.select assertion, period assertion, .recorded reading.source⟩
    (Facts.readAt records sourceValid subject field.name instant).unique?

/-- AI: A competing reading narrows or widens the factual domain independently
of the clause's own condition. It is not entered as an accepted interpretation. -/
def unverifiedScopeReading (reading : ConceptReading) (id : String)
    (methods : List CnLaw.Interpretation.Method) (basis : CnLaw.Interpretation.AuthorityBasis)
    (domain condition : Case → Prop) :
    LegalModel (CnLaw.Interpretation.Candidate Case) :=
  ⟨reading, ⟨id, reading.source.provision.referenceKey, methods, basis, .unverified, domain, fun facts => domain facts ∧ condition facts⟩⟩

/-- AI: Review a difference in the scope of one existing model. Both
applicability and its conclusion are evaluated from the same predicate. -/
def unverifiedRangeReading (reading : ConceptReading) (id sourceTitle : String)
    (methods : List CnLaw.Interpretation.Method) (range : Case → Prop) :
    LegalModel (CnLaw.Interpretation.Candidate Case) :=
  ⟨reading, ⟨id, reading.source.provision.referenceKey, methods,
    { kind := .statutoryText, sourceTitle }, .unverified, range, range⟩⟩

/-- AI: A sourced relationship with independently identifiable endpoints.
An attribute is a query result, not an additional stored fact. -/
structure TemporalRelation (Instant Left Kind Right : Type) where
  left : Left
  kind : Kind
  right : Right
  period : PropertyPeriod Instant
  reading : ConceptReading

def TemporalRelation.withLegalClock (relation : TemporalRelation TemporalValidity.Day Left Kind Right)
    (clock : TemporalValidity.EditionClock Instant) : TemporalRelation Instant Left Kind Right :=
  ⟨relation.left, relation.kind, relation.right,
    ⟨fun t => relation.period.contains (clock.legalDay t)⟩, relation.reading⟩

/-- AI: The selected interpretation supplies the attribute and its basis.
Restrict a point query to exactly its queried instant; neither a missing
answer nor an unverified source is an established negative. -/
def TemporalRelation.projectAt [DecidableEq Instant]
    (relation : TemporalRelation Instant Left Kind Right) (instant : Instant)
    (sourceValid : SourceText → Instant → Bool)
    (query : Instant → TemporalRelation Instant Left Kind Right →
      Option (Key × Value × ConceptReading)) :
    Option (TemporalProperty Instant Left Key Value SourceText) := do
  if !(relation.period.contains instant && sourceValid relation.reading.source instant) then none
  else
    let (key, value, interpretation) ← query instant relation
    if !sourceValid interpretation.source instant then none
    else some ⟨relation.left, key, value, ⟨fun t => decide (t = instant)⟩,
      .interpreted interpretation⟩

end CnLaw.LegalModel
