# 《关于依法适用正当防卫制度的指导意见》（法发〔2020〕31号）形式化映射

- **模块路径**：`CnLaw/Semantics/Criminal/GeneralProvisions/SelfDefenseGuidance2020.lean`
- **命名空间**：`CnLaw.Semantics.Criminal.GeneralProvisions.SelfDefenseGuidance2020`
- **主法源**：《最高人民法院 最高人民检察院 公安部关于依法适用正当防卫制度的指导意见》（`法发〔2020〕31号`，2020-08-28 印发，全文 22 条，待登记标识 `fafa_2020_31`）
- **关联主法与跨法桥接**：《中华人民共和国刑法》（`cn_08_001`）第 18 条（`CriminalCapacityLeniency`）、第 20 条（`PersonalRightsAndSelfDefense`）、第 21 条（`CriminalNecessity`）；《中华人民共和国民法典》（`cn_03_001`）第 181 条（`CivilCodeDefenses`）

## 一、核心规则与定理映射表

| 法条范围 | 核心模型与定理 | 法学含义与核验边界 |
| :--- | :--- | :--- |
| 第 5–6 条 | `art5QualifiesUnlawfulInfringement`、`art6IsOngoingInfringement`、`art5_art6_iff` | 起因覆盖人身自由、财产及公共安全违法犯罪行为；时间条件涵盖现实紧迫危险、暂时中断仍有继续可能与财产追赶阻击 |
| 第 7 条 | `art7CounterattackAgainstIncapableAllowed`、`art7_retreat_gate_isomorphic_to_art21_necessity` | 明知侵害人无或限制责任能力时，证明“不得已”退避门槛与刑法第 21 条紧急避险 `unavoidable` 位结构同构 |
| 第 8–10 条 | `art8_10ValidDefenseCharacter`、`art8_10_specs_and_prior_prep_irrelevant` | 排除防卫挑拨与两类滥用防卫权；琐事先动手过激、努力避免仍被侵害或冲突后再侵害满足防卫资格；事先防卫准备为无关变量 |
| 第 13、18 条 | `art13IsMajorHarm`、`art18GeneralDefenseFallbackBridge`、`art13_and_art18_core_theorems` | 轻伤及以下非重大损害；即使不符合特殊防卫起因条件，只要未明显超过必要限度仍属一般正当防卫且零刑责 |
| 标杆校准 | `eight_official_benchmark_cases_calibrated` | 校准指导案例 93 号于欢、144 号张那木拉、225 号江某某及叶某朝、汪某佑、陈某杰、杨某平、陈某浮 8 件入库案例 |

## 二、规范边界声明

- 本模块仅刻画 `法发〔2020〕31号` 公布原文的规则结构与跨法逻辑关系，不替代司法机关对“社会公众一般认知”“综合考量”等个案评价性事实的实质审查。
- 三值强克莱尼判定函数仅在法定要件存在明确否定时返回否定结论；若各要件无明确否定而仍有事实待查，一律保持待查明状态。
