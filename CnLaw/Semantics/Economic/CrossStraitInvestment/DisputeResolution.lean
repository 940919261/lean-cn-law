import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国台湾同胞投资保护法》第13条 · 与投资有关争议的协商、调解、仲裁与诉讼

1994-03-05 第八届全国人大常委会第六次会议通过；2016-09-03 第一次修正；
2019-12-28 第二次修正（主席令第四十一号），修正决定自 2020-01-01 施行，
全法 14 条。原文逐字核对仓库固定镜像的逐条规范层
（CnLawNational.N.Economic.S018，施行日期标注 2020-01-01）与中国人大网全文。

本专题只核第13条三款：第一款争议主体与协商、调解的裁量授权；第二款仲裁
的前置情形（不愿协商调解 或者 协商调解不成）与仲裁依据（合同仲裁条款
或者事后书面仲裁协议）；第三款诉讼路径（未订立仲裁条款 且 未达成书面
仲裁协议）。同一法律的投资者范围与征收（第2条第2款、第4条）另有专题，
投资收益再投资、权益处置与汇款（第5、6、10条）另有专题，本模型不重复。

反隐藏冲突：第二款前置情形是「或者」析取，不愿协商调解即已满足，不把
第一款协商调解编码为仲裁的强制前置程序；仲裁协议（合同仲裁条款或者事后
书面仲裁协议）是仲裁路径的必要条件，缺失时 fail-closed 不得仲裁；第三款
诉讼以两类仲裁协议均不存在为合取前提，任一仲裁协议成立即关闭本款诉讼
路径，严格证明仲裁路径与诉讼路径不能同时可用。「可以」系裁量授权资格，
与「应当」羁束义务分列，均不表示争议必然解决。诉讼与仲裁不能同时确立
的互斥是原文三款并列结构的可证结论，不臆造「禁止起诉」的独立规范。
-/

namespace CnLaw.Semantics.Economic.CrossStraitInvestment.DisputeResolution
open CnLaw CnLaw.Organization

/-- 第13条第一款适用范围：争议一方为台湾同胞投资者，另一方为其他省、
自治区和直辖市的公司、企业、其他经济组织或者个人，且争议与投资有关。
三要件合取；任一明确否定时不属本条争议，任一未定时范围未定。范围外
返回否定是对「是否属于本条争议」这一判断自身的确定结论，不表示该争议
不受任何法律保护。 -/
@[legal_model] def disputeScope :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := ⟨⟨.registered "cn_05_018", "2020-01-01", 13, "1"⟩,
        "台湾同胞投资者与其他省、自治区和直辖市的公司、企业、其他经济组织或者个人之间发生的与投资有关的争议，当事人可以通过协商或者调解解决。"⟩
     methods := [.literal]
     conclusion := "第13条适用于台湾同胞投资者与大陆一方主体之间发生的与投资有关的争议，三个要件并列。"
     scopeNote := "只核第一款的适用主体组合与「与投资有关」要件；投资者身份认定、大陆主体的具体组织形式与争议是否与投资有关的个案判断均为外部事实；不把范围外结论扩张为对争议实体权利的否定。"
     externalFacts := ["争议一方是否为台湾同胞投资者", "另一方是否为其他省、自治区和直辖市的公司、企业、其他经济组织或者个人", "所核争议是否与投资有关"] },
   fun taiwanInvestorParty mainlandParty investmentRelated =>
     (taiwanInvestorParty.and mainlandParty).and investmentRelated⟩

theorem disputeScope_established_iff (a b c : FactStatus) :
    disputeScope.expected a b c = .established ↔
      a = .established ∧ b = .established ∧ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem disputeScope_negated_dominates (a b : FactStatus) :
    disputeScope.expected .negated a b = .negated ∧
      disputeScope.expected a .negated b = .negated ∧
        disputeScope.expected a b .negated = .negated := by
  cases a <;> cases b <;> exact ⟨rfl, rfl, rfl⟩

