# 平衡模拟系统：两层判定设计

本文记录当前平衡模拟器的底层逻辑。文档中的公式可由支持 LaTeX 的 Markdown 阅读器渲染。

## 1. 总原则
模拟器分成两个部分：

| 部分 | 目标 | 是否决定卡牌数值 |
| --- | --- | --- |
| 卡牌相对强度分析 | 让同类、同层级、相近机制的卡牌强度分布紧凑合理。 | 是。 |
| 完整 run 与节奏模拟 | 判断当前地图路线、奖励成长、出怪预算、节点难度和通关率是否匹配。 | 否，只决定出怪节奏、路线难度和奖励节奏。 |

核心约束：

$$
\text{CardStatChange}
\leftarrow
\text{RelativePowerAnalysisOnly}
$$

$$
\text{SpawnPacingChange}
\leftarrow
\text{ClearRateAndRoutePressureDiagnostics}
$$

这意味着：如果僵尸和骷髅之间存在明显相对强度矛盾，系统应该从 `EnemySpawnValue` 分布、同桶变异系数、相近卡牌离群债务中判断卡牌候选；如果完整 run 通关率过高或过低，系统应该优先调整出怪节奏、地图路线、奖励节奏或难度配置，而不是直接改卡牌身材。

## 2. 卡牌相对强度分析
单卡强度使用敌方免费刷出价值：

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

来源可用性修正：

$$
\text{SourceAvailabilityMultiplier}
=
\begin{cases}
0.65, & \text{card has TOKEN} \\
1.00, & \text{otherwise}
\end{cases}
$$

`TOKEN` 表示该生物主要由其他卡牌或战斗规则生成，例如 `slimelet` 和 `vex`。它不提供正向机制预算，并且在强度分布中会进入带 `TOKEN` 标记的桶，避免和普通 0 费可直接打出的卡牌混淆。

身材价值：

$$
\text{BodyValue}
=
2.0A
+
1.2H
+
0.45AH
$$

机制价值：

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

其中 $C_s$ 是载体适配系数。`FLYING` 这类机制不再按固定线性加值处理，而是按攻击和生命缩放：

$$
C_{\text{FLYING}}
=
\text{clamp}(0.18 + 0.18A + 0.06H,\ 0.18,\ 1.15)
$$

因此 1/1 飞行单位仍有绕过阻挡的优势，但不会直接吃满高阶飞行单位的机制预算。

成长类机制使用目标差额折现，而不是固定线性加值：

$$
\text{GrowthValue}
=
\max(0,\ V_{\text{target}} - V_{\text{current}})
\times
\text{clamp}(0.30 + 0.12H + 0.04A,\ 0.30,\ 0.78)
\times
\frac{1}{\max(1,\ H_{\text{target}} - H_{\text{source}})+1}
$$

这让 `tadpole -> frog` 的价值位于幼体裸身材和完整青蛙之间，并随幼体生存难度与成长回合自动折现。

免费刷出层级修正：

$$
\text{FreeSpawnTierValue}
=
0.4M
+
1.0S
$$

高摆动修正：

$$
\text{VolatilityValue}
=
\begin{cases}
0.15 \times (\text{BodyValue}+\text{MechanicValue}), & \text{高摆动机制} \\
0, & \text{普通机制}
\end{cases}
$$

分布紧凑度使用两个信号：

$$
\text{CV}
=
\frac{\sigma}{\mu}
$$

$$
\text{RangeRatio}
=
\frac{\max(V_{bucket})}{\max(0.001,\min(V_{bucket}))}
$$

同桶紧凑债务：

$$
\text{BucketCompactnessDebt}
=
\max(0, \text{CV}_{bucket}-0.32)
\times
\text{BucketCardCount}
\times
12
+
\max(0, \text{RangeRatio}_{bucket}-1.75)
\times
\text{BucketCardCount}
\times
5
$$

`CV` 负责判断整体离散，`RangeRatio` 负责抓同桶最大/最小差距。这样可以避免某个高值离群卡被桶均值摊薄后，`Debt` 仍然显示为 0。

整体紧凑债务：

$$
\text{GlobalCompactnessDebt}
=
\max(0, \text{CV}_{global}-0.55)
\times
30
$$

候选卡牌分数：

