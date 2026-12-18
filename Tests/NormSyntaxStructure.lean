import CnLawNormVerify.SyntaxStructure
import CnLaw.Semantics.Constitution.GeneralPrinciples.StateOrgans

/-! The exact same source words can form a correct tree, a flat tree, or a
tree with an incorrect condition scope. These are synthetic examples. -/
namespace CnLawNormVerify.SyntaxStructureTests
open CnLaw CnLaw.LawSource CnLaw.Syntax NormSemanticsPilot
open CnLawNormVerify.SyntaxStructure

private def sentence : SourceText :=
  ⟨⟨.registered "fixture", "v1", .ordinary 1, "1"⟩, "依法审核、登记。"⟩

private def norm : Norm :=
  { kind := .procedure, who := "", what := "审核、登记", cond := ["依法"], quote := sentence.quotation }

private def sec : Sec :=
  { id := "fixture#art1", lawId := "fixture", articleNo := 1,
    status := .inForce, subs := [("1", .inForce)] }

private def audit : Snapshot :=
  { law := "fixture", edition := "v1", items := [⟨⟨sec, "1", some 0⟩, [norm], true⟩] }

private def condition := Tree.phrase .modifier (Tree.word "依") [Tree.word "法"]
private def targets := Tree.phrase .coordination (Tree.word "审核") [Tree.word "、", Tree.word "登记"]
private def exact := Tree.phrase .sentence condition [targets, Tree.word "。"]
private def flat := Tree.phrase .sentence (Tree.word "依")
  [Tree.word "法", Tree.word "审核", Tree.word "、", Tree.word "登记", Tree.word "。"]
private def narrow := Tree.phrase .sentence
  (Tree.phrase .predicate condition [Tree.word "审核"]) [Tree.word "、", Tree.word "登记", Tree.word "。"]

private def derived (tree : Tree) : ArticleProjection :=
  ⟨[⟨`fixture, sentence, tree, [], `oldFixture⟩]⟩

private def sharedScope : ReviewedAttachment := ⟨.condition, "依法", "审核、登记"⟩

#guard [exact, flat, narrow].all (fun tree => String.join tree.tokens == sentence.quotation)
#guard compareConstituents audit sentence (derived exact) .condition == .agrees
#guard compareConstituents audit sentence (derived flat) .condition == .differs
private def fused := Tree.phrase .sentence (Tree.word "依法") [targets, Tree.word "。"]
#guard compareConstituents audit sentence (derived fused) .condition == .agrees
#guard compareReviewedParts audit sentence (derived exact) "依法" ["依", "法"] == .agrees
#guard compareReviewedParts audit sentence (derived fused) "依法" ["依", "法"] == .differs
#guard compareConstituents audit sentence (derived narrow) .condition == .agrees
#guard compareAttachment audit sentence (derived exact) sharedScope == .agrees
#guard compareAttachment audit sentence (derived flat) sharedScope == .differs
#guard compareAttachment audit sentence (derived narrow) sharedScope == .differs
#guard compareAttachment { audit with edition := "v2" } sentence (derived exact) sharedScope == .unavailable
#guard compareAttachment audit sentence (derived exact) { sharedScope with target := "未知" } == .unavailable
#guard compareConstituents audit sentence (derived exact) .exclusion == .unavailable

#guard (compareProjections audit [derived exact]).map (·.condition) == [.agrees]
#guard (compareProjections audit [derived exact, derived flat]).map (·.condition) == [.unavailable]

-- The real author entry projects all six editions without another authored tree.
private def article1Rows :=
  CnLaw.Semantics.Constitution.StateInstitutions.article1Formalization.reviewProjection.sentences

#guard article1Rows.length == 19
#guard article1Rows.all fun row =>
  ((row.tree.constituentSpans.head?).map (·.span)) == some (0, row.source.quotation.length)

end CnLawNormVerify.SyntaxStructureTests
