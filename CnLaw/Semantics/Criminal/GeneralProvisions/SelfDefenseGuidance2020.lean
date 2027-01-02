import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization
import CnLaw.Semantics.Criminal.GeneralProvisions.PersonalRightsAndSelfDefense
import CnLaw.Semantics.Criminal.GeneralProvisions.Necessity
import CnLaw.Semantics.Criminal.GeneralProvisions.CapacityLeniency
import CnLaw.Semantics.CivilCommercial.GeneralProvisions.CivilCodeDefenses

/-!
# 《最高人民法院、最高人民检察院、公安部关于依法适用正当防卫制度的指导意见》（法发〔2020〕31号）形式化模型

主法源：《最高人民法院 最高人民检察院 公安部关于依法适用正当防卫制度的指导意见》
（`法发〔2020〕31号`，2020年8月28日印发，全文5部分共22条；待登记标识 `fafa_2020_31`）。
关联主法与跨法桥接：
- 《中华人民共和国刑法》（`cn_08_001`）第18条（`CriminalCapacityLeniency`）、第20条（`PersonalRightsAndSelfDefense`）、第21条（`CriminalNecessity`）；
- 《中华人民共和国民法典》（`cn_03_001`）第181条（`CivilCodeDefenses`）；
- 注：2025年修订《治安管理处罚法》第19条正当防卫条款另由上游独立议题处理，本模块不重复建模。

阅读与核验导航：
1. **第1至4条（总体要求）**：捍卫“法不能向不法让步”，禁止以事后冷静理性标准苛求防卫人。
2. **第5至7条（起因、紧迫性时间条件与无/限制责任能力人防卫退避门控）**：
   精确刻画第6条“现实紧迫危险/暂时中断仍有继续可能/财产追赶阻击”三类正在进行边界；
   正式证明第7条明知侵害人系无或限制刑事责任能力人时的“不得已”门槛与刑法第21条紧急避险
   （`CriminalNecessity.art21Justification`）的**结构同构定理**。
3. **第8至10条（意图、互殴与正当防卫三值边界及滥用防卫权排除）**：
   刻画防卫挑拨排除、第9条琐事过错先动手/冲突结束后再侵害/事先防卫准备不否防卫意图三项规则，
   以及第10条显著轻微侵害或重大过错引发下直接致命反击的滥用防卫权排除。
4. **第11至14条（防卫过当双要件合取与“重大损害”下限）**：
   严格绑定 `PersonalRightsAndSelfDefense.evaluateArt20SelfDefense`，
   证明轻伤及以下不属于“重大损害”，仅单一要件成立时仍属正当防卫、零刑事责任。
5. **第15至18条（特殊防卫与一般防卫兜底关系）**：
   形式化第18条：不符合特殊防卫起因条件的防卫行为致伤亡的，若未明显超过必要限度，仍构成一般正当防卫且不负刑事责任。
6. **最高人民法院入库典型/指导性案例校准证明（8件）**：
   依据公开官方入库要旨验证于欢案（指导案例93号）、张那木拉案（指导案例144号）、江某某案（指导性案例225号）、
   叶某朝案、汪某佑案、陈某杰案（海南三亚）、杨某伟/杨某平案及陈某浮案。

模型边界：本模块忠实刻画 `法发〔2020〕31号` 的规则结构、逻辑门控与跨法衔接关系，
不替代司法机关对“社会公众一般认知”“综合判断”等个案评价性事实的实质审查。
-/

namespace CnLaw.Semantics.Criminal.GeneralProvisions.SelfDefenseGuidance2020

open CnLaw CnLaw.LawSource CnLaw.Organization
open CnLaw.Semantics.Criminal.GeneralProvisions.PersonalRightsAndSelfDefense
open CnLaw.Semantics.CriminalNecessity
open CnLaw.Semantics.CriminalCapacityLeniency
open CnLaw.Semantics.CivilCommercial.CivilCodeDefenses

@[legal_auxiliary "法发〔2020〕31号（2020-08-28印发）待登记法源构造辅助"]
private def fafa2020_31Provision (article : Nat) (paragraph : String) : Provision :=
  ⟨.pending "fafa_2020_31"
     "最高人民法院、最高人民检察院、公安部关于依法适用正当防卫制度的指导意见",
   "2020-08-28", .ordinary article, paragraph⟩

/-! ## 一、第5至6条：起因范围与紧迫性时间条件 -/

