import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization
import CnLaw.Semantics.Administrative.HainanFtp.AntiDrug
import CnLaw.Semantics.Administrative.HainanFtp.SanwuVessels
import CnLaw.Semantics.Administrative.DrugControl.Definitions
import CnLaw.Semantics.Administrative.DrugControl.Precursors
import CnLaw.Semantics.Administrative.DrugControl.Treatment
import CnLaw.Semantics.Criminal.GeneralProvisions.NarcoticsOffences

/-!
# 海南自由贸易港封关非设关地禁毒三级贯通桥接（地方规定 → 禁毒行政法 → 刑法与司法解释）

本模块直接复用仓内已合入主干模块，不新建重复法条覆盖分片：
1. **地方层**：`HainanFtp.AntiDrug`（第 21、25–27、44、47–48、53 条）与 `HainanFtp.SanwuVessels`（第 2、9 条）；
2. **禁毒行政层**：`DrugControl.Definitions`（第 2 条毒品定义与合法使用）、`DrugControl.Precursors`（易制毒化学品与麻精药品许可制度）与 `DrugControl.Treatment`（社区戒毒 3 年期）；
3. **刑事层**：`Criminal.GeneralProvisions.NarcoticsOffences`（《刑法》第 347、348、350、357 条及《法释〔2016〕8号》）。

阅读与核验导航：
1. **链条 1 · 非设关地/口岸/海上查缉权责矩阵 × 第 347 条 1 毫克走私入罪 vs 第 348 条持有门槛鸿沟**（真实联动 `venue`/`agency` 查验权限，并包含省级临时监控清单物质不跨界触发第 347 条毒品犯罪的隔离定理）；
2. **链条 2 · 寄递物流企业行政罚则（第 53 条）与“三无”船舶非设关地涉毒双轨分流**（主观明知采用 `FactStatus`，`.undetermined` 严格保持待查）；
3. **链条 3 · 易制毒化学品三级闭环**（海南第 25 条跨境许可 × 《禁毒法》`Precursors.regimes` 与合法用途 × 《刑法》第 350 条四阶克重与明知制造毒品转第 347 条共犯）；
4. **链条 4 · 非罪涉毒 3 年期行政处置边界**（社区康复/禁业/驾照申请与注销，严格按 36 个日历月域计量，零天数近似）与涉刑移送闭环。

模型边界：不替代个案毒品鉴定、纯度测定及主观明知证据认定；省级临时监控清单物质在尚未被国家规定管制为毒品前不适用《刑法》第 347 条。
-/

namespace CnLaw.Semantics.Administrative.HainanFtp.AntiDrugThreeTierBridge

open CnLaw CnLaw.LawSource CnLaw.Organization
open CnLaw.Semantics.Administrative.HainanFtp.AntiDrug
open CnLaw.Semantics.Administrative.HainanFtp.SanwuVessels
open CnLaw.Semantics.DrugControlDefinitions
open CnLaw.Semantics.DrugControl.Precursors
open CnLaw.Semantics.DrugControl.Treatment
open CnLaw.Semantics.Criminal.GeneralProvisions.NarcoticsOffences

/-! ## 一、链条 1：查缉权责矩阵 × 第 347 条 1 毫克入罪 vs 第 348 条持有门槛鸿沟与临时列管隔离 -/

/-- 查缉现场涉毒物质处置轨道标签。 -/
@[legal_auxiliary "海南封关涉毒查缉三级贯通处置轨道标签（非制定法独立枚举）"]
inductive AntiDrugThreeTierRoute where
  | localTempControlAdminOnly
  | administrativePossessionOrControl
  | criminalArt347Referral
  | criminalArt348PossessionReferral
  | undeterminedRoute
  deriving DecidableEq, Repr

