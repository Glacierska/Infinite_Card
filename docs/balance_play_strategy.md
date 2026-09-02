# 平衡模拟出牌策略

本文件说明 `balance/deck_strategies.json` 的配置约定。RunBrowse 与固定回归分析
都会在开始模拟时加载该文件，并按选中的卡组 ID 选择策略档案；它不替代玩家在客户端中的自主操作。

`default` 是没有单独档案的卡组回退策略；`decks.chaos_phases` 是 Chaos Phases Build
的专属档案。新增构筑时应在 `decks` 下新增同名 ID，而不是在模拟器中继续添加硬编码分支。
RunBrowse 的卡组栏会显示本次加载到的策略摘要，作为配置是否生效的直接检查点。

## 配置字段

| 字段 | 作用 |
| --- | --- |
| `playStrategy` | 使用 `STRATEGIC` 或 `GREEDY` 战斗决策器。 |
| `drawSideForSacrifice` | 手牌有受祭品限制的单位时，允许优先抽副牌堆。 |
| `tntThreatThreshold` / `breadMissingHealthThreshold` | TNT 清场与面包恢复的最低触发阈值。 |
| `requireIncomingForFinalSacrifice` | 最后一个可用祭品是否必须存在 Incoming 威胁时才能牺牲。 |
| `trimDeckAt` | 达到此牌数后，路线优先级提高休整与重复卡整理。 |
| `restValueWhenTrim` / `eliteValueWhenTrim` / `eventValueWhenTrim` | 牌组变厚后的路线节点评分。 |
| `rewardDeckLimit` / `rewardMinValue` | 牌组达到上限后，仅收取超过阈值的奖励。 |
| `minimumCheapUnits` | 选奖时希望保留的低费无祭品单位数量。 |
| `duplicateCardPenalty` / `duplicateItemPenalty` | 重复奖励的降权值。 |
| `sacrificeCardSoftCap` / `sacrificeCardPenalty` | 高祭品单位已经过多时的额外降权。 |
| `combatWeights` | 战斗出牌评分的嵌套权重对象；其字段直接影响战略模式的卡牌、线路和祭品选择。 |

`combatWeights` 可按卡组或 `phases` 覆盖，缺失字段继承默认值：

```json
"combatWeights": {
  "incomingThreatWeight": 4.0,
  "emptyLaneThreatWeight": 3.0,
  "attackWeight": 8.0,
  "healthWeight": 3.0,
  "materialCostWeight": 2.0,
  "sacrificeCostWeight": 3.0,
  "sigilWeight": 4.0,
  "focusFireBoardWeight": 4.0,
  "lifeLinkBoardWeight": 5.0
}
```

- `incomingThreatWeight` 与 `emptyLaneThreatWeight` 分别控制单位对可见 Incoming 威胁及空线路威胁的响应强度。
- `attackWeight`、`healthWeight`、`materialCostWeight`、`sacrificeCostWeight` 和 `sigilWeight` 控制战略模式的单位基础价值与牺牲保留价值。
- `focusFireBoardWeight`、`lifeLinkBoardWeight` 控制带对应印记的单位随己方场面规模获得的协同加分。

这些字段只在 `STRATEGIC` 战斗决策器中生效；`GREEDY` 保持默认贪婪评分，作为稳定的对照基线。

卡组档案还可以提供可选的 `phases` 子对象，用于按路线深度覆盖策略字段：

```json
{
  "trimDeckAt": 12,
  "phases": {
    "early": { "minimumCheapUnits": 5 },
    "mid": { "trimDeckAt": 11, "rewardMinValue": 24.0 },
    "late": { "requireIncomingForFinalSacrifice": true }
  }
}
```

`early` 对应 depth 1-3，`mid` 对应 depth 4-6，`late` 对应 depth 7 及以后。
阶段中未出现的字段继承该卡组基础档案；未配置阶段时行为与旧配置完全一致。
阶段策略会同时作用于路线选择、战斗决策和奖励/牌组整理决策。自动反馈当前优化基础档案，阶段覆盖由配置显式维护，避免把不同阶段的参数混成一个全局候选。

## 决策优先级

每个玩家主行动阶段按以下顺序重复执行，直到没有合法动作或达到行动上限：

