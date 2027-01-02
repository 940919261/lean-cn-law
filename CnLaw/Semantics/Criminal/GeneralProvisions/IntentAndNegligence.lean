import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Interpretation
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国刑法》第十四、十五条：故意、过失、过失法定例外闸门与假想防卫学说分歧

主法源：《中华人民共和国刑法》（2023-12-29 修正、2024-03-01 施行，`cn_08_001`）第十四条与第十五条：
- 第十四条：明知自己的行为会发生危害社会的结果，并且希望或者放任这种结果发生，因而构成犯罪的，是故意犯罪。故意犯罪，应当负刑事责任。
- 第十五条：应当预见自己的行为可能发生危害社会的结果，因为疏忽大意而没有预见，或者已经预见而轻信能够避免，以致发生这种结果的，是过失犯罪。过失犯罪，法律有规定的才负刑事责任。

隔离声明：本模块严守上游在审边界，不重复建模第13条（在审 PR #4742）与第16条不可抗力/意外事件（在审 PR #4741），
仅聚焦第14–15条主观罪过核心结构、第15条第2款法定例外闸门及假想防卫的 `CnLaw.Interpretation.DisagreeOn` 教义学分歧。

阅读与核验导航：
1. **第14条故意犯罪**：区分直接故意（明知且希望）与间接故意（明知且放任），三值强克莱尼刻画。
2. **第15条第1款过失犯罪与第2款法定例外闸门**：区分疏忽大意过失与过于自信过失；
   严格证明当 `statutoryNegligenceProvision = .negated` 时，即便过失行为造成损害结果，亦绝对排除刑事责任。
3. **假想防卫双学说 `DisagreeOn` 分歧证明**：以两个独立的 `@[legal_model] def` 谓词分别刻画：
   - 阻却故意说（`putativeDefenseIntentNegationLiability`）：阻却第14条故意，仅视可避免性落入第15条过失及第15条第2款法定闸门；
   - 严格罪责说（`putativeDefenseStrictCulpabilityLiability`）：不阻却故意构成，不可避免时方在罪责层排除刑责，可避免时仍保留故意犯罪归责。
   正式证明在“可避免的假想防卫且分则无过失规定”情形下两说产生分歧见证，而在“不可避免误认”下收敛为无罪。
-/

namespace CnLaw.Semantics.Criminal.GeneralProvisions.IntentAndNegligence

open CnLaw CnLaw.LawSource CnLaw.Interpretation CnLaw.Organization

/-! ## 一、第十四条：直接故意与间接故意 -/

/-- 第十四条故意犯罪输入。 -/
@[legal_model] structure Art14IntentInput where
  knowsHarmfulResult : FactStatus
  desiresResult : FactStatus
  acceptsResultIndifferently : FactStatus
  deriving DecidableEq, Repr

/-- 第十四条：明知行为会发生危害社会的结果，并且希望（直接故意）或者放任（间接故意）该结果发生。 -/
@[legal_model] def art14IntentionalCrime :
    LegalModel (Art14IntentInput → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_08_001", "2024-03-01"⟩ 14 "1"
       "明知自己的行为会发生危害社会的结果，并且希望或者放任这种结果发生，因而构成犯罪的，是故意犯罪。"
     supporting := [
       ⟨.inEdition ⟨"cn_08_001", "2024-03-01"⟩ 14 "2"
         "故意犯罪，应当负刑事责任。",
        .relatedProvision, "第2款规定故意犯罪应当负刑事责任。"⟩]
     methods := [.literal]
     conclusion := "认知因素（明知）与意志因素（希望或放任）同时成立时构成故意犯罪，应当负刑事责任。"
     scopeNote := "仅核第14条主观罪过要件，不替代第13条社会危害性显著轻微但书与违法阻却事由审查。"
     externalFacts := ["行为人主观认识状态与对结果发生的希望或放任态度。"] },
   fun x =>
     x.knowsHarmfulResult.and (x.desiresResult.or x.acceptsResultIndifferently)⟩