/-- 非设关地/口岸/海上涉毒物质三级贯通分流模型：
返回 `(agencyAuthorizedAtVenue, route)`：
1. 第一分量直接由 `inspectionAgencyAuthorized venue agency` 核验查缉机关在该场所的法定职权；
2. 若物质属国家管制毒品（`stateControlled = .established`）且确证走私/贩卖/运输（`smugglingOrTrafficking = .established`），
   只要涉案数量达到 `1 毫克`（`heroinMg ≥ 1`），无条件触发《刑法》第 347 条涉刑移送；
3. 若无走私贩运证据而仅单纯持有（`smugglingOrTrafficking = .negated`），以海洛因为例须达第 348 条门槛（`10_000 mg`，即 10 克）方入刑，亚门槛回流行政禁毒处置；
4. 若国家尚未规定管制（`stateControlled = .negated`）而符合省级临时监控清单要件（`tempControlEligible = .established`），
   严格隔离在地方临时监控行政处置轨道，绝不跨界触发第 347 条毒品犯罪；
5. 关键状态待查时保持 `.undeterminedRoute`。 -/
@[legal_model] def venueAndSubstanceThreeTierRoute :
    LegalModel (InspectionVenue → InspectionAgency → FactStatus → FactStatus → FactStatus → Nat → Bool × AntiDrugThreeTierRoute) :=
  ⟨{ source := ⟨⟨.pending "hainan_ftp_anti_drug_2026" "海南自由贸易港禁毒条例",
       "2026-03-01", .ordinary 21, "1"⟩,
       "对国家尚未规定管制、具有成瘾性且易被滥用的或者可能用于制造毒品的物质，由省人民政府公安机关会同卫生健康、药品监督管理、应急管理等部门以及专家进行风险评估，编制临时监控清单，加强流向监控和预警，防止其流向涉毒渠道。"⟩
     supporting :=
       [⟨.inEdition ⟨"cn_08_001", "2024-03-01"⟩ (.ordinary 347) "1"
          "走私、贩卖、运输、制造毒品，无论数量多少，都应当追究刑事责任，予以刑事处罚。",
         .relatedProvision, "衔接刑法第347条第1款零起点（1毫克即入罪）追责规则。"⟩,
        ⟨.inEdition ⟨"cn_08_001", "2024-03-01"⟩ (.ordinary 348) "1"
          "非法持有鸦片一千克以上、海洛因或者甲基苯丙胺五十克以上或者其他毒品数量大的，处七年以上有期徒刑或者无期徒刑，并处罚金；非法持有鸦片二百克以上不满一千克、海洛因或者甲基苯丙胺十克以上不满五十克或者其他毒品数量较大的，处三年以下有期徒刑、拘役或者管制，并处罚金；情节严重的，处三年以上七年以下有期徒刑，并处罚金。",
         .relatedProvision, "衔接刑法第348条非法持有毒品罪起刑门槛（海洛因10克）。"⟩]
     methods := [.systematic]
     conclusion := "同步核验场所查缉权限与实体分流：国家列管毒品哪怕1毫克走私贩运即触发第347条移送；单纯持有亚门槛回流行政处置；省级临时监控物质在国家未列管前严格隔离于第347条之外。"
     scopeNote := "本函数以海洛因克重档位作亚门槛与第348条入罪门槛对比演示，其他毒种折算复用 `NarcoticsOffences.portfolioEquivalentUnits`。" },
   fun venue agency stateControlled addictiveOrPrecursor smugglingOrTrafficking heroinMg =>
     let auth := inspectionAgencyAuthorized venue agency
     let route :=
       match stateControlled with
       | .undetermined => .undeterminedRoute
       | .negated =>
           match tempControlEligibleModel.expected .negated addictiveOrPrecursor with
           | .established => .localTempControlAdminOnly
           | .negated => .administrativePossessionOrControl
           | .undetermined => .undeterminedRoute
       | .established =>
           match smugglingOrTrafficking with
           | .undetermined => .undeterminedRoute
           | .established =>
               if 1 ≤ heroinMg then .criminalArt347Referral else .administrativePossessionOrControl
           | .negated =>
               if 10_000 ≤ heroinMg then .criminalArt348PossessionReferral
               else .administrativePossessionOrControl
     (auth, route)⟩

