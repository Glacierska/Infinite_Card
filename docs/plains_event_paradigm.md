# 平原事件范式方案

本文定义 `PLAINS` 主题的路线事件范式，作为后续事件配置、文本、卡池和平行模式内容的共同设计契约。本文是实现前的方案，不代表事件已经进入正式运行时；新增事件必须完成资源、文本、测试和路线可达性验收后才能投放。

## 1. 主题定位与边界

平原不是“没有特殊地形的默认主题”，而是一个围绕开阔视野、动物迁徙、繁衍与季节变化展开的**野外生存主题**。玩家的核心选择是顺应动物习性、保护生态循环，还是利用开阔地带的速度与风险换取更高收益。人为聚落只保留商队和风车粮仓两类背景，不承担事件主线。

| 项目 | 方案 |
| --- | --- |
| `pack_id` | `plains_frontier` |
| 中文名 | 平原边境 |
| 主要运行位置 | Adventure / PvE 路线事件；后续平行映射到 Expedition、Siege |
| 核心意象 | 狼群、蜂巢、马群、兔穴、羊群、风车粮仓、商队、干井、草火 |
| 主要卡池 | `PLAINS_VILLAGE`、`COMMON_CREATURE`、`ITEM`；少量 `BURNING` 作为草火分支 |
| 允许敌人语义 | 狼、蜜蜂、马/羊/兔等平原动物；少量商队护卫或火焰单位只作为人工背景分支 |
| 明确排除 | `VILLAGE_RAID` 的 captain/evoker/ravager 主线、沼泽毒与史莱姆分裂、下界/末地传送规则 |
| 主题机制 | 视野、迁徙、授粉、牧群、火势；不新增全局战斗规则 |
| 资源边界 | 首版只复用已授权卡图、音效和原版物品，不新增未经批准的贴图 |

平原事件可以在 `PLAINS` 节点出现；只有明确写入 `VILLAGE_RAID` 的事件才可进入袭击主题包。平原事件不得因为奖励含有村民卡就自动转成村庄袭击事件。

## 2. 体验目标与事件循环

每次平原事件都应完成以下四步中的至少三步；其中至少两步必须与动物行为或自然变化有关：

```text
观察动物或自然迹象 → 判断资源/路线 → 承担可见代价 → 在后续节点留下回响
```

事件文本必须让玩家能回答三个问题：

1. 眼前的平原问题是什么，为什么现在必须处理？
2. A/B 选择分别改变了什么资源、压力或路线信息？
3. 这个选择会在哪个后续节点、精英战或 Boss 前准备中再次出现？

事件不应只是“开箱并随机给牌”。奖励出口负责随机性，A/B 负责玩家对风险方向的选择。

## 3. 状态模型

### 3.1 首版状态轴

平原专属状态轴建议新增到 `RunStoryAxis`，避免复用 `village_defense` 造成主题语义混淆：

| 轴 | 范围 | 含义 | 高值影响 |
| --- | ---: | --- | --- |
| `FRONTIER_STABILITY` | 0-6 | 道路、补给点和居民协作是否稳定 | 降低路线事件的下一战压力，增加村庄/物资牌权重 |
| `WILD_PRESSURE` | 0-6 | 草火、野兽、失控牧群等自然风险 | 增加普通战斗的低费生物密度，提升 `BURNING` 分支权重 |
| `ROUTE_KNOWLEDGE` | 0-4 | 玩家掌握的道路、井和瞭望点情报 | 解锁深层事件变体，Boss 前提供一次波次预告 |

当前首轮实现先使用 `SET_FLAG`、`NEXT_BATTLE_PRESSURE` 和标准奖励；`FRONTIER_STABILITY`、`WILD_PRESSURE`、`ROUTE_KNOWLEDGE` 三条专属故事轴保留为下一切片，事件 ID 和 flag 命名不变。

### 3.2 Flag 命名

Flag 使用事实描述，不使用奖励描述。推荐：`wolf_followed`、`beehive_protected`、`herd_guided`、`warren_opened`、`well_reopened`、`firebreak_built`、`caravan_rescued`、`caravan_looted`。

每个 flag 必须至少有一个消费者：后续事件开场、条件选项、精英模板权重、Boss 前说明或结局文本。无消费者的 flag 不得进入正式资源。

## 4. 八事件骨架

主题包遵循现有 Adventure 事件格式 v2：8 个事件、每个事件 A/B 两个选项、每个选项 4 个独立出口。下表是首轮建议的事件骨架，ID 在新增到 `RunEventId` 前视为稳定候选名。

