# Infinite Card Run Event AI Handoff Template

> 使用方式：把本文件完整发送给下一个 AI。要求下一个 AI 保留本文档标题、章节顺序、表格字段和 JSON 字段名；主要输出只能更新 `AI_OUTPUT_JSON` 代码块。

## 0. Output Contract

你必须遵守以下输出约束：

1. 保留本文档的大体格式，不要重命名一级/二级标题。
2. 不要删除任何章节。
3. 不要改变表格列名。
4. 不要改变 JSON 字段名；如需新增信息，优先填入已有数组字段。
5. 如果某个字段暂时没有内容，使用空数组 `[]`、空对象 `{}` 或空字符串 `""`。
6. 最终回答必须输出完整 Markdown 文件。
7. 主要结论必须写入 `AI_OUTPUT_JSON` 代码块，其他正文只允许做简短说明。
8. 必须在文件尾部的 `## 8. Change Summary` 中用简短 bullet 说明本轮改动内容。
9. 不允许发明当前项目不存在的系统名、sigil、资源管理器、事件效果或 UI 管线；如果确实需要新系统，必须在 `implementation_risks` 中标为新增实现成本。
10. 不要直接输出 Java 代码。只提出可落地的事件配置优化、文本优化和必要的新条件/效果需求。

## 1. Project Context

Infinite Card 是一个 Minecraft Fabric 1.20.1 卡牌战斗 Mod。当前主模式是 PvE roguelike run。路线事件系统已经从硬编码二选一升级为配置驱动事件管理系统。

系统分层：

| Layer | Responsibility |
| --- | --- |
| `src/main/resources/data/infinite_card/run_events.json` | 事件定义、权重、条件分支、效果。 |
| `RunEventLibrary` | 读取事件 JSON，失败时使用 Java fallback。 |
| `RunEventResolver` | 选择事件、选择当前可用 A/B 分支、执行效果。 |
| `RunState` | 保存 seen events、chosen options、event flags。 |
| `AdventureInventoryManager` | 把当前实际 A/B 分支显示到快捷栏。 |
| `InfiniteCardTexts` | 事件名称、描述、选项名称和选项 lore。 |

事件系统目标：

| Goal | Meaning |
| --- | --- |
| Content Variation | 同一事件根据卡组、压力、深度、历史状态出现不同选项。 |
| Build Recognition | 系统应识别燃烧、亡语、低费、缺道具、缺站场等构筑状态。 |
| Low Implementation Cost | 优先通过 JSON 调整内容，不轻易新增 Java 效果。 |
| Player Clarity | 选项 lore 必须清楚说明收益和代价。 |
| Bounded Reward | 不允许事件无限滚雪球。 |

## 2. Current Event Schema

事件配置路径：

`src/main/resources/data/infinite_card/run_events.json`

事件定义字段：

| Field | Meaning |
| --- | --- |
| `id` | 事件 ID，当前必须对应 `RunEventId`。 |
| `base_weight` | 基础出现权重。 |
| `theme_weights` | 主题额外权重。 |
| `conditions` | 事件出现条件。 |
| `options` | A/B 选项及条件分支。 |

选项定义字段：

| Field | Meaning |
| --- | --- |
| `choice` | 当前 UI 支持 `A` 或 `B`。 |
| `id` | 分支 ID，会记录到 `chosenEventOptionIds`。 |
| `name_key` | 本地化名称 key。 |
| `lore_key` | 本地化说明 key。 |
| `item` | 快捷栏显示物品 key。 |
| `priority` | 同一 A/B 多个分支同时满足时，选择最高优先级。 |
| `recommend_score` | 自动推荐选项使用的基础倾向。 |
| `conditions` | 分支出现条件。 |
| `effects` | 分支执行效果。 |

## 3. Supported Conditions And Effects

当前支持的条件类型：

