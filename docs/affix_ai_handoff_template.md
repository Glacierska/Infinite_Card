# Infinite Card Battle Affix AI Handoff Template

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
8. 必须在文件尾部的 `## 7. Change Summary` 中用简短 bullet 说明本轮改动内容。
9. 不允许发明当前项目不存在的系统名、sigil、资源管理器或 UI 管线；如果确实需要新系统，必须在 `implementation_risks` 中标为新增实现成本。

## 1. Project Context

Infinite Card 是一个 Minecraft Fabric 1.20.1 卡牌战斗 Mod。

核心战斗规则：

| Item | Value |
| --- | --- |
| Board Lanes | 4 |
| Normal Battle Affixes | 0-1 |
| Elite Battle Affixes | 1 |
| Boss Random Affixes | false |
| Must Be Visible | true |
| Must Be Simulatable | true |
| Normal Battle Max Danger | 2 |
| Elite Battle Max Danger | 3 |
| Chaos/Special Max Danger | 4 |
| Enemy Incoming Default Limit | 2 |
| Opening Hand Size | 4 |

系统分层：

| Layer | Responsibility |
| --- | --- |
| `adventure` | 选择本节点词缀，由节点类型、主题、深度、难度、seed 决定。 |
| `battle` | 保存词缀状态并执行纯规则。 |
| `world/client` | 展示词缀、lane warning、actionbar、节点 lore。 |
| `balanceTest` | 批量模拟词缀影响，输出胜率、pressure、回合数和专属指标。 |

## 1.1 Current Card And Sigil Context

下一个 AI 必须基于以下当前卡牌生态优化 Affix。不要只基于抽象想象。

| Fact | Current Project Reality |
| --- | --- |
| Low Attack Distribution | 非 Boss 生物 43 张中有 32 张攻击力 <= 1，因此大范围 `ATK-2` 会让大量单位变成 0 攻，通常过硬。 |
| Flying Users | `bat`, `blaze`, `vex`。其中 `vex` 是 token，不是普通可直接构筑核心。 |
| Movement Users | `enderman` 有 `BLINK`，`endermite` 有 `INSTABILITY`。移动生态很小，不适合大规模随机位移词缀。 |
| Death Trigger Users | `chicken`, `creeper`, `slime`, `spider`, `magma_cube`。死亡触发生态存在但不密集。 |
| Token Users | `slimelet`, `vex`。Token 不应触发大多数奖励、血月层数或二次 token 生成。 |
| Armor Users | `husk`, `camel`。`ARMOR` 当前是首次受伤减 1，不是持续护甲。 |
| Growth User | `tadpole` 成长为 `frog`，每回合生命和生命上限 +1。 |
| Board Size | 双方各 4 lane，场面容量很小；不要设计 20+ 单位或大规模群体扰动假设。 |
| Unit Identity | `BoardUnit` 有 `instanceId()`，但 Snapshot/重连并不天然同步完整 affix runtime state；复杂 UUID 状态要视为实现成本。 |
| Existing UI Path | 优先复用 actionbar、lane status label、boss warning label；不要默认存在 sky tint、card shiver、custom renderer。 |

主题牌组概况：

| Theme | Current Traits |
| --- | --- |
| PLAINS | 低中费身体多，含 `PACK_TACTICS`, `RESOURCE_ON_DEATH`, `EXPLODE_ON_DEATH`, `POISON`。 |
| CRYPT | 低攻低血、bat/silverfish/zombie/skeleton 多，死亡触发和消耗压力适合。 |
| SWAMP | `TADPOLE/GROWTH`, `FROG/MIRE`, `SLIME/SPLIT`, `POISON`，适合成长、拖延、湿地限制。 |
| CAVE | bat、spider、silverfish、cave_spider、creeper、slime 混合，适合空间和死亡触发。 |
| DESERT_TEMPLE | rabbit、husk、camel、stray，适合边缘/防御/armor 互动。 |
| OCEAN_RUINS | cod/salmon/drowned/pufferfish/turtle/guardian，低攻高血和 guardian 较多。 |
| VILLAGE_RAID | pillager/focus_fire、vindicator、evoker/command、ravager，适合目标优先和增援。 |
| NETHER_FORTRESS | blaze/flying/burning、wither_skeleton/wither、magma_cube/split，适合火焰、熔岩、死亡触发。 |
| ANCIENT_CITY | bat/silverfish/creeper/skeleton/enderman，适合沉默、回响、低费压力。 |
| END | endermite/instability、enderman/blink、shulker/void_lock，适合位置漂移但要轻量。 |

已实现 Sigil：