/-- 第5条：不法侵害覆盖生命健康、人身自由、公私财产及危害公共安全等违法与犯罪行为。 -/
@[legal_model] structure Art5InfringementOriginInput where
  protectsLifeOrHealth : FactStatus
  protectsLibertyOrHome : FactStatus
  protectsProperty : FactStatus
  preventsPublicSafetyHarm : FactStatus
  isCrime : FactStatus
  isUnlawfulViolation : FactStatus

@[legal_model] def art5QualifiesUnlawfulInfringement :
    LegalModel (Art5InfringementOriginInput → FactStatus) :=
  ⟨{ source := ⟨fafa2020_31Provision 5 "1",
       "不法侵害既包括侵犯生命、健康权利的行为，也包括侵犯人身自由、公私财产等权利的行为；既包括犯罪行为，也包括违法行为。不应将不法侵害不当限缩为暴力侵害或者犯罪行为。"⟩
     methods := [.literal]
     conclusion := "只要侵犯任一法定保护权益且构成犯罪或一般违法行为，即满足正当防卫起因条件，不得不当限缩为暴力犯罪。"
     scopeNote := "对于非法限制人身自由、非法侵入住宅、拉拽方向盘殴打司机等均可实行防卫。" },
   fun x =>
     let rightHit := x.protectsLifeOrHealth.or
       (x.protectsLibertyOrHome.or (x.protectsProperty.or x.preventsPublicSafetyHarm))
     let unlawfulness := x.isCrime.or x.isUnlawfulViolation
     rightHit.and unlawfulness⟩

/-- 第6条：正在进行的不法侵害时间条件三值模型（含现实紧迫危险、暂时中断仍有继续可能与财产追赶阻击）。 -/
@[legal_model] structure Art6TimingInput where
  imminentRealisticDanger : FactStatus
  temporarilyInterruptedWithContinuationRisk : FactStatus
  propertyCrimePursuitRecoverable : FactStatus
  assailantClearlyIncapacitatedOrAbandoned : FactStatus

@[legal_model] def art6IsOngoingInfringement :
    LegalModel (Art6TimingInput → FactStatus) :=
  ⟨{ source := ⟨fafa2020_31Provision 6 "1",
       "对于不法侵害已经形成现实、紧迫危险的，应当认定为不法侵害已经开始；对于不法侵害虽然暂时中断或者被暂时制止，但不法侵害人仍有继续实施侵害的现实可能性的，应当认定为不法侵害仍在进行；在财产犯罪中，不法侵害人虽已取得财物，但通过追赶、阻击等措施能够追回财物的，可以视为不法侵害仍在进行；对于不法侵害人确已失去侵害能力或者确已放弃侵害的，应当认定为不法侵害已经结束。"⟩
     methods := [.literal]
     conclusion := "不法侵害人未确已丧失能力或放弃侵害，且具备现实紧迫危险、暂时中断仍有继续可能或财产追赶可追回任一项时，认定为“正在进行”。"
     scopeNote := "须立足防卫人当时情境按社会公众一般认知判断，禁止事后苛求。" },
   fun x =>
     let active := x.imminentRealisticDanger.or
       (x.temporarilyInterruptedWithContinuationRisk.or x.propertyCrimePursuitRecoverable)
     x.assailantClearlyIncapacitatedOrAbandoned.not.and active⟩

theorem art5_art6_iff (o : Art5InfringementOriginInput) (t : Art6TimingInput) :
    (art5QualifiesUnlawfulInfringement.expected o = .established ↔
      (o.protectsLifeOrHealth = .established ∨ o.protectsLibertyOrHome = .established ∨
       o.protectsProperty = .established ∨ o.preventsPublicSafetyHarm = .established) ∧
      (o.isCrime = .established ∨ o.isUnlawfulViolation = .established)) ∧
    (art5QualifiesUnlawfulInfringement.expected o = .negated ↔
      (o.protectsLifeOrHealth = .negated ∧ o.protectsLibertyOrHome = .negated ∧
       o.protectsProperty = .negated ∧ o.preventsPublicSafetyHarm = .negated) ∨
      (o.isCrime = .negated ∧ o.isUnlawfulViolation = .negated)) ∧
    (art6IsOngoingInfringement.expected t = .established ↔
      t.assailantClearlyIncapacitatedOrAbandoned = .negated ∧
      (t.imminentRealisticDanger = .established ∨
       t.temporarilyInterruptedWithContinuationRisk = .established ∨
       t.propertyCrimePursuitRecoverable = .established)) ∧
    (art6IsOngoingInfringement.expected t = .negated ↔
      t.assailantClearlyIncapacitatedOrAbandoned = .established ∨
      (t.imminentRealisticDanger = .negated ∧
       t.temporarilyInterruptedWithContinuationRisk = .negated ∧
       t.propertyCrimePursuitRecoverable = .negated)) := by
  simp only [art5QualifiesUnlawfulInfringement, art6IsOngoingInfringement,
    FactStatus.and_eq_established_iff, FactStatus.and_eq_negated_iff,
    FactStatus.or_eq_established_iff, FactStatus.or_eq_negated_iff,
    FactStatus.not_eq_established_iff, FactStatus.not_eq_negated_iff]
  exact ⟨trivial, trivial, trivial, trivial⟩

