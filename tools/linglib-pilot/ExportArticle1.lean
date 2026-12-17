import ExportCompiledSyntax
import CnLaw.Semantics.Constitution.GeneralPrinciples.StateOrgans

open CnLaw.Syntax CnLaw.LegalModel
open CnLaw.Semantics.Constitution.StateInstitutions

/-- AI: Check the compiled Linglib terminals, not the author spelling or a
separate table of categories. -/
private def nativeWordCount (tree : ClauseTree ReviewTypeBinding) : Option Nat := do
  let words := PhraseStructure.Tree.terminals tree
  guard <| words.all fun (category, _) =>
    match category.linguistic with
    | some (.lex _) => true
    | _ => false
  return words.length

#guard [nativeWordCount constitutionalStateNatureComponents.syntax,
  nativeWordCount fundamentalSystemComponents.syntax,
  nativeWordCount partyLeadershipComponents.syntax,
  nativeWordCount fundamentalSystemProhibitionComponents.syntax] ==
  [some 20, some 8, some 9, some 9]

private partial def nativeAdjunctions (tree : ClauseTree ReviewTypeBinding) : Nat :=
  (match tree.value with
   | .phrase _ .adjunction => 1
   | _ => 0) + (tree.children.map nativeAdjunctions).sum

#guard [nativeAdjunctions constitutionalStateNatureComponents.syntax,
  nativeAdjunctions fundamentalSystemComponents.syntax,
  nativeAdjunctions partyLeadershipComponents.syntax,
  nativeAdjunctions fundamentalSystemProhibitionComponents.syntax] == [4, 1, 1, 0]

private partial def nativeConjuncts (tree : ClauseTree ReviewTypeBinding) : Nat :=
  (if tree.value.cat.dependency == some .conj then 1 else 0) +
    (tree.children.map nativeConjuncts).sum

#guard [nativeConjuncts constitutionalStateNatureComponents.syntax,
  nativeConjuncts fundamentalSystemComponents.syntax,
  nativeConjuncts partyLeadershipComponents.syntax,
  nativeConjuncts fundamentalSystemProhibitionComponents.syntax] == [2, 0, 0, 1]

#eval LinglibPilot.dumpCompiledSyntax
  CnLaw.Semantics.Constitution.StateInstitutions.article1Formalization.reviewProjection
