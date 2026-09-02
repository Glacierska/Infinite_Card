# Infinite Card 系统设计细节
本文是 Infinite Card 的底层系统设计文档。它比 `docs/wiki/game_design.md` 更关注系统结构、扩展原则、设计边界和后续实现方向。

## 1. 设计目标
Infinite Card 的目标不是复刻某个现成卡牌游戏，而是把 Minecraft 的实体、方块、怪物、资源和空间感转译成一个可扩展的牌桌冒险系统。

核心目标：

+ 战斗发生在 Minecraft 世界内，而不是脱离世界的传统 GUI。
+ 服务端持有规则状态，客户端和世界实体负责展示、交互与反馈。
+ 卡牌、敌人、Boss、地图、奖励和平衡工具都能持续扩展。
+ 当前优先做好 PvE roguelike，未来再考虑 PvP、长期成长和服务器内容。

## 2. 设计边界
可以借鉴的结构：

+ 牌道式战斗。
+ 献祭或资源换强卡。
+ 卡牌印记。
+ 地图节点。
+ 高压 Boss 关。

必须坚持的改写：

+ 不使用非 Minecraft 角色、叙事、图标或卡牌名称。
+ 不照搬其他游戏的卡牌数值表。
+ 不复刻其他游戏 UI 风格。
+ 资源、族群、Boss 和事件必须围绕 Minecraft 语义。
+ 交互优先使用世界物件和热栏物品。

## 3. 分层架构
```latex
卡牌数据
-> 战斗规则
-> 世界牌桌表现
-> 冒险 run 流程
-> 图鉴、反馈、音频、设置
-> 平衡模拟与测试工具
```

主要代码层：

| 层 | 包或目录 | 职责 |
| --- | --- | --- |
| 卡牌 | `card` | 卡牌定义、费用、稀有度、族群、印记。 |
| 战斗 | `battle` | 棋盘、单位、回合、伤害、Boss 规则。 |
| 冒险 | `adventure` | 地图节点、run 状态、奖励、商店、休整。 |
| 世界表现 | `world` | 牌桌生成、实体、标签、Bossbar、交互同步。 |
| 热栏物品 | `inventory` | 地图节点、商店、奖励、休整、战斗工具。 |
| 客户端 | `client` | 图鉴、反馈、客户端表现。 |
| 文本 | `lang` | 中英文运行时文本。 |
| 平衡 | `src/balanceTest` 和 `balance` | 模拟、候选调整、主题数据、预算数据。 |


原则：

+ 规则先于表现。
+ 表现不能决定胜负。
+ 卡牌数值优先走 JSON 配置。
+ 复杂规则必须有 JVM 测试或模拟覆盖。

## 4. 战斗状态模型
核心状态可以理解为：

```latex
BattleState
  battleId
  phase
  turnOwner
  turnNumber
  playerBoard
  enemyBoard
  playerDeck
  playerSideDeck
  playerHand
  playerDiscard
  enemyIncoming
  enemyIntents
  materials
  sacrifices
  pressure
  bossKind
  bossHealth
  statusEffects
  recentEvents
```

设计意图：

+ `BattleState` 是唯一事实来源。
+ 世界表现从状态同步，不自行推导规则结果。
+ `recentEvents` 用于驱动音效、粒子、标签和反馈。

## 5. 棋盘与牌道
当前实现是双侧各 4 个槽位：

```latex
Enemy:  [0] [1] [2] [3]
Player: [0] [1] [2] [3]
```

另有敌方 incoming 预告区。

当前不实现双排前后排。未来如需要远程、建筑、红石装置或后排召唤物，可以扩展为：

```latex
Enemy back:  [0] [1] [2] [3]
Enemy front: [0] [1] [2] [3]
Player front:[0] [1] [2] [3]
Player back: [0] [1] [2] [3]
```

但在当前阶段不建议扩展，因为会显著增加 UI、AI、平衡模拟和新手理解成本。

## 6. 回合结构
当前战斗可以拆解为：

1. 回合开始：刷新材料、处理开始效果。
2. 抽牌：从主牌库或副牌库抽牌。
3. 玩家行动：出牌、献祭、使用道具。
4. 结束确认：敲铃。
5. 敌方 incoming 进场。
6. 单位攻击。
7. Boss 行动或 add-wave。
8. 死亡、状态和奖励结算。

敌方 incoming 设计：

+ 让玩家提前看到压力来源。
+ incoming 进场回合会行动一次，因此预告不是免费缓冲。
+ 前期单敌人为主，后期允许双敌人爆发。

