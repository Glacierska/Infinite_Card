# Boss 机制

[返回目录](README.md)

本文按当前代码中的正式冒险路线记录 Boss 规则。数值以 `BattleSessionManager`、`BattleState`、`TurnEngine` 和 `spawn_value_pacing.json` 为准。

## 通用规则

- 普通主题的 Boss 节点在 pressure 达到 `+10` 时进入 Boss 阶段；除腐沼巨蟾需要保留可吞噬增援外，进入时会清空敌方场面，并把 pressure 固定为 `10`。
- Boss 有独立生命值。对 Boss 造成的攻击伤害直接扣 Boss 生命，Boss 生命降到 `0` 立即胜利，不再进行 pressure 判定或奖励选牌。
- Boss 同时有玩家生命池。Boss 的空 lane 直击、穿透伤害和部分特殊攻击会扣该生命池；降到 `0` 立即失败。
- 正式路线玩家生命上限按难度为：`NEWCOMER 18`、`INTERN 16`、`VETERAN 14`、`MASTER/无限节奏 12`。
- Boss 技能在敌方回合的单位攻击之后结算。预警 lane 通常在玩家回合开始时显示；同一种 lane 目标会尽量避免连续重复。
- Boss 战不提供普通战斗的 pressure 胜利；村庄袭击更特殊，完全按七波清场。

## Boss 关支援卡池

### 玩家副牌库与 PvE 资源

普通单体 Boss 关的基础副牌库为 `CHICKEN x8`。进入 Boss 阶段时追加的 Boss 专属 PvE 资源如下；资源位于热栏 slot 3，不会进入副牌库或手牌。

| Boss | 基础副牌库 | 进入 Boss 阶段追加资源 |
| --- | --- | --- |
| Ghast | `CHICKEN x8` | `FIREBALL_BLOCK x4` |
| Warden | `CHICKEN x8` | `WOOL x3` |
| Wither | `CHICKEN x8` | `BREAD x2`、`TNT x2` |
| Ender Dragon | `CHICKEN x8` | 无 |
| Mire Toad | `CHICKEN x8` | 无 |
| Wolf King | `CHICKEN x8` | 无 |
| Village Raid | `VILLAGER x8` | 由局势条件追加 `VILLAGER`、`BREAD` 或 `TNT`，见村庄袭击章节 |

### 正式敌方 Boss 牌池

以下是 `ThemeEnemyDecks.boss(theme)` 生成的正式 Boss 敌方牌池；牌会按 incoming 规则分批进场。

| Boss 主题 | 敌方牌池（数量） |
| --- | --- |
| Plains / Wolf King | `WOLF x2`、`SPIDER x2`、`COW x2`、`PIG x2` |
| Swamp / Mire Toad | `SLIME x2`、`FROG x2`、`TADPOLE`、`DROWNED`、`PUFFERFISH`、`WITCH` |
| Nether Fortress / Ghast | `ZOMBIFIED_PIGLIN x5`、`BLAZE x2`、`MAGMA_CUBE x2`、`STRIDER`、`WITHER_SKELETON` |
| Ancient City / Warden | `BAT x2`、`SILVERFISH x2`、`ENDERMAN x2`、`CREEPER`、`SKELETON` |
| Crypt / Wither | `ZOMBIE`、`ZOMBIE_VILLAGER x2`、`BAT`、`SILVERFISH`、`STRAY`、`WITHER_SKELETON`、`CREEPER` |
| End / Ender Dragon | `ENDERMITE x3`、`ENDERMAN x3`、`SHULKER x2` |
| Village Raid | 使用七波固定牌池，不使用该主题的普通 Boss 牌池 |

### 出怪节奏

