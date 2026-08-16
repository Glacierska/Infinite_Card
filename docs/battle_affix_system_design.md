# 战斗词缀系统草案

本文档定义 Infinite Card 的“战斗词缀”系统。目标不是简单增加怪物数量，而是让同一套卡牌、敌人和主题在不同局里产生不同判断压力。

## 设计目标

战斗词缀要解决三个问题：

1. **降低重复感**：同一主题、同一敌人牌组，在不同词缀下形成不同战术重点。
2. **制造明确决策**：玩家进入战斗前能看懂风险，并据此调整出牌、保留道具或选择路线。
3. **控制实现成本**：优先复用现有系统，例如 lane、incoming、pressure、materials、sigil、status、boss warning label 和模拟器参数。

战斗词缀不应该替代主题、精英、Boss。它是挂在战斗节点上的“局部规则修饰器”。

## 核心原则

| 原则 | 说明 |
| --- | --- |
| 可见 | 战斗开始前或开始时必须显示词缀名和效果，不能让玩家死于隐藏规则。 |
| 少量 | 普通战斗默认 0-1 个词缀，精英 1 个，Boss 默认不使用普通词缀。 |
| 可模拟 | 每个词缀必须能在 balanceTest 中被纯逻辑模拟，不依赖世界视觉。 |
| 可组合但不滥用 | 早期只允许单词缀；后期高难度可允许 2 个非冲突词缀。 |
| 主题优先 | 词缀应和 BattleTheme 有关联权重，避免完全随机导致风格糊掉。 |
| 不直接改卡牌相对强度 | 词缀影响本局规则或出怪节奏，不作为卡牌数值平衡依据。 |

## 当前卡牌生态约束

词缀设计必须贴合当前 `cards.json` 和已实现 sigil，而不是按通用卡牌游戏想象。

| 事实 | 对词缀设计的影响 |
| --- | --- |
| 非 Boss 生物 43 张中有 32 张攻击力 <= 1。 | 大范围 `ATK-2` 会让大量单位变成 0 攻，首版应优先使用 `-1`、临时禁用 sigil 或局部 lane 约束。 |
| 当前 `FLYING` 用户主要是 `bat`, `blaze`, `vex`，其中 `vex` 是 token。 | 反飞行词缀应是主题点缀，不应把飞行当成大规模主生态处理。 |
| 当前移动类用户只有 `enderman/BLINK` 和 `endermite/INSTABILITY`。 | 不宜做全体随机位移；位置变化应轻量、可读、主题化。 |
| 死亡触发用户包括 `chicken`, `creeper`, `slime`, `spider`, `magma_cube`。 | 死亡类词缀可以做，但必须排除 `TOKEN` 并限制每回合触发次数。 |
| 当前棋盘只有双方各 4 lane。 | 不应设计依赖大量单位、复杂群体位移或多层区域叠加的规则。 |
| 现有展示主要是 actionbar、lane status label、boss warning label。 | 首版不假设 sky tint、复杂粒子系统或动态卡面特效。 |

## 系统分层

```text
adventure
  选择本节点词缀：由节点类型、主题、深度、难度、seed 决定。

battle
  保存词缀状态并执行纯规则：修改 incoming、lane、materials、pressure、单位状态等。

world/client
  展示词缀：地图节点 lore、战斗 actionbar、场地 label、警告方块。

balanceTest
  批量模拟词缀影响：输出每个词缀的胜率、平均 pressure、平均回合数、失败原因。
```

当前首版已落地核心类：

| 文件 | 职责 |
| --- | --- |
| `battle/BattleAffix.java` | 当前词缀枚举：`NONE`、`HORDE`、`REINFORCEMENTS`、`RICH_VEIN`。 |
| `battle/BattleAffixRules.java` | 纯规则入口，当前处理敌方牌组调整和额外金币奖励。 |
| `adventure/BattleAffixSelector.java` | 根据主题、节点、深度、难度和 seed 选择词缀。 |
| `battle/BattleState` / `BattleSnapshot` | 保存并同步本局词缀；`RICH_VEIN` 的材料上限加成也在这里执行。 |