### 6.1 出怪节奏详解
当前出怪节奏由 `TurnEngine` 和 Adventure 主题 planner 共同管理，设计师可以把它理解成一条固定流水线：

```latex
敌方牌池 enemyDeck
-> 开战时生成完整计划 enemyIntents
-> 按可见窗口填入预告区 enemyIncoming
-> 玩家结束回合后进场
-> 同一个敌方攻击阶段立刻行动
```

三个关键概念：

| 概念 | 含义 | 设计师需要关注什么 |
| --- | --- | --- |
| `enemyDeck` | 当前战斗使用的敌方牌池。普通战斗来自主题和深度，精英战斗来自精英模板。 | 决定“有哪些怪”和大致出现顺序。 |
| `enemyIntents` | 开战时一次性生成的隐藏出怪计划，每个敌人都有目标回合和目标 lane。 | 决定未来压力曲线，但玩家不能全部看到。 |
| `enemyIncoming` | 玩家可见的敌方预告区，当前最多 2 个。 | 决定玩家当前能读到多少威胁。 |

当前普通出怪数量节奏按主题分组：

| 规则组 | 单怪回合 | 双怪回合 | 适用节点 |
| --- | --- | --- | --- |
| Cave 提前压力 | 1、2、3、5、7、9... | 4、6、8、10... | Cave 普通战斗 |
| 三主题提前压力 | 1、2、3、4、6、7、9、10... | 5、8、11... | Crypt、Ocean Ruins、Swamp 普通战斗 |
| 旧节拍 | 1、2、3、4、5、7、8、10、11... | 6、9、12... | End 与其他主题的普通战斗，以及所有精英战斗 |

主题覆盖只应用于普通战斗，不能沿主题名传播到精英节点。End 不使用提前压力规则；Village Raid、Nether Fortress、Plains、Ancient City 和 Desert Temple 同样保持旧节拍。Boss 节奏仍由 Boss 专用规则控制。因为 `enemyIncoming` 容量也是 2，所以双怪回合通常会把预告区填满。

预告区的实际刷新规则：

1. 开战时先生成完整 `enemyIntents`，再填充 `enemyIncoming`，所以玩家一开始就能看到近端威胁。
2. 每个敌方回合结束后会再次填充预告区，尽量补到 2 个。
3. 系统只展示当前可见窗口内的敌人，不会把很后面的敌人提前全部展示。
4. 同一个 incoming 预告区内不会主动放入两个相同 lane 的敌人，避免预告信息挤在同一格。
5. 如果目标 lane 已被敌方单位占用，incoming 敌人不会换 lane，而是继续等待，并继续占用预告区容量。

玩家结束回合后的精确顺序：

1. 玩家单位先攻击。
2. 敌方 incoming 尝试进场。
3. 刚进场的敌人立刻参与本次敌方攻击。
4. 如果 Boss 已激活，执行 Boss 行动。
5. Boss add-wave 检查是否生成额外小怪。
6. 如果战斗未结束，刷新下一轮 enemyIncoming。
7. 进入下一次玩家回合。

这意味着 incoming 的设计语义不是“下回合才危险”，而是“如果你现在结束回合，它马上会进场并攻击”。因此设计师在安排高爆发敌人时，要把 incoming 当成即时压力，而不是纯预告。

lane 分配规则：

+ 当前棋盘有 4 条 lane，编号为 `0`、`1`、`2`、`3`。
+ 系统会用本场战斗随机种子打乱 lane 列表，然后按顺序分配给敌人。
+ 每分配 2 个敌人后，会重新洗一次 lane 列表。
+ 同一个种子、同一个敌方牌池会得到可复现的 lane 计划。
+ 不同种子可能改变 lane 和玩家抽牌顺序，因此同一地图也可能出现不同局面。

普通、精英和 Boss 的区别：

| 战斗类型 | 敌人来源 | 是否走普通 incoming 节奏 |
| --- | --- | --- |
| 普通战斗 | `ThemeEnemyDecks.normal(theme, depth)` | 是。 |
| 精英战斗 | `ThemeEliteTemplates.deck(theme)` | 是，但牌池更有主题压迫。 |
| Boss 战 | `ThemeEnemyDecks.boss(theme)` 加 Boss 机制 | 普通敌人走 incoming，Boss add-wave 另算。 |

Boss add-wave 不使用普通 `enemyDeck -> enemyIntents -> enemyIncoming` 这条流水线，而是 Boss 自己的增援规则：

