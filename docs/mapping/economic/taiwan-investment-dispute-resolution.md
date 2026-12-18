## 台湾同胞投资保护法与投资有关争议的协商、调解、仲裁与诉讼（第13条）

《中华人民共和国台湾同胞投资保护法》 · cn_05_018 · 1994-03-05 通过 · 2016-09-03 第一次修正 · 2019-12-28 第二次修正（主席令第四十一号，修正决定自 2020-01-01 施行） · 全法 14 条 · 核对 2026-12-18

模块 `CnLaw.Semantics.Economic.CrossStraitInvestment.DisputeResolution` · 命名空间 `CnLaw.Semantics.Economic.CrossStraitInvestment.DisputeResolution`

| 条款 | 条件与边界 | 证明 |
| --- | --- | --- |
| 13(1) 适用范围 | 适用第13条须台湾同胞投资者一方、大陆其他主体一方（公司、企业、其他经济组织或者个人）、争议与投资有关三要件并列成立；任一明确否定即不属本条争议，任一未定时范围未定。范围外是对「本条是否适用」的确定结论，不否定争议的其他法律保护。 | `disputeScope_established_iff`, `disputeScope_negated_dominates`, `disputeScope_undetermined_propagates` |
| 13(1) 协商调解 | 在适用范围且有与投资有关的争议时，当事人「可以」通过协商或者调解解决，系裁量授权资格，非「应当」义务；输出表示路径可用，不表示争议必然解决；范围外或争议未发生时返回未定，不编码为禁止。 | `negotiationMediation_established_iff`, `negotiationMediation_is_discretionary` |
| 13(2) 仲裁前置 | 「不愿协商、调解的，或者经协商、调解不成的」为「或者」析取，任一成立即满足仲裁前置；不愿协商调解本身即可满足，无需先尝试第一款协商调解，不把第一款编码为强制前置；两类均未确立时前置不成立，任一未定时未定。 | `arbitrationPrecondition_unwilling_suffices`, `arbitrationPrecondition_failed_suffices`, `arbitrationPrecondition_both_negated`, `arbitrationPrecondition_undetermined` |
| 13(2) 仲裁依据 | 合同中的仲裁条款与事后达成的书面仲裁协议两者并列，任一成立即具备提交仲裁的依据；两者均否定时无依据；任一未定时依据未定。事后书面仲裁协议与第一款协商调解分属不同路径，不混同。 | `arbitrationAgreement_established_iff`, `arbitrationAgreement_both_negated`, `arbitrationAgreement_undetermined` |
| 13(2) 仲裁路径 | 在范围内、前置情形成立且有仲裁依据时，可以提交仲裁机构仲裁，系裁量授权；仲裁依据为必要条件，缺失时 fail-closed 不得仲裁，前提未定时路径未定。 | `arbitrationRoute_established_iff`, `arbitrationRoute_fail_closed`, `arbitrationRoute_undetermined` |
| 13(3) 诉讼路径 | 在范围内且未在合同中订立仲裁条款、事后又未达成书面仲裁协议时，可以向人民法院提起诉讼；两个「未」为合取，两类仲裁协议须均不存在；任一仲裁协议成立即关闭本款诉讼路径，任一仲裁协议未定时路径未定；输出为裁量授权资格，不表示法院必然受理。 | `litigationRoute_established_iff`, `litigationRoute_blocked_by_contract_clause`, `litigationRoute_blocked_by_post_agreement`, `litigationRoute_undetermined_when_agreement_undetermined` |
| 13(2)–(3) 反隐藏冲突 | 仲裁路径与诉讼路径以是否存在仲裁依据互为反面对偶，严格证明同一争议不能同时走第二款仲裁路径与第三款诉讼路径；存在仲裁条款或事后书面协议即关闭本款诉讼路径。此互斥系三款并列结构的可证结论，不臆造「禁止起诉」的独立规范。 | `arbitration_litigation_mutually_exclusive`, `arbitration_agreement_closes_litigation`, `outside_scope_no_path` |

所引第十三条三款原文逐字核对仓库固定镜像逐条规范层（CnLawNational.N.Economic.S018，i_16/i_17/i_18），并与中国人大网现行全文双向核对，1994 通过、2016 第一次修正、2019 第二次修正、2020-01-01 施行、全法 14 条。同法的投资者范围与征收（第2条第2款、第4条）及投资收益再投资、权益处置与汇款（第5、6、10条）另有专题，本模型不重复。事实未定时按强克莱尼三值语义传播：未定只在可能影响结果时使结果未定，negated 主导 and、established 主导 or。待法学复核：仲裁协议效力异议的认定主体、事后协议「书面」形式的个案认定、法院管辖与起诉条件。