尚未落地的复杂词缀再引入 `BattleAffixState` / `BattleAffixView`。只有当词缀需要 lane 倒计时、单位实例状态或多层 UI 展示时，才值得增加这些结构。

## 数据结构草案

早期可以先用 Java 枚举和硬编码表，后期再迁移到 JSON。

```java
public enum BattleAffix {
    NONE,
    HORDE,
    RICH_VEIN,
    REINFORCEMENTS
}
```

第二阶段候选再考虑 `EYE_OF_THE_STORM`、`QUICKSAND`、`BLOOD_MOON`、`SCULK_INFECTION` 等，但它们不属于当前已实现首批。

后期 JSON 化时建议字段如下：

```json
{
  "id": "narrow_path",
  "nameKey": "affix.narrow_path.name",
  "descriptionKey": "affix.narrow_path.description",
  "tags": ["lane", "control"],
  "allowedNodeTypes": ["BATTLE", "ELITE"],
  "themeWeights": {
    "CAVE": 3,
    "DESERT_TEMPLE": 2,
    "ANCIENT_CITY": 2
  },
  "difficultyWeight": {
    "INTERN": 1,
    "NORMAL": 2,
    "HARD": 3
  },
  "dangerRating": 2,
  "conflicts": ["rich_vein"]
}
```

## 触发钩子

词缀规则不要散落在 `TurnEngine` 里，应该通过少数钩子进入。

| 钩子 | 时机 | 示例 |
| --- | --- | --- |
| `onBattleStart` | 战斗创建后、第一回合前 | 封锁 lane、给予初始资源、设置隐藏 incoming。 |
| `onPlayerTurnStart` | 玩家回合开始 | 生效地形伤害、恢复封锁倒计时。 |
| `onEnemyTurnStart` | 敌方回合开始 | 额外 incoming、敌方 buff。 |
| `beforeScheduleIncoming` | 出怪前 | 修改敌人数量、候选池、延迟显示。 |
| `afterUnitPlaced` | 单位入场后 | 给特定主题单位附加状态。 |
| `afterCombatResolved` | 战斗结算后 | 统计击杀、触发奖励或惩罚。 |

第一版建议只实现 `onBattleStart`、`onPlayerTurnStart`、`beforeScheduleIncoming` 三个钩子，足够覆盖多数变化，而且不会把系统做散。

## 首批词缀设计

第一批词缀按设计意图分为三类：空间限制、节奏修正、主题/印记互动。首版要优先选择“好模拟、好展示、低风险”的词缀；高波动词缀可以先作为高难或混沌模式候选。

### 设计修正原则

| 原则 | 说明 |
| --- | --- |
| 负反馈有上限 | 例如 `blood_moon` 不能因为玩家连续击杀而无限叠加敌人属性。 |
| 随机性要可规划 | 例如 `unstable_redstone` 可以波动，但必须提前显示本回合材料，不能在玩家操作中途改变。 |
| 复杂词缀先给精英/高难 | 例如 `enchantment_glitch` 会改变卡牌身份，普通战斗不应默认出现。 |
| 视觉提示必须早于惩罚 | lane 类词缀至少提前 1 个玩家回合显示目标 lane。 |
| 不让单一卡组自动死亡 | 任何词缀都不能硬性封杀某类卡组，只能改变其优劣。 |

### 首版推荐实现