theorem non_customs_one_mg_gap_and_temp_control_isolation :
    -- 1. 查缉权限矩阵真耦合：非设关地属公安（非海关），口岸属海关，海上属海警
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .established .established .established 1 =
      (true, .criminalArt347Referral) ∧
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .customs .established .established .established 1 =
      (false, .criminalArt347Referral) ∧
    venueAndSubstanceThreeTierRoute.expected .openPort .customs .established .established .established 1 =
      (true, .criminalArt347Referral) ∧
    venueAndSubstanceThreeTierRoute.expected .seaArea .coastGuard .established .established .established 1 =
      (true, .criminalArt347Referral) ∧
    -- 2. 第 347 条 1 毫克海洛因走私入罪 vs 第 348 条 9999 毫克/10000 毫克持有临界鸿沟
    evalArt347UniversalLiability
      ⟨.smuggling, .established, ⟨[⟨.heroin, 1, true⟩], []⟩,
       ⟨.negated, none, .negated, .negated, 0, 0, .negated, .negated, .negated⟩,
       none, false, false, false, false⟩ = .established ∧
    (evalArt348Disposition
      ⟨.established, .established, ⟨[⟨.heroin, 9_999, true⟩], []⟩, none⟩).criminalLiability = .negated ∧
    (evalArt348Disposition
      ⟨.established, .established, ⟨[⟨.heroin, 10_000, true⟩], []⟩, none⟩).criminalLiability = .established ∧
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .established .established .established 0 =
      (true, .administrativePossessionOrControl) ∧
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .established .established .negated 9_999 =
      (true, .administrativePossessionOrControl) ∧
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .established .established .negated 10_000 =
      (true, .criminalArt348PossessionReferral) ∧
    -- 3. 省级临时监控物质（国家未列管）严格隔离在地方行政轨道，不跨界触发第 347 条
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .negated .established .established 50_000 =
      (true, .localTempControlAdminOnly) ∧
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .negated .negated .established 50_000 =
      (true, .administrativePossessionOrControl) ∧
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .negated .undetermined .established 50_000 =
      (true, .undeterminedRoute) ∧
    -- 4. 待查状态严格保持未定
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .undetermined .established .established 100 =
      (true, .undeterminedRoute) ∧
    venueAndSubstanceThreeTierRoute.expected .nonCustomsArea .publicSecurity .established .established .undetermined 100 =
      (true, .undeterminedRoute) := by
  decide

/-! ## 二、链条 2：寄递物流企业与“三无”船舶涉毒双轨分流 -/

/-- 寄递物流或“三无”船舶涉毒双轨分流输出。 -/
@[legal_auxiliary "寄递物流与三无船舶涉毒双轨分流结果标签"]
inductive CarrierDrugReferralOutcome where
  | localAdminSanctionOnly
  | criminalArt347AccompliceOrSmugglingReferral
  | undeterminedMensRea
  deriving DecidableEq, Repr

