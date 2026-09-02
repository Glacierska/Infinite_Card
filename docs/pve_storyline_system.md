# PvE Parallel Storyline System

本文记录已采纳的 PvE 平行故事线方案，以及第一套基于该系统设计的 Village Raid 事件包。它是 Adventure/PvE 的内容扩展规格，不是新模式。Village Raid 的完整事件文本、稳定文本 ID、因果/证言映射和六个混沌事件以 [Village Raid Story Pack](story_packs/village_raid_story_pack.md) 为准；本文保留系统规则和首版实现摘要。跨模式的主题包抽象、PvP 官方定制构筑、Expedition 和 Siege 对齐方案见 [Content Theme Packs](content_theme_packs.md)。

## 1. 设计定位

PvE 冒险线继续使用现有路线图、节点、战斗、奖励和 Boss 流程。平行故事线作为一层 run 内“世界局势”运行：

- 它不替代地图路线，也不生成第二张路线图。
- 它由事件选择、休整选择、精英战结果和 Boss 前状态推动。
- 它反过来影响后续事件池、敌人混入、精英模板、奖励偏向和 Boss 前支援。
- 它服务“这一局是玩家自己选出来的故事”的感受，而不是增加一个复杂数值面板。

参考体验是类似 `60 Seconds!` 的短周期局势推进：每次选择都让危机向不同方向倾斜，最终形成可读的故事结局。

## 2. 核心局势参数

首版使用四个整数参数。UI 不直接展示数字，而展示状态等级。

| 参数 | 含义 | 高值倾向 |
| --- | --- | --- |
| `village_defense` | 村庄防御 | 村民、花、铁傀儡、防御补给、Boss 支援 |
| `raid_threat` | 袭击威胁 | 掠夺者、卫道士、队长、幻术师、袭击 Boss 压力 |
| `wild_corruption` | 自然侵蚀 | 沼泽、洞穴、毒、分裂、虫蚀、脏局面 |
| `ancient_echo` | 远古回响 | 古城、末地、诅咒、混沌、幻术、高阶威胁 |

建议显示等级：

| 数值 | 显示 |
| --- | --- |
| 0 | 沉寂 |
| 1-2 | 低语 |
| 3-4 | 迫近 |
| 5+ | 爆发 |

## 3. 推进规则

每完成一个路线节点，故事线推进 1 个阶段。事件选择可以额外修改局势参数。

建议阶段：

| 阶段 | 名称 | 作用 |
| --- | --- | --- |
| 0 | 平静村庄 | run 开始，只有弱提示。 |
| 1-2 | 异常出现 | 开始出现主题事件。 |
| 3-5 | 危机扩散 | 事件链开始分支，普通战斗可能混入主题敌人。 |
| 6-8 | 势力成型 | 精英模板和奖励池明显受最高参数影响。 |
| Boss 前 | 危机结算 | 根据最高参数修改 Boss 支援、敌方波次或最终文案。 |

## 4. 动态影响

### 4.1 普通战斗

后续普通战斗可以按最高局势参数混入少量主题敌人。

| 最高参数 | 混入倾向 |
| --- | --- |
| `village_defense` | 少量村民相关支援、下一战起始优势、补给事件权重提升 |
| `raid_threat` | `pillager`、`zombie_villager`、`vindicator`、少量 captain |
| `wild_corruption` | `slime`、`spider`、`silverfish`、`cave_spider` |
| `ancient_echo` | `stray`、`enderman`、`silverfish`、诅咒/凋零风格敌人 |

### 4.2 精英战

精英模板选择应从“每主题一个固定模板”升级为“每主题多个变体 + 局势权重”。

例如 `raid_threat` 高时提高 Village Raid 精英模板权重；`ancient_echo` 高时提高 `illusioner`、`evoker`、古城或末地风格精英权重。

### 4.3 事件池

事件不再是孤立 A/B 选择，而是能通过 flag 和局势参数串联：

- `village_aid` 可以解锁 `banner_at_crossroads`。
- `pillager_raid_remnant` 可以解锁 `evoker_ritual`。
- `mossy_hatchery` 可以推动自然侵蚀事件链。
- `broken_altar` 可以推动远古回响事件链。

### 4.4 奖励

奖励池可根据最高参数轻量偏置：

| 最高参数 | 奖励偏向 |
| --- | --- |
| `village_defense` | `villager`、`flower`、`bread`、`iron_golem` 相关链 |
| `raid_threat` | `pillager`、`vindicator`、captain、`tnt` |
| `wild_corruption` | 毒、分裂、虫蚀、亡语 |
| `ancient_echo` | 诅咒、混沌、高费、特殊 sigil |