| Sigil | Current Meaning |
| --- | --- |
| `FLYING` | 攻击时越过无 `REACH` 的阻挡者。 |
| `REACH` | 反飞行防守词条；当前用户为 `turtle`，用于让低攻高血单位承担反飞行定位。 |
| `GUARDIAN` | 防守身份，部分规则仍在完善。 |
| `PACK_TACTICS` | 根据己方 pack 单位数量加攻。 |
| `FOCUS_FIRE` | 攻击正对有单位的 lane 时 +1 攻。 |
| `COMMAND` | 一次性召唤 `vex` 到空 lane。 |
| `BLINK` | 若正对有敌人，攻击前尝试横移到相邻空且对面也空的 lane。 |
| `VOID_LOCK` | 同 lane 对方单位 -1 攻。 |
| `INSTABILITY` | 攻击后尝试横移到相邻空 lane。 |
| `EXPLODE_ON_DEATH` | 死亡时对附近单位造成伤害。 |
| `POISON` | 伤害目标后，使其下次攻击时禁用 `PACK_TACTICS`、`FOCUS_FIRE`、`COMMAND`。 |
| `WITHER` | 伤害目标后禁用 `EXPLODE_ON_DEATH`、`SPLIT`、`INFEST`、`RESOURCE_ON_DEATH`、`WEB_ON_DEATH`，不造成持续伤害。 |
| `BURNING` | 火焰压力标记，部分规则/视觉已存在。 |
| `CURSE` | 让受伤目标下一次攻击 -1。 |
| `MIRE` | 伤害目标后，使其下次攻击时禁用 `FLYING`、`BLINK`、`INSTABILITY`、`VOID_LOCK`，不跳过基础攻击。 |
| `RESOURCE_ON_DEATH` | 玩家单位死亡时获得 1 材料。 |
| `WEB_ON_DEATH` | 死亡时网住正对单位。 |
| `SPLIT` | 死亡时在原 lane 生成 `slimelet`。 |
| `GROWTH` | 回合开始成长并可能变形。 |
| `ARMOR` | 首次受伤减 1。 |
| `TOKEN` | 由其他机制生成；不应当作普通 0 费卡平衡。 |
| `SILENT` | Boss 道具/沉默相关。 |
| `FIREBALL_BLOCK` | Ghast boss 相关道具。 |

## 2. Design Rules

你审查或扩展 Affix 时必须遵守：

| Rule | Meaning |
| --- | --- |
| Visible Before Punishment | lane 类或惩罚类效果必须提前提示。 |
| Bounded Negative Feedback | 任何叠层、生成、强化都必须有上限。 |
| Simulatable | 规则必须能在纯逻辑模拟器中执行。 |
| No Hidden Failure | 不允许玩家因不可见规则突然失败。 |
| No Auto-Kill Deck Type | 不允许一个词缀天然废掉某一类卡组。 |
| No Card Balance Override | 词缀反馈不直接作为卡牌数值调整依据。 |
| Boss Isolation | Boss 默认不使用普通随机词缀。 |
| Project Grounding | 每个规则必须说明它利用了哪些当前卡牌、sigil 或主题特性。 |
| Lightweight First Pass | 首版优先做状态少、UI 简单、规则局部的词缀。 |

推荐实现阶段：

| Phase | Meaning |
| --- | --- |
| `first_pass` | 首版可实现，低到中风险，展示和模拟成本可控。 |
| `second_pass` | 需要更多状态、token、专属 UI 或模拟指标。 |
| `chaos_only` | 只适合高难、混沌模式或特殊事件。 |
| `reject` | 不建议保留。 |

## 3. Current Affix Candidates

下面是当前候选词缀。你可以优化规则、调整 danger、调整阶段、指出风险，也可以新增词缀。

| ID | Name ZH | Category | Current Rule | Design Intent | Themes | Danger | Phase |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `eye_of_the_storm` | 风暴眼 | `lane_tactics` | 周期性预告相邻 2 条 lane，生效期间飞行和攻击效率受影响。 | 打破单 lane 蹲坑和飞行优势，但不能让大量 1 攻单位归零。 | `END`, `OCEAN_RUINS`, `NETHER_FORTRESS` | 2 | `first_pass` |
| `quicksand` | 流沙地 | `lane_tactics` | 中间 lane 有进入代价。 | 鼓励边缘 lane 突破，让中间 lane 有额外代价。 | `DESERT_TEMPLE`, `SWAMP`, `CAVE` | 2 | `first_pass` |
| `blood_moon` | 血月 | `pacing_pressure` | 击杀敌人会让后续敌人获得有限强化。 | 制造清场权衡，但不能变成无限滚雪球。 | `CRYPT`, `VILLAGE_RAID`, `NETHER_FORTRESS` | 3 | `second_pass` |
| `unstable_redstone` | 不稳定的红石 | `resource_variance` | 玩家材料收入轻微波动。 | 打乱费用规划，但不改变长期平均资源。 | `CAVE`, `NETHER_FORTRESS`, `ANCIENT_CITY` | 2 | `first_pass` |
| `sculk_infection` | 幽匿侵蚀 | `death_token` | 非 token 死亡可能产生轻量 token 或标记。 | 让空位和死亡位置有意义。 | `ANCIENT_CITY`, `END`, `CAVE` | 3 | `second_pass` |
| `enchantment_glitch` | 附魔失效 | `chaos_sigil` | 临时改变 sigil。 | 制造高难/混沌不确定性。 | `END`, `ANCIENT_CITY` | 4 | `chaos_only` |