/-- 第十四条故意形态细分。 -/
@[legal_auxiliary "第14条故意形态分类输出标签（非制定法枚举清单）"]
inductive IntentKind where
  | directIntent
  | indirectIntent
  | notIntent
  deriving DecidableEq, Repr

@[legal_model] def art14ClassifyIntent :
    LegalModel (Art14IntentInput → Option IntentKind) :=
  ⟨{ source := .inEdition ⟨"cn_08_001", "2024-03-01"⟩ 14 "1"
       "明知自己的行为会发生危害社会的结果，并且希望或者放任这种结果发生，因而构成犯罪的，是故意犯罪。"
     methods := [.literal]
     conclusion := "在明知前提下，希望结果属直接故意，不希望而放任属间接故意；任一决定要素未明且未排除故意时返回 `none`。"
     scopeNote := "三值未决时保守返回 `none`，避免将待查事实坍缩为非故意。" },
   fun x =>
     match x.knowsHarmfulResult with
     | .negated => some .notIntent
     | .undetermined => none
     | .established =>
       match x.desiresResult with
       | .established => some .directIntent
       | .negated =>
         match x.acceptsResultIndifferently with
         | .established => some .indirectIntent
         | .negated => some .notIntent
         | .undetermined => none
       | .undetermined => none⟩

theorem art14_intent_iff_and_kinds (x : Art14IntentInput) :
    (art14IntentionalCrime.expected x = .established ↔
      x.knowsHarmfulResult = .established ∧
      (x.desiresResult = .established ∨ x.acceptsResultIndifferently = .established)) ∧
    (art14IntentionalCrime.expected x = .negated ↔
      x.knowsHarmfulResult = .negated ∨
      (x.desiresResult = .negated ∧ x.acceptsResultIndifferently = .negated)) ∧
    art14ClassifyIntent.expected ⟨.established, .established, .negated⟩ = some .directIntent ∧
    art14ClassifyIntent.expected ⟨.established, .negated, .established⟩ = some .indirectIntent ∧
    art14ClassifyIntent.expected ⟨.established, .negated, .negated⟩ = some .notIntent ∧
    art14ClassifyIntent.expected ⟨.established, .undetermined, .established⟩ = none ∧
    art14ClassifyIntent.expected ⟨.negated, .established, .established⟩ = some .notIntent := by
  simp only [art14IntentionalCrime, FactStatus.and_eq_established_iff,
    FactStatus.and_eq_negated_iff, FactStatus.or_eq_established_iff,
    FactStatus.or_eq_negated_iff]
  exact ⟨trivial, trivial, rfl, rfl, rfl, rfl, rfl⟩

/-! ## 二、第十五条：两类过失与第2款法定例外闸门 -/

/-- 第十五条过失犯罪输入。 -/
@[legal_model] structure Art15NegligenceInput where
  oughtToForesee : FactStatus
  failedToForeseeByInattention : FactStatus
  alreadyForesaw : FactStatus
  lightlyBelievedAvoidable : FactStatus
  harmfulResultOccurred : FactStatus
  statutoryNegligenceProvision : FactStatus
  deriving DecidableEq, Repr

/-- 第十五条第1款：疏忽大意过失或过于自信过失，且危害结果实际发生。 -/
@[legal_model] def art15NegligenceConduct :
    LegalModel (Art15NegligenceInput → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_08_001", "2024-03-01"⟩ 15 "1"
       "应当预见自己的行为可能发生危害社会的结果，因为疏忽大意而没有预见，或者已经预见而轻信能够避免，以致发生这种结果的，是过失犯罪。"
     methods := [.literal]
     conclusion := "具备疏忽大意未预见或已经预见而轻信能避免任一路径，且危害结果实际发生，方成立第15条第1款过失行为。"
     scopeNote := "仅评过失构成，是否实际负刑事责任仍受第15条第2款法定例外闸门约束。" },
   fun x =>
     let inadvertent := x.oughtToForesee.and x.failedToForeseeByInattention
     let overconfident := x.alreadyForesaw.and x.lightlyBelievedAvoidable
     (inadvertent.or overconfident).and x.harmfulResultOccurred⟩