/-! ## 二、第7条：对无/限制责任能力人防卫退避门控 × 刑法第21条紧急避险结构同构 -/

/-- 第7条第2款：明知侵害人系无/限制刑事责任能力人时，反击须无其他避免制止方式（不得已）或侵害严重危及人身安全。 -/
@[legal_model] def art7CounterattackAgainstIncapableAllowed :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := ⟨fafa2020_31Provision 7 "2",
       "明知侵害人是无刑事责任能力人或者限制刑事责任能力人的，应当尽量使用其他方式避免或者制止侵害；没有其他方式可以避免、制止不法侵害，或者不法侵害严重危及人身安全的，可以进行反击。"⟩
     supporting := [
       ⟨⟨fafa2020_31Provision 7 "1",
         "对于多人共同实施不法侵害的，既可以针对直接实施不法侵害的人进行防卫，也可以针对在现场共同实施不法侵害的人进行防卫。"⟩,
        .relatedProvision, "第1款明确共同侵害在场防卫对象范围。"⟩]
     methods := [.literal, .systematic]
     conclusion := "明知侵害人系无/限制刑事责任能力人时，引入类似紧急避险的“不得已”退避门槛：仅当无其他方式避免制止或侵害严重危及人身安全时，方可反击。"
     scopeNote := "桥接刑法第18条（`CriminalCapacityLeniency.art18NoLiability`）与第21条（`CriminalNecessity.art21Justification`）。" },
   fun knowsLacksCapacity noOtherWayToAvoid severelyEndangersLifeSafety =>
     match knowsLacksCapacity with
     | .negated => .established
     | .established => noOtherWayToAvoid.or severelyEndangersLifeSafety
     | .undetermined =>
       if noOtherWayToAvoid.or severelyEndangersLifeSafety == .established then
         .established
       else .undetermined⟩

/-- 结构同构核心定理：当明知侵害人无/限制刑事责任能力且侵害未严重危及人身安全时，
第7条反击许可与刑法第21条紧急避险（`CriminalNecessity.art21Justification`）的 `unavoidable` 要件严格等价。 -/
theorem art7_retreat_gate_isomorphic_to_art21_necessity
    (noOtherWay : FactStatus) :
    art7CounterattackAgainstIncapableAllowed.expected .established noOtherWay .negated =
      art21Justification.expected
        ⟨.established, .established, noOtherWay, .established,
         .negated, .negated, .negated, .negated⟩ ∧
    (∀ k n s : FactStatus,
      (art7CounterattackAgainstIncapableAllowed.expected k n s = .established ↔
        k = .negated ∨ n = .established ∨ s = .established)) ∧
    (∀ k n s : FactStatus,
      (art7CounterattackAgainstIncapableAllowed.expected k n s = .negated ↔
        k = .established ∧ n = .negated ∧ s = .negated)) ∧
    art18NoLiability.expected ⟨.established, .established, .negated, .established⟩ = .established := by
  refine ⟨?_, ?_, ?_, by decide⟩
  · cases noOtherWay <;> decide
  · intro k n s; cases k <;> cases n <;> cases s <;> decide
  · intro k n s; cases k <;> cases n <;> cases s <;> decide

/-! ## 三、第8至10条：防卫挑拨、互殴界分与滥用防卫权排除 -/

/-- 第8至10条主观意图与行为性质边界输入。 -/
@[legal_model] structure Art8_10IntentAndBrawlInput where
  isDefenseProvocation : FactStatus
  minorDisputeAggressorFirstStrikeOverreact : FactStatus
  victimTriedToAvoidConflict : FactStatus
  conflictEndedThenReattacked : FactStatus
  priorDefensePreparation : FactStatus
  trivialInfringementDirectLethal : FactStatus
  majorFaultAvoidableDirectLethal : FactStatus