| ID | 中文名 | 优化后规则 | 推荐主题 | 设计目的 | 首版建议 |
| --- | --- | --- | --- | --- | --- |
| `eye_of_the_storm` | 风暴眼 | 每 2 回合预告 2 条相邻 lane。下一玩家回合期间，这些 lane 内单位的 `FLYING`、`BLINK`、`INSTABILITY` 暂时失效；这些 lane 内单位每次攻击只额外 -1 攻，最低 0。 | END, OCEAN_RUINS, NETHER_FORTRESS | 打破单 lane 蹲坑、飞行和小规模移动优势，但不压死大量 1 攻生物。 | 可进首版，但只用 actionbar/lane label 表达。 |
| `quicksand` | 流沙地 | 非飞行单位从手牌或 incoming 进入中间 lane 1/2 时，获得 1 回合 `webbed`，跳过下一次攻击；每个单位实例只触发一次。边缘 lane 不受影响。 | DESERT_TEMPLE, SWAMP, CAVE | 鼓励边缘突破；该词缀直接使用 `webbed` 硬控，不再复用 `MIRE`。 | 可进首版。 |
| `horde` | 尸潮 | 前 4 个敌方回合，敌方抽取 incoming 时低费普通生物权重提高；高费/牺牲生物权重降低。incoming 上限不变。 | PLAINS, CRYPT, CAVE, VILLAGE_RAID | 利用现有低费生物制造密度，而非直接提高总强度。 | 首版高价值实现。 |
| `blood_moon` | 血月 | enemy incoming 上限变为 3；玩家击杀非 token 敌人时获得 1 层，最多 2 层；每个敌方回合最多消耗 1 层，使第一名进场敌人 +1 当前生命和最大生命。 | CRYPT, VILLAGE_RAID, NETHER_FORTRESS | 高压词缀，让清场变成节奏权衡。 | 第二批；不加攻击和双倍伤害。 |
| `sculk_infection` | 幽匿侵蚀 | 非 token 单位死亡时，若同侧相邻 lane 为空，有 50% 概率生成 0/1 `sculk_sensor` token；全场同时最多 2 个，每回合最多生成 1 个。 | ANCIENT_CITY, END, CAVE | 让空位成为风险资源。 | 需要新增 token 卡和防递归死亡触发，放第二批。 |
| `reinforcements` | 增援 | 战斗开始时敌方队列底部额外加入 2 张主题小怪；奖励金币 +1。 | VILLAGE_RAID, NETHER_FORTRESS, PLAINS | 明确“更长但奖励更多”的战斗。 | 首版低风险实现。 |

### 保留的通用词缀

| ID | 中文名 | 规则 | 适用场景 |
| --- | --- | --- | --- |
| `narrow_path` | 狭路 | 战斗开始随机封锁 1 条空 lane，持续 2 回合；封锁 lane 双方都不能放置新单位。 | 简单直接的 lane 变化，适合作为首版保底。 |
| `horde` | 尸潮 | 前 4 回合敌方更偏向低价值敌人；第 5 回合后恢复正常，但 incoming 上限更容易达到 2。 | 更温和的血月版本，适合普通战斗。 |
| `rich_vein` | 富矿 | 从第 3 回合开始，玩家每回合材料上限额外 +1；敌方 incoming 预算轻微提高。首两回合不生效。 | 加快高费牌登场，适合中后期，避免开局失控。 |
| `cursed_ground` | 诅咒地面 | 每 2 回合标记 1 条 lane；该 lane 上非飞行单位回合开始受到 1 伤害。 | 更偏 attrition 的位置压力。 |

### 高难/混沌候选

| ID | 中文名 | 规则 | 暂缓原因 |
| --- | --- | --- | --- |
| `fog` | 迷雾 | 敌方 incoming 中最右侧一张只显示主题和费用，不显示具体卡。 | 需要 UI 表达“未知牌”，展示成本比规则成本高。 |
| `spike_trap` | 尖刺陷阱 | 首个进入指定 lane 的单位受到 2 点伤害。 | 需要处理玩家/敌方公平性和可见性。 |
| `enchantment_glitch` | 附魔失效 | 暂不进入普通 affix；未来若做特殊事件，只允许临时给少量手牌添加 sigil，而不是替换整副牌。 | 会破坏当前卡牌身份和主题，不适合普通词缀。 |
| `storm` | 风暴 | 飞行单位获得优势，但随机 lane 会被风暴干扰。 | 已被 `eye_of_the_storm` 替代，除非后续做更大的天气系统。 |

### 举一反三：可扩展词缀池

以下词缀不建议一次性全做，但可以作为后续扩展池。

