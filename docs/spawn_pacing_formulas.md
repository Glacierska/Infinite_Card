# 出怪价值与价值债务节奏

本文记录 Infinite Card 当前采用的敌方价值与价值债务节奏，并保留用于设计复核的波次压力公式。

当前配置还支持 `themeCreatureValueMultipliers`。它只作用于指定主题的价值债务估算，不改变卡牌实际攻击、生命或词条效果；运行时 Adventure planner 与 balanceTest 模拟器读取同一份配置。

核心目标：

+ 只评估敌方出怪，不把玩家方牌组、玩家操作和玩家费用纳入公式。
+ 用一个公式评估单个敌人的出怪价值。
+ 用另一个公式评估某一回合或某一波敌人同时出现时的节奏压力。
+ 让系统不仅能判断“某个敌人强不强”，还能判断“它在这个时间点、和这些敌人一起出现是否合理”。

## 0. 当前模拟系统的两层原则
当前模拟系统把平衡判断拆成两层：

| 层级 | 输入 | 输出 | 用途 |
| --- | --- | --- | --- |
| 卡牌相对强度分析 | `cards.json`、卡牌身材、费用、sigil 预算 | `EnemySpawnValue` 分布、桶内紧凑度、相近卡牌离群债务 | 决定卡牌数值候选排序。 |
| 对局与出怪节奏模拟 | 出怪节奏配置、节点类型、地图深度、游戏难度、对局胜率 | 每回合 `WavePressureBalance`、胜率诊断、压力过载/偏低标记 | 决定出怪节奏配置是否需要调整。 |

强约束：

$$
\text{CardAdjustmentScore}
=
f(\text{RelativePowerDebt}, \text{DistributionCompactnessDebt})
$$

$$
\text{SpawnPacingAdjustment}
=
g(\text{WinRate}, \text{AveragePressure}, \text{WavePressureBalance})
$$

因此：

+ 卡牌数值调整不再由胜率直接决定。
+ 胜率只说明当前出怪节奏相对玩家测试代理是否过松或过紧。
+ 如果胜率异常但卡牌相对强度分布健康，优先调整 `balance/spawn_value_pacing.json`。
+ 如果胜率健康但卡牌强度分布离散，仍然会提示卡牌相对强度问题。

### 0.1 主题与节点场景

固定的双怪回合模板已经移除。`spawn_value_pacing.json` 通过难度、深度、主题和
节点类型倍率生成本场的 `expectedValue`。每回合按
`debtAfter = debtBefore + actualValue - expectedValue` 更新压力债务：默认先安排一
个敌人，单怪后的债务低于负阈值时追加第二个敌人，债务高于正阈值时安排空回合
恢复。阈值为 `expectedValue * ratioAt(turn)`，其中 ratio 曲线在一场战斗内先升
后降，并分别限制连续双怪与连续空回合次数。

Theme Spawn Analysis 如果把某个主题标为节奏异常，应优先校准该主题倍率或场景
曲线，而不是直接修改所有卡牌数值。

强度分布的桶内债务不只看变异系数。系统同时检查：

+ `CV/Limit`：桶内标准差相对均值的比例，当前阈值为 `0.32`。
+ `Range/Limit`：同桶最大 `EnemySpawnValue` / 最小 `EnemySpawnValue`，当前阈值为 `1.75`。
+ `Debt`：由 `CV` 超额和 `Range` 超额共同生成；因此某个桶即使 CV 没超过阈值，只要最大/最小差距明显过大，也会产生非零债务。

## 1. 两层公式结构
推荐拆成两层：

| 公式 | 作用 | 回答的问题 |
| --- | --- | --- |
| `EnemySpawnValue` | 单个敌人的出怪数值。 | 这个敌人本身值多少压力？ |
| `WavePressureBalance` | 某一回合或某一波的节奏权衡值。 | 这一波在当前回合出现是否过载？ |

关系如下：

$$
\text{EnemySpawnValue}(\text{card})
\rightarrow
\text{WaveLoad}(\text{turn})
\rightarrow
\text{WavePressureBalance}(\text{turn})
$$

直觉上：

+ `EnemySpawnValue` 负责评估单卡。
+ `WaveLoad` 负责把同一波敌人加总，并考虑组合风险。
+ `WavePressureBalance` 负责把实际波次压力和该回合允许压力做比较。

## 2. 公式一：EnemySpawnValue
`EnemySpawnValue` 表示一个敌人被系统免费刷出时，对战局造成的基础压力。