/-- 第十五条第2款法定例外闸门：过失犯罪，法律有规定的才负刑事责任。 -/
@[legal_model] def art15NegligenceCriminalLiability :
    LegalModel (Art15NegligenceInput → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_08_001", "2024-03-01"⟩ 15 "2"
       "过失犯罪，法律有规定的才负刑事责任。"
     supporting := [
       ⟨.inEdition ⟨"cn_08_001", "2024-03-01"⟩ 15 "1"
         "应当预见自己的行为可能发生危害社会的结果，因为疏忽大意而没有预见，或者已经预见而轻信能够避免，以致发生这种结果的，是过失犯罪。",
        .relatedProvision, "第1款界定疏忽大意与过于自信两类过失。"⟩]
     methods := [.literal, .systematic]
     conclusion := "过失行为产生刑事责任须同时满足第1款过失构成与分则明文规定过失犯处罚（`statutoryNegligenceProvision = .established`）；无明文规定时绝对排除刑事责任。"
     scopeNote := "可直接用于判定高风险旅游、被害人自陷风险等场景中过失致损的刑行/刑民分流边界。" },
   fun x =>
     (art15NegligenceConduct.expected x).and x.statutoryNegligenceProvision⟩

theorem art15_negligence_and_statutory_gate_iff (x : Art15NegligenceInput) :
    (art15NegligenceCriminalLiability.expected x = .established ↔
      ((x.oughtToForesee = .established ∧ x.failedToForeseeByInattention = .established) ∨
       (x.alreadyForesaw = .established ∧ x.lightlyBelievedAvoidable = .established)) ∧
      x.harmfulResultOccurred = .established ∧
      x.statutoryNegligenceProvision = .established) ∧
    (art15NegligenceCriminalLiability.expected x = .negated ↔
      ((x.oughtToForesee = .negated ∨ x.failedToForeseeByInattention = .negated) ∧
       (x.alreadyForesaw = .negated ∨ x.lightlyBelievedAvoidable = .negated)) ∨
      x.harmfulResultOccurred = .negated ∨
      x.statutoryNegligenceProvision = .negated) ∧
    (x.statutoryNegligenceProvision = .negated →
      art15NegligenceCriminalLiability.expected x = .negated) := by
  simp only [art15NegligenceCriminalLiability, art15NegligenceConduct,
    FactStatus.and_eq_established_iff, FactStatus.and_eq_negated_iff,
    FactStatus.or_eq_established_iff, FactStatus.or_eq_negated_iff, and_assoc, or_assoc]
  refine ⟨trivial, trivial, ?_⟩
  intro hno
  exact Or.inr (Or.inr hno)

/-! ## 三、假想防卫双学说 `DisagreeOn` 分歧证明 -/

/-- 假想防卫核心事实（误认为存在正在进行的不法侵害而实施反击）。 -/
@[legal_model] structure PutativeDefenseScenario where
  mistakeAvoidable : Bool
  harmfulResultOccurred : Bool
  statutoryNegligenceProvision : Bool
  deriving DecidableEq, Repr

/-- 学说一（阻却故意说 / 限制罪责说之效果参照）：
假想防卫因欠缺不法侵害认识而阻却第14条故意；可避免时仅依第15条视分则是否规定过失犯罪追究刑责，不可避免时无罪。 -/
@[legal_model] def putativeDefenseIntentNegationLiability :
    LegalModel (PutativeDefenseScenario → Bool) :=
  ⟨{ source := .inEdition ⟨"cn_08_001", "2024-03-01"⟩ 14 "1"
       "明知自己的行为会发生危害社会的结果，并且希望或者放任这种结果发生，因而构成犯罪的，是故意犯罪。"
     supporting := [
       ⟨.inEdition ⟨"cn_08_001", "2024-03-01"⟩ 15 "2"
         "过失犯罪，法律有规定的才负刑事责任。",
        .relatedProvision, "阻却故意后须经第15条第2款法定例外闸门检验。"⟩]
     methods := [.systematic]
     conclusion := "阻却故意说下，仅当误认可避免、发生危害结果且法律明文规定过失犯罪时负刑事责任。"
     scopeNote := "仅表征阻却故意说在假想防卫上的归责逻辑，与严格罪责说并列展示，不作单方立法断言。" },
   fun s => s.mistakeAvoidable && s.harmfulResultOccurred && s.statutoryNegligenceProvision⟩

