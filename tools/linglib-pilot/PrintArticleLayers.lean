import CnLaw.Semantics.Constitution.GeneralPrinciples.StateOrgans
open Lean Elab Command
private def leaves := [
  `CnLaw.Syntax.articleWrittenLeaf, `CnLaw.Syntax.articleWrittenReviewedLeaf,
  `CnLaw.Syntax.articleWrittenFieldsLeaf, `CnLaw.Syntax.articleWrittenBoundLeaf,
  `CnLaw.Syntax.articleWrittenReferenceLeaf]
private partial def quotation (s : Syntax) : String :=
  if leaves.contains s.getKind then s[2].isStrLit?.getD ""
  else String.join (s.getArgs.toList.map quotation)
private partial def layers (f : FileMap) (s : Syntax) : List Json :=
  let nested := s.getArgs.toList.flatMap (layers f)
  let kind := s.getKind
  if [`CnLaw.Syntax.articleIndentedPhrase, `CnLaw.Syntax.articleIndentedTerm,
      `CnLaw.Syntax.articleSourceAddressInForce].contains kind then
    let role := if kind == `CnLaw.Syntax.articleSourceAddressInForce then "句子" else
      match s[1].getId.toString with
      | "NOUN" => "名词短语"
      | "VERB" => "动词短语"
      | "PROPN" => "专名短语"
      | "ADJ" => "形容词短语"
      | other => other
    let role := if (s[2].getArgs.any fun t => t.getArgs.any fun x => x.getId == `adjunction) then
      role ++ "·修饰" else role
    let pos := f.toPosition (s.getPos?.getD ⟨0⟩)
    Json.mkObj [("line",toJson pos.line),("role",toJson role),("quotation",toJson (quotation s))] :: nested
  else nested
elab "#articleLayers" : command => do
  let some path ← IO.getEnv "CNLAW_ARTICLE_LAYER_INPUT" |
    throwError "set CNLAW_ARTICLE_LAYER_INPUT to a single article command"
  let input ← IO.FS.readFile path
  let .ok s := Parser.runParserCategory (← getEnv) `command input |
    throwError "could not parse the supplied article"
  liftIO <| IO.println (toJson (layers input.toFileMap s)).compress
#articleLayers