### 4.5 Boss 前结算

Boss 不必被替换，但会被故事线染色。

如果最终为 Village Raid Boss：

- `village_defense` 高：副牌堆额外获得 `villager` 或 `bread`；花由场上村民在回合结束时产出。
- `raid_threat` 高：第 4-7 波 captain 权重增加。
- `wild_corruption` 高：部分波次混入蜘蛛、蠹虫、史莱姆，代表村庄环境失控。
- `ancient_echo` 高：提高 `illusioner` 和 `evoker` 压力，混沌 debuff 更明显。

## 5. 四种故事结局

| 结局 | 条件 | 表现 |
| --- | --- | --- |
| 守住村庄 | `village_defense` 最高，`raid_threat` 未爆发 | 更多支援、补给和村民防御链。 |
| 袭击战争 | `raid_threat` 最高 | 大量 captain、`illusioner` 和最终 7 波袭击。 |
| 腐化蔓延 | `wild_corruption` 最高 | 毒、分裂、虫蚀、沼泽/洞穴混合敌人。 |
| 远古苏醒 | `ancient_echo` 最高 | 诅咒、混沌、幻术、监守者/末地相关威胁。 |

## 6. 首版实现边界

第一版只要求打通最小闭环：

1. `RunState` 增加四个故事参数和当前阶段。
2. 事件效果增加 `STORY_DELTA`，支持修改一个或多个参数。
3. 地图状态页或指南书显示当前局势摘要。
4. 普通战斗按最高参数混入 1-2 张主题敌人。
5. 精英模板按最高参数选择不同变体。
6. Boss 前按最高参数附加一条说明和少量规则修正。

暂不做：

- 独立故事地图。
- 大段剧情 GUI。
- 多结局动画。
- 强制锁路线。
- 大规模重写现有 run 生成。

## 7. Village Raid 事件包

Village Raid 是平行故事线的第一套内容包。它的目标是让玩家在最终 7 波村庄袭击前，逐步感受到“村庄正在被卷入战争”。

### 7.0 包级契约

| 字段 | 说明 |
| --- | --- |
| `pack_id` | `village_raid` |
| 运行位置 | PvE 平行故事线的首个内容包。 |
| 主要局势参数 | `village_defense`、`raid_threat`、`ancient_echo`，必要时轻触 `wild_corruption`。 |
| 允许主题敌人 | `pillager`、`vindicator`、`zombie_villager`、`skeleton`、`illusioner`、`evoker`、`ravager`。 |
| 明确排除 | `witch`。 |
| 事件链 | `village_aid` -> `pillager_raid_remnant` -> `banner_at_crossroads` -> `evoker_ritual` -> `village_evacuation`。 |
| 精英模板 | `raid_banner_patrol`、`illusion_ambush`、`evoker_vanguard`。 |
| Boss 锚点 | 7 波村庄袭击，末波 `ravager` 仍保留为最终压迫。 |
| 产出内容 | story flag、Boss 前支援修正、奖励偏置、后续百科摘要。 |

### 7.1 内容目标

- 事件链从求援开始，逐步推进到哨站、旗帜、幻术仪式和村民撤离。
- 玩家可以选择保护村庄、利用袭击者、夺取旗帜或研究幻术。
- 不加入 `witch`，压力来自 captain 相邻加攻、`illusioner` 混沌、`evoker` 召唤和末波 `ravager`。
- `ravager` 保持最终战末波身份，不常规进入普通事件奖励。

### 7.2 事件链总览

| 顺序 | 事件 ID | 推荐阶段 | 主要参数变化 | 核心作用 |
| --- | --- | --- | --- | --- |
| 1 | `village_aid` | 1-2 | `village_defense` 或 `raid_threat` | 建立村庄求援。 |
| 2 | `pillager_raid_remnant` | 2-4 | `raid_threat` | 接触袭击余部和哨站。 |
| 3 | `banner_at_crossroads` | 3-5 | `village_defense` 或 `raid_threat` | 首次引入 captain 选择。 |
| 4 | `evoker_ritual` | 5-7 | `raid_threat`、`ancient_echo` | 引入 `illusioner` 和混沌。 |
| 5 | `village_evacuation` | Boss 前 | `village_defense` 或 `raid_threat` | 决定最终袭击支援。 |

### 7.3 事件一：Village Aid

现有事件，建议扩展为故事线入口。

触发条件：

- `BattleTheme.PLAINS` 或 `BattleTheme.VILLAGE_RAID`。
- 深度 1+。

选项 A：接受补给

- 故事：村民给玩家食物、草垛和路线情报。
- 效果：下一战起始优势 +3。
- 故事线：`village_defense +1`。
- Flag：`village_aid_supplies`。