/-- 寄递物流企业或“三无”船舶承运人涉毒分流模型：
主观明知涉毒（`knowingNarcotics`）使用三值 `FactStatus`：
- `.established`（明知仍协助走私/运输）且毒品 ≥ 1 毫克 → 进入《刑法》第 347 条涉刑移送；
- `.negated`（仅违背安全核验义务，无通谋明知）→ 留置地方行政罚则（第 53 条或《“三无”船舶规定》）；
- `.undetermined`（明知待查）→ 严格保留 `.undeterminedMensRea`，不静默坍缩。 -/
@[legal_model] def carrierNarcoticsDualTrack :
    LegalModel (FactStatus → Nat → CarrierDrugReferralOutcome) :=
  ⟨{ source := ⟨⟨.pending "hainan_ftp_anti_drug_2026" "海南自由贸易港禁毒条例",
       "2026-03-01", .ordinary 53, "1"⟩,
       "物流企业违反本条例规定，未建立并落实禁毒安全保障制度的，由公安机关责令改正，给予警告，处五万元以上二十万元以下罚款；导致发生涉毒案件的，处二十万元以上五十万元以下罚款，并可以责令停业整顿。"⟩
     supporting :=
       [⟨⟨⟨.pending "hainan_ftp_sanwu_vessels_2023" "海南自由贸易港“三无”船舶综合治理规定",
          "2023-12-01", .ordinary 2, "1"⟩,
          "本规定所称“三无”船舶，是指具有无船名船号、无船舶证书、无船籍港等情形，在水上航行、停泊、作业的各类机动、非机动船舶以及其他按照船舶管理的水上移动或漂浮设施、装置。"⟩,
         .relatedProvision, "衔接非设关地“三无”船舶监管定义。"⟩]
     methods := [.systematic]
     conclusion := "寄递物流与船舶主体缺乏通谋明知时适用地方行政罚则，明知涉毒仍协助走私运输即进入第347条涉刑移送，明知待查严格保留待定。"
     scopeNote := "第53条细化罚则复用 `AntiDrug.logisticsPenalty?`；“三无”船舶定义复用 `SanwuVessels.art2SanwuVesselDefinition`。" },
   fun knowingNarcotics drugMg =>
     match knowingNarcotics with
     | .undetermined => .undeterminedMensRea
     | .negated => .localAdminSanctionOnly
     | .established =>
         if 1 ≤ drugMg then .criminalArt347AccompliceOrSmugglingReferral
         else .localAdminSanctionOnly⟩

theorem carrier_and_sanwu_narcotics_dual_track :
    -- 1. 物流企业未落实制度致涉毒案件，地方第 53 条罚款 20万–50万
    (∃ d, logisticsPenalty? .logistics .failsSafetySystem (some true) = some d ∧
      d.minFineFen = 20_000_000 ∧ d.maxFineFen = 50_000_000) ∧
    -- 2. 三无船舶满足定义且明知涉毒 ≥ 1 mg 进入第 347 条移送；0 mg 留置地方行政
    art2SanwuVesselDefinition.expected ⟨true, true, false, false, false⟩ = .established ∧
    carrierNarcoticsDualTrack.expected .established 1 = .criminalArt347AccompliceOrSmugglingReferral ∧
    carrierNarcoticsDualTrack.expected .established 0 = .localAdminSanctionOnly ∧
    -- 3. 无明知仅违反核验义务留置地方行政罚则
    carrierNarcoticsDualTrack.expected .negated 100 = .localAdminSanctionOnly ∧
    -- 4. 明知待查保持未定，不静默坍缩
    carrierNarcoticsDualTrack.expected .undetermined 100 = .undeterminedMensRea := by
  refine ⟨⟨_, rfl, rfl, rfl⟩, by decide, by decide, by decide, by decide, by decide⟩

/-! ## 三、链条 3：易制毒化学品三级闭环（海南第 25 条 → 禁毒法 → 刑法第 350 条/第 347 条共犯） -/

/-- 易制毒化学品三级贯通输出。 -/
@[legal_auxiliary "易制毒化学品三级贯通处置标签"]
inductive PrecursorThreeTierOutcome where
  | lawfulPermitted
  | administrativePrecursorControl
  | criminalArt350Precursor
  | criminalArt347ManufacturingAccomplice
  | undeterminedOutcome
  deriving DecidableEq, Repr