1. **首领拦截**：恶魂火球已经锁定己方单位时，优先使用 `fireball_block`。
2. **紧急清场**：`TNT` 只有在目标及相邻线路的总威胁达到阈值时使用，避免空炸。
3. **立即布防或抢压**：优先把无需献祭、当前材料足够的单位放在 Incoming 威胁最高的空线路。
4. **受控献祭**：仅在现有单位能够支付目标费用时献祭；优先牺牲价值最低且不占目标线路的单位。献祭完成后必须继续打出原定目标，不能改选另一张牌。
5. **恢复**：面包只在受伤总值达到阈值时使用。

## 牌堆与牺牲

- 主牌堆不放小鸡。小鸡与面包来自默认副牌堆。
- 手牌存在因祭品不足而无法打出的单位时，策略优先从副牌堆抽取，准备祭品后再继续主牌堆。
- 副牌堆抽取是模拟器对原版“抽副牌堆”交互的显式建模，不能把小鸡误计为 Chaos 构筑的主牌堆卡。

## Chaos Phases Build

目标是大师难度完整路线约 `40%` 固定种子通关率。构筑以早期压力与四种相位展示并存：

- 双 `bat`：一费飞行，用于前两回合抢先处理无拦截线路。
- 双越界相 I `blaze`：稳定的飞行直伤与金血，不依赖祭品。
- `frog` 失序相、`wither_skeleton` 叠相、`evoker` 越界相 I、`ravager` 越界相 I：分别覆盖四个阶段的战斗表现。
- 两张越界相 I `cow` 分别承担金血前排和生命联结，`illusioner` 叠相用于在中盘维持集中输出与扰乱。
- 清场、恢复和祭品仍来自副牌堆，避免功能牌挤占主牌堆的前两回合单位密度。

队长、铁傀儡、花与恶魂均不属于该构筑。构筑禁止用不可常规获得的牌来掩盖策略问题。

## 完整路线策略

- 当前 `chaos_phases` 档案在 11 张后优先进入休整节点整理重复低价值卡，而非为了短期奖励优先进入精英或事件。
- 选奖按曲线缺口评分，而非只按裸身材：低费无祭品单位不足五张时优先补足；已有三个以上祭品费用单位后，额外高祭品奖励会降权。
- 当前配置在牌组达到十张后，只收取评分至少为 22 的奖励。低价值重复牌、重复道具和不能改善曲线的奖励应跳过。

## 校准规则

- 用 `balanceOptimizer -PbalanceRuns=120 -PbalanceDifficulty=MASTER -PbalanceDeck=chaos_phases` 校验。
- 统计范围是完整路线而非单场战斗；失败需先区分为出牌策略、路线/奖励节奏或出怪节奏问题。
- 不以放宽断言或改动卡牌基础数值伪造目标通关率。卡牌数值改动仍遵循 `docs/balance_simulation_two_layer_design.md`。

## 经验反馈

Dashboard 的 **Run Training & Analysis** 与 Gradle 的 `strategyExperienceFeedback` 都调用同一个离线反馈循环。
它只评估出牌策略，不修改卡牌、卡组或敌方出怪参数。RunBrowse 的策略字段可直接编辑；
点击 Run Training & Analysis 会先把当前字段保存为所选卡组的独立策略档案，再开始本轮反馈。