总公式：

$$
\text{EnemySpawnValue}
=
\left(
\text{BodyValue}
+
\text{MechanicValue}
+
\text{FreeSpawnTierValue}
+
\text{VolatilityValue}
\right)
\times
\text{SourceAvailabilityMultiplier}
$$

### 2.1 BodyValue：身材价值
身材价值只看攻击和生命：

$$
\text{BodyValue}
=
2.0A
+
1.2H
+
0.45AH
$$

其中：

| 符号 | 含义 |
| --- | --- |
| $A$ | 敌人的攻击力。 |
| $H$ | 敌人的生命值。 |

设计解释：

+ 攻击权重大于生命，因为 incoming 敌人进场当回合就会行动。
+ 生命仍然重要，因为它决定敌人是否能持续占 lane。
+ $AH$ 用来表达“既能打又能站”的复合威胁。

### 2.2 SourceAvailabilityMultiplier：来源可用性修正
部分生物不是正常奖励/手牌中的 0 费卡，而是由其他卡牌或战斗规则生成。例如 `slimelet` 来自 `SPLIT`，`vex` 来自 `COMMAND`。这类卡牌会带有 `TOKEN` sigil。

$$
\text{SourceAvailabilityMultiplier}
=
\begin{cases}
0.65, & \text{card has TOKEN} \\
1.00, & \text{otherwise}
\end{cases}
$$

设计解释：

+ `TOKEN` 本身不提供正向机制预算。
+ `TOKEN` 把“生成出来以后站场的压力”和“玩家可以直接把 0 费卡打出”的可用性差异区分开。
+ `TOKEN` 卡在强度分布中会进入带 `TOKEN` 标记的桶，避免和普通 0 费卡被同桶硬比较。

例子：

$$
\text{Skeleton}(1/1)
=
2.0 \times 1
+
1.2 \times 1
+
0.45 \times 1 \times 1
=
3.65
$$

$$
\text{Zombie}(3/2)
=
2.0 \times 3
+
1.2 \times 2
+
0.45 \times 3 \times 2
=
11.10
$$

这说明在纯身材层面，`3/2 zombie` 显著高于 `1/1 skeleton`，系统后续应该把它视为更高阶的出怪压力。

### 2.3 MechanicValue：机制价值
机制价值基于印记预算。现有数据来源可以使用：

```text
balance/sigil_budget.csv
```

公式：

$$
\text{MechanicValue}
=
2.0
\times
\sum
(
B_s
\times
T_s
\times
I_s
\times
C_s
)
$$

其中：

| 符号 | 含义 |
| --- | --- |
| $B_s$ | 某个 sigil 在 `sigil_budget.csv` 中的 `power_budget`。 |
| $T_s$ | 触发时机系数。 |
| $I_s$ | 实装状态系数。 |
| $C_s$ | 载体适配系数，用来表达该 sigil 的收益是否依赖卡牌自身攻击、生命或身材。 |

触发时机系数建议：

| 机制类型 | $T_s$ | 原因 |
| --- | ---: | --- |
| attack | 1.20 | 进场当回合就可能触发。 |
| control | 1.25 | 控制会改变节奏，不只是换血。 |
| summon / split | 1.25 | 额外单位会增加后续压力。 |
| mobility | 1.10 | 会破坏玩家对 lane 的预期。 |
| passive / defense | 0.90 | 稳定但通常不爆发。 |
| death | 0.85 | 强，但需要死亡触发。 |

实装状态系数建议：

| 实装状态 | $I_s$ |
| --- | ---: |
| implemented | 1.00 |
| partial | 0.60 |
| placeholder / future | 0.00 |

设计解释：

+ 不同 sigil 不能只按“数量”算，`POISON`、`MIRE`、`SPLIT`、`EXPLODE_ON_DEATH` 的节奏影响完全不同。
+ attack 类机制在敌方身上更危险，因为 incoming 进场后马上攻击。
+ death 类机制不一定马上触发，所以单体估值略低；但在波次组合中可能重新被放大。
+ `FLYING` 不再按固定加法估值，而是使用载体适配系数：

$$
C_{\text{FLYING}}
=
\text{clamp}(0.18 + 0.18A + 0.06H,\ 0.18,\ 1.15)
$$

这表示飞行确实能绕过阻挡制造直伤，但直伤收益取决于该单位实际攻击力和存活能力。`bat` 这种 1/1 飞行会获得飞行优势，但不会吃满高阶飞行单位的机制预算。

