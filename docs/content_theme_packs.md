# Content Theme Packs

本文提出 Infinite Card 的“主题包”概念。主题包不是新模式，而是一套跨模式内容填充单位，用来让同一个主题在 Adventure/PvE、Competitive/PvP、Expedition 和 Siege 中平行对齐，互相呼应。

## 1. 设计目标

当前项目已经有四个模式骨架：

| 模式 | 空间 | 核心体验 |
| --- | --- | --- |
| Adventure / PvE | 实体棋盘 | 路线、事件、精英、Boss 和 run 内构筑。 |
| Competitive / PvP | 双人实体棋盘 | 官方或玩家构筑的公平对战。 |
| Expedition | Minecraft 世界探索 | 身份伙伴、能力牌、锦囊牌、任务、撤离。 |
| Siege | Minecraft 世界防守 | 建造防线、部署守卫、抵抗波次。 |

主题包的作用是让内容扩充不再按模式孤立推进，而是按主题一次性规划：

- 同一主题有统一的核心生物、道具、sigil、视觉关键词和音效方向。
- 四个模式各取适合自己的玩法形态，不强行复制同一套规则。
- 新卡、新事件、新任务、新波次和 PvP 官方构筑共享主题语义。
- 玩家在不同模式中反复遇到同一主题时，能自然理解“这批内容属于同一个世界事件”。

## 2. 主题包契约

每个主题包应至少定义：

| 字段 | 说明 |
| --- | --- |
| `pack_id` | 稳定 id，例如 `village_raid`。 |
| 主题定位 | 这批内容表达什么冲突、生态或势力。 |
| 核心卡牌 | 该主题最能代表身份的生物或道具。 |
| 排除内容 | 明确不进入该主题的卡牌，避免主题边界漂移。 |
| 关键 sigil / 状态 | 主题主要机制，例如旗帜、混沌、毒、燃烧。 |
| Adventure 内容 | 事件链、精英模板、Boss 或普通战斗混入。 |
| PvP 内容 | 官方定制构筑、允许卡池、禁用规则和镜像性要求。 |
| Expedition 内容 | 任务、地标、交互容器、掉落牌和撤离目标。 |
| Siege 内容 | 据点、敌方波次、守卫牌、战术牌和 Boss 波。 |
| 美术资源边界 | 可复用现有贴图或需玩家授权的新增资源。 |
| 发布边界 | 是否正式公开、debug-only 或后续扩展包。 |

主题包不能绕过模式边界：PvP 不应引入 PvE Boss 随机压迫，Expedition 不应继承棋盘压力，Siege 不应把 Adventure run 奖励直接写入仓库。

## 3. Adventure 事件格式 v2

每个主题包固定提供 8 个事件；每个事件恰好有 A、B 两个选项；每个选项配置 4 个独立出口。玩家选择选项后，运行时从该选项的出口列表中随机确定一个出口，并使用出口自己的文本键和影响列表。

标准出口分别为：压力增加并获得该主题随机 Rare 牌、金币增加并获得该主题随机 Uncommon 牌、压力降低并获得该主题随机普通牌、金币增加并获得该主题随机普通牌。主题卡池缺少指定稀有度时，回退到该主题当前可用的最高稀有度。

当前 Adventure 事件包资源为 `village_raid`、`swamp_corruption`、`ocean_ruins`、`plains_frontier`、`nether_fortress`、`crypt`、`end`、`ancient_city`；四个老 Boss 主题新增的事件叙事位于各自的 `*_narrative.json`。每个包均按 8×2×4 契约提供独立事件、主题出口和本地化叙事。解析和出口随机结算由 `RunEventLibrary`、`RunEventResolver` 负责，并按最终 Boss 主题路由；物理事件节点的主题不会覆盖最终 Boss 主题卡池。

## 4. PvP 官方定制构筑

Competitive / PvP 中的主题包内容优先以“官方定制构筑”出现。

官方定制构筑与玩家自造构筑的区别：