theorem disputeScope_undetermined_propagates :
    disputeScope.expected .undetermined .established .established = .undetermined ∧
      disputeScope.expected .established .undetermined .established = .undetermined ∧
        disputeScope.expected .established .established .undetermined = .undetermined := by
  exact ⟨rfl, rfl, rfl⟩

/-- 第13条第一款协商、调解的裁量授权：在适用范围确立且有与投资有关的
争议发生时，当事人可以通过协商或者调解解决，系「可以」授权而非「应当」
义务。模型输出表示裁量路径可用资格，不表示争议已经或者必然解决；范围外
或争议未发生时返回未定，不编码为禁止协商调解。 -/
@[legal_model] def negotiationMediation :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := ⟨⟨.registered "cn_05_018", "2020-01-01", 13, "1"⟩,
        "台湾同胞投资者与其他省、自治区和直辖市的公司、企业、其他经济组织或者个人之间发生的与投资有关的争议，当事人可以通过协商或者调解解决。"⟩
     methods := [.literal]
     conclusion := "在适用范围且有与投资有关的争议时，当事人可以通过协商或者调解解决，系裁量授权。"
     scopeNote := "只核第一款协商调解路径的可用资格；是否实际选择协商或调解、能否达成一致不在本模型内；不把协商调解编码为第二款仲裁或第三款诉讼的强制前置程序。"
     externalFacts := ["是否落入第13条适用范围", "是否已发生与投资有关的争议"] },
   fun inScope disputeArisen => inScope.and disputeArisen⟩

theorem negotiationMediation_established_iff (a b : FactStatus) :
    negotiationMediation.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem negotiationMediation_is_discretionary :
    negotiationMediation.expected .established .established = .established ∧
      negotiationMediation.expected .established .negated = .negated ∧
        negotiationMediation.expected .negated .established = .negated := by
  exact ⟨rfl, rfl, rfl⟩

/-- 第13条第二款仲裁的前置情形：「当事人不愿协商、调解的，或者经协商、
调解不成的」是「或者」析取，任一情形成立即满足，无需先尝试协商调解再
仲裁，也不把第一款编码为强制前置。两类情形均未确立时前置不成立；任一
未定时前置未定。 -/
@[legal_model] def arbitrationPrecondition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := ⟨⟨.registered "cn_05_018", "2020-01-01", 13, "2"⟩,
        "当事人不愿协商、调解的，或者经协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。"⟩
     methods := [.literal]
     conclusion := "不愿协商调解或者协商调解不成，任一情形成立即满足仲裁的前置情形。"
     scopeNote := "只核第二款前置情形的析取结构；是否真的不愿、协商调解是否实际进行及不成，均为外部事实；不要求先完成第一款协商调解才能仲裁。"
     externalFacts := ["当事人是否不愿协商、调解", "当事人是否经协商、调解而不成"] },
   fun unwilling negotiationFailed => unwilling.or negotiationFailed⟩

theorem arbitrationPrecondition_unwilling_suffices (n : FactStatus) :
    arbitrationPrecondition.expected .established n = .established := by
  cases n <;> rfl

theorem arbitrationPrecondition_failed_suffices (u : FactStatus) :
    arbitrationPrecondition.expected u .established = .established := by
  cases u <;> rfl

theorem arbitrationPrecondition_both_negated :
    arbitrationPrecondition.expected .negated .negated = .negated := by
  rfl

theorem arbitrationPrecondition_undetermined :
    arbitrationPrecondition.expected .undetermined .negated = .undetermined ∧
      arbitrationPrecondition.expected .negated .undetermined = .undetermined := by
  exact ⟨rfl, rfl⟩