| ID | 中文名 | 规则 | 设计意图 | 推荐主题 |
| --- | --- | --- | --- | --- |
| `grave_echo` | 墓地回声 | 每当一名非 token 敌人死亡，敌方下一张 skeleton/zombie 系单位费用预算降低。 | 让亡灵主题越打越黏。 | CRYPT |
| `pack_hunt` | 群猎 | 连续两条相邻 lane 有敌方单位时，它们获得 +1 攻；玩家打断相邻关系即可失效。 | 让玩家主动拆阵型。 | PLAINS, VILLAGE_RAID |
| `molten_floor` | 熔岩地表 | 每 3 回合点燃一条 lane；该 lane 单位攻击后受到 1 点伤害，火系/下界单位免疫。 | 推动短期爆发和主题免疫。 | NETHER_FORTRESS |
| `deep_tide` | 深潮 | 偶数回合中间 lane 攻击 -1，奇数回合边缘 lane 攻击 -1。 | 形成潮汐节奏，让站位轮换。 | OCEAN_RUINS |
| `void_drift` | 虚空漂移 | 每 2 回合随机移动一名非 guardian 单位到相邻空 lane。 | 制造位置不确定性，和 blink/instability 呼应。 | END |
| `raid_banner` | 袭击旗帜 | 第一名敌方 pillager/vindicator 入场时给同排相邻敌人 +1 攻，旗帜单位死亡后失效。 | 做出 raid 指挥目标。 | VILLAGE_RAID |
| `ancient_silence` | 古城寂静 | 每 3 回合随机一条 lane 获得 `SILENT`，该 lane 的攻击型 sigil 暂停 1 回合。 | 将 Warden 的沉默体验下放为场地规则。 | ANCIENT_CITY |
| `wild_growth` | 野性生长 | 每 2 回合随机一名生命低于上限的单位回复 1；若是 `GROWTH` 单位，额外推进成长。 | 强化湿地/自然主题的拖局和成长。 | SWAMP, PLAINS |

## 词缀强度分级

每个词缀给一个 `dangerRating`，用于控制不同节点出现概率。

| 等级 | 用途 | 示例 |
| --- | --- | --- |
| 0 | 纯变化或轻微收益 | `rich_vein` 如果双方都加速。 |
| 1 | 小风险 | `reinforcements`，因有额外金币补偿。 |
| 2 | 中风险 | `narrow_path`, `horde`, `eye_of_the_storm`, `quicksand`, `unstable_redstone`。 |
| 3 | 高风险 | `blood_moon`, `cursed_ground`, `sculk_infection`。 |
| 4 | 混沌风险 | `enchantment_glitch`，只给特殊模式或事件。 |

普通战斗首版只允许 `dangerRating <= 2`。精英可允许 `dangerRating <= 3`。`dangerRating = 4` 不进入普通随机池。Boss 默认不挂普通词缀，因为 Boss 自身已经是机制战。

## 选择规则

词缀选择必须稳定，即相同 run seed、节点 id、难度、主题应得到同样词缀。

推荐流程：

1. 根据节点类型决定是否有词缀。
2. 根据主题和深度筛候选。
3. 根据难度和 dangerRating 过滤。
4. 用 `run.seed ^ node.id ^ constant` 作为随机源抽取。
5. 写入 `AdventureNode` 或战斗启动参数，战斗开始后不再重新随机。

推荐概率：

| 节点类型 | Intern | Normal | Hard |
| --- | --- | --- | --- |
| BATTLE | 35% | 55% | 70% |
| ELITE | 100% | 100% | 100% |
| BOSS | 0% | 0% | 0% |

深度修正：

| 深度 | 修正 |
| --- | --- |
| 1-2 | 词缀概率 -20%，不出现 danger 3。 |
| 3-5 | 正常。 |
| 6+ | 词缀概率 +10%，精英可出现 danger 3。 |

## 主题权重

词缀要服务主题风格，而不是完全随机。

| 主题 | 推荐词缀倾向 |
| --- | --- |
| PLAINS | `horde`, `reinforcements`, `pack_hunt`, `wild_growth` |
| CRYPT | `horde`, `blood_moon`, `cursed_ground`, `grave_echo` |
| SWAMP | `quicksand`, `cursed_ground`, `fog`, `wild_growth` |
| CAVE | `narrow_path`, `rich_vein`, `quicksand`, `spike_trap` |
| DESERT_TEMPLE | `quicksand`, `narrow_path`, `spike_trap` |
| OCEAN_RUINS | `eye_of_the_storm`, `fog`, `deep_tide`, `cursed_ground` |
| VILLAGE_RAID | `reinforcements`, `horde`, `blood_moon`, `raid_banner` |
| NETHER_FORTRESS | `rich_vein`, `unstable_redstone`, `reinforcements`, `molten_floor` |
| ANCIENT_CITY | `sculk_infection`, `narrow_path`, `fog`, `ancient_silence` |
| END | `eye_of_the_storm`, `cursed_ground`, `void_drift`, `sculk_infection` |