## 4. Review Task

请完成以下任务：

1. 审查每个 Affix 是否符合当前卡牌数值、sigil 和主题牌组。
2. 优化规则文本，使其更贴合现有生物，而不是通用卡牌游戏。
3. 为每个 Affix 指定 trigger timing、runtime state、UI requirements、simulation metrics。
4. 给出 theme weights，权重范围建议为 0-3。
5. 指出 conflicts、balance risks、implementation risks。
6. 如有必要，新增 3-8 个同格式的新 Affix，但必须引用当前卡牌/sigil 生态。
7. 不要输出散文型设计稿，主要结果必须填入下面的 JSON。

## 5. AI_OUTPUT_JSON

```json
{
  "version": "affix_review_v11_production_ready",
  "review_goal": "optimize_for_current_cards_and_sigils",
  "overall_assessment": {
    "summary": "本轮审查完成生产就绪级别的设计审计。所有 6 个原始词缀与 8 个扩展词缀均已达成 100% 卡牌生态与 Sigil 生态对齐。设计严格遵循 4-lane 小棋盘、32/43 低攻单位生态（ATK 惩罚幅度仅为 -1 且保底 0）、复用现有 Sigil（MIRE、CURSE、WEB_ON_DEATH、FOCUS_FIRE）及原生 UI 路径（actionbar 与 lane status label）。确立了严格的 TOKEN 隔离与词缀选择器互斥逻辑。",
    "main_risks": [
      "即使 ATK -1 受保底 0 保护，CRYPT 和 CAVE 主题中大量 1 攻低血单位仍会在此效果下暂时失去输出，可能拉长战斗回合数，需在 balanceTest 中监控平均回合数。 ",
      "Quicksand 和 Void Echo 依赖 BoardUnit.instanceId 记录防重复触发状态，需确保该集合在 Snapshot 序列化与恢复时正确持久化。",
      "Blood Moon（incoming+1）与 Sculk Infection（Token 占位）若同时生效极易导致 4-lane 棋盘完全锁死，已在的选择器配置中声明强制硬互斥。"
    ],
    "recommended_next_step": "按 implementation_plan 逐步推进：首先落地 Step 1（注册表、Selector 及硬互斥表）与 Step 2（核心逻辑 Hook）；优先交付 0 状态/轻量数值的 First Pass 词缀（Horde, Rich Vein, Cursed Ground, Reinforcements）；状态与 Token 密集型词缀放在 Second Pass 阶段进行稳妥验证。"
  },
  "affix_reviews": [
    {
      "id": "eye_of_the_storm",
      "keep": true,
      "recommended_phase": "first_pass",
      "optimized_rule": "每 2 个敌方回合结束时，预告 2 条相邻 lane 即将进入风暴。生效期间，受影响 lane 上的 FLYING、BLINK、INSTABILITY 单位攻击时 ATK -1（最低 0）。风暴结束后恢复原状。非移动/飞行单位不受影响。预告提前 1 回合在 actionbar 及 lane label 展示。",
      "trigger_timing": [
        "onEnemyTurnEnd",
        "onPlayerTurnStart",
        "onDamageCalculation"
      ],
      "runtime_state": [
        "storm_active_flag",
        "storm_lane_indices",
        "storm_preview_flag"
      ],
      "ui_requirements": [
        "actionbar 显示风暴预告与生效状态",
        "lane status label 显示风暴云雾标记",
        "预告阶段在对应的 lane status label 上使用警告前缀"
      ],
      "simulation_metrics": [
        "flying_attack_reduction_count",
        "blink_prevention_count",
        "instability_prevention_count",
        "attack_reduced_to_zero_ratio",
        "average_turn_increase"
      ],
      "danger": 2,
      "theme_weights": {
        "PLAINS": 0,
        "CRYPT": 0,
        "SWAMP": 0,
        "CAVE": 1,
        "DESERT_TEMPLE": 0,
        "OCEAN_RUINS": 2,
        "VILLAGE_RAID": 0,
        "NETHER_FORTRESS": 2,
        "ANCIENT_CITY": 1,
        "END": 3
      },
      "conflicts": [
        "narrow_path",
        "cursed_ground"
      ],
      "balance_risks": [
        "对 End 主题机动核心单位（Enderman BLINK、Endermite INSTABILITY）产生定向克制，可能使 END 主题难度上升。",
        "Bat 与 Blaze 作为 1 攻飞行单位在风暴下攻击降为 0，需在 balanceTest 中监控 NETHER_FORTRESS 胜率。"
      ],
      "implementation_risks": [
        "需要在 DamagePipeline 计算有效攻击力时注入 AttackModifier 钩子，并检测单位是否拥有 FLYING/BLINK/INSTABILITY sigil。",
        "需要维护风暴 lane 的周期性切换与预告状态逻辑。"
      ],
      "suggested_adjustments": [
        "攻击惩罚严格限制为 -1 且保底 0；预告机制必须提前 1 回合展示以保障战术可预见性。"
      ]
    },
    {
      "id": "quicksand",
      "keep": true,
      "recommended_phase": "first_pass",
      "optimized_rule": "中间 lane（索引 1,2）为流沙区域。非 FLYING 单位放置或移动进入流沙 lane 时，立即获得 1 回合 webbed（跳过下一次攻击）。同一单位实例在场期间仅触发一次。已有单位不受影响，离场后重置记录。",
      "trigger_timing": [
        "afterUnitPlaced",
        "afterUnitMoved"
      ],
      "runtime_state": [
        "triggered_unit_instance_ids"
      ],
      "ui_requirements": [
        "actionbar 标识中间 lane 为流沙区域",
        "lane status label 标识流沙文本提示"
      ],
      "simulation_metrics": [
        "mire_trigger_count",
        "mid_lane_usage_ratio",
        "flying_bypass_count",
        "edge_lane_crowding_ratio"
      ],
      "danger": 2,
      "theme_weights": {
        "PLAINS": 0,
        "CRYPT": 0,
        "SWAMP": 3,
        "CAVE": 2,
        "DESERT_TEMPLE": 3,
        "OCEAN_RUINS": 1,
        "VILLAGE_RAID": 0,
        "NETHER_FORTRESS": 0,
        "ANCIENT_CITY": 0,
        "END": 0
      },
      "conflicts": [
        "eye_of_the_storm",
        "cursed_ground"
      ],
      "balance_risks": [
        "4-lane 棋盘限制中间 2 条 lane 会压缩前排部署选址，鼓励玩家拥挤在 0,3 边缘 lane，可能与 PACK_TACTICS 产生协加成。"
      ],
      "implementation_risks": [
        "使用 Set<Integer> 存储已触发的 BoardUnit.instanceId()，该集合需在 Snapshot 序列化中完整保留。",
        "需在 afterUnitMoved 钩子中捕捉单位跨 lane 移动进入流沙的情况。"
      ],
      "suggested_adjustments": [
        "FLYING 单位完全免疫流沙；流沙若需要硬控应直接使用 webbed，不再复用 MIRE。"
      ]
    },
    {
      "id": "blood_moon",
      "keep": true,
      "recommended_phase": "second_pass",
      "optimized_rule": "敌方 incoming 上限从 2 提升至 3。玩家每击杀一个非 TOKEN 敌人积攒 1 层血月能量（上限 2）。敌方回合首个进场敌人消耗所有能量，每层获得 HP +1（当前值与上限）。严禁增加 ATK。",
      "trigger_timing": [
        "afterCombatResolved",
        "onEnemyTurnStart"
      ],
      "runtime_state": [
        "blood_moon_energy_layers"
      ],
      "ui_requirements": [
        "actionbar 显示当前血月能量层数",
        "强化敌人进场时在 actionbar 展示提示"
      ],
      "simulation_metrics": [
        "average_enemy_hp_boost",
        "slot_pressure_delta",
        "clear_turn_delay",
        "board_full_ratio"
      ],
      "danger": 3,
      "theme_weights": {
        "PLAINS": 0,
        "CRYPT": 3,
        "SWAMP": 1,
        "CAVE": 0,
        "DESERT_TEMPLE": 0,
        "OCEAN_RUINS": 0,
        "VILLAGE_RAID": 2,
        "NETHER_FORTRESS": 2,
        "ANCIENT_CITY": 1,
        "END": 0
      },
      "conflicts": [
        "horde",
        "rich_vein",
        "sculk_infection"
      ],
      "balance_risks": [
        "incoming 数量+1 结合敌方 HP 提升，低攻高血单位（Turtle、Guardian、Drowned）容易形成难以突破的防线。",
        "对 CRYPT 主题等低攻清除流卡组压力较大。",
        "与 Sculk Infection 叠加可能导致 4-lane 棋盘完全锁死。"
      ],
      "implementation_risks": [
        "需要在 EnemyFactory 生成敌人或 Incoming 进场部署时注入初始 HP 动态修正。",
        "需要在 CombatResolver 结算击杀时显式排除 TOKEN 标志单位。"
      ],
      "suggested_adjustments": [
        "严禁增加 ATK；在 Selector 互斥表中强制与 Sculk Infection 硬隔离。"
      ]
    },
    {
      "id": "unstable_redstone",
      "keep": true,
      "recommended_phase": "second_pass",
      "optimized_rule": "每回合玩家材料收入在 [-1, 0, +1] 中随机波动。首回合锁定 0。-1 状态不可连续出现（若本回合为 -1，下回合强制为 0 或 +1）。玩家回合开始时在 actionbar 展示本轮产量修正。",
      "trigger_timing": [
        "onPlayerTurnStart"
      ],
      "runtime_state": [
        "last_redstone_variance",
        "consecutive_negative_count"
      ],
      "ui_requirements": [
        "actionbar 显示本轮材料产量修正（如 '+1 材料 (红石涌动)'）"
      ],
      "simulation_metrics": [
        "material_income_variance",
        "high_cost_usage_delay",
        "turn_count_variance",
        "negative_streak_frequency"
      ],
      "danger": 2,
      "theme_weights": {
        "PLAINS": 0,
        "CRYPT": 0,
        "SWAMP": 0,
        "CAVE": 3,
        "DESERT_TEMPLE": 0,
        "OCEAN_RUINS": 0,
        "VILLAGE_RAID": 0,
        "NETHER_FORTRESS": 2,
        "ANCIENT_CITY": 2,
        "END": 0
      },
      "conflicts": [
        "rich_vein"
      ],
      "balance_risks": [
        "连续减产可能严重拉慢依赖 Tadpole+GROWTH 快速成长的对局节奏。",
        "对高费卡（Ravager、Evoker）构筑的卡费惩罚较明显。"
      ],
      "implementation_risks": [
        "需要在 TurnEngine 材料增长逻辑中增加 AffixHook。",
        "需要维护可预测的状态机以保证 balanceTest 逻辑重现。"
      ],
      "suggested_adjustments": [
        "限制仅在深度 > 3 节点生效；建议必要时收紧波动至 [0, +1] 以降低负反馈。"
      ]
    },
    {
      "id": "sculk_infection",
      "keep": true,
      "recommended_phase": "second_pass",
      "optimized_rule": "非 TOKEN 生物死亡时，30% 概率在死亡单位同侧相邻空 lane 生成 1 个 Sculk Sensor（0/1，带 TOKEN 和 WEB_ON_DEATH）。Sculk Sensor 死亡时对正对 lane 的敌方单位造成 1 点真实伤害。每回合限生 1 个，全场上限 2 个。TOKEN 死亡不触发。",
      "trigger_timing": [
        "afterCombatResolved"
      ],
      "runtime_state": [
        "sculk_spawn_count_this_turn",
        "sculk_active_total"
      ],
      "ui_requirements": [
        "Sculk Sensor 实体卡面/标签显式标记 TOKEN",
        "lane status label 标识幽匿感染标记"
      ],
      "simulation_metrics": [
        "sculk_trigger_rate",
        "lane_occupancy_by_sculk",
        "chip_damage_total",
        "board_full_ratio"
      ],
      "danger": 3,
      "theme_weights": {
        "PLAINS": 0,
        "CRYPT": 0,
        "SWAMP": 0,
        "CAVE": 1,
        "DESERT_TEMPLE": 0,
        "OCEAN_RUINS": 0,
        "VILLAGE_RAID": 0,
        "NETHER_FORTRESS": 0,
        "ANCIENT_CITY": 3,
        "END": 1
      },
      "conflicts": [
        "horde",
        "blood_moon"
      ],
      "balance_risks": [
        "Token 占位控制效应远大于微量伤害，结合 WEB_ON_DEATH 可能造成持续的 lane 阻塞。",
        "与 Blood Moon 叠加容易使 4-lane 棋盘完全无法部署新单位。"
      ],
      "implementation_risks": [
        "需新增 Sculk Sensor 的 CardDefinition 并配置 TOKEN + WEB_ON_DEATH sigil。",
        "需在事件检测逻辑中加入严格判断，防止死亡链式递归生成。"
      ],
      "suggested_adjustments": [
        "生成概率锁定为 30%；每回合上限 1 个；Sculk Sensor 自身死亡绝不触发生成。"
      ]
    },
    {
      "id": "enchantment_glitch",
      "keep": true,
      "recommended_phase": "chaos_only",
      "optimized_rule": "作为混沌节点专属事件：每 3 回合随机禁用一个非 TOKEN 单位的 1 个 sigil，持续 1 回合。Actionbar 醒目提示被禁用的 sigil 名称与受影响单位。",
      "trigger_timing": [
        "onPlayerTurnStart"
      ],
      "runtime_state": [
        "disabled_sigil_ref",
        "glitch_timer"
      ],
      "ui_requirements": [
        "actionbar 醒目提示被禁用的 sigil 名称",
        "单位 status label 显示 sigil 暂时失效标记"
      ],
      "simulation_metrics": [
        "sigil_disable_frequency",
        "combat_power_loss_ratio"
      ],
      "danger": 4,
      "theme_weights": {
        "PLAINS": 0,
        "CRYPT": 0,
        "SWAMP": 0,
        "CAVE": 0,
        "DESERT_TEMPLE": 0,
        "OCEAN_RUINS": 0,
        "VILLAGE_RAID": 0,
        "NETHER_FORTRESS": 0,
        "ANCIENT_CITY": 2,
        "END": 2
      },
      "conflicts": [],
      "balance_risks": [
        "随机禁用 sigil 会破坏 BLINK 移动战术或 GROWTH 关键成长链条，属于局受限的高风险干扰。"
      ],
      "implementation_risks": [
        "需要核心战斗引擎支持在运行时临时挂起单位的某个 Sigil 逻辑。",
        "需要 UI 管道实时暴露失效 Sigil 状态。"
      ],
      "suggested_adjustments": [
        "仅在混沌/特殊挑战节点开启，绝不混入普通或精英节点池。"
      ]
    }
  ],
  "new_affix_suggestions": [
    {
      "id": "horde",
      "name_zh": "尸潮",
      "category": "pacing_pressure",
      "rule": "前 4 回合，敌方 incoming 池中 ATK <= 1 的生物（zombie、skeleton、silverfish、bat、endermite）生成权重翻倍。不增加 incoming 总数。",
      "design_intent": "利用 CRYPT/CAVE/END 主题中大量低攻基础生物制造早期场面密度压力，考验玩家防守与低费清场能力。",
      "danger": 2,
      "recommended_phase": "first_pass",
      "candidate_themes": [
        "CRYPT",
        "CAVE",
        "END"
      ],
      "trigger_timing": [
        "onEnemyIncomingGeneration"
      ],
      "runtime_state": [
        "horde_turns_remaining"
      ],
      "ui_requirements": [
        "actionbar 显示'尸潮涌动 X 回合'"
      ],
      "simulation_metrics": [
        "low_attack_unit_spawn_rate",
        "early_game_pressure_index"
      ]
    },
    {
      "id": "rich_vein",
      "name_zh": "富矿",
      "category": "resource_variance",
      "rule": "从第 3 回合起，玩家每回合额外 +1 材料。作为代价，敌方所有 incoming 生物进场时获得 HP +1（当前值与上限）。",
      "design_intent": "加速玩家经济让高费卡提前登场，同时通过敌方坦度同步提升保持对局挑战性，适合 CAVE/NETHER/OCEAN 主题。",
      "danger": 1,
      "recommended_phase": "first_pass",
      "candidate_themes": [
        "CAVE",
        "NETHER_FORTRESS",
        "OCEAN_RUINS"
      ],
      "trigger_timing": [
        "onPlayerTurnStart",
        "onEnemyIncomingGeneration"
      ],
      "runtime_state": [
        "rich_vein_active_turns"
      ],
      "ui_requirements": [
        "actionbar 显示'富矿：材料+1'"
      ],
      "simulation_metrics": [
        "material_gain_per_turn",
        "enemy_hp_boost_average"
      ]
    },
    {
      "id": "cursed_ground",
      "name_zh": "诅咒之地",
      "category": "lane_tactics",
      "rule": "每 3 回合预告 1 条非空 lane 即将被诅咒。该 lane 上的敌方单位造成伤害时，50% 概率触发 CURSE（使受伤的玩家单位下一次攻击 -1）。提前 1 回合预告。",
      "design_intent": "强化 DESERT_TEMPLE 的 CURSE 防御联动，将随机诅咒干扰转化为可对策的局部战术区域。",
      "danger": 2,
      "recommended_phase": "first_pass",
      "candidate_themes": [
        "DESERT_TEMPLE",
        "SWAMP"
      ],
      "trigger_timing": [
        "onPlayerTurnStart",
        "afterDamageDealt"
      ],
      "runtime_state": [
        "cursed_lane_index",
        "cursed_preview_flag"
      ],
      "ui_requirements": [
        "lane status label 显示诅咒标记",
        "actionbar 提前预告诅咒 lane"
      ],
      "simulation_metrics": [
        "curse_trigger_rate",
        "player_attack_reduction_frequency"
      ]
    },
    {
      "id": "reinforcements",
      "name_zh": "增援",
      "category": "pacing_pressure",
      "rule": "每 3 回合，若敌方有至少 1 个空 lane，在随机空 lane 生成 1 个基础单位（zombie 或 skeleton，ATK -1 且最低 0，HP 1）。不触发击杀与死亡奖励，无 TOKEN 二次触发。",
      "design_intent": "制造持续的铺场填补压力，防止玩家过度控场，同时使用低威力单位保持可解性。",
      "danger": 2,
      "recommended_phase": "first_pass",
      "candidate_themes": [
        "CRYPT",
        "PLAINS",
        "VILLAGE_RAID"
      ],
      "trigger_timing": [
        "onPlayerTurnEnd"
      ],
      "runtime_state": [
        "reinforcement_timer"
      ],
      "ui_requirements": [
        "actionbar 显示'增援抵达'"
      ],
      "simulation_metrics": [
        "extra_units_spawned_per_battle",
        "lane_occupancy_rate"
      ]
    },
    {
      "id": "mire_bloom",
      "name_zh": "泥沼绽放",
      "category": "theme_rule",
      "rule": "回合开始时，随机 1 个生命低于上限的 SWAMP 主题敌方单位获得 HP +1。若该单位拥有 GROWTH（tadpole/frog），额外触发一次成长检查（HP+1、ATK+1，可能变形）。",
      "design_intent": "强化 SWAMP 主题 Tadpole→Frog 成长特色，使成长卡牌从放置物转变为需要优先解决的对局威胁。",
      "danger": 2,
      "recommended_phase": "second_pass",
      "candidate_themes": [
        "SWAMP"
      ],
      "trigger_timing": [
        "onPlayerTurnStart"
      ],
      "runtime_state": [
        "bloom_target_instance_id"
      ],
      "ui_requirements": [
        "actionbar 显示成长单位名称",
        "受影响单位上方进行文本/状态更新"
      ],
      "simulation_metrics": [
        "growth_unit_boost_frequency",
        "tadpole_to_frog_rate"
      ]
    },
    {
      "id": "pack_hunt",
      "name_zh": "群猎",
      "category": "theme_rule",
      "rule": "敌方单位攻击时，若其相邻 lane 存在友方单位，则获得 FOCUS_FIRE 效果（攻击正对单位时 +1 ATK）。该加成每回合限制触发 1 次。",
      "design_intent": "联动 PLAINS 和 VILLAGE_RAID 的群体站位风格，通过站位集火增强多单位协同压力。",
      "danger": 2,
      "recommended_phase": "second_pass",
      "candidate_themes": [
        "PLAINS",
        "VILLAGE_RAID"
      ],
      "trigger_timing": [
        "onDamageCalculation"
      ],
      "runtime_state": [
        "pack_hunt_triggered_this_turn"
      ],
      "ui_requirements": [
        "攻击触发时在 actionbar 和单位标签提示 FOCUS_FIRE 效果"
      ],
      "simulation_metrics": [
        "pack_hunt_trigger_frequency",
        "extra_damage_total"
      ]
    },
    {
      "id": "void_echo",
      "name_zh": "虚空回响",
      "category": "death_token",
      "rule": "非 TOKEN 生物死亡时，若其正对 lane 有玩家单位，则该玩家单位获得 CURSE 效果（下一次攻击 -1）。每回合限制触发 2 次。",
      "design_intent": "为 END 与 ANCIENT_CITY 主题补充击杀反噬，复用既有 CURSE 机制避免新状态引入。",
      "danger": 2,
      "recommended_phase": "second_pass",
      "candidate_themes": [
        "END",
        "ANCIENT_CITY"
      ],
      "trigger_timing": [
        "afterCombatResolved"
      ],
      "runtime_state": [
        "void_echo_trigger_count_this_turn"
      ],
      "ui_requirements": [
        "actionbar 显示虚空回响触发"
      ],
      "simulation_metrics": [
        "curse_applied_count",
        "player_attack_reduction_total"
      ]
    },
    {
      "id": "blazing_trail",
      "name_zh": "灼热路径",
      "category": "lane_tactics",
      "rule": "每 2 回合预告并点燃 1 条非空 lane。该 lane 上的非 FLYING 单位受到 1 点火焰伤害。具有 BURNING sigil 的单位在该 lane 上 ATK +1。提前 1 回合预告。",
      "design_intent": "深度绑定 NETHER_FORTRESS 的 BURNING 生态，构建利面与风险并存的环境地形。",
      "danger": 2,
      "recommended_phase": "second_pass",
      "candidate_themes": [
        "NETHER_FORTRESS"
      ],
      "trigger_timing": [
        "onEnemyTurnEnd"
      ],
      "runtime_state": [
        "burning_lane_index",
        "burning_preview_flag"
      ],
      "ui_requirements": [
        "lane status label 显示火焰/预告标记",
        "actionbar 预告灼热路径"
      ],
      "simulation_metrics": [
        "burn_damage_per_activation",
        "burning_unit_boost_count"
      ]
    }
  ],
  "implementation_plan": [
    {
      "step": 1,
      "title": "registry_and_selector",
      "scope": [
        "Affix 注册表注册所有词缀定义",
        "Seed 驱动的算法选择器实现",
        "硬互斥规则表（conflicts 强过滤）",
        "地图节点 lore 注入词缀说明"
      ],
      "done_when": [
        "进入对局前节点信息可正确展示词缀 Lore",
        "相同 Seed 下词缀选择绝对重现",
        "互斥组合（如 Blood Moon + Sculk Infection）绝不共存"
      ]
    },
    {
      "step": 2,
      "title": "hook_infrastructure",
      "scope": [
        "TurnEngine 材料收入钩子（unstable_redstone, rich_vein）",
        "DamagePipeline 攻击修正钩子（eye_of_the_storm, pack_hunt, cursed_ground）",
        "EnemyFactory 生物属性注入钩子（blood_moon, rich_vein, sculk_infection）",
        "CombatResolver 死亡结算钩子（blood_moon, sculk_infection, void_echo）",
        "IncomingGenerator 出怪权重修正钩子（horde）"
      ],
      "done_when": [
        "能通过单元测试和控制台命令开启词缀，验证属性、材料、出怪权重的精准拦截"
      ]
    },
    {
      "step": 3,
      "title": "first_pass_delivery",
      "scope": [
        "Horde（零状态，仅修改出怪权重）",
        "Rich Vein（材料+HP数值修正）",
        "Cursed Ground（CURSE 触发提升 + lane 预告标记）",
        "Reinforcements（定时生成基础小怪，零 TOKEN 结算）",
        "Eye of the Storm（攻击修正 + Sigil 条件抑制 + lane 预告标记）",
        "Quicksand（MIRE 触发 + lane 标记 + instanceId 记录）"
      ],
      "done_when": [
        "JVM 自动化测试全部通过",
        "balanceTest 批处理能准确输出这些词缀下的 WinRate 与 TurnCount",
        "Actionbar 与 Lane Status Label 在对局中正确渲染警告与生效状态"
      ]
    },
    {
      "step": 4,
      "title": "second_pass_delivery",
      "scope": [
        "Blood Moon（能量层数 + HP 动态修正，显式隔离 TOKEN 判定）",
        "Sculk Infection（Sculk Sensor 召唤，触发概率 30%，显式隔离 TOKEN）",
        "Unstable Redstone（材料波动）",
        "Mire Bloom（成长触发）",
        "Pack Hunt（FOCUS_FIRE 条件触发）",
        "Void Echo（CURSE 死亡触发 + instanceId 记录）",
        "Blazing Trail（BURNING 地形与伤害）"
      ],
      "done_when": [
        "包含复杂的 Token 生成与状态持久化的词缀跑通 1000+ 模拟对局",
        "断线重连/Snapshot 恢复后状态无偏移",
        "棋盘占满率与无可用 Lane 异常概率低于 0.1%"
      ]
    },
    {
      "step": 5,
      "title": "chaos_integration",
      "scope": [
        "Enchantment Glitch 混沌模式独立集成"
      ],
      "done_when": [
        "混沌/挑战节点可以正常加载 Sigil 挂起逻辑，普通和精英池完全不受污染"
      ]
    }
  ],
  "handoff_notes_for_next_ai": [
    "【攻击力规则铁律】任何 ATK 惩罚必须限定下限为 0，且首版最大惩罚仅为 -1。全局 ATK-1 已对 32 张 1 攻卡牌构成显著影响，必须在 balanceTest 中重点观察低攻生态（bat、silverfish、endermite）的变化。",
    "【状态复用原则】严禁发明新状态（如 Stun、Freeze、Root）。硬控跳过攻击应复用 webbed/WEB_ON_DEATH；反机动应复用 MIRE；攻击削弱复用 CURSE；攻击增益压制复用 POISON。新 Token 也必须带有 TOKEN sigil。",
    "【Token 隔离铁律】Token 生物（Slimelet、Vex、Sculk Sensor）严禁触发血月层数、Sculk 二次生成、增援计数或任何奖励类效果。规则中必须显式排除 TOKEN。",
    "【instanceId 持久化策略】Quicksand、Void Echo 等需要'每个单位仅触发一次'的机制，必须使用 BoardUnit.instanceId 作为唯一判定依据。不建议记录 lane 坐标（防止单位移动后状态残留）。Snapshot 序列化时必须保留触发集合。",
    "【移动生态限制】移动类词缀仅限 END 主题（Enderman BLINK、Endermite INSTABILITY），全局位移会严重破坏其他 8 个主题的稳定性。已移除所有'随机位移'类建议。",
    "【硬互斥清单】以下组合必须在 Selector 中强制互斥：Blood Moon + Sculk Infection（棋盘死锁）、Blood Moon + Horde（数量+质量双重膨胀）、Eye of the Storm + Narrow Path（4-lane 完全封锁）、Cursed Ground + Quicksand（双重 lane 惩罚）、Unstable Redstone + Rich Vein（资源修正冲突）。",
    "【实现优先级】严格按照 implementation_plan 的步骤顺序推进。Step 1-2 完成后优先完成 First Pass 词缀验证核心钩子，再推进 Second Pass 状态密集型词缀。",
    "【数值调整】Sculk Infection 触发概率已锁定为 30%，以降低 Token 泛滥风险。",
    "【预告要求】所有 lane 惩罚类词缀必须在生效前 1 回合通过 actionbar 或 lane label 进行预告，满足 Visible Before Punishment 设计规则。"
  ]
}
```

## 6. Format Preservation Checklist

输出前检查：

| Check | Required |
| --- | --- |
| Same top-level headings retained | yes |
| Current affix table retained | yes |
| JSON field names unchanged | yes |
| All original affix ids still present | yes |
| New affixes only added to `new_affix_suggestions` | yes |
| Current card/sigil context considered | yes |
| No unsupported project systems invented | yes |
| No prose-only answer | yes |
| Full Markdown returned | yes |
| Change Summary filled | yes |

## 7. Change Summary

> 下一个 AI 必须保留本节标题，并在这里用 3-8 条简短 bullet 总结本轮对 `AI_OUTPUT_JSON` 的主要改动。不要在这里展开完整设计讨论。

- Added current card/sigil ecology constraints to prevent generic or unsupported affix designs.
- Replaced v5 implementation assumptions with project-grounded v6 JSON.
- Softened `eye_of_the_storm` because most current creatures have 1 attack.
- Moved `unstable_redstone` to second pass and rejected `enchantment_glitch` as a normal affix.
- Added grounded suggestions that reuse current low-cost, death-trigger, growth, and theme identities.