| 顺序 | 事件 ID | 深度 | 事件问题 | A 方向 | B 方向 | 主要状态 |
| ---: | --- | --- | --- | --- | --- | --- |
| 1 | `wolf_pack` | 1-2 | 狼群在道路边反复绕圈，幼狼与迁徙路线被车辙切断 | 留出通道，换取狼群引路 | 驱散狼群，取得即时素材 | 稳定 / 路线情报 |
| 2 | `bee_bloom` | 1-3 | 花田盛开但蜂巢缺水，授粉和蜂蜜产量正在下降 | 保护蜂巢并补水 | 采走蜂蜜，接受生态代价 | 稳定 / 资源 |
| 3 | `horse_herd` | 2-4 | 野马群在雷雨前寻找高地，惊动了附近其他动物 | 安静引导马群 | 设圈捕获一匹马，换取牌组资源 | 稳定 / 野性压力 |
| 4 | `rabbit_warren` | 3-5 | 兔穴被草火和掘洞同时威胁，幼兔堵住了出口 | 清理通道，保留繁衍地 | 挖出储粮，接受下一战压力 | 牌组方向 / 野性压力 |
| 5 | `dry_well` | 4-6 | 旧井能恢复供水，井边聚集了不同动物的脚印 | 清理并重开水井 | 封井取出异常碎片 | 稳定 / 路线情报 |
| 6 | `grassfire_line` | 5-7 | 草火沿风向逼近蜂巢、牧群和道路 | 建隔火带，牺牲时间换稳定 | 引导火势，换取燃烧资源 | 稳定 / 野性压力 |
| 7 | `windmill_ledger` | 6-8 | 风车粮仓的存量与候鸟、牧群的迁徙时间发生冲突 | 公开账目并分配过冬粮 | 隐瞒缺口，优先取走库存 | 稳定 / 金币 |
| 8 | `lost_caravan` | 8-Boss 前 | 失联商队的车辙穿过动物饮水地，物资和生态发生冲突 | 救援并绕开饮水地 | 搜刮货车并抢先离开 | 稳定 / 终局修正 |

八个事件中只有 `windmill_ledger`（风车粮仓）和 `lost_caravan`（商队）保留明确人为决策；其余事件必须以动物行为或自然变化为冲突主体。若新增人工事件，必须先删除一个人工事件并说明替换理由。

### 4.1 选项效果模板

每个事件的 A/B 只表达风险方向，具体奖励由出口模板随机结算：

| 方向 | 推荐效果 | 不应同时出现 |
| --- | --- | --- |
| 稳定 | `FRONTIER_STABILITY +1`、下一战压力 `-1`、`PLAINS_VILLAGE` 普通牌 | 同时给大量金币和稀有牌 |
| 掠取 | `GAIN_GOLD`、`ITEM` 或 `HIGH_COST` 牌、`WILD_PRESSURE +1` | 无代价地获得稳定轴 |
| 观测 | `ROUTE_KNOWLEDGE +1`、设置路线 flag | 直接跳过后续战斗 |
| 引火 | `BURNING` 牌、下一战压力 `+1`、`WILD_PRESSURE +2` | 把火焰规则扩展为下界规则 |

## 5. v2 数据契约

平原资源建议单独放在 `data/infinite_card/plains_frontier_events.json`，不把主题事件混入通用 `run_events.json`。资源根节点至少包含 `version`、`story_pack`、`unique`、`exit_templates` 和 `events`。

```json
{
  "version": 2,
  "story_pack": "plains_frontier",
  "unique": true,
  "exit_templates": {
    "pressure_rare": {
      "text_key": "run_event.plains_frontier.exit.pressure_rare",
      "effects": [
        { "type": "NEXT_BATTLE_PRESSURE", "amount": 2 },
        { "type": "GAIN_THEME_CARD", "theme": "PLAINS", "rarity": "RARE" }
      ]
    },
    "gold_uncommon": {
      "text_key": "run_event.plains_frontier.exit.gold_uncommon",
      "effects": [
        { "type": "GAIN_GOLD", "amount": 6 },
        { "type": "GAIN_THEME_CARD", "theme": "PLAINS", "rarity": "UNCOMMON" }
      ]
    }
  },
  "events": [
    {
      "id": "bee_bloom",
      "theme_weights": { "PLAINS": 6 },
      "conditions": [{ "type": "MIN_DEPTH", "value": 1 }],
      "options": [
        {
          "choice": "A",
          "id": "protect_beehive",
          "name_key": "run_event.bee_bloom.option_a.name",
          "lore_key": "run_event.bee_bloom.option_a.lore",
          "item": "honeycomb",
          "exits": ["pressure_rare", "gold_uncommon", "relief_common", "gold_common"]
        },
        {
          "choice": "B",
          "id": "harvest_honey",
          "name_key": "run_event.bee_bloom.option_b.name",
          "lore_key": "run_event.bee_bloom.option_b.lore",
          "item": "glass_bottle",
          "exits": ["pressure_rare", "gold_uncommon", "relief_common", "gold_common"]
        }
      ]
    }
  ]
}
```

示例只展示契约，不授权直接复制数值到正式卡池。主题包必须补齐四个出口及其文本；主题稀有度不足时沿用现有最高可用稀有度回退规则。