## 词缀互斥关系

首版即使只允许单词缀，也应提前维护互斥关系，方便后续高难双词缀。

| 词缀 | 不建议同时出现 | 原因 |
| --- | --- | --- |
| `eye_of_the_storm` | `cursed_ground`, `deep_tide` | 多个 lane 周期规则叠加后，玩家难以读懂当前 lane 状态。 |
| `quicksand` | `narrow_path` | 一个限制中心，一个封 lane，早期可能让可用空间过窄。 |
| `blood_moon` | `horde`, `reinforcements` | 都提高敌方密度/压力，叠加后容易变成纯数值压制。 |
| `unstable_redstone` | `rich_vein` | 都改材料节奏，叠加后难判断是哪一个导致问题。 |
| `sculk_infection` | `horde`, `blood_moon` | 死亡频率越高衍生物越多，容易雪球。 |
| `enchantment_glitch` | 任意高风险词缀 | 本身已经足够混沌，不应叠加强规则。 |

## UI 展示

词缀必须出现在三个地方：

| 位置 | 展示内容 |
| --- | --- |
| 地图节点按钮/lore | 词缀名、短效果、危险等级。 |
| 战斗开始消息 | “本战词缀：狭路 - 一条空 lane 被封锁 2 回合。” |
| 战斗内 actionbar 或 label | 当前仍在生效的词缀状态，例如“狭路：第 3 lane 封锁 1 回合”。 |

`BattleSnapshot` 建议增加：

```java
List<BattleAffixView> affixes
```

`BattleAffixView` 字段：

```java
id
nameKey
descriptionKey
dangerRating
activeLanes
remainingTurns
stacks
numericValue
```

字段含义：

| 字段 | 用途 |
| --- | --- |
| `activeLanes` | 当前受影响 lane，可表达单 lane、相邻双 lane 或空列表。 |
| `remainingTurns` | 当前临时效果剩余回合，例如风暴眼覆盖剩余时间。 |
| `stacks` | 层数，例如血月下一次强化层数。 |
| `numericValue` | 本回合特殊数值，例如不稳定红石 roll 出的材料收入。 |

## 模拟器接入

模拟报告要把词缀从“整体胜率噪音”里拆出来，否则无法判断哪个词缀有问题。

新增报告维度：

| 指标 | 含义 |
| --- | --- |
| `Affix` | 词缀 id。 |
| `Theme` | 所属主题。 |
| `NodeType` | 普通/精英。 |
| `WinRate` | 玩家胜率。 |
| `AvgPressure` | 平均最终 pressure。 |
| `AvgTurns` | 平均回合数。 |
| `LossByPressure` | 因 pressure 失败比例。 |
| `DeltaVsNoAffix` | 相对同主题无词缀基线的变化。 |

每类词缀还应增加专属指标，避免只看胜率看不出问题。

| 词缀 | 专属指标 |
| --- | --- |
| `eye_of_the_storm` | 受影响 lane 中发生的攻击次数、飞行失效次数、攻击力降为 0 的次数。 |
| `quicksand` | 跳过攻击次数、中心 lane 入场率、边缘 lane 入场率。 |
| `blood_moon` | 生成血月层数、实际消耗层数、被强化敌人的平均存活回合。 |
| `unstable_redstone` | 材料 roll 分布、低 roll 回合胜率、高 roll 回合平均出牌费用。 |
| `sculk_infection` | 生成 token 数、token 触发伤害次数、因 token 阻塞 lane 的次数。 |
| `enchantment_glitch` | 替换 sigil 数、平均预算差、替换后胜率波动。 |

评价标准：