| 项目 | 官方定制构筑 | 玩家自造构筑 |
| --- | --- | --- |
| 来源 | 项目配置预设。 | 玩家在构筑 GUI 中自行选择。 |
| 牌组大小 | 固定 12 主牌 + 8 副牌。 | 固定 12 主牌 + 8 副牌。 |
| 拥有量限制 | 不检查仓库拥有量。 | 首版也不检查仓库拥有量。 |
| 稀有度张数限制 | 不受普通/罕见/稀有上限限制。 | 受普通 3、罕见 2、稀有 1 限制。 |
| 平衡责任 | 由官方牌组整体承担。 | 由合法性规则承担。 |
| 适合用途 | 新玩家、主题活动、快速对局、赛季规则。 | 深度构筑和玩家表达。 |

官方定制构筑不等于随机推荐牌组。它应该有名称、打法说明、主题定位和版本号。比赛记录只保存 `preset_deck_id` 与版本，避免后续改配置后旧记录无法解释。

推荐数据形态：

```json
{
  "id": "infinite_card:village_raid_banner_line_v1",
  "themePack": "village_raid",
  "version": 1,
  "displayName": "Banner Line",
  "mainDeck": [
    "pillager_captain",
    "pillager_captain",
    "vindicator_captain",
    "vindicator_captain",
    "pillager",
    "pillager",
    "pillager",
    "vindicator",
    "vindicator",
    "zombie_villager",
    "skeleton",
    "ravager"
  ],
  "sideDeck": [
    "chicken",
    "chicken",
    "chicken",
    "bread",
    "bread",
    "bread",
    "tnt",
    "tnt"
  ],
  "difficulty": "medium",
  "strategy": "Use captain adjacency to force trades, then finish with ravager pressure."
}
```

## 5. 首个主题包：Village Raid

`village_raid` 是第一套主题包。它围绕村庄被袭击、灾厄旗帜、幻术扰乱和最终波次防守展开。

### 5.1 包级边界

| 项目 | 方案 |
| --- | --- |
| `pack_id` | `village_raid` |
| 中文名 | 村庄袭击 |
| 核心冲突 | 村庄防线与灾厄袭击队的拉扯。 |
| 核心卡牌 | `pillager`、`vindicator`、`pillager_captain`、`vindicator_captain`、`evoker`、`evoker_captain`、`illusioner`、`ravager`、`villager`、`flower`、`iron_golem`。 |
| 明确排除 | `witch` 暂不进入该包。 |
| 核心机制 | `RAID_BANNER` 相邻友方 +1 攻击、`CHAOS` 随机 debuff、村民/花/铁傀儡防线链。 |
| 事件主题边界 | 每个事件必须显式列出允许出现的主题；基础权重不能让事件跨主题进入候选池，回退事件同样受此约束。 |
| 美术边界 | 只使用现有授权贴图或用户明确提供的贴图；没有授权时不得自行 AI 创作新贴图。 |

### 5.2 Adventure / PvE 对齐

Adventure 负责讲清楚主题包的故事线：

- 事件链：`village_aid` -> `pillager_raid_remnant` -> `banner_at_crossroads` -> `evoker_ritual` -> `village_evacuation`。
- 精英模板：`raid_banner_patrol`、`illusion_ambush`、`evoker_vanguard`。
- Boss：不做传统单体 Boss，替换为与原版袭击匹配的波次战。
- 最终战 UI：显示波次和玩家血量，不显示敌方压力。
- 限定支援：`villager` 每个玩家回合结束时产出一枝 `flower`；场上 `flower` 与相邻村民满足条件后，再消耗手牌中四枝花（合计五枝）转化为 `iron_golem`。

Adventure 的目标是让玩家先理解村庄袭击的因果：求援、侦察、旗帜、幻术、撤离和最终防守。

### 5.3 Competitive / PvP 官方构筑

PvP 不做 Village Raid Boss，也不引入随机事件链。主题包向 PvP 提供官方定制构筑，但不会替代玩家自造构筑系统。

当前只实现 1 套官方构筑：