`VOID_LOCK` 也不应该按固定加法估值。它对低攻单位有“锁死”风险，且载体生命越高，玩家越难通过普通换血解除 lane 压制：

$$
C_{\text{VOID\_LOCK}}
=
\text{clamp}(0.70 + 0.16H - 0.04A + L,\ 0.80,\ 1.75)
$$

其中：

$$
L =
\begin{cases}
0.25, & A \le 1 \\
0, & A > 1
\end{cases}
$$

设计解释：

+ `VOID_LOCK` 的实际收益来自“让对位单位 -1 攻”，对大量 1 攻单位等价于临时破防失败。
+ 高血低攻控制体比高攻进攻体更容易形成长时间 lane 封锁，所以应获得更高机制估值。
+ 这类估值会让 `shulker` 这类高耐久控制单位在相对强度分析中更容易暴露，而不是被固定 sigil 预算低估。

`GROWTH` 不使用普通固定加值。成长单位的收益来自“幼体当前价值”和“成体目标价值”的差额，但这个差额需要经过存活概率和延迟回合折现：

$$
\text{GrowthValue}
=
\max(0,\ V_{\text{target}} - V_{\text{current}})
\times
P_{\text{survive}}
\times
D_{\text{delay}}
$$

其中：

$$
P_{\text{survive}}
=
\text{clamp}(0.30 + 0.12H + 0.04A,\ 0.30,\ 0.78)
$$

$$
D_{\text{delay}}
=
\frac{1}{\text{GrowthTurns}+1}
$$

$$
\text{GrowthTurns}
=
\max(1,\ H_{\text{target}} - H_{\text{source}})
$$

设计解释：

+ `GROWTH` 的强度高度依赖目标成体，不应该简单按一个固定 sigil 预算加分。
+ 幼体生命越低、需要成长的回合越多，越不应该接近成体完整价值。
+ 蝌蚪这类单位会被评估为“有潜力但需要存活兑现”的延迟强度，而不是普通 0/1，也不是完整青蛙。

### 2.4 FreeSpawnTierValue：免费刷出层级修正
敌人不是玩家手牌，不支付材料和献祭。因此费用不应该抵消敌人强度。

但费用可以作为设计层级提示：如果一张牌原本被设计为高费牌，被系统免费刷出时应该提高出怪价值。

公式：

$$
\text{FreeSpawnTierValue}
=
0.4M
+
1.0S
$$

其中：

| 符号 | 含义 |
| --- | --- |
| $M$ | 卡牌材料费用。 |
| $S$ | 卡牌献祭费用。 |

设计解释：

+ 材料费用是轻量提示，所以权重低。
+ 献祭费用通常代表更高设计层级，所以权重更高。
+ 这个值不是“玩家付费成本”，而是“系统免费刷出时的危险提醒”。

### 2.5 VolatilityValue：事故风险修正
有些敌人平均强度不一定最高，但会制造高摆动局面，例如：

+ `EXPLODE_ON_DEATH`
+ `COMMAND`
+ `SPLIT`
+ `MIRE`
+ 强随机或强位移机制

建议公式：

$$
\text{VolatilityValue}
=
\begin{cases}
0.15 \times (\text{BodyValue} + \text{MechanicValue}), & \text{高摆动敌人} \\
0, & \text{普通敌人}
\end{cases}
$$

设计解释：

+ 事故风险不是常规强度，而是体感风险。
+ 它主要用于提醒系统：这类敌人不适合过早、过密或和另一个强机制敌人同时刷出。

## 3. 公式二：WavePressureBalance
`WavePressureBalance` 评估某一回合出怪是否合理。

总公式：

$$
\text{WavePressureBalance}
=
\frac
{\text{WaveLoad}}
{\text{AllowedWaveBudget}}
$$

如果结果接近 1，说明这一波符合该回合的压力预算；如果明显大于 1，说明过载。

## 4. WaveLoad：实际波次压力
实际波次压力由同一波敌人的出怪数值加总，再乘以数量、组合和时机修正。

公式：

$$
\text{WaveLoad}
=
\left(
\sum_{i=1}^{n}
\text{EnemySpawnValue}(e_i)
\right)
\times
C_n
\times
C_{\text{combo}}
\times
C_{\text{timing}}
$$

其中：