/-- 第13条第二款仲裁依据：合同中的仲裁条款或者事后达成的书面仲裁协议，
两者并列，「或者」析取，任一确立即可作为提交仲裁的依据；两者均否定则
无仲裁依据；任一未定时依据未定。此处「书面仲裁协议」限定为事后达成，
与第一款的协商调解分属不同法律路径，不混同。 -/
@[legal_model] def arbitrationAgreement :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := ⟨⟨.registered "cn_05_018", "2020-01-01", 13, "2"⟩,
        "当事人不愿协商、调解的，或者经协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。"⟩
     methods := [.literal]
     conclusion := "合同仲裁条款与事后书面仲裁协议任一成立，即具备提交仲裁的依据。"
     scopeNote := "只核第二款两类仲裁依据的析取；仲裁条款效力、事后协议是否书面达成、仲裁机构选择与仲裁协议效力异议由外部依法认定；不推断国家强制仲裁。"
     externalFacts := ["合同中是否订立仲裁条款", "事后是否达成书面仲裁协议"] },
   fun contractClause postWrittenAgreement => contractClause.or postWrittenAgreement⟩

theorem arbitrationAgreement_established_iff (a b : FactStatus) :
    arbitrationAgreement.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem arbitrationAgreement_both_negated :
    arbitrationAgreement.expected .negated .negated = .negated := by
  rfl

theorem arbitrationAgreement_undetermined :
    arbitrationAgreement.expected .undetermined .negated = .undetermined ∧
      arbitrationAgreement.expected .negated .undetermined = .undetermined ∧
        arbitrationAgreement.expected .undetermined .established = .established := by
  exact ⟨rfl, rfl, rfl⟩

/-- 第13条第二款仲裁路径可用资格：在适用范围确立、前置情形成立且存在
仲裁依据时，当事人可以将争议提交仲裁机构仲裁，系裁量授权。仲裁依据是
必要条件：缺失（前置或依据被否定）时 fail-closed 不得仲裁；任一必要
前提未定时路径未定。 -/
@[legal_model] def arbitrationRoute :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := ⟨⟨.registered "cn_05_018", "2020-01-01", 13, "2"⟩,
        "当事人不愿协商、调解的，或者经协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。"⟩
     methods := [.literal]
     supporting := [⟨⟨⟨.registered "cn_05_018", "2020-01-01", 13, "1"⟩,
       "台湾同胞投资者与其他省、自治区和直辖市的公司、企业、其他经济组织或者个人之间发生的与投资有关的争议，当事人可以通过协商或者调解解决。"⟩,
       .relatedProvision, "第一款协商调解与第二款仲裁并列，不愿协商调解本身即为第二款前置情形之一。"⟩]
     conclusion := "在范围内、前置情形成立且有仲裁依据时，可以将争议提交仲裁机构仲裁；仲裁依据是必要条件。"
     scopeNote := "只核第二款仲裁路径的可用资格；仲裁条款效力与仲裁机构由外部依法认定；不把裁量授权表述为强制仲裁；仲裁裁决的作出与执行不在本模型内。"
     externalFacts := ["是否落入第13条适用范围", "第二款前置情形是否成立", "是否存在合同仲裁条款或者事后书面仲裁协议"] },
   fun inScope precondition agreement => inScope.and (precondition.and agreement)⟩

theorem arbitrationRoute_established_iff (s pr ag : FactStatus) :
    arbitrationRoute.expected s pr ag = .established ↔
      s = .established ∧ pr = .established ∧ ag = .established := by
  cases s <;> cases pr <;> cases ag <;> decide

theorem arbitrationRoute_fail_closed (s pr : FactStatus) :
    arbitrationRoute.expected s pr .negated = .negated ∧
      arbitrationRoute.expected s .negated .established = .negated := by
  cases s <;> cases pr <;> exact ⟨rfl, rfl⟩

theorem arbitrationRoute_undetermined :
    arbitrationRoute.expected .undetermined .established .established = .undetermined ∧
      arbitrationRoute.expected .established .undetermined .established = .undetermined ∧
        arbitrationRoute.expected .established .established .undetermined = .undetermined := by
  exact ⟨rfl, rfl, rfl⟩