| Condition | Parameters | Meaning |
| --- | --- | --- |
| `MIN_DEPTH` / `MAX_DEPTH` | `value` | 当前节点深度阈值。 |
| `MIN_EFFECTIVE_PRESSURE` / `MAX_EFFECTIVE_PRESSURE` | `value` | 难度起始压力 + 下一战压力修正。 |
| `MIN_DECK_SIZE` / `MAX_DECK_SIZE` | `value` | 当前牌组张数。 |
| `MIN_ITEM_COUNT` / `MAX_ITEM_COUNT` | `value` | 当前道具牌数量。 |
| `MIN_DEATH_TRIGGER_COUNT` / `MAX_DEATH_TRIGGER_COUNT` | `value` | 亡语/死亡触发牌数量。 |
| `MIN_BURNING_COUNT` / `MAX_BURNING_COUNT` | `value` | 带 `BURNING` 的牌数量。 |
| `MIN_LOW_COST_COUNT` / `MAX_LOW_COST_COUNT` | `value` | 低费非道具生物数量，定义为材料 <= 1 且无需献祭。 |
| `THEME` | `theme` | 当前节点主题。 |
| `FLAG_PRESENT` / `FLAG_ABSENT` | `flag` | run flag 是否存在。 |
| `EVENT_SEEN` / `EVENT_NOT_SEEN` | `event` | 指定事件是否见过。 |

当前支持的效果类型：

| Effect | Parameters | Meaning |
| --- | --- | --- |
| `GAIN_CARD_POOL` | `pool` | 从事件卡池获得 1 张牌。 |
| `GAIN_CARD` | `card` | 获得指定卡牌。 |
| `NEXT_BATTLE_PRESSURE` | `amount` | 修改下一场起始压力。 |
| `NEXT_BATTLE_PRESSURE_BY_DEPTH` | `depth_threshold`, `low_depth_amount`, `high_depth_amount` | 根据深度修改下一场起始压力。 |
| `GAIN_GOLD` | `amount` | 获得金币。 |
| `SET_FLAG` | `flag` | 设置 run flag。 |

当前支持的事件卡池：

| Pool | Current Intent |
| --- | --- |
| `ITEM` | `bread`, `tnt`, `wool`。 |
| `COMMON_CREATURE` | 常见低中费生物。 |
| `PLAINS_VILLAGE` | 平原/村庄相关生物。 |
| `DEATH_TRIGGER` | 亡语、死亡触发、分裂、感染相关生物。 |
| `HIGH_COST` | 高费或献祭生物。 |
| `BURNING` | 当前真实带 `BURNING` 的非 boss 非 token 生物。 |
| `SWAMP` | 湿地成长、毒、拖延主题。 |
| `END` | 末地移动/锁定主题。 |

## 4. Current Card And Theme Context

下一个 AI 必须基于以下当前卡牌生态优化事件，不要只基于抽象想象。

| Theme | Current Traits |
| --- | --- |
| `PLAINS` | 常规身体多，含 `RESOURCE_ON_DEATH`, `PACK_TACTICS`, `POISON`。适合补给、动物、村庄援手、低风险成长。 |
| `CRYPT` | zombie/skeleton/bat/silverfish/slime 等低费、低血、亡语和消耗感强。适合亡语、墓穴交易、风险收益。 |
| `SWAMP` | `TADPOLE/GROWTH`, `FROG/MIRE`, `SLIME/SPLIT`, `POISON`。适合成长、毒、湿地事件。 |
| `CAVE` | bat、spider、silverfish、creeper、slime 混合。适合矿车、虫群、探索、死亡触发。 |
| `DESERT_TEMPLE` | rabbit、husk、camel、stray。适合边缘、防御、armor、诅咒。 |
| `OCEAN_RUINS` | cod/salmon/drowned/pufferfish/turtle/guardian。低攻高血和 guardian 较多。 |
| `VILLAGE_RAID` | pillager/focus_fire、vindicator、evoker/command、ravager。适合袭击、民兵、指挥、战利品。 |
| `NETHER_FORTRESS` | blaze/burning、wither_skeleton/wither、strider、magma_cube。适合燃烧、熔岩、凋零风险。 |
| `ANCIENT_CITY` | bat/silverfish/creeper/skeleton/enderman。适合幽匿、回响、沉默、低费压力。 |
| `END` | endermite/instability、enderman/blink、shulker/void_lock。适合轻量位移、虚空锁定，但不要过度控制。 |