选项 B：招募本地援手

- 故事：玩家让村民参与防御，村庄开始正式卷入冲突。
- 效果：获得 `PLAINS_VILLAGE` 池牌。
- 故事线：`village_defense +2`，`raid_threat +1`。
- Flag：`village_allied`。

深度/卡组条件变体：

- 如果低费单位不足，选项 B 优先变为 `volunteer_guard`。
- 如果玩家已经处于压力劣势，选项 A 优先变为 `field_medic`。

### 7.4 事件二：Pillager Raid Remnant

现有事件，建议作为袭击线第二环。

触发条件：

- `BattleTheme.VILLAGE_RAID` 权重高。
- `BattleTheme.PLAINS` 可低权重出现。
- 若已有 `village_allied`，权重提高。

选项 A：盘问斥候

- 故事：抓住落单掠夺者，逼问出哨站路线。
- 效果：获得 `pillager`。
- 故事线：`raid_threat +1`。
- Flag：`scouted_outpost`。

选项 A 变体：雇佣佣兵

- 条件：当前有效压力较差。
- 效果：获得 `vindicator`，下一战起始优势 +1。
- 故事线：`raid_threat +1`，`village_defense +1`。
- Flag：`hired_mercenary`。

选项 B：搜刮哨站

- 故事：玩家洗劫废弃哨站，拿走爆炸物和补给。
- 效果：获得 `tnt` 和金币。
- 故事线：`raid_threat +2`。
- Flag：`looted_outpost`。

选项 B 变体：标记安全路线

- 效果：下一战起始优势 +2。
- 故事线：`village_defense +1`。
- Flag：`safe_raid_path`。

### 7.5 事件三：Banner At Crossroads

新增事件。该事件是 captain 机制的叙事入口。

触发条件：

- 深度 3+。
- `BattleTheme.VILLAGE_RAID`。
- 或存在 `scouted_outpost`、`looted_outpost`、`village_allied` 任一 flag。

选项 A：烧毁旗帜

- 故事：玩家在路口烧毁灾厄旗帜，阻断袭击队集结。
- 效果：下一场 `VILLAGE_RAID` 主题战斗起始优势 +2。
- 故事线：`village_defense +2`，`raid_threat -1`。
- Flag：`banner_burned`。
- 后续影响：降低普通战斗中 captain 混入概率。

选项 B：夺取旗帜

- 故事：玩家夺下旗帜，尝试利用袭击者的号令。
- 效果：获得 `pillager_captain` 或 `vindicator_captain`。
- 故事线：`raid_threat +2`。
- Flag：`stolen_banner`。
- 后续影响：提高后续精英战 captain 出现率；Boss 第 4-6 波更容易出现 captain。

选项 B 条件变体：隐藏旗帜

- 条件：`village_defense >= 3`。
- 效果：获得 captain，但下一战劣势较小。
- 故事线：`raid_threat +1`，`village_defense +1`。
- 用途：给保护路线一个可控拿 captain 的机会。

### 7.6 事件四：Evoker Ritual

新增事件。该事件引入 `illusioner` 和 `ancient_echo`。

触发条件：

- 深度 5+。
- `scouted_outpost`、`stolen_banner`、`looted_outpost` 任一存在。
- `VILLAGE_RAID` 或 `ANCIENT_CITY` 权重较高。

选项 A：打断仪式

- 故事：玩家破坏唤魔者仪式，驱散幻象。
- 效果：获得金币，下一战起始优势 +1。
- 故事线：`village_defense +1`，`ancient_echo -1`。
- Flag：`ritual_disrupted`。
- 后续影响：降低 `illusioner` 在普通战斗中的混入。

选项 B：研究幻术

- 故事：玩家没有摧毁仪式，而是记录幻术结构。
- 效果：获得 `illusioner`。
- 故事线：`ancient_echo +2`，`raid_threat +1`。
- Flag：`learned_illusion`。
- 后续影响：提高 `illusion_ambush` 精英战权重。

选项 B 条件变体：夺取灾厄法典

- 条件：`stolen_banner` 存在。
- 效果：获得 `illusioner` 或 `evoker_captain`。
- 故事线：`ancient_echo +2`，`raid_threat +2`。
- 风险：下一场战斗起始优势 -2。

### 7.7 事件五：Village Evacuation

新增事件。该事件在 Boss 前决定最终支援。

触发条件：

- 深度 7+ 或 Boss 前 1-2 层。
- `village_defense + raid_threat >= 3`。
- 未进入 Boss 节点。

选项 A：护送村民