/-- 易制毒化学品三级闭环模型：以麻黄碱（第 1 档基准 1_000 g）为例衔接：
1. 海南第 25 条 / 《禁毒法》第 2 条第 2 款合法用途许可与第 21 条 `Precursors.regimes` 管控矩阵；
2. 违法跨境但克重不足 `1_000 g` 且不明知他人制毒 → 行政易制毒管控；
3. 达 `1_000 g` 以上 → 《刑法》第 350 条走私/非法买卖运输制毒物品罪；
4. 明知他人制造毒品而提供 → 脱离第 350 条直接跳转按《刑法》第 347 条制造毒品罪共犯论处。 -/
@[legal_model] def precursorThreeTierRoute :
    LegalModel (FactStatus → Bool → PrecursorChemicalSchedule → Nat → PrecursorThreeTierOutcome) :=
  ⟨{ source := ⟨⟨.pending "hainan_ftp_anti_drug_2026" "海南自由贸易港禁毒条例",
       "2026-03-01", .ordinary 25, "1"⟩,
       "境外与海南自由贸易港之间、海南自由贸易港与内地之间，麻醉药品、精神药品和易制毒化学品应当按照国家和本省有关规定进出。"⟩
     supporting :=
       [⟨.inEdition ⟨"cn_08_001", "2024-03-01"⟩ (.ordinary 350) "1"
          "违反国家规定，非法生产、买卖、运输醋酸酐、乙醚、三氯甲烷或者其他用于制造毒品的原料、配剂，或者携带上述物品进出境，情节较重的，处三年以下有期徒刑、拘役或者管制，并处罚金；情节严重的，处三年以上七年以下有期徒刑，并处罚金；情节特别严重的，处七年以上有期徒刑，并处罚金或者没收财产。",
         .relatedProvision, "衔接刑法第350条第1款制毒物品四阶克重与第2款制造毒品共犯跳转。"⟩]
     methods := [.systematic]
     conclusion := "易制毒化学品未达第350条克重下限留置行政监管；达阈值按第350条定罪；明知他人制造毒品而提供的直接跳转按第347条制造毒品罪共犯论处。"
     scopeNote := "第25条与《禁毒法》第2条第2款之权限映射已由 `AntiDrug.art25_controlledMovement_permissions_bridge` 证成；第21条许可差异直接联动 `DrugControl.Precursors.regimes`。" },
   fun violatedRegulation knewManufacturing schedule grams =>
     match violatedRegulation with
     | .undetermined => .undeterminedOutcome
     | .negated => .lawfulPermitted
     | .established =>
         let disp := evalArt350Disposition
           ⟨.established, schedule, grams, false, knewManufacturing, none, false, false, false⟩
         match disp.outcome with
         | some .manufacturingAccompliceArt347 => .criminalArt347ManufacturingAccomplice
         | some _ => .criminalArt350Precursor
         | none => .administrativePrecursorControl⟩

theorem precursor_three_tier_and_art347_accomplice_jump :
    -- 1. 合法进出许可与《禁毒法》第 2 条第 2 款恒等桥接，且第 21 条易制毒化学品购买/运输许可差异成立
    (∀ f : LawfulUseFacts, crossBorderControlledMovementAllowed f = permissions2p2 f) ∧
    regimes.expected .purchase = (false, true) ∧
    regimes.expected .transport = (true, true) ∧
    -- 2. 麻黄碱 999 克（未达 1000 克门槛）留置行政监管；1000 克进入第 350 条
    precursorThreeTierRoute.expected .established false .ephedrineTier1kg 999 = .administrativePrecursorControl ∧
    precursorThreeTierRoute.expected .established false .ephedrineTier1kg 1_000 = .criminalArt350Precursor ∧
    -- 3. 明知他人制造毒品时，哪怕仅 500 克亦脱离第 350 条直接跳转第 347 条制造毒品罪共犯
    precursorThreeTierRoute.expected .established true .ephedrineTier1kg 500 = .criminalArt347ManufacturingAccomplice ∧
    -- 4. 违法状态待查严格保持未定；合法状态直接放行
    precursorThreeTierRoute.expected .undetermined false .ephedrineTier1kg 2_000 = .undeterminedOutcome ∧
    precursorThreeTierRoute.expected .negated false .ephedrineTier1kg 2_000 = .lawfulPermitted := by
  refine ⟨fun f => rfl, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-! ## 四、链条 4：非罪涉毒 3 年期行政处置与《禁毒法》一致性（严格 36 个日历月） -/