| Boss | 第几次 Boss 回合开始刷 | 间隔 | 场上最多增援 | 增援池 |
| --- | ---: | ---: | ---: | --- |
| Ghast | 2 | 2 | 2 | `zombified_piglin`、`strider`、`blaze` |
| Warden | 3 | 3 | 1 | `bat`、`silverfish`、`creeper` |
| Wither | 2 | 2 | 2 | `wither_skeleton`、`skeleton`、`bat` |
| Ender Dragon | 3 | 3 | 3 | `endermite`、`shulker`、`enderman` |
| Mire Toad | 1 | 2 | 3 | `slime`、`slimelet`、`frog` |

沼泽 Boss“腐沼巨蟾”不把自身作为棋盘单位，而由 Boss 状态和竞技场中的原版青蛙视觉实体表示。第一阶段每次 Boss 行动只会从敌方棋盘的 `slime`、`slimelet`、`frog` 中选择一个目标，施加 `*2` 卷舌标记；之后每次行动递减一次，归零时移除目标并结算吞噬。玩家侧的身份伙伴、临时伙伴、普通召唤物、铁傀儡和玩家本体永远不在候选集合内。吞噬分别增加 3、1、2 点 Boss 最大生命与当前生命，视觉体型从 `1.75x` 起每次增加 `0.25x`，上限 `3.00x`，不改变牌道占位、攻击距离或选中范围。蟾蜍累计受到其初始最大生命 `45%` 的伤害后进入第二阶段；吞噬增加的生命不会提高这个阈值。

调试入口：`/ic battle boss toad`。该入口仅在调试内容开启且执行者拥有管理员权限时注册，启动沼泽 Boss 战、预置一只史莱姆、一只史莱姆仔和一只青蛙，并保留普通玩家手牌供验证。可用 `/ic battle state` 查看蟾蜍阶段、目标、动作和单位状态；断线恢复通过战斗 NBT 保留 Boss 生命、初始生命、累计伤害、吞噬次数、体型、卷舌目标、动画计时和阶段。

设计师可用的出怪调节手段：

| 调节手段 | 影响范围 | 适合解决的问题 | 风险 |
| --- | --- | --- | --- |
| 调整敌方牌池内容 | 单个主题或节点 | 某主题过强、某类敌人出现过早、怪物组合不合理。 | 会改变主题体验和卡牌曝光率。 |
| 调整敌方牌池顺序 | 单个主题或节点 | 前几回合压力不平滑，第一次双怪组合太凶。 | 如果顺序过度固定，重复游玩会变可预测。 |
| 调整全局波次规则 | 所有普通和精英战斗 | 整体游戏太快或太慢。 | 影响面很大，需要重新跑模拟。 |
| 调整 incoming 容量 | 所有战斗的读牌信息量 | 玩家看不清威胁，或预告太慷慨。 | 会同时影响难度、信息量和节奏感。 |
| 调整 lane 分配策略 | 所有战斗的空间压力 | 同 lane 堵塞太多，或者横向压力不足。 | 会影响模拟可比性和视觉理解。 |
| 调整 Boss add-wave | 指定 Boss | Boss 战小怪压力异常。 | 不解决普通战斗问题。 |
| 调整卡牌数值 | 指定敌人或玩家牌 | 某个敌人即使刷怪率合理仍然过强。 | 容易误伤同名玩家卡或奖励池价值。 |

反馈出怪问题时，建议设计师按这个格式记录：

```latex
场景：Cave 普通战斗，深度 3
种子：12345
观察：第 6 回合 spider + creeper 同时进场，玩家没有足够时间处理。
判断：问题更像是第一次双怪组合过猛，而不是所有敌人数值过高。
期望：第一次双怪不要同时包含爆发和控制。
建议：后移 creeper，或把第一次双怪从第 6 回合延后到第 7 回合，或降低 creeper 的即时威胁。
```

## 7. 单位与卡牌定义
卡牌定义：

```latex
CardDefinition
  id
  type
  displayNameKey
  cost
  attack
  health
  tribes
  sigils
  rarity
```

棋盘单位：

```latex
BoardUnit
  instanceId
  card
  owner
  lane
  health
  maxHealth
  dynamicSigils
  statusEffects
```

卡牌类型：