/-- 第13条第三款诉讼路径可用资格：在适用范围确立，且当事人未在合同中
订立仲裁条款、事后又未达成书面仲裁协议时，可以向人民法院提起诉讼。
两个「未」是合取，两类仲裁协议必须均不存在；任一仲裁协议成立即关闭本款
诉讼路径（fail-closed 于仲裁协议存在侧）。输出为裁量授权资格，不表示
法院必然受理或者作出特定判决。 -/
@[legal_model] def litigationRoute :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := ⟨⟨.registered "cn_05_018", "2020-01-01", 13, "3"⟩,
        "当事人未在合同中订立仲裁条款，事后又未达成书面仲裁协议的，可以向人民法院提起诉讼。"⟩
     methods := [.literal]
     supporting := [⟨⟨⟨.registered "cn_05_018", "2020-01-01", 13, "2"⟩,
       "当事人不愿协商、调解的，或者经协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。"⟩,
       .relatedProvision, "第二款仲裁依据与第三款诉讼前提以是否存在仲裁条款或书面仲裁协议互为反面对偶。"⟩]
     conclusion := "在范围内且合同未订立仲裁条款、事后未达成书面仲裁协议时，可以向人民法院提起诉讼；两类仲裁协议须均不存在。"
     scopeNote := "只核第三款诉讼路径的可用资格；法院管辖、仲裁协议效力异议与起诉条件由外部依法认定；不推断「禁止起诉」的独立规范，仅表达本款路径在存在仲裁协议时不适用。"
     externalFacts := ["是否落入第13条适用范围", "合同是否订立仲裁条款", "事后是否达成书面仲裁协议"] },
   fun inScope contractClause postWrittenAgreement =>
     inScope.and ((contractClause.not).and (postWrittenAgreement.not))⟩

theorem litigationRoute_established_iff (s c p : FactStatus) :
    litigationRoute.expected s c p = .established ↔
      s = .established ∧ c = .negated ∧ p = .negated := by
  cases s <;> cases c <;> cases p <;> decide

theorem litigationRoute_blocked_by_contract_clause (p : FactStatus) :
    litigationRoute.expected .established .established p = .negated := by
  cases p <;> rfl

theorem litigationRoute_blocked_by_post_agreement (c : FactStatus) :
    litigationRoute.expected .established c .established = .negated := by
  cases c <;> rfl

theorem litigationRoute_undetermined_when_agreement_undetermined :
    litigationRoute.expected .established .undetermined .negated = .undetermined ∧
      litigationRoute.expected .established .negated .undetermined = .undetermined := by
  exact ⟨rfl, rfl⟩

/-- 反隐藏冲突核心定理：同一争议不能同时走第二款仲裁路径与第三款诉讼
路径。仲裁路径可用要求存在仲裁依据（合同仲裁条款或事后书面仲裁协议），
诉讼路径可用要求两类仲裁协议均不存在；两者在强克莱尼语义下互相排斥。 -/
theorem arbitration_litigation_mutually_exclusive (s pr c p : FactStatus) :
    ¬ (arbitrationRoute.expected s pr (c.or p) = .established ∧
       litigationRoute.expected s c p = .established) := by
  cases s <;> cases pr <;> cases c <;> cases p <;> decide

theorem arbitration_agreement_closes_litigation (p : FactStatus) :
    litigationRoute.expected .established .established p = .negated ∧
      litigationRoute.expected .established p .established = .negated := by
  cases p <;> exact ⟨rfl, rfl⟩

theorem outside_scope_no_path (u f c p : FactStatus) :
    arbitrationRoute.expected .negated (u.or f) (c.or p) = .negated ∧
      litigationRoute.expected .negated c p = .negated ∧
        negotiationMediation.expected .negated .established = .negated := by
  exact ⟨rfl, rfl, rfl⟩

end CnLaw.Semantics.Economic.CrossStraitInvestment.DisputeResolution