$$
\text{CardCandidateScore}
=
1.35\Delta\text{ComparableOutlierDebt}
+
3.0\Delta\text{FindingCount}
+
0.75\Delta\text{CompactnessDebt}
-
\text{ComplexityPenalty}
$$

其中所有 $\Delta$ 都表示“基线债务减去候选债务”。该分数不读取单局胜率，也不读取完整 run 通关率。

## 3. 完整 run 与出怪节奏模拟
当前主分析流程跑完整 run，而不是只跑单局战斗：

```text
生成地图
-> 自动选路
-> 进入普通/精英/Boss 战斗
-> 战斗胜利后选择奖励卡
-> 事件和休整节点改变牌组
-> 直到 Boss 胜利或任一战斗失败
```

单局 `BattleSimulator` 仍然保留，但它现在是完整 run 模拟的底层战斗执行器，也可用于旧的战斗矩阵 CLI 调试。

模拟器每场战斗内部的出怪节奏由配置文件控制；正式 Adventure 战斗由运行时
`ThemeEnemyIntentPlanner` 调用相同的 `SpawnValuePacingPlanner`，避免分析器和游戏实际节奏分离：

```text
balance/spawn_value_pacing.json
```

配置不再声明固定双怪回合。难度、深度、主题和节点类型共同生成本场
`expectedValue`，每回合按下式更新压力债务：

$$
D_{t+1}=D_t+V_{actual}-V_{expected}
$$

默认回合先安排一个敌人；单怪后的债务低于负阈值时追加第二个敌人，债务高于
正阈值时安排空回合恢复。正负阈值的绝对值为
`expectedValue * ratioAt(turn)`，ratio 在战斗过程中先上升再下降。配置同时限制
连续双怪与连续空回合的次数，防止校准参数制造不可读的尖峰。

校准报告中的终局债务使用本场 `expectedValue` 归一化，避免不同难度、深度和
节点的绝对值不可直接比较。Yendor 指标只统计“敌人已经出现在 Incoming，但因
线路被占而连续四回合无法部署”的真实阻塞；计划中的空回合以及全部预定敌人已
处理后的残局不会被误算为出怪节奏故障。门禁同时检查绝对灾难上限和相对当前
正式配置的回归幅度，防止用一个脱离生产基线的固定阈值拒绝所有候选。

每回合允许压力：

$$
\text{AllowedWaveBudget}
=
(
B_0
+
G_t t
+
D_d d
+
N
+
R
)
\times
G
\times
M_n
$$

符号说明：

| 符号 | 含义 |
| --- | --- |
| $B_0$ | 基础压力预算。 |
| $G_t$ | 每回合预算成长。 |
| $t$ | 当前回合。 |
| $D_d$ | 地图深度成长。 |
| $d$ | 地图深度。 |
| $N$ | 节点类型加值，例如普通、精英、Boss。 |
| $R$ | 双怪或爆发回合加值。 |
| $G$ | 全局游戏难度倍率。 |
| $M_n$ | 节点难度倍率。 |

波次压力：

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
C_{combo}
\times
C_{timing}
$$

压力平衡：

$$
\text{WavePressureBalance}
=
\frac{\text{WaveLoad}}{\text{AllowedWaveBudget}}
$$

判定区间：

| 区间 | 解释 |
| ---: | --- |
| $<0.55$ | 太空，节奏偏低。 |
| $0.55-0.85$ | 偏低，可作为缓冲回合。 |
| $0.85-1.15$ | 健康。 |
| $1.15-1.35$ | 高压但可接受。 |
| $>1.35$ | 过载。 |

## 4. 报告如何阅读
Dashboard 保留两块主要分析：

+ `Card Strength Distribution`：展示所有生物卡的 `EnemySpawnValue`、桶内均值、标准差、变异系数和紧凑债务。
+ `Theme Spawn Analysis`：展示各主题的实际路线胜率、平均压力，以及普通/精英场景的期望价值、ratio 曲线和连续波次限制。

读取顺序：

1. 先看 `Card Strength Distribution`，判断卡牌相对强度是否离散。
2. 再看 `Theme Spawn Analysis`。如果通关率异常但卡牌分布健康，应优先调整价值债务出怪节奏、路线难度、奖励节奏或 `balance/spawn_value_pacing.json`。