- 玩家支援副牌库本身不出怪；出怪牌池通过敌方 `incoming` 进入棋盘。道具资源也不参与抽牌。
- 普通主题战和 Ghast、Warden、Wither、末影龙、腐沼巨蟾、狼王的单体 Boss 关，都使用 `ThemeEnemyIntentPlanner` 的价值债务排程，`incoming` 容量均为 `2`。牌会先生成带目标回合的 intent，再在敌方回合开始时部署；目标 lane 被占用时，该 intent 留在 incoming 等待。
- 两者的波次决定方式相同，但场景参数不同：普通战使用 `BATTLE` 节点倍率 `1.00`，Boss 关使用 `BOSS` 节点倍率 `0.40`。实际波次还受难度、主题、路线深度、牌面攻击/生命/词条价值和价值债务追赶规则影响，因此 Boss 关不是普通关的同节奏复用。
- Village Raid 不使用价值债务排程。每波牌表直接生成 intent，按 `visibleTurn + floor(index / 2)` 分配目标回合，最多每回合预告/处理 2 张；本波所有敌方 intent、incoming 和场上单位清空后才开始下一波。

## 数值总表（正式路线）

| Boss | Boss 生命 | 出场补给/预警 | 阶段或节奏 |
| --- | ---: | --- | --- |
| Ghast | 18 | `FIREBALL_BLOCK x4`；火球 lane | 每个 Boss 回合 1 次 |
| Warden | 24 | `WOOL x3`；音波 lane | 每个 Boss 回合 1 次 |
| Wither | 22 | `BREAD x2`、`TNT x2`；凋零骷髅 lane | 每个 Boss 回合 1 次 |
| Ender Dragon | 26 | 俯冲/横扫预警 | 每个 Boss 回合 1 次，俯冲与横扫交替 |
| Mire Toad | 20（可吞噬增加） | 敌方场上可吞噬增援 | 每个 Boss 回合 1 次；受伤达 45% 后二阶段 |
| Wolf King | 24 | 狼群与强化词条 | 一阶段第 2 回合起每 3 回合；二阶段每 2 回合 |

## Ghast（恶魂）

### 出场

- Boss 生命 `18`，压力设为 `10`，清空敌方棋盘。
- 玩家获得 4 个 `FIREBALL_BLOCK` 资源；火球预警在玩家回合开始准备。

### 火球

- 每个 Boss 回合选择 1 条 lane，尽量不连续选择上一条 lane。
- 命中玩家单位：造成 `2` 点伤害，并施加 `Burning 2`；有 `ARMOR` 时按通用伤害规则减免。
- lane 为空：对玩家生命池造成 `2` 点直击，并施加玩家 `Burning 2`。Burning 在回合开始造成 `1` 点伤害，持续到计数结束。
- 在目标单位上使用 `FIREBALL_BLOCK` 会消耗该道具、完全挡下火球，并反射 `2` 点 Boss 伤害；飞行单位不能安装火球格挡。

### 取胜

Ghast 生命归零立即胜利。

## Warden（监守者）

### 出场与音波

- Boss 生命 `24`，压力设为 `10`，清空敌方棋盘。
- 玩家获得 3 个 `WOOL`。羊毛可以放在单位上或空 lane，形成一次性 `SILENT` 保护；音波触发时消耗该保护并阻止这次声音预告/攻击。
- 音波 lane 命中单位：单位受到 `3` 点伤害，玩家生命池额外受到 `1` 点直击；单位存活时施加 `MIRE`。
- 音波 lane 为空：玩家生命池受到 `3` 点直击。
- `MIRE` 不会跳过基础攻击，只会在目标下一次攻击时禁用 `FLYING`、`BLINK`、`INSTABILITY`、`VOID_LOCK` 等机动/空间类词条。

Warden 生命归零立即胜利。

## Wither（凋零）

### 出场与骷髅头

- Boss 生命 `22`，压力设为 `10`，清空敌方棋盘。
- 玩家获得 `BREAD x2` 和 `TNT x2`；骷髅头预警优先从有玩家单位的 lane 中选择，并避免连续同 lane。
- 命中单位：造成 `2` 点伤害；单位存活时施加 `WITHER`；同时玩家生命池受到 `1` 点直击。
- lane 为空：玩家生命池受到 `2` 点直击。

### WITHER 状态

`WITHER` 不造成回合开始持续伤害，但会禁用目标死亡时的 `EXPLODE_ON_DEATH`、`SPLIT`、`INFEST`、`RESOURCE_ON_DEATH`、`WEB_ON_DEATH` 等亡语触发。因此被凋零的苦力怕、史莱姆、蠹虫、蜘蛛或鸡不能依赖对应死亡收益。