| 类型 | 当前含义 |
| --- | --- |
| `CREATURE` | 可站场、攻击、受伤的实体牌。 |
| `BLOCK` | 方块或 Boss 机制对象，例如末地水晶。 |
| `ITEM` | 一次性或场景道具，例如面包、TNT、羊毛、火球格挡。 |
| `EQUIPMENT` | 预留，未来用于附加装备。 |
| `RELIC` | 预留，未来用于 run 级被动能力。 |


## 8. 资源系统
当前资源：

+ 材料。
+ 献祭。
+ 金币。

预留资源方向：

+ 经验：用于附魔、升级或高级法术。
+ 主题资源：例如下界热量、幽匿噪音、末地不稳定。
+ 遗物：作为 run 级被动，不进入普通牌库。

当前不建议立刻加入新资源。资源越多，新手教程、AI、平衡模拟和 UI 表达都会变重。

## 9. 印记系统
印记是卡牌能力的主要载体。当前已实现 21 个印记，并通过 `SigilRegistry` 建立分类。

分类设计价值：

+ 能判断某个印记是否属于攻击增强、死亡触发、移动、控制、经济或 Boss 道具。
+ 能区分 PvE-only 和未来 PvP-allowed。
+ 能让 poison、wither、mire 等状态按明确的 sigil 禁用域生效，避免不同削弱状态互相重叠。
+ 能给平衡工具提供预算依据。

后续加新印记时，必须同时考虑：

+ 规则实现。
+ 文案解释。
+ 视觉反馈。
+ 模拟影响。
+ 预算数据。
+ PvE/PvP 适用范围。

## 10. 状态效果
当前重要状态方向：

| 状态 | 作用 |
| --- | --- |
| Poison | 压制输出增益与指挥类能力，当前禁用 `PACK_TACTICS`、`FOCUS_FIRE`、`COMMAND`。 |
| Wither | 强调亡语压制，当前禁用 `EXPLODE_ON_DEATH`、`SPLIT`、`INFEST`、`RESOURCE_ON_DEATH`、`WEB_ON_DEATH`，不造成持续伤害。 |
| Mire | 泥沼不再跳过攻击，当前禁用 `FLYING`、`BLINK`、`INSTABILITY`、`VOID_LOCK`。 |
| Curse | Boss 或主题压力，用于延长后果。 |
| Silent | 与 Warden 机制绑定，抵御声音目标。 |
| Web | 控制下一次行动或节奏。 |


状态设计原则：

+ 状态不要只做数值修饰，最好改变决策。
+ 状态必须在标签或物品说明中可读。
+ 影响大类印记时，要通过分类系统实现，不要到处写特判。

## 11. Boss 系统
当前 Boss：

+ Ghast。
+ Warden。
+ Wither。
+ Ender Dragon。

Boss 通用结构：

```latex
普通压力阶段
-> 压力达到阈值
-> 启动 Boss 阶段
-> 清理或调整战场
-> 生成 Boss 目标或机制对象
-> 周期行动、预警、特殊道具
-> Boss 血量归零
-> 胜利
```

当前风险：

+ Boss 逻辑仍分散在 `BattleState`、`TurnEngine`、`BattleArenaManager` 等位置。
+ 新增第五个 Boss 前，建议抽出 `BossRules` 或 Boss lifecycle helper。

建议抽象：

```latex
BossRules
  kind()
  startPhase(BattleState)
  chooseAction(BattleState)
  resolveAction(BattleState)
  rewardTools(BattleState)
  visualHints()
```

## 12. 冒险系统
run 层核心结构：

```latex
RunState
  playerId
  status
  nodes
  currentNode
  availableNodes
  deck
  gold
  rewardChoices
  shopOffers
  restChoices
  log
```

节点设计：

+ 普通战斗提供基础奖励和主题体验。
+ 精英战斗提供更明确的主题压力和更好奖励。
+ Boss 战完成 run。
+ 事件节点使用显式 A/B 选择，并根据主题、深度、牌组和 pressure 替换具体分支；部分奖励会附带下一场起始 pressure 修正。
+ 休整节点提供补给、招募或移除重复卡。
+ 普通层事件基础权重为 8%，首层不生成事件；深度 5-8 的节点结算后有递增概率打开一次旅行商店。

后续事件设计应避免纯收益，最好有代价：

+ 花金币换卡。
+ 加诅咒换强卡。
+ 移除重复卡但失去生命或金币。
+ 进入高风险主题路线。

## 13. 奖励与成长
当前成长方式：

+ 战斗胜利给金币。
+ 非 Boss 战斗后进入三选一卡牌奖励。
+ 商店用金币买卡。
+ 休整可以获得金币、招募主题卡或进行牌组整理。