| 牌组 ID | 中文名 | 核心体验 | 设计重点 |
| --- | --- | --- | --- |
| `village_raid_banner_line_v1` | 旗帜战线 | 相邻站位、队长增攻。 | 用 captain 让玩家理解左右相邻 +1 攻击的空间价值。 |

当前主副牌：

| 区域 | 卡牌 |
| --- | --- |
| 主牌堆 12 | `pillager_captain` x2、`vindicator_captain` x2、`pillager` x3、`vindicator` x2、`zombie_villager`、`skeleton`、`ravager`。 |
| 副牌堆 8 | `chicken` x3、`bread` x3、`tnt` x2。 |

后续候选构筑暂不进入运行时：

| 牌组 ID | 中文名 | 核心体验 | 暂缓原因 |
| --- | --- | --- | --- |
| `village_raid_militia_line` | 村庄民兵线 | 防守、低压、教学。 | `villager`、`flower`、`iron_golem` 当前仍是 Village Raid Boss 限定链，先不放入 PvP。 |
| `village_raid_illusion_control` | 幻术扰乱 | debuff、控场、节奏破坏。 | `illusioner` 与 `CHAOS` 在 PvP 的随机 debuff 边界还需要单独确认。 |
| `village_raid_ravager_finish` | 劫掠兽终结 | 中速铺垫、高费终结。 | 先观察旗帜战线中的单张 `ravager` 压场强度，再决定是否做专门终结套。 |

PvP 侧约束：

- 官方构筑可以突破稀有度张数限制，但不能包含 Boss 专用道具、事件临时物品和 debug-only 卡。
- `ravager` 和 captain 的数量由官方构筑手工控制，不由通用稀有度规则限制。
- 每套构筑必须能镜像对战，不依赖先后手随机优势。
- 后续若做赛季，可直接把某个主题包的一组官方构筑设为赛季池。

### 5.4 Expedition 对齐

Expedition 应把 Village Raid 变成真实世界任务链：

- `Raider Outpost Scout`：跟随指南针寻找小型哨站，击败巡逻队，拿到旗帜情报。
- `Banner Recovery`：进入临时营地，从真实旗帜或箱子中取回任务物。
- `Caged Villagers`：解救被关押村民，获得临时伙伴牌或锦囊牌。
- `Illusion Trail`：追踪幻术残影，处理真假补给点。

可掉落牌：

- 伙伴牌：`wolf`、`iron_golem` 的低频任务奖励。
- 锦囊牌：`bread`、`tnt`、`bell_signal`。
- 功能牌：`raid_banner_compass`、`outpost_map`、`return_flare`。

Expedition 的重点不是在棋盘上复现波次，而是让玩家在 Minecraft 世界里接触旗帜、钟、牢笼、营地和补给这些真实交互物。

当前已实现第一条 `raider_outpost_scout` 任务链：玩家连续侦察两个随机灾厄地标，清理携带原版武器的巡逻队，从真实容器中回收巡逻记录和旗帜调令，再返回锚点撤离。运行时包含侦察塔、道路检查点和信号营地三种可恢复结构；`Banner Recovery`、`Caged Villagers` 与 `Illusion Trail` 仍属于后续内容。

### 5.5 Siege 对齐

Siege 是 Village Raid 最自然的承载模式，应成为该主题包第二优先实现方向。

建议 Siege 内容：

- 据点模板：`Village Gate`、`Farm Barricade`、`Bell Square`。
- 敌方波次：掠夺者远程压制、卫道士破门、恼鬼绕后、唤魔者召唤、末波劫掠兽。
- 防守单位：村民、花、铁傀儡、狼、骷髅守卫。
- 战术牌：已实现 `bell_signal` 敲钟集火；临时栅栏、民兵面包和旗帜诱饵仍为后续候选。
- 核心目标：村钟或村庄核心，而不是抽象信标。

Siege 中的 `RAID_BANNER` 不建议全图生效。它应转译为局部指挥光环，例如队长附近 4-6 格的袭击单位获得攻击增益，方便玩家通过击杀队长解除压力。

### 5.6 开发调试入口

以下命令只在开发环境或显式开启 `infinite_card.debugContent` 时注册：