Wither 生命归零立即胜利。

## Ender Dragon（末影龙）

- Boss 生命 `26`，压力设为 `10`，清空敌方棋盘。
- 每个 Boss 回合只执行一种动作；偶数 Boss 回合为俯冲，奇数 Boss 回合为双 lane 横扫（场地不足两 lane 时退化为俯冲）。俯冲和横扫各自尽量避免重复上一目标区域。

### 俯冲

- 选择 1 条 lane。
- 命中单位造成 `5` 点伤害。
- lane 为空时对玩家生命池造成 `3` 点直击。

### 双 lane 横扫

- 选择相邻的两条 lane，每个单位受到 `2` 点伤害。
- 存活单位会被推向相邻空 lane：左侧目标优先向左，右侧目标优先向右；首选不可用时尝试另一侧，周围都满则不移动。

末影龙生命归零立即胜利。

## Mire Toad（腐沼巨蟾）

### 基础与吞噬池

- 正式 Boss 生命 `20`，初始体型 `1.75x`；巨蟾出场时保留当前敌方场面作为吞噬池。每吞噬 1 个单位体型增加 `0.25x`，最高 `3.00x`。
- 只有敌方侧、仍存活的 `SLIME`、`SLIMELET`、`FROG` 能被吞噬；玩家侧同名单位不符合条件。
- 吞噬会把该单位从棋盘移除，并同时增加 Boss 当前生命和最大生命：`SLIME +3`、`SLIMELET +1`、`FROG +2`。

### 一阶段：舌头标记 -> 吞噬

- 一阶段攻击值为 `1`。每个 Boss 回合最多维持 2 个舌头标记。
- 新标记持续 `2` 个 Boss 技能结算周期，目标头顶显示倒计时；同一单位不会重复标记。
- 标记到期后进入吞噬状态，下一个 Boss 技能结算完成吞噬并获得对应生命/体型增益。若目标已死亡、转化或不再是可吞噬敌方单位，吞噬会取消。
- 史莱姆分裂产生的后继单位会继承舌头目标关系，因此不能通过分裂简单规避标记。

### 二阶段

- 累计受到初始最大生命的 `45%`（正式路线即 `9` 点）伤害后进入二阶段；阈值按初始最大生命计算，不会因吞噬增加的最大生命而提高。
- 进入二阶段会清除所有舌头标记和吞噬动作，攻击值变为 `2`，不再进行吞噬循环。
- 每回合随机二选一：
  - `MIRE_CHIME`：逐 lane 结算；有玩家单位的 lane 对该单位造成 `1` 点伤害，空 lane 对玩家生命池造成 `1` 点直击。结算后从敌方场上尚未拥有 `FOCUS_FIRE` 的支援青蛙中随机选择 1 个，赋予 `FOCUS_FIRE`。
  - `GAS_BREATH`：随机选择一条有玩家单位的 lane（没有单位时从全 lane 随机），对单位造成 `2` 点伤害，若存活施加 `MIRE`；空 lane 则对玩家生命池造成 `2` 点直击。

腐沼巨蟾生命归零立即胜利。

## Wolf King（狼王）

### 出场与仇恨

- 正式 Boss 生命 `24`，压力设为 `10`，清空敌方棋盘。
- 玩家单位攻击狼王后，该单位获得 `HATRED`；玩家侧同时只保留一个仇恨目标，新的目标会清除旧目标的 `HATRED`。
- 狼群攻击时优先把伤害导向仇恨目标；仇恨目标死亡或离场后不再有效。

### 狼群强化

技能只从尚未拥有对应词条的敌方单位中选择，并按权重随机：

| 强化 | 目标 | 一阶段权重 | 二阶段权重 |
| --- | --- | ---: | ---: |
| `GUARDIAN` | `SPIDER` | 35 | 35 |
| `FOCUS_FIRE` | `COW` | 30 | 30 |
| `ARMOR` | `PIG` | 25 | 25 |
| `PACK_TACTICS` | `SPIDER`、`COW`、`PIG` | 10 | 20 |