| 符号 | 含义 |
| --- | --- |
| $e_i$ | 本波中的第 $i$ 个敌人。 |
| $n$ | 本波敌人数量。 |
| $C_n$ | 数量修正。 |
| $C_{\text{combo}}$ | 组合修正。 |
| $C_{\text{timing}}$ | 回合时机修正。 |

### 4.1 数量修正
双怪不只是两个单怪相加，因为它们会同时占 lane、同时攻击、同时消耗处理能力。

公式：

$$
C_n
=
1
+
0.18(n - 1)
$$

例子：

| 本波数量 | $C_n$ |
| ---: | ---: |
| 1 | 1.00 |
| 2 | 1.18 |
| 3 | 1.36 |

当前普通出怪最多常见为 2，所以重点看 1 和 2。

### 4.2 组合修正
组合修正用于识别“两个单独看还行，但一起刷就很凶”的情况。

建议从 1.00 开始叠加：

$$
C_{\text{combo}}
=
1.00
+
P_{\text{burst-control}}
+
P_{\text{multi-mechanic}}
+
P_{\text{synergy}}
+
P_{\text{high-attack}}
$$

推荐项：

| 条件 | 加值 |
| --- | ---: |
| 同波同时包含爆发和控制 | +0.15 |
| 同波包含两个以上高机制敌人 | +0.12 |
| 同波存在重复协同，例如 `PACK_TACTICS` | +0.10 |
| 同波单位都高攻击 | +0.08 |

设计解释：

+ `creeper + spider` 应该比 `zombie + skeleton` 更危险。
+ `wolf + wolf` 这类重复协同应该额外加权。
+ 高攻击双怪会造成突然掉血，即使它们没有复杂机制也要加权。

### 4.3 时机修正
同样强度的敌人，越早出现越危险。

公式可以用分段函数：

$$
C_{\text{timing}}
=
\begin{cases}
1.25, & t \le 3 \\
1.15, & 3 < t \le 5 \\
1.00, & 5 < t \le 8 \\
0.95, & t > 8
\end{cases}
$$

其中 $t$ 是玩家回合数。

设计解释：

+ 前 3 回合玩家资源和场面都较少，所以同样的怪更危险。
+ 第 6 回合开始进入第一次双怪压力点，使用标准倍率。
+ 后期玩家通常已有更多工具，所以单个波次的相对压力略降。

## 5. AllowedWaveBudget：该回合允许压力
`AllowedWaveBudget` 表示某个回合理论上可以承受的出怪压力。

公式：

$$
\text{AllowedWaveBudget}
=
B_0
+
G_t t
+
D_d d
+
N
+
R
$$

其中：

| 符号 | 含义 | 建议值 |
| --- | --- | ---: |
| $B_0$ | 基础预算 | 8.0 |
| $G_t$ | 每回合成长 | 1.8 |
| $t$ | 玩家回合数 | 当前回合 |
| $D_d$ | 深度成长 | 1.2 |
| $d$ | 地图深度 | 当前节点深度 |
| $N$ | 节点类型修正 | 普通 0，精英 5，Boss 7 |
| $R$ | 爆发回合额度 | 双怪回合 4，否则 0 |

节点类型修正：

| 节点类型 | $N$ |
| --- | ---: |
| normal | 0 |
| elite | 5 |
| boss | 7 |

爆发回合额度：

$$
R
=
\begin{cases}
4, & \text{计划双怪回合} \\
0, & \text{普通单怪回合}
\end{cases}
$$

设计解释：

+ 回合越往后，允许压力越高。
+ 地图深度越深，允许压力越高。
+ 精英和 Boss 节点可以更高压。
+ 双怪回合不是异常，而是设计出来的压力点，所以给额外预算。

## 6. 判定区间
最终使用：

$$
\text{WavePressureBalance}
=
\frac
{\text{WaveLoad}}
{\text{AllowedWaveBudget}}
$$

推荐解释：

| 数值区间 | 判断 | 设计处理 |
| ---: | --- | --- |
| $< 0.55$ | 太空 | 可以提前强怪、增加机制怪、提高双怪频率。 |
| $0.55 - 0.85$ | 偏低 | 适合作为缓冲回合。 |
| $0.85 - 1.15$ | 健康 | 默认合理。 |
| $1.15 - 1.35$ | 高压但可接受 | 适合精英、深层或关键压力点。 |
| $> 1.35$ | 过载 | 应拆波、后移、换弱怪或降低机制组合。 |