当前卡牌概要：

| Card | Cost M/S | Stats | Themes | Sigils | Rarity |
| --- | --- | --- | --- | --- | --- |
| chicken | 0/0 | 0/1 | PLAINS | RESOURCE_ON_DEATH | COMMON |
| zombie | 2/0 | 1/2 | PLAINS,CAVE,CRYPT | - | COMMON |
| skeleton | 2/0 | 2/1 | PLAINS,CAVE,CRYPT | - | COMMON |
| creeper | 2/0 | 1/1 | PLAINS,CAVE,CRYPT | EXPLODE_ON_DEATH | COMMON |
| slime | 2/0 | 1/2 | SWAMP,CAVE,CRYPT | SPLIT | UNCOMMON |
| spider | 1/1 | 1/2 | PLAINS,SWAMP,CAVE,CRYPT | WEB_ON_DEATH | COMMON |
| husk | 3/0 | 2/2 | DESERT | ARMOR | COMMON |
| drowned | 2/0 | 1/3 | OCEAN_RUINS | - | COMMON |
| cave_spider | 2/0 | 1/2 | CAVE | POISON | UNCOMMON |
| witch | 2/1 | 1/5 | SWAMP | POISON | UNCOMMON |
| blaze | 2/0 | 2/2 | NETHER_FORTRESS | FLYING,BURNING | UNCOMMON |
| pillager | 2/0 | 1/2 | VILLAGE_RAID | FOCUS_FIRE | UNCOMMON |
| vindicator | 2/1 | 3/2 | VILLAGE_RAID | - | UNCOMMON |
| wither_skeleton | 2/1 | 2/2 | NETHER_FORTRESS | WITHER | UNCOMMON |
| stray | 2/1 | 1/3 | FROZEN | CURSE | UNCOMMON |
| enderman | 2/1 | 1/3 | END | BLINK | RARE |
| evoker | 3/1 | 2/2 | VILLAGE_RAID | COMMAND | RARE |
| magma_cube | 2/1 | 2/2 | NETHER_FORTRESS | SPLIT | UNCOMMON |
| iron_golem | 3/1 | 3/6 | VILLAGE_DEFENSE | GUARDIAN | RARE |
| ravager | 3/2 | 4/5 | VILLAGE_RAID | - | RARE |
| pig | 1/0 | 1/3 | PLAINS | - | COMMON |
| sheep | 1/0 | 1/2 | PLAINS | - | COMMON |
| cow | 2/0 | 2/3 | PLAINS | - | COMMON |
| bee | 1/0 | 1/1 | PLAINS | POISON | COMMON |
| wolf | 2/0 | 1/2 | PLAINS,FROZEN | PACK_TACTICS | COMMON |
| zombie_villager | 2/0 | 1/2 | PLAINS,CRYPT | - | COMMON |
| bat | 0/0 | 1/1 | CRYPT,CAVE,ANCIENT_CITY | FLYING | COMMON |
| silverfish | 1/0 | 1/1 | CRYPT,CAVE,ANCIENT_CITY | INFEST | COMMON |
| frog | 2/0 | 1/3 | SWAMP | MIRE | COMMON |
| tadpole | 0/0 | 0/1 | SWAMP | GROWTH | COMMON |
| rabbit | 0/0 | 1/1 | DESERT,FROZEN | - | COMMON |
| camel | 2/0 | 1/3 | DESERT | GUARDIAN,ARMOR | UNCOMMON |
| cod | 0/0 | 1/1 | OCEAN_RUINS | - | COMMON |
| salmon | 1/0 | 1/2 | OCEAN_RUINS | - | COMMON |
| pufferfish | 1/0 | 0/2 | OCEAN_RUINS | POISON | COMMON |
| turtle | 1/0 | 0/4 | OCEAN_RUINS | GUARDIAN, REACH | COMMON |
| guardian | 2/1 | 3/4 | OCEAN_RUINS | BURNING | UNCOMMON |
| zombified_piglin | 2/0 | 1/2 | NETHER_FORTRESS | BURNING | COMMON |
| strider | 2/0 | 1/4 | NETHER_FORTRESS | BURNING | COMMON |
| endermite | 1/0 | 1/1 | END | INSTABILITY | COMMON |
| shulker | 2/1 | 1/3 | END | GUARDIAN,VOID_LOCK | UNCOMMON |