- 一阶段：第 `2` 个 Boss 回合首次施放，之后每 `3` 回合一次（2、5、8……）。
- 二阶段：狼王生命不高于最大生命一半时生效，从第 `1` 个 Boss 回合开始，之后每 `2` 回合一次（1、3、5……）。
- `GUARDIAN` 拦截相邻空 lane 的直击；`FOCUS_FIRE` 在正对 lane 有防守者时攻击 `+1`；`ARMOR` 第一次受伤害减 `1`；`PACK_TACTICS` 的攻击力会按己方场上同词条单位数增加。

狼王生命归零立即胜利。

## Village Raid（村庄袭击）

村庄袭击是独立的七波 Boss 战，不属于 `BossKind` 单体 Boss，也不使用 pressure 胜负。正式路线玩家生命池沿用难度值；每清空一波恢复 `1` 点生命，清空第七波立即胜利。敌方 incoming 仍按普通规则预告和进场，且每波最多保留 1 个带 `RAID_BANNER` 的首领单位。

### 固定波次构成

| 波次 | 基础敌方牌 |
| ---: | --- |
| 1 | `PILLAGER`、`ZOMBIE_VILLAGER` |
| 2 | `PILLAGER`、`ZOMBIE_VILLAGER`、`SKELETON` |
| 3 | `PILLAGER`、`VINDICATOR`、`ZOMBIE_VILLAGER` |
| 4 | `PILLAGER_CAPTAIN`、`VINDICATOR`、`SKELETON`、`PILLAGER` |
| 5 | `EVOKER`、`VINDICATOR_CAPTAIN`、`PILLAGER`、`ILLUSIONER` |
| 6 | `EVOKER_CAPTAIN`、`ILLUSIONER`、`VINDICATOR`、`PILLAGER_CAPTAIN` |
| 7 | `RAVAGER`、`EVOKER_CAPTAIN`、`ILLUSIONER_CAPTAIN`、`VINDICATOR_CAPTAIN`、`PILLAGER_CAPTAIN` |

### 玩家补给和村民

- 开战副牌库默认有 8 张 `VILLAGER`。
- 每个存活村民在玩家结束回合时生产 1 个 `FLOWER`，库存最多 5 个；消耗 5 个花可在空 lane 召唤 `IRON_GOLEM`。
- `VILLAGER`、村庄防御和故事旗会追加村民或 `BREAD`；`lured_raiders` 追加 1 个 `TNT`。

### 事件旗与数值修正

修正来自 `VillageRaidBossModifiers.fromRun`，不是随机词条：

| 条件 | 实际效果 |
| --- | --- |
| `villagers_evacuated` | 额外 1 张村民副牌 |
| `village_fortified` | 村庄防御不低于袭击威胁时额外村民，否则额外 `BREAD` |
| 村庄防御 `>=5` | 额外 1 张村民 |
| `village_allied` / `militia_trained` / `ravager_route_fortified` | 额外 1 张村民（后者还会移除第七波 `VINDICATOR_CAPTAIN`） |
| `defenders_rested` / `defenders_fed` | 额外 `BREAD` |
| `lured_raiders` | 第 1 波追加 `PILLAGER`，并额外 `TNT` |
| `supply_line_broken` | 第 1--3 波移除 `PILLAGER`，没有时移除 `SKELETON` |
| `banner_burned` / `stolen_banner` | 第 4 波移除 `PILLAGER_CAPTAIN`；`banner_burned` 还在第 5 波追加它 |
| `ritual_disrupted` | 第 5--7 波移除 `ILLUSIONER`/`ILLUSIONER_CAPTAIN` |
| `learned_illusion` 或 `ancient_echo >=4` | 第 5--7 波追加对应 `ILLUSIONER` |
| `raidThreat >=5` | 第 7 波追加 `PILLAGER_CAPTAIN`、`VINDICATOR_CAPTAIN`（仍受首领上限约束） |
| `reversed_wave_defeated` | 第 7 波移除 `ILLUSIONER_CAPTAIN` |
| `wildCorruption >=5` | 第 3 波追加 `SPIDER`，第 6 波追加 `SILVERFISH` |