额外报警规则：

| 条件 | 判断 |
| --- | --- |
| 连续 2 回合 $> 1.15$ | 持续压迫，可能比单次爆发更危险。 |
| 相邻回合跳升 $> 0.45$ | 节奏突刺，可能造成“不讲理”的体感。 |
| 第一次双怪回合 $> 1.25$ | 新手和普通战斗风险较高。 |
| 早期回合出现高摆动敌人组合 | 即使平均值不高，也应该标记人工复查。 |

## 7. 示例：Skeleton 与 Zombie
假设：

+ `skeleton` 为 1 攻 1 血，无 sigil。
+ `zombie` 为 3 攻 2 血，无 sigil。

Skeleton：

$$
\text{EnemySpawnValue}_{skeleton}
=
2.0 \times 1
+
1.2 \times 1
+
0.45 \times 1 \times 1
=
3.65
$$

Zombie：

$$
\text{EnemySpawnValue}_{zombie}
=
2.0 \times 3
+
1.2 \times 2
+
0.45 \times 3 \times 2
=
11.10
$$

结论：

+ `zombie` 的单体出怪数值约为 `skeleton` 的 3.04 倍。
+ 如果它们在敌方牌池中拥有接近的出现频率，系统应该认为 `zombie` 承担了更高压力角色。
+ 如果设计目标是让二者同为早期基础敌人，应该降低 zombie 身材、提高 skeleton 机制价值，或在出怪节奏中后移 zombie。

## 8. 示例：第 6 回合双怪
假设第 6 回合刷出：

+ `zombie`，`EnemySpawnValue = 11.10`
+ `skeleton`，`EnemySpawnValue = 3.65`
+ 普通战斗，深度 1
+ 第 6 回合是双怪回合
+ 无特殊组合修正

实际波次压力：

$$
\text{WaveLoad}
=
(11.10 + 3.65)
\times
1.18
\times
1.00
\times
1.00
=
17.405
$$

允许压力：

$$
\text{AllowedWaveBudget}
=
8.0
+
1.8 \times 6
+
1.2 \times 1
+
0
+
4
=
24.0
$$

最终权衡：

$$
\text{WavePressureBalance}
=
\frac{17.405}{24.0}
=
0.725
$$

结论：

+ 这波在第 6 回合不算过载。
+ 但如果 zombie 出现在第 2 或第 3 回合，时机倍率会放大风险。
+ 如果同波不是 skeleton，而是 creeper、spider 或 cave_spider，组合修正和机制价值会显著提高。

## 9. 这套公式如何指导出怪节奏
建议代码化后按以下顺序使用：

1. 为每个敌人计算 `EnemySpawnValue`。
2. 为每个主题牌池生成原始出怪计划。
3. 按回合计算每一波的 `WavePressureBalance`。
4. 标记过载回合、太空回合、连续高压和节奏突刺。
5. 自动给出调整建议，而不是直接改数值。

建议调整优先级：

| 问题 | 优先考虑 |
| --- | --- |
| 单个敌人 `EnemySpawnValue` 明显离群 | 调整该敌人数值或机制。 |
| 某一回合 `WavePressureBalance` 过高 | 后移强敌、拆散组合、调整牌池顺序。 |
| 连续多回合高压 | 降低该主题牌池整体强度或增加缓冲回合。 |
| 早期回合高摆动 | 避免 creeper、spider、mire、split 等组合过早出现。 |
| 精英战太低压 | 增加机制敌人密度，而不是只堆身材。 |

## 10. 后续代码化注意事项
后续落地到模拟系统时，建议保留以下扩展点：

+ `sigil_budget.csv` 继续作为机制强度来源，不把 sigil 权重硬编码死。
+ 触发时机系数可以独立配置，方便后续调整。
+ `AllowedWaveBudget` 的参数应可配置，避免每次改节奏都改 Java 代码。
+ 报告中同时显示 `EnemySpawnValue` 和 `WavePressureBalance`，否则设计师只能看到结论，看不到原因。
+ 自动建议应区分“改卡牌数值”和“改出怪顺序”，不要把所有问题都归因于单卡强弱。

最低可读报告建议：

```text
Turn 6 NORMAL depth=1
Wave: zombie(11.10), skeleton(3.65)
WaveLoad: 17.41
AllowedBudget: 24.00
Balance: 0.73
Judgement: 偏低但可作为缓冲/基础波次
Suggestion: 不需要调整
```
