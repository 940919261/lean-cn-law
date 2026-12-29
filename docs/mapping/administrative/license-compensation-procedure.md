# 行政许可变更撤回后的补偿申请与起诉

模块 `CnLaw.Semantics.Administrative.Licensing.LicenseCompensationProcedure`，命名空间 `CnLaw.Semantics.Administrative.Licensing.LicenseCompensationProcedure`。

[最高人民法院关于审理行政许可案件若干问题的规定](https://www.court.gov.cn/fabu/xiangqing/2.html)（法释〔2009〕20号，2009年11月9日通过、2009年12月14日公布、2010年1月4日施行）第十四、十五条均为单款。官网页面发布时间为2010年1月29日，区别于文件落款。本模型绑定公布初版；后续变化、个案时间适用及解释仍需核查。司法解释使用待登记身份 `fashi_2009_20`，并非全国法律登记或逐条原文核验。

第十四条就依据[行政许可法第八条第二款](https://wb.flk.npc.gov.cn/flfg/PDF/ab0d94e8f0a340cc993b18cd16fd0d48.pdf)变更或撤回生效许可、仅主张补偿的情形，分别表示先向机关申请、申请后期限内不答复、申请后不服补偿决定三项。后两项是该条列明的起诉路径，不表示其他起诉条件已满足。并提其他请求不在本模型范围，不能推出无权起诉；期限的种类及是否不答复由外部核定。

第十五条在法律、法规、规章或者规范性文件均未规定标准时，分别给出一般实际损失口径和许可法第十二条第二项的一般实际投入损失口径。模型采用特殊类别优先的理解，须经法学复核；“一般”保留例外与裁量，不自动计算金额。已有标准、类别不明或事实不明时不强行套用确定口径。

第十五条第一句一般实际损失口径与第二句第十二条第（二）项事项口径的关系存在两种候选解释，已并列登记为未核实候选（`standardsSpecialPriorityCandidate`、`standardsConcretizationCandidate`，组合模型 `standardsReadingCandidates`）：

- 特别类别优先读法（`standards`）：第一句仅适用于不属于第十二条第（二）项的事项，第二句在该项事项上排除第一句；成立及否定充要式见 `standards_special_components`、`standards_special_negated`。
- 具体化指引读法（`standardsConcretization`）：第二句不是排斥第一句，而是在第一句一般实际损失框架内针对第十二条第（二）项事项的具体化裁量指引，两口径在该项事项上并存；成立及否定充要式见 `standards_concretization_components`、`standards_concretization_negated`。

两读法输出不同的全部输入条件由 `standards_readings_diverge_iff` 精确刻画：设 `s = 变更撤回 ∧ 无规定标准`，当且仅当（`s` 成立且许可事项类别待查）或（许可事项类别成立且 `s` 未获否定）时两读法输出不同；第二分量（实际投入损失口径）在两读法下恒同。许可事项类别被否定时两读法输出恒同（`standards_readings_agree_of_item2_negated`）。

候选登记绑定：`standards_reading_candidates_expected`（及 `_fst`、`_snd`）钉住组合模型 `standardsReadingCandidates.expected` 即（特别类别优先候选，具体化指引候选）且位置不可互换；`standards_special_priority_candidate_holds_iff`、`standards_concretization_candidate_holds_iff` 分别把两候选的 `holds` 绑定到 `standards` 与 `standardsConcretization` 的第一分量；`standards_special_priority_candidate_effective_date`、`standards_concretization_candidate_effective_date` 钉住两候选施行日期为 2010-01-04。

法学复核问题：第十五条第二句应读作对第十二条第（二）项事项的特别类别优先规则，还是第一句在该项事项上的具体化裁量指引？复核结论记录：尚未裁断，两候选均保持未核实、不进入现行规则集，不预选默认读法。

所有输入采用成立、否定、待核三态。`combined_components` 和 `combined_negated` 对五项输出的成立及否定条件逐项全称刻画，`combined_undetermined` 以三态穷尽性刻画待核；待核不是否定。两个司法解释法源及其两个辅助法源绑定具体身份、版次、位置和原文。只构造司法解释专题，不声称行政许可法第八条或第十二条整条已被本专题核验。具体法律判断、法源后续效力与其他救济路径仍需独立审查。
