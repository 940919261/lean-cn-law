import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Objects
import Linglib.Languages.Mandarin.Nouns

/-!
# 政治概念与基础关系

只给出概念身份和可复用关系，不规定任何国家的制度，也不规定人的归属。
同名概念在不同法源中的范围、事实及法律效果分别核对。
-/

namespace CnLaw.Semantics.Shared.PoliticalConcepts
open CnLaw.Organization

@[legal_auxiliary "政治思想的共享概念，不断言任何国家奉行特定主义"]
inductive IdeologyId where
  | socialism | socialismWithChineseCharacteristics
  deriving DecidableEq, Repr

/-- AI: Reuse the Linglib Mandarin entry. 种 records the attested kind reading
(这种社会主义); the classifier is not a criterion for legal interpretation. -/
private def kindClassifier : Classifier :=
  { toMorph := .free "zhǒng", script := some "种" }

def socialismKindNoun : Mandarin.Nouns.Noun :=
  { form := "sheHuiZhuYi", gloss := "socialism", hanzi := "社会主义",
    counters := {some kindClassifier} }

@[match_pattern] abbrev IdeologyId.sheHuiZhuYi : IdeologyId := .socialism

private def socialismLexical : CnLaw.Lexical.Definition :=
  ⟨``IdeologyId.socialism, socialismKindNoun.form, socialismKindNoun.gloss, socialismKindNoun.hanzi,
    "abstract-noun"⟩

@[lexical_catalogue] def ideologyLexicalDefinitions : List CnLaw.Lexical.Definition :=
  [socialismLexical]

instance : CnLaw.Lexical.Identity IdeologyId :=
  ⟨fun value => match value with
    | .socialism => some socialismLexical
    | _ => none⟩

@[legal_auxiliary "政治制度的共享概念，不规定任何国家实行何种制度"]
inductive PoliticalSystem where
  | peoplesDemocraticDictatorship | socialistSystem
  deriving DecidableEq, Repr

@[legal_auxiliary "人的集合的概念分类，不认定其成员或机构身份"]
inductive CollectiveKind where
  | socialClass | alliance
  deriving DecidableEq, Repr

@[legal_auxiliary "跨条文复用的人的集合名称，不给出成员资格或假设两地同名群体相同"]
inductive CollectiveConcept where
  | workerClass | workerPeasantAlliance
  deriving DecidableEq, Repr

@[legal_auxiliary "对概念进行分类，不认定任何人的成员资格"]
def CollectiveConcept.kind : CollectiveConcept → CollectiveKind
  | .workerClass => .socialClass
  | .workerPeasantAlliance => .alliance

/-- “国家”的通用类别键；具体国家身份及原文用词须由专题绑定。 -/
@[legal_auxiliary "可复用的国家类别，不指向任何具体国家"]
def stateOrgType : OrgType := ⟨"state"⟩

@[legal_auxiliary "标记基础限定的通用词义，不赋予权限"]
inductive BasisQualifier where
  | foundation
  deriving DecidableEq, Repr

/-- 有方向的基础关系：区分被说明对象与构成基础的对象。 -/
@[legal_auxiliary "基础关系的两端；成立依据和具体对象由专题确定"]
structure FoundationRelation (Subject Basis : Type) where
  subject : Subject
  basis : Basis
  deriving DecidableEq

@[legal_auxiliary "在特定组织名下赋予制度地位的共享限定"]
inductive SystemRole where
  | fundamental | inUse
  deriving DecidableEq, Repr

/-- AI: A reference to an object in a system judgment does not establish its
legal category. Existing uses of the old name get the same neutral identity. -/
abbrev PoliticalSystemId := CnLaw.Objects.ObjectId

@[legal_auxiliary "全部主义共用同一时变概念接口，直接绑定既有解释"]
abbrev Ideology := CnLaw.LegalModel.TemporalConcept IdeologyId

@[legal_auxiliary "政治制度类别的时变概念，不把类别误作某个国家某日的具体制度"]
abbrev PoliticalSystemConcept := CnLaw.LegalModel.TemporalConcept PoliticalSystem

/-- 制度归类是另一个有独立法源的模型，类型关联到所采用的解释，
    不把成员判据硬塞进通用解释结构。 -/
@[legal_auxiliary "指定解释下的制度归类模型，独立保存归类判据的法源"]
structure SystemClassification (meaning : CnLaw.LegalModel.ConceptReading) where
  criterion : CnLaw.LegalModel (PoliticalSystemId → Prop)

@[legal_auxiliary "按制度对象所具备的主义性质分类；不从对象标识推定分类事实"]
structure IdeologicalSystemClass where
  category : PoliticalSystem
  requiredProperty : IdeologyId
  deriving DecidableEq, Repr

@[legal_auxiliary "社会主义制度类：类别键用于兼容，成员由社会主义性质决定"]
def socialistSystemClass : IdeologicalSystemClass := ⟨.socialistSystem, .socialism⟩

@[legal_auxiliary "按国家与日期指向具体制度；无证据记为 none，不自动补齐"]
abbrev SystemReferenceByDate :=
  OrgId → CnLaw.TemporalValidity.Day → Option PoliticalSystemId

end CnLaw.Semantics.Shared.PoliticalConcepts