- 候选只在当前档案附近做受限变动：TNT / 面包阈值、最后祭品安全开关、牌组整理时机、奖励阈值、低费单位下限、重复奖励惩罚，以及战斗威胁、身材、费用和印记权重。
- 在单字段候选之后，预算允许时还会评估受限双字段组合（例如 trim + 奖励阈值、trim + 最后祭品安全），组合仍需通过轮换验证、轮换 holdout 和固定 regression 审计。
- 当前反馈候选还覆盖战斗模式、副牌抽取开关、奖励牌组上限、祭品卡上限/惩罚、重复道具惩罚以及牌组整理后的休整/精英/事件路线权重；候选数量由预算控制。候选池超过本轮训练容量时，除 baseline 外的候选会按分析轮次轮换，避免固定列表前缀长期垄断验证机会。最近两份同卡组、同难度报告中确实改变过配对训练决策的候选，会在下一轮优先保留，其余名额继续轮换；结果会记录实际路线局数。
- 在单字段候选之后，预算允许时还会评估受限双字段组合（例如牌组整理时机 + 奖励阈值、牌组整理时机 + 最后祭品安全），组合仍需通过轮换验证、轮换 holdout 和固定 regression 审计。
- 战斗权重候选采用局部双向扫描：每个权重都同时生成上调和下调候选，步长按当前权重自适应但限制在 `2-4` 点。默认攻击权重 `8` 会先比较 `6`、`8`、`10` 附近的方向；只有局部方向在独立分区稳定时，才适合继续扩大搜索。
- 在单字段候选之后，预算允许时还会评估受限双字段组合（例如 trim + 奖励阈值、trim + 最后祭品安全），组合仍需通过轮换验证、轮换 holdout 和固定 regression 审计。
- 常规 `balanceOptimizer` 继续使用固定回归种子，便于跨版本比较。策略反馈不使用这批种子做候选排名。
- 每个“卡组 ID + 难度”都有独立的分析轮次 `analysisEpoch`。每次完整反馈后轮次加一；训练集和验证集由卡组、难度、轮次和固定盐确定性派生，因而本轮可复现、下一轮会轮换，且二者不重叠。
- 留出集按卡组、难度和分析轮次轮换，不参与训练候选排名；固定 regression 分区保留给最终回归审计，避免每轮反复窥视同一批留出种子。
- Dashboard 的 `Training Budget`（接口参数 `trainingRuns`，并兼容旧参数 `fastRuns`）是整轮反馈的总路线预算，而非每个候选的重复次数。默认值为 `128`，支持的上限为 `1000`；预算会分配给训练、验证、轮换留出和固定 regression 检查，并尽量完整消费预算；
  `128` 档位为 6 个训练候选各 8 局、基线加 1 个候选各 32 局验证、各 4 局 holdout/regression。`256` 档位为 8 个训练候选各 16 局、基线加 2 个候选各 32 局验证、各 8 局 holdout/regression。
  `500` 档位为 8 个训练候选各 24 局、基线加 2 个候选各 64 局验证、各 32 局 holdout、各 26 局 regression，合计正好 500 局。`1000` 深度档位为 8 个训练候选各 48 局、基线加 2 个候选各 128 局验证、各 64 局 holdout、各 52 局 regression，合计正好 1000 局。
- 评分为 `通关率 x100 + 平均节点数 x1.5 - 平均战斗压力 x1.25`。候选必须在轮换验证和轮换留出集上都至少提升 `0.25` 分、通关率不下降、平均压力最多增加 `0.25`，才可能自动写回。
- 每次运行会写入 `balance/strategy_results/strategy-feedback-*.json`，其中含训练/验证/留出结果、各分区标识与种子基址、每方实际局数、建议和实际采纳状态。
- 训练阶段会为每条路线记录节点选择及成功的出牌、道具目标和牺牲动作。候选必须在与 baseline 相同的训练种子上改变至少一条路线，且变化路线占比达到 `12.5%`，才有资格消耗验证预算；零覆盖候选会保留训练诊断，但不会进入验证、holdout 或写回。报告的 `actualRouteRuns` 因此可能低于请求预算，这表示无效候选被提前筛除，而不是任务失败。
- Dashboard 会在任务状态和反馈面板中显示当前预算及自动采纳资格。预算低于 `128` 时只保留诊断建议；预算至少 `128` 时，候选还必须通过轮换留出集的同一门槛，
  且不触发最近一次已采纳字段的防振荡锁，才会写回 `balance/deck_strategies.json`。
- 每次完成循环都会追加到 `balance/strategy_history/<deck>__<difficulty>.jsonl`，记录分析轮次、三类分区、各阶段指标、建议及采纳或拒绝原因；轮次状态保存于同目录的 `feedback_state.json`。
- 策略文件和轮次状态使用临时文件原子替换；轮次递增还通过同目录锁文件保护，避免多个离线分析进程重复消费同一 epoch。
- 自动写回前会在固定 regression 分区上重新运行 baseline 与推荐候选；报告和 history 同时保存 regression 结果，任何固定回归退化都会阻止写回。

命令行入口示例：

```powershell
./gradlew.bat strategyExperienceFeedback -PstrategyDeck=chaos_phases -PstrategyDifficulty=MASTER -PstrategyRuns=128
```

需要更稳定的深度训练时使用 `-PstrategyRuns=1000`；这会显著增加运行时间，但不会改变候选、验证、holdout 和 regression 的独立分区。

自动采纳仅会改动当前卡组档案，`starter`、`weak` 首次保存时会创建自己的 `decks.<id>` 条目，
不会污染 `default` 或其他构筑。不同卡组与难度的经验不可直接互用。