| 问题 | 判定 |
| --- | --- |
| 过强 | `WinRate` 比无词缀基线下降超过 12%，且 `AvgPressure` 上升超过 2。 |
| 过弱/没存在感 | `WinRate` 变化小于 3%，`AvgTurns` 变化小于 0.5，且玩家反馈无感。 |
| 节奏拖沓 | `AvgTurns` 增加超过 2，但 `WinRate` 没明显变化。 |
| 不公平 | 失败集中发生在前 3 回合，且与玩家决策无关。 |

## 与卡牌平衡的关系

词缀不能直接成为削弱或增强某张牌的依据。正确关系是：

```text
卡牌相对强度系统：判断卡牌本身是否偏离同费用/同机制分布。
战斗词缀模拟：判断环境是否制造了过度偏科或无意义变化。
```

例如 `horde` 让 AOE 或高血低攻单位变强，这不代表这些卡需要立刻削弱。只有当这些卡在无词缀、多个主题、多个难度里都持续超标，才进入卡牌数值调整。

## 首版实现范围

首版当前完成以下内容：

1. 添加 `BattleAffix`、`BattleAffixSelector`、`BattleAffixRules`。
2. 普通战斗概率出现 1 个词缀；精英必定 1 个；Boss 无词缀。
3. 实现 3 个低复杂度首版词缀：`horde`、`reinforcements`、`rich_vein`。
4. 地图节点 lore 和战斗 actionbar 显示词缀。
5. balanceTest 使用同一套词缀选择和敌方牌组调整逻辑。
6. 添加 JVM 测试，覆盖选择稳定性、Boss 无词缀、敌方牌组调整和富矿材料上限。

第二批建议优先补 `eye_of_the_storm`、`quicksand` 这类 lane-state 词缀，因为它们能明显改变站位决策；再考虑 `blood_moon`、`sculk_infection`、`unstable_redstone`。`enchantment_glitch` 暂不进入普通系统；当前建议从普通 affix 池移除。

## 代码落地顺序

建议按下面顺序实现，避免一次性改动太大。

1. **只加数据和选择器**
   新增词缀枚举和选择器，让节点能稳定显示词缀，但暂不改变战斗。

2. **接入 BattleState 和 Snapshot**
   战斗创建时携带词缀，snapshot 输出词缀视图，world 层只展示不执行复杂规则。

3. **实现两个低风险词缀**
   先做 `reinforcements` 和 `rich_vein`，它们主要改 enemy deck/materials，视觉成本低。

4. **实现 lane 类词缀**
   再做 `eye_of_the_storm` 和 `quicksand`，同步做 warning label 和 lane 状态行。

5. **接入模拟器报告**
   输出按词缀聚合的胜率、pressure、回合数和相对无词缀基线。

6. **扩展到更多词缀**
   根据玩家反馈和模拟器报告决定是否加入 `blood_moon`、`cursed_ground`、`sculk_infection`、`fog`、`spike_trap`。

## 验收标准

首版完成后，应满足：

| 标准 | 说明 |
| --- | --- |
| 可读 | 玩家进入战斗前能知道本战词缀是什么。 |
| 可控 | 普通战斗最多 1 个词缀，Boss 不被随机词缀污染。 |
| 可测 | 相同 seed 下词缀稳定，JVM 测试覆盖。 |
| 可调 | 每个词缀的主题权重、危险等级、节点限制集中维护。 |
| 可分析 | 模拟报告能按词缀输出胜率和压力变化。 |

## 暂不做的内容

首版不做以下内容：

| 内容 | 原因 |
| --- | --- |
| 多词缀组合 | 容易指数级增加调试成本。 |
| 隐藏词缀 | 玩家测试前不适合加入不可解释失败。 |
| Boss 随机词缀 | Boss 自身机制已经复杂，先保证 Boss 可控。 |
| 完全 JSON 化 | 先用 Java 表跑通流程，稳定后再外置配置。 |
| 大量新视觉资产 | 优先用文字、actionbar、现有 warning label 表达。 |
| `enchantment_glitch` 普通随机出现 | 它会临时改写卡牌身份，容易让玩家觉得构筑被否定；只适合特殊高难规则。 |