Token/Boss 不应作为普通事件奖励：

| Card | Reason |
| --- | --- |
| slimelet | TOKEN |
| vex | TOKEN |
| silverfish_larva | TOKEN |
| warden | BOSS |
| wither | BOSS |
| ghast | BOSS |
| ender_dragon | BOSS |
| end_crystal | Boss/special block |

## 5. Current Event Content

当前已实现事件：

| Event | Theme Fit | Current Main Identity |
| --- | --- | --- |
| `abandoned_minecart` | CAVE, NETHER_FORTRESS | 道具补给、普通生物、低费/缺道具分支。 |
| `village_aid` | PLAINS, VILLAGE_RAID | 降压力、平原/村庄牌、高压力/缺低费/大牌组分支。 |
| `broken_altar` | CRYPT, ANCIENT_CITY | 高费牌、亡语牌、缺亡语/亡语成型/缺低费分支。 |
| `lava_rift` | NETHER_FORTRESS, DESERT_TEMPLE | 燃烧牌、TNT、无燃烧/燃烧成型分支。 |

当前已配置的条件分支概念：

| Trigger | Event | Branch |
| --- | --- | --- |
| `MAX_ITEM_COUNT <= 1` | `abandoned_minecart` A | `empty_pack_supplies` |
| `MIN_LOW_COST_COUNT >= 4` | `abandoned_minecart` B | `small_creature_swarm` |
| `MIN_EFFECTIVE_PRESSURE >= 4` | `village_aid` A | `field_medic` |
| `MAX_LOW_COST_COUNT <= 2` | `village_aid` B | `volunteer_guard` |
| `MIN_DECK_SIZE >= 12` | `village_aid` B | `militia_training` |
| `MAX_LOW_COST_COUNT <= 2` | `broken_altar` A | `sealed_relic` |
| `MAX_DEATH_TRIGGER_COUNT <= 1` | `broken_altar` B | `first_blood_oath` |
| `MIN_DEATH_TRIGGER_COUNT >= 2` | `broken_altar` B | `echoing_oath` |
| `MAX_BURNING_COUNT <= 0` + `MIN_DEPTH >= 2` | `lava_rift` A | `kindle_spark` |
| `MIN_BURNING_COUNT >= 2` + `MIN_DEPTH >= 2` | `lava_rift` B | `absorb_flame` |

## 6. Review Task

下一个 AI 的任务：

1. 审查当前事件是否过度集中在 `PLAINS`, `CRYPT`, `NETHER_FORTRESS`，是否缺少 `SWAMP`, `OCEAN_RUINS`, `END`, `DESERT_TEMPLE`, `ANCIENT_CITY` 的事件身份。
2. 审查每个分支的条件是否太容易触发、太难触发、互相覆盖或 priority 不合理。
3. 审查奖励是否过强，例如“给牌 + 金币 + 降压力”是否堆叠太多。
4. 为现有 4 个事件提出 JSON 层面的改进。
5. 提出 4-8 个新事件候选，必须能用当前条件和效果表达；如果不能，明确写入 `implementation_risks`。
6. 为每个新增事件说明主题、构筑识别点、风险、奖励、是否需要新文本。
7. 不要输出散文型设计稿，主要结果必须填入下面的 JSON。

## 7. AI_OUTPUT_JSON