/-- 第8至10条：判定是否满足防卫意图/非互殴/非滥用防卫权资格（`priorDefensePreparation` 不得单独否定防卫资格）。 -/
@[legal_model] def art8_10ValidDefenseCharacter :
    LegalModel (Art8_10IntentAndBrawlInput → FactStatus) :=
  ⟨{ source := ⟨fafa2020_31Provision 9 "2",
       "因琐事发生争执，双方均不能保持克制而引发打斗，对于有过错的一方先动手且手段明显过激，或者一方先动手，在对方努力避免冲突的情况下仍继续侵害的，还击一方的行为一般应当认定为防卫行为。"⟩
     supporting := [
       ⟨⟨fafa2020_31Provision 8 "1",
         "对于故意以语言、行为等挑动对方侵害自己再予以反击的防卫挑拨，不应认定为防卫行为。"⟩,
        .relatedProvision, "第8条排除防卫挑拨。"⟩,
       ⟨⟨fafa2020_31Provision 9 "3",
         "双方因琐事发生冲突，冲突结束后，一方又实施不法侵害，对方还击，包括使用工具还击的，一般应当认定为防卫行为。不能仅因行为人事先进行防卫准备，就影响对其防卫意图的认定。"⟩,
        .relatedProvision, "第9条第3款确认冲突结束后再侵害及事先防卫准备不否防卫意图。"⟩,
       ⟨⟨fafa2020_31Provision 10 "1",
         "对于显著轻微的不法侵害，行为人在可以辨识的情况下，直接使用足以致人重伤或者死亡的方式进行制止的，不应认定为防卫行为。不法侵害系因行为人的重大过错引发，行为人在可以使用其他手段避免侵害的情况下，仍故意使用足以致人重伤或者死亡的方式还击的，不应认定为防卫行为。"⟩,
        .relatedProvision, "第10条排除两类滥用防卫权行为。"⟩]
     methods := [.literal, .systematic]
     conclusion := "排除防卫挑拨与两类滥用防卫权，且具备琐事中对方先动手明显过激、努力避免仍遭继续侵害或冲突结束后再遭侵害任一情形即满足防卫性质；事先防卫准备为无关变量，不得单据否定防卫意图。"
     scopeNote := "互殴与防卫的终局判断仍须坚持主客观相统一并综合起因、过错、凶器与纠集等全部情节。" },
   fun x =>
     let noBar := x.isDefenseProvocation.not.and
       (x.trivialInfringementDirectLethal.not.and x.majorFaultAvoidableDirectLethal.not)
     let defensePath := x.minorDisputeAggressorFirstStrikeOverreact.or
       (x.victimTriedToAvoidConflict.or x.conflictEndedThenReattacked)
     noBar.and defensePath⟩

theorem art8_10_specs_and_prior_prep_irrelevant (x : Art8_10IntentAndBrawlInput)
    (p1 p2 : FactStatus) :
    (art8_10ValidDefenseCharacter.expected x = .established ↔
      x.isDefenseProvocation = .negated ∧
      x.trivialInfringementDirectLethal = .negated ∧
      x.majorFaultAvoidableDirectLethal = .negated ∧
      (x.minorDisputeAggressorFirstStrikeOverreact = .established ∨
       x.victimTriedToAvoidConflict = .established ∨
       x.conflictEndedThenReattacked = .established)) ∧
    (art8_10ValidDefenseCharacter.expected x = .negated ↔
      x.isDefenseProvocation = .established ∨
      x.trivialInfringementDirectLethal = .established ∨
      x.majorFaultAvoidableDirectLethal = .established ∨
      (x.minorDisputeAggressorFirstStrikeOverreact = .negated ∧
       x.victimTriedToAvoidConflict = .negated ∧
       x.conflictEndedThenReattacked = .negated)) ∧
    art8_10ValidDefenseCharacter.expected { x with priorDefensePreparation := p1 } =
      art8_10ValidDefenseCharacter.expected { x with priorDefensePreparation := p2 } := by
  simp only [art8_10ValidDefenseCharacter, FactStatus.and_eq_established_iff,
    FactStatus.and_eq_negated_iff, FactStatus.or_eq_established_iff,
    FactStatus.or_eq_negated_iff, FactStatus.not_eq_established_iff,
    FactStatus.not_eq_negated_iff, and_assoc, or_assoc]
  exact ⟨trivial, trivial, trivial⟩

