import CnLaw.Syntax.Article
import CnLaw.Syntax.EditionRegistry

/-! A synthetic phrase: the index may derive two search labels without inventing
two independent quotations, trees, or interpretations. -/
namespace CnLaw.DerivedTerminologyChecks
open CnLaw.Syntax CnLaw.Syntax.Terminology CnLaw.LawSource CnLaw.LegalModel
open CnLaw.InterpretiveAuthority

private def word (text : String) : ClauseTree ReviewTypeBinding :=
  ClauseTree.word ⟨text, "", "", .fromSyntax, [], []⟩

private def economy : TermId := ⟨`fixture.economyAffairs⟩
private def culture : TermId := ⟨`fixture.cultureAffairs⟩
private def originalTerm : TermId := ⟨`fixture.originalPhrase⟩
private def original : SourceText :=
  ⟨⟨.registered "fixture-law", "v1", .ordinary 1, "1"⟩, "经济和文化事业"⟩

private def tree := ClauseTree.phrase .nominal ""
  [word "经济", word "和", word "文化", word "事业"]

private def annotated := (tree.terminology originalTerm true []).withSharedHeadTerms 3
  [(economy, 0), (culture, 2)]

private def entries := (annotated.termEntries original 0).2

#guard (annotated.components.map (·.text)) == ["经济", "和", "文化", "事业"]
#guard String.join (annotated.components.map (·.text)) == original.quotation
#guard (lookup entries "经济事业").map (fun (entry, _) => entry.term) == [economy]
#guard (lookup entries "文化事业").map (fun (entry, _) => entry.term) == [culture]
#guard (lookup entries original.quotation).map (fun (entry, _) => entry.term) == [originalTerm]
#guard (lookup entries "经济事业").map (fun (entry, _) => entry.sourceSegments) ==
  [[⟨0, 1, "经济"⟩, ⟨3, 1, "事业"⟩]]
#guard (lookup entries "文化事业").map (fun (entry, _) => entry.sourceSegments) ==
  [[⟨2, 1, "文化"⟩, ⟨3, 1, "事业"⟩]]
#guard (lookup entries "经济事业").all (fun (entry, models) =>
  entry.source == original && entry.tokenCount == 0 && models.isEmpty)
#guard (resolveExactTerm? ⟨original, 0, 4⟩ entries).map (·.term) == some originalTerm
#guard (resolveExactTerm? ⟨original, 2, 2⟩ entries).isNone
#guard (resolveExactTerm? ⟨original, 0, 0⟩ entries).isNone
#guard ((tree.withSharedHeadTerms 3 [(economy, 0), (culture, 0)]).termEntries original 0).2.isEmpty
#guard ((tree.withSharedHeadTerms 7 [(economy, 0), (culture, 2)]).termEntries original 0).2.isEmpty
#guard ((tree.withSharedHeadTerms 2 [(economy, 0), (culture, 2)]).termEntries original 0).2.isEmpty
#guard ((tree.withSharedHeadTerms 3 [(economy, 0), (economy, 2)]).termEntries original 0).2.isEmpty

#guard ((tree.withSharedHeadTerms 1 [(economy, 0), (culture, 2)]).termEntries original 0).2.isEmpty

private def namedWord (name : Lean.Name) (text : String) : ClauseTree ReviewTypeBinding :=
  ClauseTree.named ⟨name, .nominal⟩ ⟨text, "", "", .fromSyntax, [], []⟩

private def namedTree := ClauseTree.phrase .nominal ""
  [namedWord `economy "经济", word "和", namedWord `culture "文化", namedWord `head "事业"]

#guard ((namedTree.withSharedHeadTermsByName `head
    [(economy, `economy), (culture, `culture)]).termEntries original 0).2.map (·.spelling) ==
  ["经济事业", "文化事业"]
#guard ((namedTree.withSharedHeadTermsByName `outside
    [(economy, `economy), (culture, `culture)]).termEntries original 0).2.isEmpty

#eval IO.println <| (Terminology.toJson entries).compress
end CnLaw.DerivedTerminologyChecks


namespace CnLaw.DerivedTerminologyChecks.AuthorSyntax
open CnLaw.Syntax CnLaw.LegalModel

edition_family for registered "fixture-author-syntax" titled "Synthetic phrase fixture" where
  enacted ("2020-01-01", 20200101)

formalized_article fixtureArticle retained_from .enacted2020 where
  | S fixtureClause source 1 "1"
    | NOUN
      | NOUN "经济"
      | CCONJ "和"
      | NOUN "文化"
      | NOUN "事业" =>
          model_word root_field head : String := "事业" =>
            { explanation := "仅测试分类与术语导出，不认定事实。", value := .fromSyntax }
      , { description := "两项共享中心词，只派生检索名。"
          formalization := fun node => ClauseTree.withSharedHeadTerms node 3
            [(⟨`fixture.authoredEconomy⟩, 0), (⟨`fixture.authoredCulture⟩, 2)] }
    | PUNCT "。"

#guard String.join (fixtureClause.syntax.components.map (·.text)) == "经济和文化事业。"
#guard fixtureClause.termEntries.map (·.spelling) == ["经济事业", "文化事业"]
#guard (Terminology.lookup terminology_index "经济事业").any (fun (row, offers) =>
  row.term.declaration == `fixture.authoredEconomy &&
  row.source.quotation == "经济和文化事业。" &&
  row.sourceSegments.map (·.firstToken) == [0, 3] && offers.isEmpty)
#guard (Terminology.lookup terminology_index "文化事业").any (fun (row, offers) =>
  row.term.declaration == `fixture.authoredCulture &&
  row.sourceSegments.map (·.firstToken) == [2, 3] && offers.isEmpty)

end CnLaw.DerivedTerminologyChecks.AuthorSyntax