```mcfunction
/ic debug village_raid adventure
/ic debug village_raid pvp <player>
/ic debug village_raid expedition
/ic debug village_raid siege
```

- `adventure`：直接进入 Village Raid 波次战，不依赖路线节点。
- `pvp`：双方自动选择官方“旗帜战线”构筑，完成邀请、接受和 Ready 后直接开战。
- `expedition`：以 Zombie 身份进入 `raider_outpost_scout`。
- `siege`：创建单人村口防线据点，核心为钟，保留完整 BUILD 时间与三波，预选 `bell_signal`。

## 6. 第二个主题包：Swamp Corruption

`swamp_corruption`（沼泽腐化）是继 `village_raid` 后的第二个可调试主题包。它围绕毒、泥沼控制、蝌蚪成长、史莱姆分裂和污染补给展开；四个模式使用同一套主题语义，但不共享模式状态。

| 模式 | 首版内容 | 主题表达 |
| --- | --- | --- |
| Adventure / PvE | `mire_cauldron`、`spore_brood`、`sunken_venom` 三套沼泽精英模板；`disturb_mire` 事件提高 `wild_corruption`。 | 通过事件选择影响精英战构成，分别强调泥沼、成长分裂和毒性消耗。 |
| Competitive / PvP | 官方构筑 `swamp_corruption_mire_cycle_v1`，12 张主牌 + 8 张副牌。 | 蝌蚪成长、史莱姆分裂、剧毒和泥沼控制形成循环。 |
| Expedition | 复用 `swamp_lost_supplies` 任务。 | 在真实沼泽中寻找失落补给，完成交互、守卫和撤离。 |
| Siege | `mire_trap` 战术牌。 | 3 次使用、8 格范围、减速 6 秒，不修改地形、不发光。 |

主题边界：本包首版不新增贴图，不自动生成未经授权的 AI 美术资源；`witch` 只保留在已定义的 Adventure 沼泽内容中，不作为 Village Raid 内容引入。主题包调试入口不代表正式投放，所有入口继续受 `DebugContent.enabled()` 保护。

### 6.1 调试入口

```mcfunction
/ic debug swamp_corruption adventure
/ic debug swamp_corruption pvp <player>
/ic debug swamp_corruption expedition
/ic debug swamp_corruption siege
```

四个入口分别启动沼泽精英战、官方 PvP 构筑、沼泽失落补给远征和预选泥沼陷阱的据守完整流程；Siege debug 保留 BUILD 时间与三波。

## 7. 实现记录与后续深化

沼泽腐化首版已经完成四模式的最小可运行接入：

1. Adventure 已接入三套沼泽精英模板和事件驱动权重。
2. PvP 已接入 `swamp_corruption_mire_cycle_v1` 官方构筑。
3. Expedition 已接入 `swamp_lost_supplies`，Siege 已接入 `mire_trap`。

后续深化顺序：

1. 把四模式的主题内容继续迁移到数据配置，减少 Java 硬编码。
2. 为 `swamp_corruption` 增加更多 Expedition 地标和 Siege 波次，但保持独立会话状态。
3. 为官方构筑补齐主题分组、版本快照和对局记录展示。

`village_raid` 与 `swamp_corruption` 均已具备四模式入口后，再评估 `nether_fortress` 等下一个主题包。

## 8. 后续主题包候选

| pack_id | 中文名 | 核心方向 |
| --- | --- | --- |
| `nether_fortress` | 下界要塞 | 燃烧、凋零、烈焰、岩浆。Adventure 事件包已完成。 |
| `crypt` | 墓穴 | 亡语、凋零、骷髅、死亡遗物。Adventure 事件包已完成。 |
| `end` | 末地 | 虚空、传送、末影、潜影贝。Adventure 事件包已完成。 |
| `ancient_city` | 古城 | 潜声、诅咒、监守者、音波。Adventure 事件包已完成。 |
| `end_shift` | 末地错位 | 传送、封锁、飞行、末影成长。 |

每个候选主题包都必须先写清四模式对齐表，再决定是否进入代码实现。