```json
{
  "version": "run_event_review_v4",
  "review_goal": "balance_existing_events_and_expand_theme_coverage",
  "global_assessment": {
    "overall_status": "functional_but_thematically_narrow",
    "main_strengths": [
      "Built-in metrics like MAX_LOW_COST_COUNT accurately identify deck weaknesses.",
      "Pressure-based branch logic (village_aid) provides a good comeback mechanic.",
      "Consistent use of theme weights for biome-specific immersion."
    ],
    "main_issues": [
      "Theme imbalance: Zero events for SWAMP, OCEAN_RUINS, END, and ANCIENT_CITY.",
      "Reward inflation: Existing events (lava_rift, broken_altar) often grant cards without equivalent pressure costs.",
      "Logic gaps: lava_rift lacks a root MIN_DEPTH condition, leading to dead-ends at depth 1.",
      "Priority collisions: village_aid B-slot options need clearer separation."
    ],
    "highest_priority_fix": "Add root MIN_DEPTH: 2 to lava_rift and fix village_aid priority collision."
  },
  "current_event_reviews": [
    {
      "event_id": "abandoned_minecart",
      "keep": true,
      "theme_fit_score_0_to_5": 4,
      "build_recognition_score_0_to_5": 4,
      "risk_reward_score_0_to_5": 3,
      "problems": [
        "Rewards are generic and safe. Missing interaction with high-depth risks.",
        "Small creature swarm branch should feel more like an 'infestation'."
      ],
      "recommended_json_changes": [
        "Update small_creature_swarm: Change pool to DEATH_TRIGGER (fitting for spiders/silverfish) and add NEXT_BATTLE_PRESSURE: 1.",
        "Add THEME: ANCIENT_CITY weight: 5."
      ],
      "localization_changes": [
        "Lore for small_creature_swarm: 'The minecart is infested with skittering things. You take a specimen, but they won't let you leave quietly.'"
      ],
      "implementation_risks": []
    },
    {
      "event_id": "village_aid",
      "keep": true,
      "theme_fit_score_0_to_5": 5,
      "build_recognition_score_0_to_5": 4,
      "risk_reward_score_0_to_5": 4,
      "problems": [
        "Priority collision on B-slot between volunteer_guard and militia_training.",
        "Militia training reward is slightly too efficient (Gold + Pressure reduction)."
      ],
      "recommended_json_changes": [
        "Increase volunteer_guard priority to 15.",
        "Decrease militia_training priority to 10.",
        "Adjust militia_training effects: Remove NEXT_BATTLE_PRESSURE: -1 (large decks should trade safety for resources)."
      ],
      "localization_changes": [
        "Lore for militia_training: 'Training the locals takes time. You gain resources, but the journey remains arduous.'"
      ],
      "implementation_risks": []
    },
    {
      "event_id": "broken_altar",
      "keep": true,
      "theme_fit_score_0_to_5": 4,
      "build_recognition_score_0_to_5": 5,
      "risk_reward_score_0_to_5": 4,
      "problems": [
        "B-branches (first_blood vs echoing) are too similar in outcome.",
        "Established death-trigger builds get a free high-tier card."
      ],
      "recommended_json_changes": [
        "Update echoing_oath: Change pool to HIGH_COST and add NEXT_BATTLE_PRESSURE: 1 (power spike requires cost).",
        "Add THEME: ANCIENT_CITY weight: 6."
      ],
      "localization_changes": [
        "Lore for echoing_oath: 'The altar screams in recognition. A great power is offered, but something else hears the call.'"
      ],
      "implementation_risks": []
    },
    {
      "event_id": "lava_rift",
      "keep": true,
      "theme_fit_score_0_to_5": 4,
      "build_recognition_score_0_to_5": 4,
      "risk_reward_score_0_to_5": 4,
      "problems": [
        "Missing root condition (MIN_DEPTH: 2).",
        "Absorb flame (Branch B) is strictly better than kindle spark."
      ],
      "recommended_json_changes": [
        "Add root condition: MIN_DEPTH: 2.",
        "Update kindle_spark: Remove GAIN_GOLD.",
        "Update absorb_flame: Reduce NEXT_BATTLE_PRESSURE reduction to -1."
      ],
      "localization_changes": [],
      "implementation_risks": []
    }
  ],
  "new_event_suggestions": [
    {
      "event_id": "mossy_hatchery",
      "event_name_en": "Mossy Hatchery",
      "event_name_zh": "苔藓孵化池",
      "theme_weights": { "SWAMP": 10, "PLAINS": 2 },
      "design_intent": "Fill SWAMP gap. Reward Growth builds with early scaling.",
      "options": [
        {
          "choice": "A",
          "option_id": "scoop_eggs",
          "name_en": "Scoop the Eggs",
          "name_zh": "捞取卵袋",
          "lore_en": "Gain a Tadpole. It's tiny, but full of potential. (Pressure +1)",
          "lore_zh": "获得一张蝌蚪。虽然微小，但充满潜力。（压力+1）",
          "conditions": [{ "type": "MAX_LOW_COST_COUNT", "value": 3 }],
          "effects": [{ "type": "GAIN_CARD", "card": "tadpole" }, { "type": "NEXT_BATTLE_PRESSURE", "amount": 1 }],
          "priority": 10, "recommend_score": 5, "item": "minecraft:slime_ball"
        },
        {
          "choice": "B",
          "option_id": "disturb_mire",
          "name_en": "Disturb the Mire",
          "name_zh": "惊扰泥沼",
          "lore_en": "Gain a SWAMP card. The mud protects its own.",
          "lore_zh": "获得一张沼泽主题牌。泥沼会保护它的子嗣。",
          "conditions": [{ "type": "MIN_DEPTH", "value": 2 }],
          "effects": [{ "type": "GAIN_CARD_POOL", "pool": "SWAMP" }],
          "priority": 5, "recommend_score": 4, "item": "minecraft:lily_pad"
        }
      ],
      "why_this_adds_variation": "Introduces specific card rewards (Tadpole) and SWAMP theme flavor.",
      "balance_risks": ["Tadpole is high growth; pressure cost is mandatory."],
      "implementation_risks": []
    },
    {
      "event_id": "sunken_vault",
      "event_name_en": "Sunken Vault",
      "event_name_zh": "沉没宝库",
      "theme_weights": { "OCEAN_RUINS": 10 },
      "design_intent": "Fill OCEAN gap. High defense or utility focus.",
      "options": [
        {
          "choice": "A",
          "option_id": "salvage_guardian",
          "name_en": "Wake the Guardian",
          "name_zh": "唤醒守卫者",
          "lore_en": "Gain a Guardian. A heavy protector for a heavy price. (Pressure +2)",
          "lore_zh": "获得一张守卫者。沉重的守护者伴随着沉重的代价。（压力+2）",
          "conditions": [{ "type": "MIN_DEPTH", "value": 3 }],
          "effects": [{ "type": "GAIN_CARD", "card": "guardian" }, { "type": "NEXT_BATTLE_PRESSURE", "amount": 2 }],
          "priority": 10, "recommend_score": 6, "item": "minecraft:prismarine_shard"
        },
        {
          "choice": "B",
          "option_id": "ocean_scavenge",
          "name_en": "Deep Scavenge",
          "name_zh": "深海搜刮",
          "lore_en": "Gain items and gold. The ruins are generous today.",
          "lore_zh": "获得道具与金币。今日的废墟格外慷慨。",
          "conditions": [{ "type": "MAX_ITEM_COUNT", "value": 1 }],
          "effects": [{ "type": "GAIN_CARD_POOL", "pool": "ITEM" }, { "type": "GAIN_GOLD", "amount": 10 }],
          "priority": 5, "recommend_score": 7, "item": "minecraft:chest_minecart"
        }
      ],
      "why_this_adds_variation": "Rewards resource-starved builds with items vs high-power defensive units.",
      "balance_risks": ["Guardian is 3/4 + Burning; +2 pressure is a significant early fight risk."],
      "implementation_risks": []
    },
    {
      "event_id": "void_distortion",
      "event_name_en": "Void Distortion",
      "event_name_zh": "虚空扭曲",
      "theme_weights": { "END": 10 },
      "design_intent": "Fill END gap. Rare cards for extreme pressure.",
      "options": [
        {
          "choice": "A",
          "option_id": "embrace_instability",
          "name_en": "Embrace Instability",
          "name_zh": "拥抱不稳定",
          "lore_en": "Gain an Enderman. Reality warps around you. (Pressure +3)",
          "lore_zh": "获得一张末影人。现实在你周围扭曲。（压力+3）",
          "conditions": [{ "type": "MIN_DEPTH", "value": 4 }],
          "effects": [{ "type": "GAIN_CARD", "card": "enderman" }, { "type": "NEXT_BATTLE_PRESSURE", "amount": 3 }],
          "priority": 10, "recommend_score": 5, "item": "minecraft:ender_pearl"
        },
        {
          "choice": "B",
          "option_id": "void_lockdown",
          "name_en": "Void Lockdown",
          "name_zh": "虚空封锁",
          "lore_en": "Gain a Shulker. Anchor yourself to the void.",
          "lore_zh": "获得一张潜影贝。将你自己锚定于虚空。",
          "conditions": [{ "type": "MAX_DECK_SIZE", "value": 12 }],
          "effects": [{ "type": "GAIN_CARD", "card": "shulker" }],
          "priority": 5, "recommend_score": 6, "item": "minecraft:shulker_shell"
        }
      ],
      "why_this_adds_variation": "Risk/Reward peak for movement builds.",
      "balance_risks": ["+3 Pressure is devastating if the next fight is a boss/elite."],
      "implementation_risks": []
    },
    {
      "event_id": "sealed_chamber",
      "event_name_en": "Sealed Chamber",
      "event_name_zh": "密闭墓室",
      "theme_weights": { "DESERT_TEMPLE": 10 },
      "design_intent": "Fill DESERT gap. Defensive build rewards.",
      "options": [
        {
          "choice": "A",
          "option_id": "camel_caravan",
          "name_en": "Join the Caravan",
          "name_zh": "加入商队",
          "lore_en": "Gain a Camel. Steady footing reduces your burden. (Pressure -1)",
          "lore_zh": "获得一张骆驼。稳健的步伐减轻了你的负担。（压力-1）",
          "conditions": [{ "type": "MIN_LOW_COST_COUNT", "value": 3 }],
          "effects": [{ "type": "GAIN_CARD", "card": "camel" }, { "type": "NEXT_BATTLE_PRESSURE", "amount": -1 }],
          "priority": 10, "recommend_score": 6, "item": "minecraft:sand"
        },
        {
          "choice": "B",
          "option_id": "ancient_curse",
          "name_en": "Loot the Sarcophagus",
          "name_zh": "搜刮石棺",
          "lore_en": "Gain gold and a DESERT card, but feel the curse. (Pressure +1)",
          "lore_zh": "获得金币与一张沙漠主题牌，但感受诅咒。（压力+1）",
          "conditions": [{ "type": "MIN_DEPTH", "value": 1 }],
          "effects": [{ "type": "GAIN_GOLD", "amount": 15 }, { "type": "GAIN_CARD_POOL", "pool": "COMMON_CREATURE" }, { "type": "NEXT_BATTLE_PRESSURE", "amount": 1 }],
          "priority": 5, "recommend_score": 4, "item": "minecraft:gold_ingot"
        }
      ],
      "why_this_adds_variation": "Armor/Guardian recognition.",
      "balance_risks": [],
      "implementation_risks": []
    },
    {
      "event_id": "pillager_raid_remnant",
      "event_name_en": "Raid Remnant",
      "event_name_zh": "袭击余部",
      "theme_weights": { "VILLAGE_RAID": 10 },
      "design_intent": "Reward high-offense builds.",
      "options": [
        {
          "choice": "A",
          "option_id": "hire_merc",
          "name_en": "Hire Mercenary",
          "name_zh": "雇佣佣兵",
          "lore_en": "Gain a Vindicator. Their violence clears the path. (Pressure -1)",
          "lore_zh": "获得一张卫道士。他们的暴力为你扫清道路。（压力-1）",
          "conditions": [{ "type": "MIN_EFFECTIVE_PRESSURE", "value": 3 }],
          "effects": [{ "type": "GAIN_CARD", "card": "vindicator" }, { "type": "NEXT_BATTLE_PRESSURE", "amount": -1 }],
          "priority": 10, "recommend_score": 7, "item": "minecraft:iron_axe"
        },
        {
          "choice": "B",
          "option_id": "loot_outpost",
          "name_en": "Loot the Outpost",
          "name_zh": "搜刮哨站",
          "lore_en": "Gain TNT and Gold. Raiders always have explosives.",
          "lore_zh": "获得 TNT 与金币。袭击者总是带着炸药。",
          "conditions": [{ "type": "MIN_DEPTH", "value": 2 }],
          "effects": [{ "type": "GAIN_CARD", "card": "tnt" }, { "type": "GAIN_GOLD", "amount": 5 }],
          "priority": 5, "recommend_score": 5, "item": "minecraft:tnt"
        }
      ],
      "why_this_adds_variation": "Interaction with effective pressure (comeback mechanic).",
      "balance_risks": [],
      "implementation_risks": []
    }
  ],
  "json_patch_suggestions": [
    {
      "target_file": "src/main/resources/data/infinite_card/run_events.json",
      "operation": "update_event",
      "event_id": "lava_rift",
      "summary": "Add root MIN_DEPTH logic to prevent branchless spawns.",
      "patch_payload": { "conditions": [{ "type": "MIN_DEPTH", "value": 2 }] }
    },
    {
      "target_file": "src/main/resources/data/infinite_card/run_events.json",
      "operation": "update_event",
      "event_id": "village_aid",
      "summary": "Fix B-slot priority collision and rebalance militia rewards.",
      "patch_payload": {
        "options": [
          { "id": "volunteer_guard", "priority": 15 },
          { "id": "militia_training", "priority": 10, "effects": [{ "type": "GAIN_CARD_POOL", "pool": "PLAINS_VILLAGE" }, { "type": "GAIN_GOLD", "amount": 5 }] }
        ]
      }
    }
  ],
  "localization_suggestions": [
    { "key": "event.infinite_card.mossy_hatchery.title", "en_us": "Mossy Hatchery", "zh_cn": "苔藓孵化池" },
    { "key": "event.infinite_card.sunken_vault.title", "en_us": "Sunken Vault", "zh_cn": "沉没宝库" },
    { "key": "event.infinite_card.void_distortion.title", "en_us": "Void Distortion", "zh_cn": "虚空扭曲" },
    { "key": "event.infinite_card.sealed_chamber.title", "en_us": "Sealed Chamber", "zh_cn": "密闭墓室" },
    { "key": "event.infinite_card.pillager_raid_remnant.title", "en_us": "Raid Remnant", "zh_cn": "袭击余部" }
  ],
  "needed_new_condition_or_effect_types": [],
  "implementation_risks": [
    {
      "risk": "New event IDs need Java registration in RunEventId enum.",
      "severity": "low",
      "mitigation": "Register all 5 new IDs before applying JSON changes."
    }
  ],
  "next_round_questions": [
    "Do we need a way to check for specific Sigils in conditions (e.g., MIN_SIGIL_COUNT)?",
    "Should some events be mutually exclusive via flags?"
  ],
  "handoff_notes_for_next_ai": [
    "Priority is key: Ensure village_aid volunteer_guard is always 15.",
    "The new events focus heavily on theme-specific card pools (SWAMP, END).",
    "Lava Rift's depth fix is mandatory to avoid soft-locking event choices."
  ]
}
```

## 8. Change Summary

> 下一个 AI 必须保留本节标题，并在这里用 3-8 条简短 bullet 总结本轮对 `AI_OUTPUT_JSON` 的主要改动。不要在这里展开完整设计讨论。

- Created event-specific handoff template based on the affix AI handoff format.
- Added current event schema, supported conditions, supported effects, and current event content.
- Added current card/theme context so future AI reviews do not invent unsupported systems.
- Defined strict JSON output fields for event review, new event suggestions, localization, and implementation risks.