- 故事：玩家保护村民撤离，留下愿意参战的民兵。
- 效果：获得 `villager`。
- 故事线：`village_defense +2`。
- Flag：`villagers_evacuated`。
- Boss 影响：Village Raid Boss 副牌堆额外加入 1 张 `villager`。

选项 B：留下设防

- 故事：村民不撤离，玩家组织临时防线。
- 效果：获得 `bread` 或金币。
- 故事线：`village_defense +1`，`raid_threat +1`。
- Flag：`village_fortified`。
- Boss 影响：Village Raid Boss 副牌堆额外加入 1 张 `villager`；若防线值不足，则改为 1 张 `bread`。

选项 B 高风险变体：诱敌入村

- 条件：`raid_threat >= 4`。
- 效果：获得更高金币或 captain 奖励。
- 故事线：`raid_threat +2`。
- Boss 影响：第 4-7 波 captain 密度提高。

## 8. Village Raid 精英战变体

Village Raid 精英战应避免一味堆 `ravager`。首版建议三个模板。

### 8.1 Raid Banner Patrol

定位：旗帜巡逻队，教玩家优先处理 captain。

推荐牌组：

```text
pillager_captain
pillager
zombie_villager
vindicator
skeleton
pillager
vindicator_captain
pillager
```

关键词：`banner`、`focus`、`patrol`。

触发权重：

- `raid_threat >= 2` 提高。
- `banner_burned` 降低。
- `stolen_banner` 提高。

### 8.2 Illusion Ambush

定位：幻术伏击，突出 `illusioner` 的混沌 debuff。

推荐牌组：

```text
pillager
illusioner
skeleton
vindicator
illusioner
evoker
pillager_captain
zombie_villager
```

关键词：`illusion`、`chaos`、`ambush`。

触发权重：

- `learned_illusion` 或 `ancient_echo >= 3` 提高。
- `ritual_disrupted` 降低。

### 8.3 Evoker Vanguard

定位：深层精英战，强调召唤、旗帜和后段压迫。

推荐牌组：

```text
vindicator
pillager
evoker
vindicator_captain
illusioner
evoker_captain
pillager
vindicator
```

关键词：`command`、`banner`、`vanguard`。

触发权重：

- 深度 6+ 提高。
- `raid_threat >= 4` 提高。
- `village_defense >= 4` 略微降低。

## 9. Village Raid Boss 结算修正

当前 Village Raid Boss 使用 7 波袭击，不再使用敌方压力。事件包只做轻量修正，不改变核心结构。

| Story / Flag | Boss 修正 |
| --- | --- |
| `villagers_evacuated` | 副牌堆额外加入 1 张 `villager`。 |
| `village_fortified` | 防线值足够时副牌堆额外加入 1 张 `villager`，否则加入 1 张 `bread`。 |
| `banner_burned` | 第 4-6 波 captain 数量保持基础，不额外提高。 |
| `stolen_banner` | 第 4-6 波额外提高 captain 权重。 |
| `learned_illusion` | 第 5-7 波提高 `illusioner` 或 `illusioner_captain` 权重。 |
| `ritual_disrupted` | 第 5-7 波降低 `illusioner` 权重。 |
| `raid_threat >= 5` | 第 7 波保持 `ravager`，并强化 captain 配置。 |
| `village_defense >= 5` | Boss 前显示“村庄防线稳固”，给予 1 张额外防御副牌。 |

## 10. 实现拆分建议

第一阶段：数据和文本

1. 添加 `STORY_DELTA` 事件效果。
2. 为 `RunState` 增加故事参数、阶段、最高参数查询。
3. 将 `village_aid` 和 `pillager_raid_remnant` 补上 story delta。
4. 新增 `banner_at_crossroads`、`evoker_ritual`、`village_evacuation` 三个事件。
5. 补齐中英文事件标题、选项和结果文案。

第二阶段：战斗影响

1. 普通战斗按最高参数混入 1-2 张主题敌人。
2. Village Raid 精英战从三个模板中按权重选择。
3. Boss 副牌堆根据 flag 增加村民或面包支援；花不直接进入副牌堆，由场上村民在回合结束时产出。

第三阶段：展示

1. 地图状态或指南书显示当前故事局势。
2. 事件选择界面显示该选择会影响的局势方向。
3. Boss 前显示本局故事总结。

## 11. 验收标准

- 玩家能在路线中看到 Village Raid 事件从求援到哨站、旗帜、仪式、撤离逐步推进。
- 不选择事件链也能正常完成 run。
- 保护村庄路线和利用袭击者路线在后续战斗中有明显不同。
- `ravager` 仍保持最终波压迫，不被普通事件和早期精英滥用。
- 事件效果不会让压力、金币或卡牌奖励膨胀到掩盖核心战斗。
