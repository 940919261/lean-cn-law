# 《刑法》第 14–15 条（故意、过失与假想防卫学说分歧）形式化映射

- **模块路径**：`CnLaw/Semantics/Criminal/GeneralProvisions/IntentAndNegligence.lean`
- **命名空间**：`CnLaw.Semantics.Criminal.GeneralProvisions.IntentAndNegligence`
- **主法源**：《中华人民共和国刑法》（`cn_08_001`，2024-03-01 施行）第 14 条、第 15 条
- **避撞说明**：不重复覆盖在审 PR #4742（第 13 条但书）与在审 PR #4741（第 16 条不可抗力/意外事件）

## 一、核心规则与定理映射表

| 法条范围 | 核心模型与定理 | 法学含义与核验边界 |
| :--- | :--- | :--- |
| 第 14 条 | `art14IntentionalCrime`、`art14ClassifyIntent`、`art14_intent_iff_and_kinds` | 区分直接故意（希望）与间接故意（放任），认知与意志要素任一待查且未否定时保守返回未决 |
| 第 15 条第 1–2 款 | `art15NegligenceConduct`、`art15NegligenceCriminalLiability`、`art15_negligence_and_statutory_gate_iff` | 疏忽大意与过于自信两类过失；法律无明文规定过失犯条款时绝对排除刑事责任 |
| 假想防卫分歧 | `putativeDefenseIntentNegationLiability`、`putativeDefenseStrictCulpabilityLiability`、`putative_defense_disagree_and_unavoidable_converge` | 以 `DisagreeOn` 形式化阻却故意说与严格罪责说在“可避免假想防卫且分则无过失条款”下的可证分歧，以及“不可避免误认”下的收敛无罪 |

## 二、规范边界声明

- 本模块仅刻画《刑法》第 14–15 条文义结构与假想防卫两种代表性教义学说的逻辑效果分歧，不作单方立法断言。
- 三值强克莱尼判定函数仅在法定要件存在明确否定时返回否定结论；若各要件无明确否定而仍有事实待查，一律保持待查明状态。