/-! ## 四、第11至13条与第18条：重大损害下限、双要件合取及一般防卫兜底关系 -/

/-- 第13条：损害后果分级枚举，明确轻伤及以下不属于“重大损害”。 -/
@[legal_model, legal_non_action] inductive InjurySeverityGrade where
  | noneOrMinorSkin
  | slightInjury
  | seriousInjury
  | death
  deriving DecidableEq, Repr

@[legal_model] def art13IsMajorHarm : LegalModel (InjurySeverityGrade → FactStatus) :=
  ⟨{ source := ⟨fafa2020_31Provision 13 "1",
       "“造成重大损害”是指造成不法侵害人重伤、死亡。造成轻伤及以下损害的，不属于重大损害。防卫行为虽然明显超过必要限度但没有造成重大损害的，不应认定为防卫过当。"⟩
     methods := [.literal]
     conclusion := "仅重伤或死亡构成第20条第2款“造成重大损害”；轻伤及以下严格为 `.negated`。"
     scopeNote := "不替代法医损伤鉴定对轻伤与重伤的医学界定。" },
   fun g =>
     match g with
     | .seriousInjury | .death => .established
     | .noneOrMinorSkin | .slightInjury => .negated⟩

/-- 第18条桥接定理：不符合特殊防卫起因条件的防卫行为致不法侵害人伤亡，
若未明显超过必要限度，仍直连主干 `evaluateArt20SelfDefense` 判定一般正当防卫免责。 -/
@[legal_model] def art18GeneralDefenseFallbackBridge :
    LegalModel (Art20DefenseFacts → Option Art20DefenseEvaluation) :=
  ⟨{ source := ⟨fafa2020_31Provision 18 "1",
       "对于不符合特殊防卫起因条件的防卫行为，致不法侵害人伤亡的，如果没有明显超过必要限度，也应当认定为正当防卫，不负刑事责任。"⟩
     supporting := [
       ⟨⟨fafa2020_31Provision 11 "1",
         "根据刑法第二十条第二款的规定，认定防卫过当应当同时具备“明显超过必要限度”和“造成重大损害”两个条件，缺一不可。"⟩,
        .relatedProvision, "第11条双要件合取要求。"⟩,
       ⟨⟨fafa2020_31Provision 15 "1",
         "根据刑法第二十条第三款的规定，下列行为应当认定为“行凶”：（1）使用致命性凶器，严重危及他人人身安全的；（2）未使用凶器或者未使用致命性凶器，但是根据不法侵害的人数、打击部位和力度等情况，确已严重危及他人人身安全的。"⟩,
        .relatedProvision, "第15条“行凶”界定。"⟩]
     methods := [.literal, .systematic]
     conclusion := "排除“非特殊防卫即防卫过当”误区：即使 `isSpecialViolentCrime = .negated` 且造成伤亡（`causesMajorHarm = .established`），只要未明显超过必要限度（`exceedsNecessaryLimitClearly = .negated`），仍构成一般正当防卫、零刑责。"
     scopeNote := "同时对接《民法典》第181条民事正当防卫免责对照接口。" },
   fun f => evaluateArt20SelfDefense.expected f⟩

theorem art13_and_art18_core_theorems
    (f : Art20DefenseFacts)
    (hPre : qualifiesArt20DefensePrerequisite.expected f = .established)
    (hNotSpecial : f.isSpecialViolentCrime = .negated)
    (hWithinLimit : f.exceedsNecessaryLimitClearly = .negated) :
    art13IsMajorHarm.expected .noneOrMinorSkin = .negated ∧
    art13IsMajorHarm.expected .slightInjury = .negated ∧
    art13IsMajorHarm.expected .seriousInjury = .established ∧
    art13IsMajorHarm.expected .death = .established ∧
    art18GeneralDefenseFallbackBridge.expected f =
      some ⟨.ordinaryJustifiableDefenseExempt, .established, false⟩ ∧
    (art181SelfDefense.expected ⟨.established, .established, .negated, .established⟩).1 =
      .established := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, by decide⟩
  unfold art18GeneralDefenseFallbackBridge
  exact (art20Para2_excessiveDefense_strictly_conjunctive_singleProng_remains_exempt
    f hPre hNotSpecial (Or.inl hWithinLimit)).2

/-! ## 五、8件最高人民法院入库典型/指导性案例校准证明 -/

