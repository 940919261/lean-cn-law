import CnLaw.Kernel.LegalModel

/-!
# 法律对象、人员与性质

只提供通用类型；具体身份、成员资格、对象分类和法律性质须由调用模块解释并绑定法源。
-/

namespace CnLaw.OfficeHolding

/-- 人员的稳定身份标识。不是组织标识，也不预设自然人身份材料。保留既有公开名称。 -/
structure PersonId where
  key : String
  deriving DecidableEq, Repr

end CnLaw.OfficeHolding

namespace CnLaw.Objects

universe u v w

/-- 与既有任职接口共用同一个人员身份类型。 -/
abbrev PersonId := CnLaw.OfficeHolding.PersonId

/-- AI: A neutral object identity carries no classification premise. -/
structure ObjectId where
  key : String
  deriving DecidableEq, Repr

/-- 指定某个对象的分类和性质。分类不同于身份，性质的含义由调用方决定。 -/
structure ObjectProfile (Identity : Type u) (Classification : Type v) (Property : Type w) where
  subject : Identity
  classification : Classification
  properties : List Property

/-- 将一个有类型的性质指向它所修饰的对象，不自动推出事实或法律效果。 -/
structure PropertyAttribution (Identity : Type u) (Property : Type v) where
  subject : Identity
  property : Property
  deriving DecidableEq

/-- 同一对象的两项并列性质，保留原文顺序，不强加逻辑运算或优先顺位。 -/
structure PropertyCoordination (Identity : Type u) (Property : Type v)
    (Next : Type v := Property) where
  subject : Identity
  previous : Property
  next : Next
  deriving DecidableEq

/-- AI: Source-ordered additional fields may have different types. -/
def PropertyTail : List Type → Type
  | [] => Unit
  | first :: rest => first × PropertyTail rest

/-- AI: An ordered group of at least two properties of one subject.
This records coordination only; it does not choose AND, OR or another legal effect. -/
structure PropertyCoordinationGroup (Identity First Second : Type)
    (Rest : List Type := []) where
  subject : Identity
  first : First
  second : Second
  rest : PropertyTail Rest

/-- AI: An observed relation names the roles of participants without typing
those participants as persons, institutions, or legal categories. Those
classifications must be established separately. Properties concern the relation,
not any individual participant. -/
structure ObjectRelation (Role : Type u) (Identity : Type v)
    (Property : Type w) where
  participants : Role → Identity
  property : Property

/-- AI: Evaluate a temporal relation property at the supplied instant. -/
def ObjectRelation.validAt {Role : Type u} {Identity : Type v} {Instant : Type w}
    (relation : ObjectRelation Role Identity (Instant → Prop))
    (instant : Instant) : Prop :=
  relation.property instant

/-- AI: A relation can itself be an identified temporal object. The roles
link neutral identities; source-bound classifications and changing relation
properties are separate from the identity of each endpoint. -/
structure TemporalObjectRelation (Instant Role Identity RelationId Key Value Source : Type) where
  participants : Role → Identity
  history : CnLaw.LegalModel.TemporalObject Instant RelationId Key Value Source

end CnLaw.Objects
