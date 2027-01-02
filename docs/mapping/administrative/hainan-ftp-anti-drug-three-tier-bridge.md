# 海南自贸港封关非设关地禁毒三级贯通桥接映射

- **模块路径**：`CnLaw/Semantics/Administrative/HainanFtp/AntiDrugThreeTierBridge.lean`
- **命名空间**：`CnLaw.Semantics.Administrative.HainanFtp.AntiDrugThreeTierBridge`
- **复用模块**：`HainanFtp.{AntiDrug, SanwuVessels}`、`DrugControl.{Definitions, Precursors, Treatment}`、`Criminal.GeneralProvisions.NarcoticsOffences`

## 一、核心桥接链条与定理映射表

| 贯通链条 | 核心模型与定理 | 核验结论与边界 |
| :--- | :--- | :--- |
| 1 毫克入罪 vs 持有门槛鸿沟与临时监控隔离 | `venueAndSubstanceThreeTierRoute`、`non_customs_one_mg_gap_and_temp_control_isolation` | 核验非设关地/口岸/海上查缉权限矩阵；国家管制毒品（海洛因）1 毫克走私贩运触发第 347 条移送，单纯持有 9,999 毫克以下回流行政处置、10,000 毫克以上入第 348 条；省级临时监控清单物质不跨界触发第 347 条；待查保持 `.undeterminedRoute` |
| 寄递物流与“三无”船舶双轨分流 | `carrierNarcoticsDualTrack`、`carrier_and_sanwu_narcotics_dual_track` | 桥接海南第 53 条（20 万–50 万元罚则）与“三无”船舶定义；无明知留置地方行政罚则，明知涉毒 ≥ 1 毫克转第 347 条移送，明知待查保持 `.undeterminedMensRea` |
| 易制毒化学品三级闭环 | `precursorThreeTierRoute`、`precursor_three_tier_and_art347_accomplice_jump` | 海南第 25 条恒等桥接《禁毒法》第 2 条第 2 款；麻黄碱 999 g 行政监管、1,000 g 入第 350 条、明知制毒 500 g 跳转第 347 条制造毒品罪共犯 |
| 3 年期非罪行政处置月域对齐 | `nonCriminalThreeYearControlCheck`、`three_year_admin_control_and_drug_control_bridge` | 严格按 36 个日历月计量（不作 1,095 天近似），对齐《禁毒法》第 33 条固定社区戒毒期限与海南第 44/47/48 条边界 |

## 二、规范边界声明

- 不新建重复法条覆盖分片，不替代个案毒品鉴定、纯度检测及主观明知之证据认定。