## 6. 事件回响与路线规则

### 6.1 回响映射

| Flag | 至少一个后续消费者 |
| --- | --- |
| `wolf_followed` | 后续路线事件显示安全动物通道；`ROUTE_KNOWLEDGE +1` |
| `beehive_protected` | `grassfire_line` 的稳定选项压力降低；蜂蜜/平原牌权重提高 |
| `herd_guided` | `horse_herd` 提供低费站场变体；终局补给说明 |
| `warren_opened` | 下一场普通战减少野性压力的生物密度；不直接跳过战斗 |
| `caravan_rescued` | `windmill_ledger` 提供粮食储备变体；终局补给说明 |
| `well_reopened` | `grassfire_line` 的稳定选项压力降低 |
| `firebreak_built` | Boss 前第一波不额外增加火焰单位 |
| `caravan_looted` | 下一场普通战提高 `ITEM`/野兽混入权重，并给一次金币偏置 |

### 6.2 候选筛选

`RunEventResolver` 选择事件时必须按以下顺序过滤：

1. 当前 `story_pack` 为 `plains_frontier` 且节点主题允许 `PLAINS`。
2. 深度、flag、牌组和压力条件满足。
3. `unique` 事件未被看过；若本层没有候选，才使用包内仍未见过的低权重事件。
4. 研究缺口排序只在包内生效，不能为了补 `ancient_echo` 把平原事件替换成古城或村庄袭击事件。

路线必须保证：首个动物事件在深度 1-2 可达、至少一个动物事件在深度 3-6 可达、`lost_caravan` 在 Boss 前可达；任意 A/B 选择都不能把后续事件池清空。

## 7. 四模式映射

平原主题先完成 Adventure 最小闭环，再扩展其他模式；各模式共享语义，不共享运行时状态。

| 模式 | 首轮内容 | 禁止事项 |
| --- | --- | --- |
| Adventure / PvE | 八事件、`PLAINS` 主题奖励、三类状态轴、Boss 前收成修正 | 不替换 Boss，不把平原事件变成村庄袭击波次 |
| Expedition | 蜂巢、狼群迁徙点、旧井、商队四类可恢复地标；任务目标为观察、护送、修复、撤离 | 不写入 Adventure 压力和故事轴 |
| Siege | 蜂巢保护区、隔火带、风车粮仓作为据点模块；火势是局部区域状态 | 不做全图火焰蔓延，不直接复用路线奖励 |
| Competitive / PvP | 后续提供一套“边境补给”官方构筑，使用平原卡池和路线/资源主题 | 不引入随机事件、PvE 压力或 Boss 专属牌 |

## 8. 平衡与安全不变量

- 单个事件的标准出口只产生一次主要收益：主题牌、金币或压力优势三者取其一作为主收益。
- `WILD_PRESSURE` 的增加必须伴随可见收益或路线信息，且首轮上限为 6；不得通过事件无限堆叠普通战斗密度。
- 平原事件不得发放 `ravager`、`evoker_captain`、Boss 专用道具或 debug-only 卡。
- 所有外部资源键、卡牌 ID、主题和稀有度在加载时校验；未知值应回退并记录错误，不能让路线崩溃。
- 事件结果使用独立 `.result`/出口文本键，选项 `.lore` 不提前泄露随机出口。
- flag、状态轴和出口结算必须写入 `RunState` NBT；断线、重进事件 GUI 和读档不得重掷出口。

## 9. 实施切片与验收

### 切片 A：契约与资源

1. 扩展本地化文本键和主题包加载器；专属故事轴在下一切片加入 `RunStoryAxis`。
2. 新增八个 `RunEventId` 与 `plains_frontier_events.json`。
3. 添加中英文标题、开场、选项、出口和回响文本。

### 切片 B：运行时影响

1. 将三个状态轴接入事件条件、推荐选择和 NBT。
2. 将 `wolf_followed`、`beehive_protected`、`firebreak_built` 接入路线或 Boss 前说明。
3. 为平原普通战增加受控的 1-2 张主题混入，不改既有其他主题节拍。

### 切片 C：验证

- 数据契约测试：8 个事件、每事件 2 个选项、每选项 4 个出口，所有键和 ID 存在。
- 解析器测试：主题过滤、`unique`、深度窗口、缺少稀有度时的回退。
- 状态测试：A/B 选择、flag 消费、轴值上下限、NBT round-trip、重连不重掷。
- 路线测试：深度 1、3、5、Boss 前均存在合法候选；任一选项不会造成死路。
- 平衡测试：事件收益不超过现有同深度事件预算，`WILD_PRESSURE` 不会让普通战斗超过既定生成上限。

验收完成前，文档和资源状态应标记为“设计中”；完成运行时测试、客户端冒烟和资产授权检查后，才可将主题包标记为正式内容。