/-- 学说二（严格罪责说）：
假想防卫原则上不阻却构成要件故意；若误认不可避免则阻却罪责而无罪，若误认可避免且造成危害结果则仍负故意犯罪刑事责任（可减免）。 -/
@[legal_model] def putativeDefenseStrictCulpabilityLiability :
    LegalModel (PutativeDefenseScenario → Bool) :=
  ⟨{ source := .inEdition ⟨"cn_08_001", "2024-03-01"⟩ 14 "2"
       "故意犯罪，应当负刑事责任。"
     methods := [.systematic]
     conclusion := "严格罪责说下，只要误认可避免且发生危害结果，即便分则无过失犯罪条款，仍保留故意犯罪之刑事责任。"
     scopeNote := "与阻却故意说并列作为 `DisagreeOn` 学说分歧对照。" },
   fun s => s.mistakeAvoidable && s.harmfulResultOccurred⟩

@[legal_auxiliary "阻却故意说布尔归责谓词（供 DisagreeOn 调用）"]
private def intentNegationHolds (s : PutativeDefenseScenario) : Prop :=
  putativeDefenseIntentNegationLiability.expected s = true

@[legal_auxiliary "严格罪责说布尔归责谓词（供 DisagreeOn 调用）"]
private def strictCulpabilityHolds (s : PutativeDefenseScenario) : Prop :=
  putativeDefenseStrictCulpabilityLiability.expected s = true

/-- 分歧见证与收敛定理：
1. 在“误认可避免、危害结果已发生、且分则无过失犯罪条款”的典型场景下，两说产生可证分歧（`DisagreeOn`）；
2. 在“误认不可避免”的场景下，两说严格收敛为无刑事责任（`false`）。 -/
theorem putative_defense_disagree_and_unavoidable_converge :
    DisagreeOn (fun _ : PutativeDefenseScenario => True)
      intentNegationHolds strictCulpabilityHolds ∧
    (∀ h p : Bool,
      putativeDefenseIntentNegationLiability.expected ⟨false, h, p⟩ = false ∧
      putativeDefenseStrictCulpabilityLiability.expected ⟨false, h, p⟩ = false) := by
  refine ⟨⟨⟨true, true, false⟩, trivial, Or.inr ⟨?_, ?_⟩⟩, ?_⟩
  · unfold strictCulpabilityHolds putativeDefenseStrictCulpabilityLiability; decide
  · unfold intentNegationHolds putativeDefenseIntentNegationLiability; decide
  · intro h p; exact ⟨by simp [putativeDefenseIntentNegationLiability],
      by simp [putativeDefenseStrictCulpabilityLiability]⟩

theorem anchor_locations :
    art14IntentionalCrime.provision.article = .ordinary 14 ∧
    (art14IntentionalCrime.supporting.map (fun s => s.provision.article)) = [.ordinary 14] ∧
    art14ClassifyIntent.provision.article = .ordinary 14 ∧
    art15NegligenceConduct.provision.article = .ordinary 15 ∧
    art15NegligenceCriminalLiability.provision.article = .ordinary 15 ∧
    (art15NegligenceCriminalLiability.supporting.map (fun s => s.provision.article)) = [.ordinary 15] ∧
    putativeDefenseIntentNegationLiability.provision.article = .ordinary 14 ∧
    (putativeDefenseIntentNegationLiability.supporting.map (fun s => s.provision.article)) = [.ordinary 15] ∧
    putativeDefenseStrictCulpabilityLiability.provision.article = .ordinary 14 := by
  decide

end CnLaw.Semantics.Criminal.GeneralProvisions.IntentAndNegligence
