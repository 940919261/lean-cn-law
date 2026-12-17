import CnLaw.Kernel.LegalModel.EditionBindings
import CnLaw.Kernel.LegalModel.StructuredProjection
import CnLaw.Kernel.LegalModel.TemporalQuery
import CnLaw.Kernel.Norm
import CnLaw.Syntax.Projection
import CnLaw.Syntax.Continuity
import CnLaw.Semantics.Constitution.StateInstitutions.Organizations
import CnLaw.Semantics.Constitution.StateInstitutions.LocalOrgans.Organization
import CnLaw.Semantics.Shared.ActionVocabulary
import CnLaw.Semantics.Shared.PoliticalConcepts
import CnLaw.Semantics.Shared.PoliticalOrganizations
import CnLaw.Semantics.Shared.LegalIdentityRelations
import CnLaw.Semantics.Shared.StateOrganizations
import CnLaw.Semantics.Shared.Qualifiers
import CnLaw.Semantics.Shared.ReviewVocabulary

/-!
# 宪法序言、第1—3、29条：政治组织、国家机关的一般分类与武装力量

政治组织的身份不等于国家机关或具体国家职权。序言的原文见证按2018固定正文的
无编号序言段定位；全国结构化抽取尚未覆盖这些段，不冒充 Norm 对照通过。
第2、3条的一般组织和监督关系复用各机关定义，个案产生、负责或监督事实另查。
-/

namespace CnLaw.Semantics.Constitution.StateInstitutions
open CnLaw CnLaw.Organization CnLaw.Semantics.OrganizationAuthority
open CnLaw.Semantics.Constitution.LocalOrgans
open CnLaw.Syntax (ClauseTree)
open CnLaw.Syntax.ClauseTree (withReview)
open CnLaw.Interpretation (Candidate)
open CnLaw.Semantics.Shared.LegalIdentityRelations
open CnLaw.Semantics.Shared.StateOrganizations (PRC)
open CnLaw.Semantics.Shared.PoliticalOrganizations (CPC cpcOrgId)
open CnLaw.Semantics.Shared.Qualifiers (QualifierKind DegreeAdverbKind TemporalQualifier TemporalDegreeAdverb DegreeQualification)

/-! ## 序言第10、6段：具名统一战线组织和历史叙述中的人民解放军 -/

/-- 序言中的具名组织身份；历史或政治性叙述不形式化为个别强制权限。 -/
@[legal_model] def politicalConsultativeConferenceId : OrgId := ⟨"cn-cppcc"⟩

@[legal_model] def politicalConsultativeConferenceIdentity : LegalModel OrgId :=
  ⟨{ source := constitutionFamily.source .amended2018 ArticleId.body "10" "社会主义的建设事业必须依靠工人、农民和知识分子，团结一切可以团结的力量。在长期的革命、建设、改革过程中，已经结成由中国共产党领导的，有各民主党派和各人民团体参加的，包括全体社会主义劳动者、社会主义事业的建设者、拥护社会主义的爱国者、拥护祖国统一和致力于中华民族伟大复兴的爱国者的广泛的爱国统一战线，这个统一战线将继续巩固和发展。中国人民政治协商会议是有广泛代表性的统一战线组织，过去发挥了重要的历史作用，今后在国家政治生活、社会生活和对外友好活动中，在进行社会主义现代化建设、维护国家的统一和团结的斗争中，将进一步发挥它的重要作用。中国共产党领导的多党合作和政治协商制度将长期存在和发展。"
     methods := [.literal]
     conclusion := "序言明文指称中国人民政治协商会议。"
     scopeNote := "2018年固定正文序言的相应段；全国Norm暂无此定位，不据历史叙述认定个案权限。" }, politicalConsultativeConferenceId⟩

@[legal_model, legal_organization] def politicalConsultativeConferenceNames : IdentityNames politicalConsultativeConferenceIdentity :=
  ⟨["中国人民政治协商会议"], by decide, by decide, by decide, false, []⟩

/-- 序言中的具名组织身份；历史或政治性叙述不形式化为个别强制权限。 -/
@[legal_model] def peoplesLiberationArmyId : OrgId := ⟨"cn-pla"⟩

@[legal_model] def peoplesLiberationArmyIdentity : LegalModel OrgId :=
  ⟨{ source := constitutionFamily.source .amended2018 ArticleId.body "6" "中华人民共和国成立以后，我国社会逐步实现了由新民主主义到社会主义的过渡。生产资料私有制的社会主义改造已经完成，人剥削人的制度已经消灭，社会主义制度已经确立。工人阶级领导的、以工农联盟为基础的人民民主专政，实质上即无产阶级专政，得到巩固和发展。中国人民和中国人民解放军战胜了帝国主义、霸权主义的侵略、破坏和武装挑衅，维护了国家的独立和安全，增强了国防。经济建设取得了重大的成就，独立的、比较完整的社会主义工业体系已经基本形成，农业生产显著提高。教育、科学、文化等事业有了很大的发展，社会主义思想教育取得了明显的成效。广大人民的生活有了较大的改善。"
     methods := [.literal]
     conclusion := "序言明文指称中国人民解放军。"
     scopeNote := "2018年固定正文序言的相应段；全国Norm暂无此定位，不据历史叙述认定个案权限。" }, peoplesLiberationArmyId⟩

@[legal_model, legal_organization] def peoplesLiberationArmyNames : IdentityNames peoplesLiberationArmyIdentity :=
  ⟨["中国人民解放军"], by decide, by decide, by decide, false, []⟩

/-! ## 第2条第2款：共同的国家权力机关指称 -/

/-- 区别全国人大这一具名机关和地方各级人大的机关类别。 -/
@[legal_model] def statePowerOrganRefs : List OrgRef :=
  [.organization npcOrgId,.organizationType localCongressType]

@[legal_model] def statePowerOrganRefsBinding : LegalModel (List OrgRef) :=
  ⟨{ source := constitutionFamily.source .amended2018 2 "2" "人民行使国家权力的机关是全国人民代表大会和地方各级人民代表大会。"
     methods := [.literal,.systematic]
     conclusion := "本款所称人民行使国家权力的机关是全国人大和地方各级人大。"
     scopeNote := "机关相同与实际行权条件分开。"
     supporting := [⟨npcIdentity.reading.source,.relatedProvision,"全国人大身份。 "⟩,
      ⟨localCongressClass.reading.source,.relatedProvision,"地方人大类别。 "⟩] }, statePowerOrganRefs⟩

@[legal_model] def statePowerOrganRefsMapping : LegalModel.EnumerationMapping statePowerOrganRefsBinding :=
  { entries := [("全国人民代表大会",[.organization npcOrgId]),("地方各级人民代表大会",[.organizationType localCongressType])] }

/-! ## 第3条第3款：由人大产生、负责和受监督的机关类别 -/

@[legal_model] def congressAccountableClasses : List OrgType :=
  [stateAdministrativeType,supervisionType,peopleCourtType,peopleProcuratorateType]

@[legal_model] def congressAccountableClassesBinding : LegalModel (List OrgType) :=
  ⟨{ source := constitutionFamily.source .amended2018 3 "3" "国家行政机关、监察机关、审判机关、检察机关都由人民代表大会产生，对它负责，受它监督。"
     methods := [.literal,.systematic]
     conclusion := "四类机关由相应人大产生、对其负责、受其监督。"
     scopeNote := "不将负责、监督和具体任免权限混同；具体对应层级由有关条文及组织法律确定。" }, congressAccountableClasses⟩

@[legal_model] def congressAccountableClassesMapping : LegalModel.EnumerationMapping congressAccountableClassesBinding :=
  { entries := [("国家行政机关",[stateAdministrativeType]),("监察机关",[supervisionType]),
    ("审判机关",[peopleCourtType]),("检察机关",[peopleProcuratorateType])] }

/-! ## 第29条：国家的武装力量类别 -/

/-- 不把武装力量这一宪法概念等同于某一个具名组织或具体行动指令。 -/
@[legal_model] def armedForcesType : OrgType := ⟨"prc.armed_forces"⟩

@[legal_model] def armedForcesIdentity : LegalModel OrgType :=
  ⟨{ source := constitutionFamily.source .amended2018 29 "1" "中华人民共和国的武装力量属于人民。它的任务是巩固国防，抵抗侵略，保卫祖国，保卫人民的和平劳动，参加国家建设事业，努力为人民服务。"
     methods := [.literal]
     conclusion := "武装力量属于人民，是本条概括的组织类别。"
     scopeNote := "不从此条推出某具体单位、具体行动或个人权限。" }, armedForcesType⟩

@[legal_model, legal_organization] def armedForcesNames : IdentityNames armedForcesIdentity :=
  ⟨["中华人民共和国的武装力量","武装力量"], by decide, by decide, by decide, false, []⟩

example : statePowerOrganRefs.contains (.organization npcOrgId) = true := by decide
example : statePowerOrganRefs.contains (.organization stateCouncilOrgId) = false := by decide


/-! ## 第1、2、3条的基本原则
这些是宪法对国家性质、权力来源和组织制度的规范性表述，不把政治原则
变成自动裁判或直接的机关职权。具体组织权限和行使权利的法定程序须由
相应条文、配套法律以及外部事实另行证明。 -/

open CnLaw.LegalModel
open CnLaw.Objects (ObjectId PersonId PropertyAttribution PropertyCoordination)
open CnLaw.Semantics.Shared.LegalIdentityRelations (TemporalPersonStatus)
open CnLaw.Semantics.Shared.ActionVocabulary (Action TemporalAction)
open CnLaw.Semantics.Shared.PoliticalConcepts

open CnLaw.TemporalValidity (Day ProvisionWindow)

@[legal_auxiliary "选择已绑定的候选解释，不表示条文列举了两个制度名称"] inductive Article1ProtectionTarget where
  | socialistClass | chineseSystemAtDate
  deriving DecidableEq