缺口：

+ 卡牌升级尚未系统化。
+ 负面卡、诅咒卡和高风险奖励还不足。
+ 遗物系统尚未落地。
+ 装备牌类型预留但未充分使用。

建议扩展顺序：

1. 增加道具牌。
2. 增加卡牌升级或轻量强化。
3. 增加负面卡和事件代价。
4. 再考虑遗物。

## 14. 世界表现系统
世界表现承担：

+ 创建牌桌。
+ 放置槽位方块。
+ 生成单位实体。
+ 维护标签、血量、印记、预警。
+ 播放声音和粒子。
+ 管理 Bossbar。
+ 战斗结束后还原玩家视角和状态。

关键风险：

+ 规则更新后表现未刷新。
+ 大型实体遮挡标签。
+ Boss 预警和单位标签重叠。
+ 战斗结束后道具、Bossbar 或相机没有清理。

设计原则：

+ 标签层级统一管理。
+ Boss 警告必须比普通状态更醒目。
+ 大型 Boss 需要单独的实体高度和标签策略。

## 15. 图鉴、仓库和语言
图鉴：

+ 用于查看已知怪物和卡牌。
+ 需要继续强化发现状态，例如见过、拥有、击败。

仓库与收藏：

+ 仓库用于保存通关收藏卡、蜡封卡和冒险卡包。
+ 卡包先作为仓库对象保存，打开后再把挑战信息继承给最终选择的收藏卡。
+ 旧反馈 GUI 已废弃。后续测试前如果需要数据，应另做轻量 telemetry，记录 per-card draw/play/death/kill、节点胜负和压力曲线。

语言：

+ 运行时文本集中在 `InfiniteCardTexts`。
+ `/ic lang zh_cn` 和 `/ic lang en_us` 可即时刷新战斗显示。
+ 长期建议把巨大 Java 文本表迁移到结构化数据或生成流程。

## 16. 平衡系统
当前平衡工具链：

```latex
cards.json
-> /cards 编辑器
-> 历史快照和备注
-> dashboard 模拟
-> 候选调整报告
-> 人工筛选
-> 导出新 cards.json
```

模拟系统应关注：

+ 胜率。
+ 平均压力。
+ Boss 阶段触达。
+ 单卡强弱信号。
+ 同定位卡牌的相对价值。
+ 最差 probe。
+ 调整前后具体数值。

平衡原则：

+ 不要一次改太多变量。
+ 先判断问题来自玩家卡、敌方牌池、刷怪节奏还是奖励结构。
+ 保留全局原则，再处理局部矛盾。
+ 历史 JSON 必须备注调整原因。

## 17. 数据化方向
已经数据化：

+ 卡牌数值：`cards.json`。
+ 主题关键词：`balance/theme_keywords.csv`。
+ 印记预算：`balance/sigil_budget.csv`。
+ 卡牌主题适配：`balance/card_theme_fit.csv`。

建议继续数据化：

+ 敌方牌池。
+ 精英模板。
+ Boss add-wave 参数。
+ 奖励池权重。
+ 商店池权重。
+ 本地化文本。

不要急着数据化：

+ 复杂 Boss 行为。
+ 战斗核心规则。
+ 还不稳定的实验性机制。

## 18. 测试策略
最低验证：

```powershell
.\gradlew compileJava
.\gradlew test
.\gradlew balanceTest
```

重要 debug 命令：

```plain
/ic run start
/ic battle state
/ic battle boss ghast
/ic battle boss warden
/ic battle boss wither
/ic battle boss dragon
/ic lang zh_cn
/ic lang en_us
```

测试优先级：

+ 规则层优先 JVM 测试。
+ 世界表现必须 runClient 人工看。
+ Boss 至少测一个 debug 入口。
+ 平衡改动必须跑 dashboard 模拟。
+ 文本改动必须测中英文切换。

## 19. 当前下一步建议
优先级较高：

+ 扩展道具牌，让奖励和商店选择更丰富。
+ 审计低费卡曲线，避免低费生物压过其他选择。
+ 稳定 Wither 和 Ender Dragon 的视觉节奏。
+ 抽取 Boss 生命周期共用逻辑。
+ 增加战斗统计导出，准备玩家测试。
+ 做短教程，解释抽牌、献祭、压力和 Boss 阶段。

暂缓：

+ PvP。
+ 双排牌道。
+ 复杂遗物系统。
+ 大规模事件系统。
+ 大型 GUI 重做。