/-- 非罪涉毒 3 年期行政处置边界联合验证模型（社区康复、禁业限制、驾驶证申请与注销）。 -/
@[legal_model] def nonCriminalThreeYearControlCheck :
    LegalModel (FactStatus → Option Nat → FactStatus × FactStatus × FactStatus × FactStatus) :=
  ⟨{ source := ⟨⟨.pending "hainan_ftp_anti_drug_2026" "海南自由贸易港禁毒条例",
       "2026-03-01", .ordinary 44, "1"⟩,
       "对被解除强制隔离戒毒的人员，作出强制隔离戒毒决定的公安机关可以责令其在户籍所在地或者现居住地接受不超过三年的社区康复，并出具戒毒人员社区康复决定书。"⟩
     supporting :=
       [⟨⟨⟨.pending "hainan_ftp_anti_drug_2026" "海南自由贸易港禁毒条例",
          "2026-03-01", .ordinary 47, "1"⟩,
          "三年内有吸食、注射毒品行为或者解除强制隔离戒毒措施未满三年的人员，用人单位不得安排其从事下列工作："⟩,
         .relatedProvision, "衔接第47条从业禁止36个日历月边界。"⟩]
     methods := [.literal, .systematic]
     conclusion := "社区康复（≤36个月）与《禁毒法》一致；解除强制隔离戒毒满36个月自动解除第47条与第48条第1款限制，未核定月数时保持待定。"
     scopeNote := "所有三年期间均按 36 个日历月精确计量，不作 1095 天近似。" },
   fun released monthsSinceRelease =>
     let m := monthsSinceRelease.getD 0
     let rehabOk := if monthsSinceRelease.isSome then art44CommunityRehab released .established m else .undetermined
     let empBar := art47EmploymentRestriction .negated monthsSinceRelease
     let lic := art48LicenseAction .negated monthsSinceRelease .negated .negated .negated
     (rehabOk, empBar, lic.1, lic.2)⟩

theorem three_year_admin_control_and_drug_control_bridge :
    -- 1. 社区戒毒 3 年与《禁毒法》第 33 条严格 36 个月无余日一致
    communityTerm.expected (some (36, false)) = .established ∧
    communityTerm.expected (some (35, false)) = .negated ∧
    -- 2. 第 44/47/48 条 35 vs 36 vs 37 个月及未核定月数精确边界
    nonCriminalThreeYearControlCheck.expected .established (some 35) = (.established, .established, .established, .negated) ∧
    nonCriminalThreeYearControlCheck.expected .established (some 36) = (.established, .negated, .negated, .negated) ∧
    nonCriminalThreeYearControlCheck.expected .established (some 37) = (.negated, .negated, .negated, .negated) ∧
    nonCriminalThreeYearControlCheck.expected .established none = (.undetermined, .undetermined, .undetermined, .negated) := by
  decide

/-! ## 五、全模块法源条号与 supporting 锚点编译期锁 -/

theorem anchor_locations :
    venueAndSubstanceThreeTierRoute.provision.article = .ordinary 21 ∧
    (venueAndSubstanceThreeTierRoute.supporting.map (fun s => s.provision.article)) =
      [.ordinary 347, .ordinary 348] ∧
    carrierNarcoticsDualTrack.provision.article = .ordinary 53 ∧
    (carrierNarcoticsDualTrack.supporting.map (fun s => s.provision.article)) = [.ordinary 2] ∧
    precursorThreeTierRoute.provision.article = .ordinary 25 ∧
    (precursorThreeTierRoute.supporting.map (fun s => s.provision.article)) = [.ordinary 350] ∧
    nonCriminalThreeYearControlCheck.provision.article = .ordinary 44 ∧
    (nonCriminalThreeYearControlCheck.supporting.map (fun s => s.provision.article)) = [.ordinary 47] := by
  decide

end CnLaw.Semantics.Administrative.HainanFtp.AntiDrugThreeTierBridge