formalized_article article1Formalization ai_review
  retained_from .enacted1982 where
  syntax_tree constitutionalStateNatureComponents
    source_reading (source_named stateNatureReading :=
      { source := editionFamily.source .amended2018 1 "1" "中华人民共和国是工人阶级领导的、以工农联盟为基础的人民民主专政的社会主义国家。"
        methods := [.literal]
        conclusion := "中华人民共和国是社会主义国家；其中的人民民主专政由工人阶级领导，以工农联盟为基础。"
        scopeNote := "工人阶级和工农联盟各有独立对象身份，不据本款认定参与者；本款不直接授予任何机关具体职权。" })
  :=
    let sentence : BoundSentenceSyntax constitutionalStateNatureComponents.model.Shape OrgId :=
      ⟨constitutionalStateNatureComponents.model, (·.subject.id)⟩
    withReview
      (| S
          | N
            | PROPN "中华人民共和国" =>
                (fun spelling =>
                  model_word root_field subject : TemporalOrganization := PRC =>
                      CnLaw.Syntax.classifiedComponent spelling "沿用中华人民共和国这一对象标识。本款不认定国家成立日期。" subject
                        .term [⟨"主体", "仅指共享的中华人民共和国组织身份，不据本款认定成立日期。"⟩])
          | V
            | AUX "是" =>
                (fun spelling =>
                  ClauseTree.word ⟨spelling, "relation", "把中华人民共和国归为国家，并由后续短语说明该国家的制度和性质。", (ReviewTypeBinding.organizationCategoryFrom constitutionalStateNatureComponents.model
                      (·.subject) ⟨``constitutionalStateNatureComponents.model.Shape.category, (·.category.id)⟩
                      constitutionalStateNatureComponents.category (fun _ => article1Formalization.retainedWindow)
                      stateNatureReading.retained article1Formalization.sourceWindow), [⟨"述谓", "给同一组织标记类别和性质，不表示两个机构相同，也不授予职权。"⟩], []⟩)
            | N
              | (withReview
                (| modifier
                    | N
                      | coordination
                        | (model_phrase leadershipRelation :
                            ((Time : Type) → constitutionalStateNatureComponents.model.Shape Time →
                              TemporalConcept ObjectId × TemporalAction × PoliticalSystemConcept) :=
                            (fun _ shape => (shape.workers, shape.leading, shape.regime)) =>
                          withReview
                            (| modifier
                                | (model_phrase workerClassKind : (ObjectId × Lean.Name) :=
                                    ((constitutionalStateNatureComponents.workers _root_.Unit).id, `socialClass) =>
                                  model_phrase workerClassRelation : (Lean.Name × ObjectId) :=
                                    (`belongsTo, (constitutionalStateNatureComponents.workers _root_.Unit).id) =>
                                  model_phrase workerClassAdmissibility : ((Time Identity : Type) →
                                      (Time → Identity → Lean.Name → Prop) →
                                      (Time → Identity → ObjectId → Prop) → Time → Identity → Prop) :=
                                    (fun Time _ hasKindAt belongsAt instant identity =>
                                      belongsAt instant identity (constitutionalStateNatureComponents.workers Time).id →
                                        hasKindAt instant identity constitutionalStateNatureComponents.workerPersonKind) =>
                                  model_phrase workerClassLiteral : ((Time Identity : Type) →
                                      (Time → Identity → Lean.Name → Prop) →
                                      (Time → Identity → CnLaw.Semantics.Shared.LegalIdentityRelations.PersonStatusKind → Prop) →
                                      (Time → Identity → ObjectId → Prop) → Time → Identity → Prop) :=
                                    (fun Time _ hasKindAt hasStatusAt belongsAt instant identity =>
                                      hasKindAt instant identity constitutionalStateNatureComponents.workerPersonKind →
                                      hasStatusAt instant identity constitutionalStateNatureComponents.workerStatus.id →
                                        belongsAt instant identity (constitutionalStateNatureComponents.workers Time).id) =>
                                  export_term workerClassTerm models [
                                    CnLaw.Syntax.Terminology.Offer.parallel ``constitutionalStateNatureComponents.workerClassKind
                                      .classification [``constitutionalStateNatureComponents.workers]
                                      "「阶级」判定对象类别为社会阶级。",
                                    CnLaw.Syntax.Terminology.Offer.parallel ``constitutionalStateNatureComponents.workerClassRelation
                                      .relation [``constitutionalStateNatureComponents.workers]
                                      "「阶级」引出人与阶级的归属关系，不认定具体成员。",
                                    CnLaw.Syntax.Terminology.Offer.parallel ``constitutionalStateNatureComponents.workerClassAdmissibility
                                      .admissibility [``constitutionalStateNatureComponents.workers,
                                        ``constitutionalStateNatureComponents.workerPersonKind]
                                      "该社会阶级的归属关系要求另一端为有据认定的人，不预设对象类型。",
                                    CnLaw.Syntax.Terminology.Offer.parallel ``constitutionalStateNatureComponents.workerClassLiteral
                                      .inference [``constitutionalStateNatureComponents.workerPersonKind,
                                        ``constitutionalStateNatureComponents.workerStatus, ``constitutionalStateNatureComponents.workers]
                                      "同一对象在同一时点既被认定为人、又具有工人身份，则按文义解释属于工人阶级。"] =>
                                    withReview
                                      (| N
                                          | (withReview
                                            (| modifier
                                                | NOUN "工" =>
                                                    (fun spelling =>
                                                      model_word workerStatus : TemporalPersonStatus := ⟨.worker, stateNatureReading.retained⟩ =>
                                                          ⟨spelling, "qualifier", "给出工人身份的限定，不仅凭该字断言任何人的身份。", .term workerStatus, [], []⟩)
                                                | NOUN "人" =>
                                                    (fun spelling =>
                                                      model_word workerPersonKind : Lean.Name := `person =>
                                                          ⟨spelling, "category", "给出文义判断中的人的类别条件。", .term workerPersonKind, [], []⟩)
                                            ) "「工人」作为定语，内部的「工」给出身份限定，「人」给出对象类别条件。")
                                          | NOUN "阶级" =>
                                              (fun spelling =>
                                                model_word root_time_field workers : ((Time : Type) → TemporalConcept ObjectId) :=
                                                    (fun _ => ⟨⟨"cn.constitution.workerClass"⟩, stateNatureReading.retained⟩) =>
                                                    ⟨spelling, "groupObject", "中心词「阶级」限定群体类别；此节点给出工人阶级的对象身份，不认定具体成员。", .term (workers _root_.Unit), [], []⟩)
                                      ) "「工人」修饰中心词「阶级」；四项判断互相补充，不是竞争解释。"
                                    (some ``constitutionalStateNatureComponents.workerClassLiteral))
                                | VERB "领导" =>
                                    (fun spelling =>
                                      model_word root_field leading : TemporalAction := ⟨.lingDao, stateNatureReading.retained⟩ =>
                                          CnLaw.Syntax.classifiedComponent spelling "工人阶级的领导动作；保留同一动作标识并绑定本款解释。" leading
                                            .term [⟨"动作范围", "限于工人阶级的领导，不直接认定某机关或个人有具体权限。"⟩])
                                | PART "的" =>
                                    (fun spelling =>
                                      (CnLaw.Syntax.NodeProjection.modification sentence `leadership (fun {Time} => constitutionalStateNatureComponents.leadershipRelation Time)).classifiedLeaf
                                          spelling "把工人阶级领导接到人民民主专政。" .fromSyntax [⟨"修饰范围", "直接限定政治制度；再由整个制度短语说明国家。"⟩])
                            ) "由「工人」限定「阶级」，「领导」及其后的「的」把领导关系接到人民民主专政。")
                        | PUNCT "、" =>
                            (fun spelling =>
                              (CnLaw.Syntax.NodeProjection.coordinationGroup (Rest := fun _ => []) sentence
                                  `coordination (fun {Time} => constitutionalStateNatureComponents.leadershipRelation Time)
                                  (fun {Time} => constitutionalStateNatureComponents.foundationRelation Time) (fun _ => ())).classifiedLeaf
                                  spelling "标记同一并列组；此处已识别的成员是领导性质和基础性质。" .fromSyntax
                                  [⟨"并列范围", "这一处的范围由句法节点确定；顿号本身不限制组的成员数，也不表示互为条件。"⟩])
                        | (model_phrase foundationRelation :
                            ((Time : Type) → constitutionalStateNatureComponents.model.Shape Time →
                              FoundationRelation PoliticalSystem (TemporalConcept ObjectId)) :=
                            (fun _ shape => ⟨shape.regime.id, shape.alliance⟩) =>
                          let foundation := CnLaw.Syntax.NodeProjection.field sentence `foundationIntro .modifier
                            (fun {Time} => constitutionalStateNatureComponents.foundationRelation Time)
                          withReview
                            (| modifier
                                | ADP "以" =>
                                    (fun spelling =>
                                      ClauseTree.projected foundation.leaf
                                          ⟨spelling, "relation", "引出「以……为基础」的关系，后接作为基础的对象。", .fromSyntax, [⟨"关系起点", "仅在「以……为基础」结构中引出作为基础的工农联盟。"⟩], []⟩)
                                | (export_term workerPeasantAllianceTerm models [CnLaw.Syntax.Terminology.Offer.simple ``constitutionalStateNatureComponents.alliance
                                    "联盟是独立对象；工人与农民限定其构成方向，不直接认定任何个人参与。"] =>
                                  withReview
                                    (| N
                                        | coordination
                                          | NOUN "工" =>
                                              (fun spelling =>
                                                ClauseTree.word (CnLaw.Syntax.classifiedComponent spelling "指工人，复用「工人阶级」中的同一个时变身份。"
                                                    constitutionalStateNatureComponents.workerStatus
                                                    .term [⟨"身份范围", "用于识别同一时点的工人候选，不直接认定联盟成员。"⟩]))
                                          | NOUN "农" =>
                                              (fun spelling =>
                                                model_word peasantStatus : TemporalPersonStatus := ⟨.peasant, stateNatureReading.retained⟩ =>
                                                    CnLaw.Syntax.classifiedComponent spelling "指农民，复用时变个人身份；本款不规定具体认定标准。" peasantStatus
                                                      .term [⟨"身份范围", "用于识别同一时点的农民候选，不直接认定联盟成员。"⟩])
                                        | NOUN "联盟" =>
                                            (fun spelling =>
                                              model_word root_time_field alliance : ((Time : Type) → TemporalConcept ObjectId) :=
                                                  (fun _ => ⟨⟨"cn.constitution.workerPeasantAlliance"⟩, stateNatureReading.retained⟩) =>
                                                  ⟨spelling, "groupObject", "标示工、农构成联盟；联盟实际成员不由这个词确定。", .term (alliance _root_.Unit),
                                                    [⟨"概念范围", "联盟的参与方与成员范围在「工农联盟」短语层核查。"⟩], []⟩)
                                    ) "「工农联盟」指一个联盟对象；「工」和「农」限定其构成方向。"
                                    (some ``constitutionalStateNatureComponents.alliance))
                                | VERB "为" =>
                                    (fun spelling =>
                                      ClauseTree.projected (foundation.atSlot `foundationLink).leaf
                                          ⟨spelling, "relation", "与「以」配对，连接工农联盟和基础限定。", .fromSyntax, [⟨"关系连接", "与「以」配对，把工农联盟接到基础限定，不是独立的等同判断。"⟩], []⟩)
                                | NOUN "基础" =>
                                    (fun spelling =>
                                      ClauseTree.word ⟨spelling, "qualifier", "限定工农联盟与人民民主专政的基础关系；按时点读取本款解释。", .term (⟨.foundation, stateNatureReading.retained⟩ : TemporalQualifier), [⟨"限定范围", "记录工农联盟是该政治制度的基础，不等于第二款所说的根本制度地位。"⟩], []⟩)
                                | PART "的" =>
                                    (fun spelling =>
                                      (CnLaw.Syntax.NodeProjection.modification sentence `foundation (fun {Time} => constitutionalStateNatureComponents.foundationRelation Time)).classifiedLeaf
                                          spelling "把工农联盟为基础接到人民民主专政。" .fromSyntax [⟨"修饰范围", "直接限定人民民主专政，不凭此确定任何人的参与。"⟩])
                            ) "「以……为基础」以工农联盟为宾语，整个短语限定人民民主专政。")
                      | NOUN "人民民主专政" =>
                          (fun spelling =>
                            export_term peoplesDemocraticDictatorshipTerm models [] =>
                                (model_word root_field regime : PoliticalSystemConcept := ⟨.peoplesDemocraticDictatorship, stateNatureReading.retained⟩ =>
                                CnLaw.Syntax.classifiedComponent spelling "对象类别是政治制度。" regime
                                .term [⟨"概念范围", "指人民民主专政这一政治制度，不从词项推出具体机关权限。"⟩]))
                    | PART "的" =>
                        (fun spelling =>
                          (CnLaw.Syntax.NodeProjection.modification sentence `politicalSystem
                              (Value := fun _ => PoliticalSystem) (·.regime.id)).classifiedFixedLeaf
                              spelling "把人民民主专政制度标记为同一国家的性质。" .fromSyntax [⟨"修饰范围", "只把人民民主专政这一制度归为同一国家的性质。"⟩])
                ) "带有两项限定的人民民主专政，经「的」修饰国家。")
              | (export_term socialistStateTerm models [] =>
                (| N
                    | NOUN "社会主义" =>
                        (fun spelling =>
                          export_term socialismTerm models [CnLaw.Syntax.Terminology.Offer.simple ``constitutionalStateNatureComponents.socialistClassification
                                      "用社会主义性质作制度归类条件，不由该条件推定任何具体制度在某时点实行。"] =>
                              model_phrase socialistClassification : IdeologicalSystemClass := socialistSystemClass =>
                              (model_word root_field ideology : IdeologyId := IdeologyId.socialism =>
                                ⟨spelling, "ideology", "此词项引用同一时变社会主义概念；具体含义按查询时点和法源取得。", .temporalConcept ideology, [⟨"概念范围", "在这里说明国家的社会主义性质；其具体含义按时点和法源核对。"⟩,
                                  ⟨"计数与指称", "别处可用「这种社会主义」区分主义类型。本处用它说明国家性质，原文没在数主义，也不据此断定有多少项制度。"⟩], []⟩))
                    | NOUN "国家" =>
                        (fun spelling =>
                          export_term stateTerm models [] =>
                                (model_word root_field category : OrganizationCategory := ⟨stateOrgType, stateNatureReading.retained.map fun reading => { reading with
                              conclusion := "本款把中华人民共和国表述为国家。"
                              scopeNote := "只解释本款的国家类别及其指向，不给出其他组织成为国家的判据，也不判断国际承认。" }⟩ =>
                              ⟨spelling, "organizationType", "「国家」是本款归类关系的类别端，不是另一个组织。", .term category, [⟨"类别范围", "本款只给该组织作明文归类；国家类别的含义可依法源和时点区分，本款不是其他组织的认定标准。"⟩], []⟩))
                ))
          | PUNCT "。"
      ) "整句确认中华人民共和国的国家类别与社会主义性质，并说明其政治制度。"
      (some ``constitutionalStateNatureComponents.model) (scope := [("主体与类别", "中华人民共和国是同一个共享对象，本款将它归为国家。"),
        ("领导与基础", "工人阶级领导与工农联盟为基础并列限定人民民主专政；整个制度短语再说明国家，不据本款认定个人参与。"),
        ("政治制度与主义", "人民民主专政是政治制度性质；社会主义是主义性质。概念身份与按时点所采的具体解释分开。"),
        ("时间与边界", "法律日历只用于选用留存的规范文本，不据日期补造具体时刻、国家成立日、成员名单或机关职权。")])

  | S fundamentalSystemComponents source
      ({ source := editionFamily.source .amended2018 1 "2" "社会主义制度是中华人民共和国的根本制度。"
         methods := [.literal]
         conclusion := "社会主义制度是中华人民共和国的根本制度。"
         scopeNote := "在同一时点核对同一个制度对象的分类和根本地位；两项判断均须有有效依据。不因此定义具体组织或制裁。" } : ConceptReading)
    | (export_term socialistSystemTerm models
        (fundamentalSystemComponents.socialismInterpretations.binaryOffers
          (formalized_node_id% fundamentalSystemComponents.socialismInterpretations)
          "按查询时点的社会主义性质逐个归类，不限于当时实行的那套制度。"
          "指当时实行且经核实符合社会主义与中国特色两项归类的制度。"
          "在相同事实和时点下，另一个有据归类为社会主义的制度，一般解释判纳入，限缩解释判不纳入。"
          (some partyLeadershipReading.retainedWindow)) =>
      model_phrase socialismInterpretations :
          (CnLaw.Syntax.NodeCompetition.Alternatives (CnLaw.Syntax.Terminology.Candidate Article1ProtectionTarget)) :=
          (CnLaw.Syntax.NodeCompetition.Alternatives.ofTerminology
            ⟨fundamentalSystemComponents.socialistSystemTerm,
              `article1SocialismGeneral, fun _ => .socialistClass⟩
            ⟨fundamentalSystemComponents.socialistSystemTerm,
              `article1SocialismAtDate, fun _ => .chineseSystemAtDate⟩)
          =>
        withReview
          (| N
              | NOUN "社会主义" =>
                  (fun spelling =>
                    use_term constitutionalStateNatureComponents.socialismTerm =>
                        ClauseTree.word ⟨spelling, "classificationCriterion", "词项表示时变概念对象；按实际时点另查既有通用解释，不把查询结果当作词项的类型。", (.temporalConcept constitutionalStateNatureComponents.ideology), [⟨"概念范围", "复用第一款的社会主义概念，作为判断具体制度的归类依据。"⟩], []⟩)
              | NOUN "制度" =>
                  (fun spelling =>
                    model_word root_field classification : IdeologicalSystemClass := socialistSystemClass
                        at_slot (⟨`fundamentalClass, .nominal⟩ : CnLaw.Syntax.Anchor)
                        exposes fundamentalSystemComponents.model.Shape.classification =>
                        ⟨spelling, "system", "具体制度是否符合条件，由「社会主义制度」短语的解释按时点核查。", (.term classification),
                        [⟨"概念范围", "此处保留归类条件；是否符合，要对具体对象核对。"⟩], []⟩)
          ) "「社会主义」在左侧限定所指的制度范围。"
        (some ``Article1ProtectionTarget.judgesObjectAt) (scope := [
          ("计数与指称", "原文未指定计数方式或项数，不标可数或不可数，也不从词法生成单复数。限缩解释所指的「当时实行的那一项」另由法源和语境确定。")]))
    | (withReview
      (| V
          | AUX "是" =>
              (fun spelling =>
                ClauseTree.word ⟨spelling, "relation", "针对同一个制度对象和同一个时点，核对所选解释的判断与根本地位记录是否一致。",
                    (.termWithExamples (fun (classified fundamental : Bool) => classified = fundamental) [
                    ⟨"若所选限缩解释确认当时实行的制度，首句成立时，这套制度具有根本地位。",
                    _, @fundamentalDatedObjectExample⟩,
                    ⟨"如果有据的解释在参考时点包括此前实行的一套制度，且该时点的首句判断成立，则该制度在参考时点具有根本地位；不表示追溯生效。",
                    _, @historicalChineseSystemIsFundamentalExample⟩]),
                    [⟨"述谓", "两边核对同一个制度对象，不把两个名词短语建成集合。"⟩], []⟩)
          | (withReview
            (| N
                | modifier
                  | PROPN "中华人民共和国" =>
                      (fun spelling =>
                        model_word root_field owner : TemporalOrganization := PRC =>
                                CnLaw.Syntax.classifiedComponent spelling "与第1款引用同一个共享国家对象。" owner
                            .term [⟨"主体", "只指拥有根本制度属性的共享中华人民共和国对象。"⟩])
                  | PART "的" =>
                      (fun spelling =>
                        ClauseTree.word ⟨spelling, "modification", "将根本制度属性归于中华人民共和国。", (.term (⟨PRC.id, fundamentalSystemComponents.model.expected⟩ : PropertyAttribution OrgId fundamentalSystemComponents.model.Shape)), [⟨"归属", "只把根本制度属性归给中华人民共和国，不在此处确定属性值。"⟩], []⟩)
                | (export_term fundamentalSystemTerm models [] =>
                  withReview
                    (| N
                        | ADJ "根本" =>
                            (fun spelling =>
                              model_word root_field role : SystemRole := SystemRole.fundamental as_value _systemRole =>
                                  ⟨spelling, "qualifier", "限定中华人民共和国的制度属性为根本地位；按时点读取首句解释。", (.term (⟨.fundamental, (Versioned.EditionCase.fromModel (family := editionFamily)
                                  article1Formalization.retainedEditions fundamentalSystemComponents.model).readings⟩ : TemporalQualifier)), [⟨"限定范围", "只限定中华人民共和国的制度属性具有根本地位，不给一般社会主义制度划分类别。"⟩], []⟩)
                        | NOUN "制度" =>
                            (fun spelling =>
                              ClauseTree.word ⟨spelling, "systemStatus", "核对具体制度对象相对于中华人民共和国的根本地位；原文未给项数。", (.term fundamentalSystemComponents.model.expected),
                                  [⟨"属性范围", "不能单从「制度」一词推定其值或成员数量。"⟩], []⟩)
                    ) "「根本制度」是按时点读取的制度地位。"
                    (scope := [("计数与指称", "原文没有指定项数。右侧核对同一制度对象在该时点的根本地位，不从词形推断数量。")]))
            ) "右侧所指是中华人民共和国的根本制度，不是一般的制度类别。"
            (some ``Facts.uniqueVerifiedValueAt))
      ) "述部把同一个制度对象的归类和它相对于中华人民共和国的根本地位联系起来。")
    | PUNCT "。"

  syntax_tree partyLeadershipComponents
    compose_model partyLeadershipStatement returns
      (TemporalProperty Day IdeologyId (DegreeAdverbKind × QualifierKind)
        (OrgId × Action) CnLaw.LawSource.SourceText)
      source_reading (source_named partyLeadershipReading :=
      {
        source := editionFamily.source .amended2018 1 "2" "中国共产党领导是中国特色社会主义最本质的特征。"
        methods := [.literal],conclusion := "中国共产党领导是中国特色社会主义最本质的特征。"
        scopeNote := "使用既有具名政治组织身份；不产生本条未具体列明的国家职权。" })
      from_nodes leader leading degree essence
      with_value {
        subject := .socialismWithChineseCharacteristics
        key := (degree.id, essence.id)
        value := (leader.id, leading.id)
        period :=
          let period := partyLeadershipReading.retainedWindow
          PropertyPeriod.ofDays period.begins (period.ending.map Prod.fst)
        basis := .interpreted partyLeadershipReading }
  retained_from .amended2018 :=
    let qualification : DegreeQualification :=
      ⟨⟨partyLeadershipStatement.expected.key.1, [partyLeadershipStatement.reading]⟩,
        ⟨partyLeadershipStatement.expected.key.2, [partyLeadershipStatement.reading]⟩⟩
    withReview
      (| S
          | (export_term communistPartyLeadershipTerm models [] =>
            (| N
                | PROPN "中国共产党" =>
                    (fun spelling =>
                      model_word leader : TemporalOrganization := CPC =>
                          CnLaw.Syntax.classifiedComponent spelling "领导动作的主体是同一个共享时变组织；其身份与时点事实分开。" leader
                            .term
                            [⟨"主体", "只认定这句所指的领导主体，不从条文新增的日期推定组织成立，也不据此推定组织类别或具体职权。"⟩])
                | VERB "领导" =>
                    (fun spelling =>
                      model_word leading : TemporalAction := ⟨.lingDao, [partyLeadershipReading]⟩ =>
                          ⟨spelling, "action", "党的领导动作，按该句法源核对解释；不推定具体职权。", (.term leading),
                            [⟨"动作范围", "指被第二句规定为最本质特征的党的领导，不推定某项具体职权。"⟩], []⟩)
            ))
          | (withReview
            (| V
                | AUX "是" =>
                    (fun spelling =>
                      ClauseTree.word ⟨spelling, "relation", "把中国共产党领导赋为该特征的值；本词项不承载整句的时效命题。", (.term (fun (feature : Option (OrgId × Action)) (leader : OrgId) (act : Action) =>
                          feature = some (leader, act))), [⟨"述谓", "把党的领导关系作为该主义的特征，不把主体等同于特征。"⟩], []⟩)
                | N
                  | NOUN "中国特色社会主义" =>
                      (fun spelling =>
                        export_term socialismWithChineseCharacteristicsTerm models [] =>
                            ClauseTree.word ⟨spelling, "referent", "与既有主义概念共用身份和解释；特征由同一时变对象按时点查询，不指某日实行的具体制度。", (.termAtType (fun Instant (readingsAt : Instant → IdeologyId → List ConceptReading)
                              (clock : CnLaw.TemporalValidity.EditionClock Instant) (instant : Instant) =>
                              (⟨partyLeadershipStatement.expected.subject, readingsAt instant partyLeadershipStatement.expected.subject,
                                [partyLeadershipStatement.expected.withLegalClock clock]⟩ :
                                TemporalObject Instant IdeologyId (DegreeAdverbKind × QualifierKind) (OrgId × Action)
                                  CnLaw.LawSource.SourceText))), [⟨"概念范围", "指时变中国特色社会主义这个主义概念，不指某时点实行的一项具体制度。"⟩], []⟩)
                  | (export_term mostEssentialFeatureTerm models [] =>
                    (| N
                        | modifier
                          | ADV "最" =>
                              (fun spelling =>
                                model_word degree : TemporalDegreeAdverb := ⟨.superlative, [partyLeadershipReading]⟩ =>
                                    ⟨spelling, "degreeAdverb", "最高程度副词，修饰本质性，不规定数值门槛或唯一最高项。", (.term degree), [⟨"程度范围", "只限定本质程度，不给出数值门槛，也不据此证明唯一。"⟩], []⟩)
                          | NOUN "本质" =>
                              (fun spelling =>
                                model_word essence : TemporalQualifier := ⟨.essential, [partyLeadershipReading]⟩ =>
                                    ⟨spelling, "qualifier", "本质性是对特征的定性限定；本句另由程度副词修饰它。", (.term essence), [⟨"限定范围", "限定特征是否本质；程度由「最」另行限定。"⟩], []⟩)
                          | PART "的" =>
                              (fun spelling =>
                                ClauseTree.word ⟨spelling, "modification", "把由最和本质组合成的限定接到特征上。", (.termAtType (fun Instant (clock : CnLaw.TemporalValidity.EditionClock Instant) =>
                                    (⟨partyLeadershipStatement.expected.withLegalClock clock, qualification⟩ :
                                      PropertyAttribution
                                        (TemporalProperty Instant IdeologyId (DegreeAdverbKind × QualifierKind) (OrgId × Action)
                                          CnLaw.LawSource.SourceText) DegreeQualification))), [⟨"修饰范围", "把「最本质」这一限定接到特征上，不改变主义对象的身份。"⟩], []⟩)
                        | NOUN "特征" =>
                            (fun spelling =>
                              ClauseTree.word ⟨spelling, "property", "中国特色社会主义的时变属性；限定为最本质，属性值为中国共产党领导。", (.termAtType (fun Instant (clock : CnLaw.TemporalValidity.EditionClock Instant) =>
                                  partyLeadershipStatement.expected.withLegalClock clock)), [⟨"属性范围", "只指中国特色社会主义在相应时点的最本质特征，不将党的领导等同于该主义。"⟩], []⟩)
                    ))
            ) "「是」连接左项与右项特征，不把组织本身等同于特征。")
          | PUNCT "。"
      ) "用「是」把中国共产党领导与中国特色社会主义的最本质特征相联系。"
      (some ``leadershipSentenceAt) (scope := [
        ("对象", "同一时变的中国特色社会主义概念，不要求输入某一具体制度。"),
        ("性质", "中国共产党领导这一属性值，受「最本质」限定；不推定具体职权。"),
        ("必要依据", "同款新增中句须在该时点有效；无有效属性记录不视为否定。")])

  syntax_tree fundamentalSystemProhibitionComponents
    source_reading (source_named systemProhibitionReading :=
      {
        source := editionFamily.source .amended2018 1 "2" "禁止任何组织或者个人破坏社会主义制度。"
        methods := [.literal],conclusion := "任何组织或者个人均不得破坏社会主义制度。"
        scopeNote := "是否构成具体破坏及法律责任须另依法源认定。"
        externalFacts := ["具体行为及适用法律的破坏行为认定。"] })
  :=
    -- AI：限缩解释依赖同款新增中句；这里仅核实语境，不把前句结论强加给末句。
    let context := (partyLeadershipReading.editionContext).admittedByRetained partyLeadershipComponentsHistory.rules
    let prohibitionScope (hasRestrictiveContext : Bool) : List ReviewScopeFacet := [
      ⟨"主体", "按所选主体解释核对行为时点的组织登记或个人国籍；一般读法不要求这两项。"⟩,
      ⟨"行为", "仅评价「破坏」；是否有具体破坏事实及法律责任须另核。"⟩,
      ⟨"制度范围", if hasRestrictiveContext then
          "一般解释复用款首对这个制度对象的归类。限缩解释另需同款新增中句、行为时点的实行依据和两项归类的证据。"
        else "与款首共用同一时点、同一对象的归类判断；本版没有登记限缩所需的同版语境。"⟩,
      ⟨"未核条件", "待核登记、国籍或制度证据不是已成立，也不推出许可。"⟩]
    let candidateProvisionId := fundamentalSystemProhibitionComponents.model.provision.registeredKey
    -- AI：每个词项声明自己的主体类别与身份条件；时点查验由共享模型负责。
    let organization : (OrgId ⊕ PersonId) → Prop := fun
      | .inl _ => True
      | .inr _ => False
    let person : (OrgId ⊕ PersonId) → Prop := fun
      | .inl _ => False
      | .inr _ => True
    let subjectMatches (kind : (OrgId ⊕ PersonId) → Prop) (identity : ActorIdentityScope)
        (facts : DatedActorObservation Int (OrgId × Action × IdeologicalSystemClass)
          CnLaw.LawSource.SourceText) : Prop :=
      kind facts.actor ∧ (facts.condition identity).establishedP
    let subjectReading (kind : (OrgId ⊕ PersonId) → Prop) (identity : ActorIdentityScope)
        (id conclusion note : String) :=
      let base := fundamentalSystemProhibitionComponents.model
      let restricted := identity.registrationIn.isSome || identity.nationalityOf.isSome
      unverifiedScopeReading
        { base.reading with
          conclusion := conclusion
          scopeNote := note
          scopeEffect := if restricted then some .restricted else base.reading.scopeEffect
          methods := if restricted then [.literal, .systematic] else base.reading.methods
          assumptions := ["竞合候选，未由有权解释确认；仅审查变化的这一维度。"] }
        id candidateProvisionId [.literal, .systematic]
        {
          kind := .statutoryText
          sourceTitle := "中华人民共和国宪法第1条第2款"
          scopeNote := "此处仅据条文提出竞争读法，不作为有权解释。" }
        (subjectMatches kind identity)
        (fun facts =>
          article1Formalization.retainedWindow.inForceAt facts.clock facts.instant ∧
          facts.event = (fundamentalSystemComponents.model.expected.owner.id,
            base.expected.action.id, fundamentalSystemComponents.model.expected.classification))
    let actorWord (text meaning : String) (kind : (OrgId ⊕ PersonId) → Prop)
        (alternatives : CnLaw.Syntax.NodeCompetition.Alternatives (String × ActorIdentityScope))
        (generalConclusion generalNote restrictedConclusion restrictedNote : String)
        (facets : List ReviewScopeFacet) :=
      ClauseTree.retainedCandidates
        (ClauseTree.word ⟨text, "subject", meaning,
          (.alternativePolymorphicTerm ``ActorIdentityScope.conditionAtInstant),
          facets, []⟩)
        (fun source facts => article1Formalization.sourceInForceAt facts.clock facts.instant source = true)
        (subjectReading kind alternatives.first.2 alternatives.first.1 generalConclusion generalNote)
        (subjectReading kind alternatives.second.2 alternatives.second.1 restrictedConclusion restrictedNote)
    withReview
      (| S
          | (withReview
            (| V
                | VERB "禁止" =>
                    (fun spelling =>
                      export_term prohibitionTerm models [] =>
                          (model_word root_field modality : CnLaw.NKind := .prohibition =>
                          ⟨spelling, "modality", "这条禁令属于中华人民共和国宪法；针对后述行为，不把中华人民共和国当作破坏行为的主体。",
                            (.term modality), (prohibitionScope true), []⟩).scopeInContext context (prohibitionScope false))
                | N
                  | DET "任何" =>
                      (fun spelling =>
                        model_word root_field subjectQuantifier : ScopeQuantifier := .universal =>
                            ⟨spelling, "quantifier", "Lean 以 ∀ 量化满足所选条件的每个具体组织或个人；该禁止属于中华人民共和国宪法，不预先选定制度的指称范围。",
                              (.term (subjectQuantifier.holds (α := (OrgId ⊕ PersonId)))),
                              [⟨"量化", "逐一覆盖该解释下的具体组织或个人，而不是只比较两个主体类别。"⟩,
                              ⟨"条件", "限缩时核对行为时点的组织登记或个人国籍；未核事实保留为具体条件。"⟩], []⟩)
                  | (model_phrase subjectDisjunction :
                      (Option Bool → Option Bool → Option Bool) :=
                      CnLaw.Interpretation.NodeObservation.orKnown =>
                    CnLaw.Syntax.ClauseTree.describe
                      (| coordination
                          | NOUN "组织" =>
                              (fun spelling =>
                                export_term organizationTerm models
                                    (fundamentalSystemProhibitionComponents.organizationInterpretations.binaryOffers (formalized_node_id% fundamentalSystemProhibitionComponents.organizationInterpretations)
                                      "所有组织，不以在中国注册为前提。" "在中国注册的组织，按行为时点核对登记。"
                                      "一个有据查明但未在中国注册的组织落入一般解释，不落入限缩解释。") =>
                                    (model_phrase organizationInterpretations :
                                      (CnLaw.Syntax.NodeCompetition.Alternatives (String × ActorIdentityScope)) :=
                                      (CnLaw.Syntax.NodeCompetition.Alternatives.named
                                        ("art1.2.organization.all", {})
                                        ("art1.2.organization.china-registered", { registrationIn := some PRC.id }))
                                      =>
                                    actorWord spelling "一种主体类别，不是某个具名组织。" organization organizationInterpretations
                                      "所有组织" "不以在中国注册为主体条件。" "在中国注册的组织"
                                      "按行为时点核对在中国的登记。找不到该时点的依据不等于未注册；登记不直接决定管辖权。"
                                      [⟨"主体类别", "指禁令中的组织主体；是否要求中国登记由所选候选解释决定。"⟩]))
                          | CCONJ "或者" =>
                              (fun spelling =>
                                CnLaw.Syntax.ClauseTree.word ⟨spelling, "coordination", "任一主体类别即落入范围，不要求同时属于两类。", .term (organization, person), [⟨"并列范围", "组织或个人满足其一即可进入对应主体范围，不要求兼具两类身份。"⟩], []⟩)
                          | NOUN "个人" =>
                              (fun spelling =>
                                export_term personTerm models
                                    (fundamentalSystemProhibitionComponents.personInterpretations.binaryOffers (formalized_node_id% fundamentalSystemProhibitionComponents.personInterpretations)
                                      "所有个人，不以中国国籍为前提。" "具有中国国籍的个人，按行为时点核对国籍。"
                                      "一个有据查明不具有中国国籍的个人落入一般解释，不落入限缩解释。") =>
                                    (model_phrase personInterpretations :
                                      (CnLaw.Syntax.NodeCompetition.Alternatives (String × ActorIdentityScope)) :=
                                      (CnLaw.Syntax.NodeCompetition.Alternatives.named
                                        ("art1.2.person.all", {})
                                        ("art1.2.person.chinese-nationality", { nationalityOf := some PRC.id }))
                                      =>
                                    actorWord spelling "与组织并列的主体类别。" person personInterpretations
                                      "所有个人" "不要求中国国籍；也不单凭本款判断个案管辖。" "具有中国国籍的个人"
                                      "按行为时点核对中国国籍。没有该时点的依据时保留条件，不按无国籍处理；候选未采纳。"
                                      [⟨"主体类别", "指禁令中的个人主体；是否要求中国国籍由所选候选解释决定。"⟩]))
                      )
                      "「或者」把组织与个人连接为可分别满足的主体分支。")
                | (withReview
                  (| V
                      | VERB "破坏" =>
                          (fun spelling =>
                            export_term destructionTerm models [] =>
                                (model_word root_field action : TemporalAction := ⟨.poHuai, systemProhibitionReading.retained⟩ as_value act =>
                                ⟨spelling, "action", "禁令所指的动作；按时点和法源查询解释，具体事实是否构成破坏须另核。",
                                  (.term act), [⟨"动作范围", "只指禁令中的破坏动作，个案是否构成破坏另须核对。"⟩], []⟩))
                      | (use_term fundamentalSystemComponents.socialistSystemTerm =>
                        withReview
                          (| N
                              | NOUN "社会主义" =>
                                  (fun spelling =>
                                    use_term constitutionalStateNatureComponents.socialismTerm =>
                                        ClauseTree.word ⟨spelling, "classificationCriterion", "和首句复用同一时点的社会主义含义；不因处于末句而另造认识标准。", (.temporalConcept constitutionalStateNatureComponents.ideology), [⟨"概念范围", "复用首句的时变社会主义概念，不单凭该词项确定禁令客体。"⟩], []⟩)
                              | NOUN "制度" =>
                                  (fun spelling =>
                                    (
                                        let targetScope (reading : Article1ProtectionTarget)
                                            (q : ObjectClassificationQuery Int IdeologyId PoliticalSystemId OrgId SystemRole
                                              SystemClassification) : Prop :=
                                          article1Formalization.retainedWindow.inForceAt q.clock q.instant ∧
                                          reading.judgesObjectAt q true

                                        ClauseTree.retainedCitingCandidates ⟨`citedSystem, .nominal⟩
                                          ⟨spelling, "system", "一般解释复用首句对该制度对象的时点判断；限缩解释另核是否为当时的中国特色社会主义制度。",
                                           (.alternativePolymorphicTerm ``Article1ProtectionTarget.judgesObjectAt),
                                           [⟨"客体范围", "一般解释复用首句对同一制度对象的判断；限缩解释须有同版第二句的依据。"⟩], []⟩
                                          (fun source facts => article1Formalization.sourceInForceAt facts.clock facts.instant source = true)
                                          fundamentalSystemComponents.classificationRef.resolve?
                                          (unverifiedRangeReading
                                            { fundamentalSystemProhibitionComponents.model.reading with
                                              conclusion := "按一般解释判为社会主义制度的任何对象"
                                              scopeNote := "沿用首句同一个按时点选择的社会主义解释和归类判据；每个选择单独判断，不限定为中国当时的一项制度。"
                                              assumptions := ["竞争解释，未由有权解释确认；只改变行为对象的指代。"] }
                                            "art1.2.system.general" candidateProvisionId "中华人民共和国宪法第1条第2款" [.literal, .systematic]
                                            (targetScope (fundamentalSystemComponents.socialismInterpretations.first.bind
                                              fundamentalSystemProhibitionComponents.model.reading).expected))
                                          (unverifiedRangeReading
                                            { fundamentalSystemProhibitionComponents.model.reading with
                                              conclusion := "行为时点的中国特色社会主义制度"
                                              scopeNote := "把同款2018年新增中句作为此限缩读法的体系解释依据，不表示中句已明定限缩。须另证行为时点实行的制度及两项归类。"
                                              assumptions := ["竞争解释，未由有权解释确认；只改变行为对象的指代。"]
                                              methods := [.systematic]
                                              scopeEffect := some .restricted
                                              supporting := [⟨(partyLeadershipReading.editionContext).source, .relatedProvision,
                                                "2018年新增中句提供同款解释语境；不独立证明末句应当限缩。"⟩] }
                                            "art1.2.system.chinese-characteristics-at-date" candidateProvisionId "中华人民共和国宪法第1条第2款" [.systematic]
                                            (targetScope (fundamentalSystemComponents.socialismInterpretations.second.bind
                                              fundamentalSystemProhibitionComponents.model.reading).expected)) (context := context) (withoutContext := fun c => { c with
                                            explanation := "直接复用款首对同一时点该制度对象的归类；本版不登记依赖以后法源的限缩解释。"
                                            scopeFacets := [⟨"客体范围", "只使用与款首共用的对象归类；本版不登记需由后版第二句支持的限缩解释。"⟩]
                                            value := (.polymorphicTerm ``Article1ProtectionTarget.judgesObjectAt) })))
                          ) "「社会主义制度」整体是「破坏」的宾语；这一句法关系本身不决定它指哪些制度。")
                  ) "「破坏」及其宾语构成被禁止的行为；不在这一层判定什么实际行为构成破坏。")
            ) "「禁止」作用于其后的行为描述，不是在枚举两类主体的处罚。")
          | PUNCT "。" =>
              (fun text => (ClauseTree.writtenToken .PUNCT text).scopeInContext
                context (prohibitionScope false))
      ) "整句禁止所述主体破坏所指的社会主义制度；主体条件与制度范围可以分别解释。"
      (some ``prohibitionSentenceAt) (scope := (prohibitionScope true |>.map fun facet => (facet.label, facet.description)))

  syntax_context {

    /-- AI: Both actual interpretations ask about the same identified object.
    The narrower reading needs a dated, verified designation and both positive
    classifications; it never infers exclusion from missing evidence. -/
    @[legal_auxiliary "AI：首末两句共用逐个制度对象的、有据的解释判断"]
    def Article1ProtectionTarget.judgesObjectAt (reading : Article1ProtectionTarget)
        (q : ObjectClassificationQuery Instant IdeologyId PoliticalSystemId OrgId SystemRole
          SystemClassification) (answer : Bool) : Prop :=
      let classifies := fun key => q.classification.judgesObjectAt q.observed key
        (q.selectedAt key) (fun _ selected => selected.criterion) q.instant
      match reading with
      | .socialistClass =>
          classifies fundamentalSystemComponents.model.expected.classification.requiredProperty q.object answer
      | .chineseSystemAtDate =>
          (partyLeadershipReading.retainedWindow).inForceAt q.clock q.instant ∧
          q.observed q.instant q.object ∧
          ∃ actual : PoliticalSystemId,
            Facts.uniqueVerifiedValueAt q.facts q.classification.sourceValid
              fundamentalSystemComponents.model.expected.owner.id .inUse q.instant = some actual ∧
            classifies fundamentalSystemComponents.model.expected.classification.requiredProperty actual true ∧
            classifies .socialismWithChineseCharacteristics actual true ∧
            (q.object = actual ↔ answer = true)

    theorem Article1ProtectionTarget.judgesObjectAt_unique (reading : Article1ProtectionTarget)
        (q : ObjectClassificationQuery Instant IdeologyId PoliticalSystemId OrgId SystemRole
          SystemClassification) {a b : Bool}
        (left : reading.judgesObjectAt q a) (right : reading.judgesObjectAt q b) : a = b := by
      cases reading with
      | socialistClass =>
        exact q.classification.judgesObjectAt_unique _ _ _ _ _ _ left right
      | chineseSystemAtDate =>
        obtain ⟨_, _, l, hl, _, _, el⟩ := left
        obtain ⟨_, _, r, hr, _, _, er⟩ := right
        cases Option.some.inj (hl.symm.trans hr)
        cases a <;> cases b <;> simp_all

    private def fundamentalAgreementAt
        (reading : Article1ProtectionTarget)
        (q : ObjectClassificationQuery Instant IdeologyId PoliticalSystemId OrgId SystemRole
          SystemClassification)
        (recorded : Facts Instant (PoliticalSystemId × OrgId) SystemRole Bool)
        (answer : Bool) : Prop :=
      article1Formalization.retainedWindow.inForceAt q.clock q.instant ∧
        reading.judgesObjectAt q answer ∧
        Facts.uniqueVerifiedValueAt recorded q.classification.sourceValid
          (q.object, fundamentalSystemComponents.model.expected.owner.id)
          fundamentalSystemComponents.model.expected.role q.instant = some answer

    @[legal_auxiliary "AI：若限缩解释有据且首句成立，所指制度在同一时点有根本地位"]
    private theorem fundamentalDatedObjectExample
        (q : ObjectClassificationQuery Instant IdeologyId PoliticalSystemId OrgId SystemRole
          SystemClassification)
        (recorded : Facts Instant (PoliticalSystemId × OrgId) SystemRole Bool)
        (claim : fundamentalAgreementAt .chineseSystemAtDate q recorded true) :
        Facts.uniqueVerifiedValueAt recorded q.classification.sourceValid
          (q.object, fundamentalSystemComponents.model.expected.owner.id)
          fundamentalSystemComponents.model.expected.role q.instant = some true :=
      claim.2.2

    @[legal_auxiliary "AI：参考时点的解释与过去的实施依据不混为法律的追溯效力"]
    private theorem historicalChineseSystemIsFundamentalExample [LT Instant]
        (reference prior : ObjectClassificationQuery Instant IdeologyId PoliticalSystemId OrgId
          SystemRole SystemClassification)
        (recorded : Facts Instant (PoliticalSystemId × OrgId) SystemRole Bool)
        (earlier : prior.instant < reference.instant) (sameObject : prior.object = reference.object)
        (priorApplicable : Article1ProtectionTarget.chineseSystemAtDate.judgesObjectAt prior true)
        (referenceClaim : fundamentalAgreementAt .socialistClass reference recorded true) :
        Facts.uniqueVerifiedValueAt recorded reference.classification.sourceValid
          (prior.object, fundamentalSystemComponents.model.expected.owner.id)
          fundamentalSystemComponents.model.expected.role reference.instant = some true := by
      rw [sameObject]
      exact referenceClaim.2.2

    @[legal_auxiliary "AI：仅组合末句明示的主体、行为、目标对象、解释及效力"]
    def prohibitionSentenceAt (reading : Article1ProtectionTarget)
        (q : ObjectClassificationQuery Instant IdeologyId PoliticalSystemId OrgId SystemRole
          SystemClassification)
        (scope : ActorIdentityScope) (registration : Instant → OrganizationRegistration)
        (nationality : Instant → Nationality)
        (prohibited : Instant → (OrgId ⊕ PersonId) → Action → PoliticalSystemId → Prop) : Prop :=
      let rule := fundamentalSystemProhibitionComponents.model.expected
      match rule.modality with
      | .prohibition =>
          article1Formalization.retainedWindow.inForceAt q.clock q.instant ∧
            reading.judgesObjectAt q true ∧
            rule.subjectQuantifier.holds (scope.eligible (registration q.instant) (nationality q.instant))
              (fun actor => prohibited q.instant actor rule.action.id q.object)
      | _ => False

    /-- AI：事实按查询时点核对；只有按法律日记载的法源及属性生效边界通过时钟换算。 -/
    @[legal_auxiliary "AI：第二句的时点查询复用同一属性记录和已绑定的法源"]
    def leadershipSentenceAt (clock : CnLaw.TemporalValidity.EditionClock Instant)
        (evidenceAt : Instant → ReadingEvidence IdeologyId) (instant : Instant) : Prop :=
      partyLeadershipStatement.expected.recordedAtWithLegalClock
        (evidenceAt instant).validity clock instant



  }

@[legal_auxiliary "AI：核对同一对象、同一时点的社会主义解释与根本地位记录"]
def fundamentalSentenceAt (interpretation : Lean.Name)
    (q : ObjectClassificationQuery Instant IdeologyId PoliticalSystemId OrgId SystemRole
      SystemClassification)
    (recorded : Facts Instant (PoliticalSystemId × OrgId) SystemRole Bool)
    (answer : Bool) : Option Prop := do
  let candidate ← fundamentalSystemComponents.socialismInterpretations.find? interpretation
  pure (fundamentalAgreementAt (candidate.bind fundamentalSystemComponents.model.reading).expected
    q recorded answer)

/-- AI: Both actual answers are individually established at the same instant.
    An unknown verdict cannot witness disagreement. -/
theorem socialistSystemReadingsDiffer
    (q : ObjectClassificationQuery Instant IdeologyId PoliticalSystemId OrgId SystemRole SystemClassification)
    (general : Article1ProtectionTarget.socialistClass.judgesObjectAt q true)
    (limited : Article1ProtectionTarget.chineseSystemAtDate.judgesObjectAt q false) :
    Article1ProtectionTarget.socialistClass.judgesObjectAt q true ∧
      ¬ Article1ProtectionTarget.chineseSystemAtDate.judgesObjectAt q true :=
  ⟨general, fun h => Bool.noConfusion
    (Article1ProtectionTarget.chineseSystemAtDate.judgesObjectAt_unique q limited h)⟩

namespace Article1NodeEvidence
open CnLaw.Syntax

private abbrev ActorCase := (OrgId ⊕ PersonId) × IdentityHistory Bool CnLaw.LawSource.SourceText

private def organizationCase : ActorCase :=
  let org : OrgId := ⟨"synthetic-organisation"⟩
  ⟨.inl org, ⟨[], [⟨org, PRC.id, false, ⟨id⟩, .recorded systemProhibitionReading.source⟩]⟩⟩

private def personCase : ActorCase :=
  let person : PersonId := ⟨"synthetic-person"⟩
  ⟨.inr person, ⟨[⟨person, PRC.id, false, ⟨id⟩, .recorded systemProhibitionReading.source⟩], []⟩⟩

private def actorCondition (scope : ActorIdentityScope) (facts : ActorCase) (instant : Bool) :=
  scope.conditionAtInstant facts.2 (fun _ _ => false) instant facts.1

private def observedActor (scope : ActorIdentityScope) (facts : ActorCase) (instant : Bool) : Option Bool :=
  match actorCondition scope facts instant with
  | .established => some true
  | .excluded => some false
  | .requires _ => none

private def sameActorDomain (organization : Bool) (facts : ActorCase) (instant : Bool) : Prop :=
  (match facts.1 with | .inl _ => true | .inr _ => false) = organization ∧
  article1Formalization.retainedWindow.inForceAt ⟨fun _ => 20180312⟩ instant

private def actorAlternatives (organization : Bool)
    (alternatives : NodeCompetition.Alternatives (String × ActorIdentityScope)) :
    Array (NodeCompetition.Candidate ActorCase Bool Bool) :=
  let observe (choice : String × ActorIdentityScope) : NodeCompetition.Candidate ActorCase Bool Bool :=
    ⟨alternatives.key choice, sameActorDomain organization,
      fun facts instant answer => observedActor choice.2 facts instant = some answer,
      fun _ _ _ _ left right => Option.some.inj (left.symm.trans right)⟩
  #[observe alternatives.first, observe alternatives.second]

private abbrev orgChoices := fundamentalSystemProhibitionComponents.organizationInterpretations
private abbrev personChoices := fundamentalSystemProhibitionComponents.personInterpretations

end Article1NodeEvidence

open Article1NodeEvidence in
/-- AI：同一组织、同一时点，有明确的否定登记记录。一般解释纳入，限缩解释排除。 -/
theorem organizationReadingsDiffer :
    actorCondition orgChoices.first.2 organizationCase true = .established ∧
    actorCondition orgChoices.second.2 organizationCase true = .excluded :=
  ⟨rfl, rfl⟩

open Article1NodeEvidence in
/-- AI：同一个人、同一时点，有明确的否定国籍记录。一般解释纳入，限缩解释排除。 -/
theorem personReadingsDiffer :
    actorCondition personChoices.first.2 personCase true = .established ∧
    actorCondition personChoices.second.2 personCase true = .excluded :=
  ⟨rfl, rfl⟩

namespace Article1NodeEvidence
open CnLaw.Syntax

open CnLaw.Interpretation.NodeObservation

private def organizationDifference :
    ApplicableDifferenceAt (sameActorDomain true)
      (observedActor orgChoices.first.2) (observedActor orgChoices.second.2) organizationCase true :=
  ⟨⟨rfl, rfl⟩, ⟨true, false, rfl, rfl, by decide⟩⟩

private def personDifference :
    ApplicableDifferenceAt (sameActorDomain false)
      (observedActor personChoices.first.2) (observedActor personChoices.second.2) personCase true :=
  ⟨⟨rfl, rfl⟩, ⟨true, false, rfl, rfl, by decide⟩⟩

@[node_competition_report, legal_auxiliary "AI: proof coverage for the organization syntax node"]
def organizationNodeCompetition : NodeCompetition.Report :=
  node_competition% fundamentalSystemProhibitionComponents.organizationInterpretations
    with (actorAlternatives true orgChoices) using
    #[⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide,
      ⟨organizationCase, true, organizationDifference.difference.left, organizationDifference.difference.right,
        organizationDifference.applicable, organizationDifference.applicable,
        organizationDifference.difference.beforeKnown, organizationDifference.difference.afterKnown,
        organizationDifference.difference.different⟩⟩]

@[node_competition_report, legal_auxiliary "AI: proof coverage for the person syntax node"]
def personNodeCompetition : NodeCompetition.Report :=
  node_competition% fundamentalSystemProhibitionComponents.personInterpretations
    with (actorAlternatives false personChoices) using
    #[⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide,
      ⟨personCase, true, personDifference.difference.left, personDifference.difference.right,
        personDifference.applicable, personDifference.applicable,
        personDifference.difference.beforeKnown, personDifference.difference.afterKnown,
        personDifference.difference.different⟩⟩]

private def selectedSubject (organization : Bool) (sibling : ActorIdentityScope)
    (facts : ActorCase) (instant value : Bool) : Option Bool :=
  let isOrg := match facts.1 with | .inl _ => true | .inr _ => false
  let join := fundamentalSystemProhibitionComponents.subjectDisjunction
  if organization then
    join (if isOrg then some value else some false)
      (if isOrg then some false else observedActor sibling facts instant)
  else
    join (if isOrg then observedActor sibling facts instant else some false)
      (if isOrg then some false else some value)

/-- AI: Vary only the organizational interpretation. This concerns eligibility
under the coordinated subject phrase, not the legality of the complete act. -/
@[legal_auxiliary "AI: the organization witness changes the coordinated subject judgment"]
def organizationSubjectImpact :=
  organizationDifference.through (selectedSubject true personChoices.first.2)
    (parentScope := sameActorDomain true) id (left := true) (right := false) rfl rfl (by decide)

/-- AI: Vary only the individual interpretation, keeping the sibling reading fixed. -/
@[legal_auxiliary "AI: the person witness changes the coordinated subject judgment"]
def personSubjectImpact :=
  personDifference.through (selectedSubject false orgChoices.first.2)
    (parentScope := sameActorDomain false) id (left := true) (right := false) rfl rfl (by decide)

-- AI: Synthetic facts distinguish the two actual generated interpretations.
private def current : PoliticalSystemId := ⟨"synthetic-current"⟩
private def other : PoliticalSystemId := ⟨"synthetic-other"⟩
private def meaning := fundamentalSystemComponents.model.reading
private def criteria (key : IdeologyId) (r : ConceptReading) : SystemClassification r :=
  ⟨⟨r, fun object =>
    if key == .socialism then object = current ∨ object = other else object = current⟩⟩

private abbrev Query :=
  ObjectClassificationQuery Bool IdeologyId PoliticalSystemId OrgId SystemRole SystemClassification

private def query (records : Facts Bool OrgId SystemRole PoliticalSystemId) (now : Bool) : Query where
  instant := now
  clock := ⟨fun t => if t then 20180311 else 20180310⟩
  object := other
  classification :=
    ⟨fun _ _ => [meaning], fun _ key r => [criteria key r], fun _ _ => true⟩
  observed := fun _ _ => True
  selectedAt := fun key _ => some ⟨meaning, criteria key meaning⟩
  facts := records

private def inUse : Facts Bool OrgId SystemRole PoliticalSystemId :=
  [⟨fundamentalSystemComponents.model.expected.owner.id, .inUse, current, ⟨id⟩, .recorded meaning.source⟩]

private theorem classificationKnown (key : IdeologyId) (object : PoliticalSystemId)
    (expected : (criteria key meaning).criterion.expected object) :
    (query inUse true).classification.judgesObjectAt (query inUse true).observed key
      ((query inUse true).selectedAt key) (fun _ selected => selected.criterion) true object true := by
  refine ⟨trivial, ⟨meaning, criteria key meaning⟩, rfl, List.Mem.head _, List.Mem.head _, rfl, ?_⟩
  exact ⟨fun _ => rfl, fun _ => expected⟩

private theorem generalKnown :
    Article1ProtectionTarget.socialistClass.judgesObjectAt (query inUse true) true :=
  classificationKnown .socialism other (Or.inr rfl)

private theorem restrictedKnown :
    Article1ProtectionTarget.chineseSystemAtDate.judgesObjectAt (query inUse true) false :=
  ⟨rfl, trivial, current, by decide,
    classificationKnown .socialism current (Or.inl rfl),
    classificationKnown .socialismWithChineseCharacteristics current rfl, by decide⟩

private abbrev socialismCandidates := fundamentalSystemComponents.socialismInterpretations

private def observe (candidate : CnLaw.Syntax.Terminology.Candidate Article1ProtectionTarget)
    (q : Query) (instant answer : Bool) : Prop :=
  (candidate.bind fundamentalSystemComponents.model.reading).expected.judgesObjectAt { q with instant } answer

private theorem observeUnique (candidate : CnLaw.Syntax.Terminology.Candidate Article1ProtectionTarget)
    (q : Query) (instant a b : Bool)
    (left : observe candidate q instant a) (right : observe candidate q instant b) : a = b :=
  (candidate.bind fundamentalSystemComponents.model.reading).expected.judgesObjectAt_unique
    { q with instant } left right

private def broadApplies (q : Query) (instant : Bool) : Prop :=
  article1Formalization.retainedWindow.inForceAt q.clock instant

private def narrowApplies (q : Query) (instant : Bool) : Prop :=
  broadApplies q instant ∧ article1Formalization.sourceInForceAt q.clock instant
    partyLeadershipStatement.reading.source = true

private def alternatives : Array (NodeCompetition.Candidate Query Bool Bool) :=
  #[⟨socialismCandidates.first.key, broadApplies,
      observe socialismCandidates.first, observeUnique socialismCandidates.first⟩,
    ⟨socialismCandidates.second.key, narrowApplies,
      observe socialismCandidates.second, observeUnique socialismCandidates.second⟩]

private theorem provedDifference :
    ∃ facts instant before after, broadApplies facts instant ∧ narrowApplies facts instant ∧
      observe socialismCandidates.first facts instant before ∧
      observe socialismCandidates.second facts instant after ∧ before ≠ after :=
  ⟨query inUse true, true, true, false, rfl, ⟨rfl, rfl⟩, generalKnown, restrictedKnown, by decide⟩

@[node_competition_report, legal_auxiliary "AI: proof coverage at the generated socialism phrase"]
def socialismNodeCompetition : NodeCompetition.Report :=
  node_competition% fundamentalSystemComponents.socialismInterpretations with alternatives using
    #[⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide, provedDifference⟩]

end Article1NodeEvidence

@[legal_model] def communistPartyIdentity : LegalModel OrgId :=
  ⟨partyLeadershipStatement.reading, cpcOrgId⟩

@[legal_model, legal_organization] def communistPartyNames : IdentityNames communistPartyIdentity :=
  ⟨["中国共产党"], by decide, by decide, by decide, false, []⟩

/-! ### 第1条第2款：同一制度的根本地位、领导特征与禁止破坏 -/

/-! AI: Legacy values still consumed by Articles 2 and 3. Article 1 does not
construct these lists. Remove the type after migrating both remaining consumers. -/
@[legal_model, legal_non_action] inductive StatePrinciple where
  | allPowerToPeople | democraticCentralism
  | centralUnifiedLeadership | localInitiative | localEnthusiasm
  deriving DecidableEq

@[legal_model] def popularSovereigntyPrinciple : LegalModel (List StatePrinciple) :=
  ⟨{ source := constitutionFamily.source .amended2018 2 "1" "中华人民共和国的一切权力属于人民。"
     methods := [.literal],conclusion := "中华人民共和国的一切权力属于人民。"
     scopeNote := "权力来源原则，并未列举直接行权方式。" },[.allPowerToPeople]⟩

@[legal_model] def popularSovereigntyMapping : EnumerationMapping popularSovereigntyPrinciple :=
  { entries := [("中华人民共和国的一切权力属于人民",[.allPowerToPeople])] }

@[norm_projection] def popularSovereigntyProjection : EnumerationProjection popularSovereigntyPrinciple :=
  { relation := .purpose,actor := "中华人民共和国",prerequisites := []
    decode := fun text => popularSovereigntyMapping.decode ("中华人民共和国的" ++ text) }

@[norm_projection] def statePowerOrganRefsProjection : EnumerationProjection statePowerOrganRefsBinding :=
  { relation := .authority,focus := .subject "行使国家权力",prerequisites := [],auditModelOmissions := true
    decode := decodeCoveredClauses "和" statePowerOrganRefsMapping.decode }

/-- 第2条第二款在同一权力来源下分别明确全国人大和地方各级人大。 -/
@[legal_model] def statePowerExercise : LegalModel (List (OrgRef × Action)) :=
  ⟨statePowerOrganRefsBinding.reading,statePowerOrganRefs.map (fun ref => (ref,.exerciseAuthority))⟩

@[legal_model] def statePowerExerciseMapping : EnumerationMapping statePowerExercise :=
  { entries := [("人民行使国家权力的机关是全国人民代表大会和地方各级人民代表大会",
      [(.organization npcOrgId,.exerciseAuthority),(.organizationType localCongressType,.exerciseAuthority)])]
    termsPresent := by simp }

@[legal_model, legal_organization_use] def statePowerExerciseRefs : OrganizationReferences statePowerExerciseMapping :=
  ⟨fun (ref,_) => some ref⟩

@[norm_projection] def statePowerExerciseProjection : EnumerationProjection statePowerExercise :=
  { relation := .authority,focus := .subject "行使国家权力",prerequisites := [],auditModelOmissions := true
    decode := fun text => do
      let actors ← statePowerOrganRefsProjection.decode text
      return actors.map (fun ref => (ref,.exerciseAuthority)) }

@[legal_model, legal_non_action] inductive PublicManagementMatter where
  | stateAffairs | economyCulture | socialAffairs
  deriving DecidableEq

/-- 第2条第三款的管理须依法律规定，通过各种法定途径和形式。
不能从权力属于人民的原则直接推定某个事实上的管理行为已获授权。 -/
@[legal_model] def publicManagementPermitted (_ : PublicManagementMatter) (legalBasis : FactStatus) := legalBasis

@[legal_model] def publicManagementPermittedBinding : LegalModel (PublicManagementMatter → FactStatus → FactStatus) :=
  ⟨{ source := constitutionFamily.source .amended2018 2 "3" "人民依照法律规定，通过各种途径和形式，管理国家事务，管理经济和文化事业，管理社会事务。"
     methods := [.literal],conclusion := "人民通过依法规定的各种途径和形式管理国家、经济文化和社会事务。"
     scopeNote := "本款不闭合具体途径；实际适用法律和程序另核。"
     externalFacts := ["具体法律依据、行为和适用程序。"] },publicManagementPermitted⟩

@[legal_model] def publicManagementMatters : LegalModel (List (Action × PublicManagementMatter)) :=
  ⟨publicManagementPermittedBinding.reading,[(.manage,.stateAffairs),(.manage,.economyCulture),(.manage,.socialAffairs)]⟩

@[legal_model] def publicManagementMattersMapping : EnumerationMapping publicManagementMatters :=
  { entries := [("人民依照法律规定，通过各种途径和形式，管理国家事务，管理经济和文化事业，管理社会事务",
    [(.manage,.stateAffairs),(.manage,.economyCulture),(.manage,.socialAffairs)])]
    termsPresent := by simp }

@[norm_projection] def publicManagementMattersProjection : EnumerationProjection publicManagementMatters :=
  { relation := .right,actor := "人民",prerequisites := ["依照法律规定"],auditModelOmissions := true
    decode := fun text => publicManagementMattersMapping.decode ("人民" ++ text) }

@[legal_model] def democraticCentralismPrinciple : LegalModel (List StatePrinciple) :=
  ⟨{ source := constitutionFamily.source .amended2018 3 "1" "中华人民共和国的国家机构实行民主集中制的原则。"
     methods := [.literal],conclusion := "国家机构实行民主集中制原则。"
     scopeNote := "原则本身不推出具体表决或机构授权程序。" },[.democraticCentralism]⟩

@[legal_model] def democraticCentralismMapping : EnumerationMapping democraticCentralismPrinciple :=
  { entries := [("中华人民共和国的国家机构实行民主集中制的原则",[.democraticCentralism])] }

@[norm_projection] def democraticCentralismProjection : EnumerationProjection democraticCentralismPrinciple :=
  { relation := .purpose,actor := "中华人民共和国的国家机构",prerequisites := []
    decode := fun text => democraticCentralismMapping.decode ("中华人民共和国的国家机构" ++ text) }

@[legal_model, legal_non_action] inductive RepresentativeOrganRelation where
  | democraticallyElected | accountableToPeople | supervisedByPeople
  | formedByCongress | accountableToCongress | supervisedByCongress
  deriving DecidableEq

@[legal_model] def representativeOrganRelations : LegalModel (List RepresentativeOrganRelation) :=
  ⟨{ source := constitutionFamily.source .amended2018 3 "2" "全国人民代表大会和地方各级人民代表大会都由民主选举产生，对人民负责，受人民监督。"
     methods := [.literal],conclusion := "各级人大由民主选举产生，并对人民负责、受人民监督。"
     scopeNote := "产生、负责和监督是三种关系；具体选举程序及监督方式另依法核验。" },
    [.democraticallyElected,.accountableToPeople,.supervisedByPeople]⟩

@[legal_model] def representativeOrganRelationsMapping : EnumerationMapping representativeOrganRelations :=
  { entries := [("全国人民代表大会和地方各级人民代表大会都由民主选举产生，对人民负责，受人民监督",
    [.democraticallyElected,.accountableToPeople,.supervisedByPeople])] }

@[norm_projection] def representativeOrganRelationsProjection : EnumerationProjection representativeOrganRelations :=
  { relation := .procedure,actor := "全国人民代表大会和地方各级人民代表大会",prerequisites := [],auditModelOmissions := true
    decode := fun text => representativeOrganRelationsMapping.decode ("全国人民代表大会和地方各级人民代表大会都" ++ text) }

@[legal_model] def representativeOrganActors : LegalModel (List OrgRef) :=
  ⟨representativeOrganRelations.reading,statePowerOrganRefs⟩

@[legal_model] def representativeOrganActorsMapping : EnumerationMapping representativeOrganActors :=
  { entries := [("全国人民代表大会",[.organization npcOrgId]),("地方各级人民代表大会",[.organizationType localCongressType])] }

@[norm_projection] def representativeOrganActorsProjection : EnumerationProjection representativeOrganActors :=
  { relation := .procedure,focus := .subject "由民主选举产生，对人民负责，受人民监督",prerequisites := []
    decode := decodeCoveredClauses "和" representativeOrganActorsMapping.decode }

@[norm_projection] def congressAccountableClassesProjection : EnumerationProjection congressAccountableClassesBinding :=
  { relation := .procedure,focus := .subject "都由人民代表大会产生，对它负责，受它监督"
    prerequisites := [],decode := decodeCoveredClauses "、" congressAccountableClassesMapping.decode,auditModelOmissions := true }

@[legal_model] def congressAccountabilityRelations : LegalModel (List RepresentativeOrganRelation) :=
  ⟨congressAccountableClassesBinding.reading,[.formedByCongress,.accountableToCongress,.supervisedByCongress]⟩

@[legal_model] def congressAccountabilityRelationsMapping : EnumerationMapping congressAccountabilityRelations :=
  { entries := [("都由人民代表大会产生，对它负责，受它监督",[.formedByCongress,.accountableToCongress,.supervisedByCongress])] }

@[norm_projection] def congressAccountabilityRelationsProjection : EnumerationProjection congressAccountabilityRelations :=
  { relation := .procedure,actor := "国家行政机关、监察机关、审判机关、检察机关",prerequisites := []
    decode := congressAccountabilityRelationsMapping.decode,auditModelOmissions := true }

/-- 统一领导和地方的主动性、积极性同时构成职权划分原则，
本款没有给出某个机关的具体权限清单。 -/
@[legal_model] def centralLocalDivisionPrinciples : LegalModel (List StatePrinciple) :=
  ⟨{ source := constitutionFamily.source .amended2018 3 "4" "中央和地方的国家机构职权的划分，遵循在中央的统一领导下，充分发挥地方的主动性、积极性的原则。"
     methods := [.literal],conclusion := "在中央统一领导下发挥地方主动性、积极性。"
     scopeNote := "划分原则不自动推出特定机关的权限；各项权限另依法源。" },
    [.centralUnifiedLeadership,.localInitiative,.localEnthusiasm]⟩

@[legal_model] def centralLocalDivisionPrinciplesMapping : EnumerationMapping centralLocalDivisionPrinciples :=
  { entries := [("中央和地方的国家机构职权的划分，遵循在中央的统一领导下，充分发挥地方的主动性、积极性的原则",
    [.centralUnifiedLeadership,.localInitiative,.localEnthusiasm])]
    termsPresent := by simp }

@[norm_projection] def centralLocalDivisionPrinciplesProjection : EnumerationProjection centralLocalDivisionPrinciples :=
  { relation := .purpose,actor := "中央和地方的国家机构",prerequisites := []
    decode := fun text => do
      let clause ← text.dropPrefix? "职权的划分"
      centralLocalDivisionPrinciplesMapping.decode ("中央和地方的国家机构职权的划分，" ++ clause.toString) }

/-! ## 第29条：武装力量归属、宪法任务与国家建设职责
下列只表示宪法的抽象组织性质和任务类别，不推断任何现实行动、
部署、命令、执法权或具体机关的合法授权。 -/
@[legal_model, legal_non_action] inductive ArmedForcesPurpose where
  | belongsToPeople | consolidateDefense | resistAggression | protectCountry
  | protectPeacefulLabor | nationalConstruction | servePeople
  deriving DecidableEq

@[legal_model] def armedForcesPurposes : LegalModel (List ArmedForcesPurpose) :=
  ⟨{ source := armedForcesIdentity.reading.source
     methods := [.literal],conclusion := "武装力量归属人民并承担六项明示宪法任务。"
     scopeNote := "只表示条文明示任务类别，不把任务当作现实军事行动或具体权限。" },
    [.belongsToPeople,.consolidateDefense,.resistAggression,.protectCountry,.protectPeacefulLabor,.nationalConstruction,.servePeople]⟩

@[legal_model] def armedForcesPurposesMapping : EnumerationMapping armedForcesPurposes :=
  { entries := [("中华人民共和国的武装力量属于人民",[.belongsToPeople]),
      ("它的任务是巩固国防",[.consolidateDefense]),("抵抗侵略",[.resistAggression]),
      ("保卫祖国",[.protectCountry]),("保卫人民的和平劳动",[.protectPeacefulLabor]),
      ("参加国家建设事业",[.nationalConstruction]),("努力为人民服务",[.servePeople])] }

@[norm_projection] def armedForcesPurposesProjection : EnumerationProjection armedForcesPurposes :=
  { relation := .purpose,actor := "中华人民共和国的武装力量",prerequisites := [],auditModelOmissions := true
    decode := fun text => do
      let [ownership,tasks] := text.splitOn "。" | none
      let owner ← armedForcesPurposesMapping.decode ("中华人民共和国的武装力量" ++ ownership)
      let list ← decodeCoveredClauses "，" armedForcesPurposesMapping.decode tasks
      return owner ++ list }

@[legal_model, legal_non_action] inductive DefenseConstructionGoal where
  | revolutionary | modern | regular | strengthenedDefense
  deriving DecidableEq

@[legal_model] def defenseConstructionGoals : LegalModel (List DefenseConstructionGoal) :=
  ⟨{ source := constitutionFamily.source .amended2018 29 "2" "国家加强武装力量的革命化、现代化、正规化的建设，增强国防力量。"
     methods := [.literal],conclusion := "国家加强武装力量三方面建设，增强国防力量。"
     scopeNote := "宪法建设职责的抽象范围，不预设具体手段或现实现状。" },
    [.revolutionary,.modern,.regular,.strengthenedDefense]⟩

@[legal_model] def defenseConstructionGoalsMapping : EnumerationMapping defenseConstructionGoals :=
  { entries := [("国家加强武装力量的革命化、现代化、正规化的建设，增强国防力量",
    [.revolutionary,.modern,.regular,.strengthenedDefense])] }

@[norm_projection] def defenseConstructionGoalsProjection : EnumerationProjection defenseConstructionGoals :=
  { relation := .duty,actor := "国家",prerequisites := [],auditModelOmissions := true
    decode := fun text => defenseConstructionGoalsMapping.decode ("国家" ++ text) }

example : publicManagementPermitted .stateAffairs .undetermined = .undetermined := rfl

attribute [deprecated "Legacy Norm list. Read the relevant temporal organization property instead." (since := "2026-12-16")]
  StatePrinciple
  popularSovereigntyPrinciple popularSovereigntyMapping popularSovereigntyProjection
  democraticCentralismPrinciple democraticCentralismMapping democraticCentralismProjection
  centralLocalDivisionPrinciples centralLocalDivisionPrinciplesMapping centralLocalDivisionPrinciplesProjection

end CnLaw.Semantics.Constitution.StateInstitutions