/-- 基于公开官方入库标杆案例要旨的8案校准：
1. 指导案例93号 于欢案（`(2017)鲁刑终151号`）：非法限制自由可防卫、非特殊防卫、双要件齐备构成防卫过当；
2. 指导案例144号 张那木拉案（`(2018)津01刑终326号`）：致命凶器认定行凶，适用特殊防卫免责；
3. 指导性案例225号 江某某案：学生霸凌防卫，不因不甘示弱或持械即否防卫意图，一般正当防卫免责；
4. 叶某朝案（`(1997)台法刑抗字第13号`）：随身防身准备不否防卫意图，特殊防卫免责；
5. 汪某佑案（`(2018)冀03刑终430号`）：冲突结束后再遭不法侵害还击，构成正当防卫；
6. 陈某杰案（`(2016)琼02刑终28号`）：严重危及人身安全暴力侵害可实行特殊防卫免责；
7. 杨某平案（`(2018)鄂01刑终698号`）：未造成重大损害（轻伤及以下）不构成防卫过当；
8. 陈某浮案（`(2011)揭中法刑一终字第12号`）：菜刀掉落惊恐瞬间仍属正在进行，特殊防卫免责。 -/
theorem eight_official_benchmark_cases_calibrated :
    -- 1. 于欢案（指导案例93号）
    evaluateArt20SelfDefense.expected
      ⟨some .selfRights, .established, .established, .established,
       .negated, none, .established, .established, .established⟩ =
      some ⟨.excessiveDefenseMandatoryMitigationOrExemption, .negated, true⟩ ∧
    -- 2. 张那木拉案（指导案例144号）
    evaluateArt20SelfDefense.expected
      ⟨some .selfRights, .established, .established, .established,
       .established, some .violentAssault, .undetermined, .established, .established⟩ =
      some ⟨.specialDefenseExempt, .established, false⟩ ∧
    -- 3. 江某某案（指导性案例225号）
    art8_10ValidDefenseCharacter.expected
      ⟨.negated, .established, .established, .negated, .established, .negated, .negated⟩ =
      .established ∧
    -- 4. 叶某朝案（随身准备防身工具不影响防卫资格）
    art8_10ValidDefenseCharacter.expected
      ⟨.negated, .established, .negated, .established, .established, .negated, .negated⟩ =
      .established ∧
    -- 5. 汪某佑案（冲突结束后再侵害）
    art8_10ValidDefenseCharacter.expected
      ⟨.negated, .negated, .negated, .established, .negated, .negated, .negated⟩ =
      .established ∧
    -- 6. 陈某杰案（海南三亚，严重危及人身安全特殊防卫）
    evaluateArt20SelfDefense.expected
      ⟨some .selfRights, .established, .established, .established,
       .established, some .violentAssault, .undetermined, .established, .established⟩ =
      some ⟨.specialDefenseExempt, .established, false⟩ ∧
    -- 7. 杨某平案（轻伤不属重大损害，即使手段明显超限仍不构成防卫过当）
    art13IsMajorHarm.expected .slightInjury = .negated ∧
    evaluateArt20SelfDefense.expected
      ⟨some .selfRights, .established, .established, .established,
       .negated, none, .established, .negated, .negated⟩ =
      some ⟨.ordinaryJustifiableDefenseExempt, .established, false⟩ ∧
    -- 8. 陈某浮案（菜刀掉落后仍有继续侵害现实可能）
    art6IsOngoingInfringement.expected
      ⟨.established, .established, .negated, .negated⟩ = .established := by
  decide

theorem anchor_locations :
    art5QualifiesUnlawfulInfringement.provision.article = .ordinary 5 ∧
    art6IsOngoingInfringement.provision.article = .ordinary 6 ∧
    art7CounterattackAgainstIncapableAllowed.provision.article = .ordinary 7 ∧
    (art7CounterattackAgainstIncapableAllowed.supporting.map (fun s => s.provision.article)) =
      [.ordinary 7] ∧
    art8_10ValidDefenseCharacter.provision.article = .ordinary 9 ∧
    (art8_10ValidDefenseCharacter.supporting.map (fun s => s.provision.article)) =
      [.ordinary 8, .ordinary 9, .ordinary 10] ∧
    art13IsMajorHarm.provision.article = .ordinary 13 ∧
    art18GeneralDefenseFallbackBridge.provision.article = .ordinary 18 ∧
    (art18GeneralDefenseFallbackBridge.supporting.map (fun s => s.provision.article)) =
      [.ordinary 11, .ordinary 15] := by
  decide

end CnLaw.Semantics.Criminal.GeneralProvisions.SelfDefenseGuidance2020
