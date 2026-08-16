# Village Raid Story Pack

本文是 `village_raid` 在 Adventure/PvE 中的完整故事内容规格，也是后续迁移到 `run_events.json`、`InfiniteCardTexts` 和结果消息系统时的中文文本事实来源。

当前运行时只实装了 `village_aid`、`pillager_raid_remnant`、`banner_at_crossroads`、`evoker_ritual`、`village_evacuation` 五个事件。本文保留这些 ID，并将故事扩展为 25 个常规事件、6 个混沌事件和一组条件回响。新增内容在进入运行时前仍属于设计规格，不应被文档状态误认为已经实装。

## 1. 包级契约

| 字段 | 值 |
| --- | --- |
| `pack_id` | `village_raid` |
| 模式 | `adventure` / PvE 平行故事线 |
| 核心意象 | 村庄、钟、旗帜、巡逻队、哨站、幻术、民兵、七波袭击 |
| 主要故事轴 | `village_defense`、`raid_threat`、`ancient_echo` |
| 允许轻触 | `wild_corruption`，只用于被污染的水井、农田或牲畜，不引入另一套沼泽主线 |
| 研究来源 | `settlement`、`conflict`、`ritual` |
| 允许敌人 | `pillager`、`vindicator`、`zombie_villager`、`skeleton`、`illusioner`、`evoker`、`vex`、`ravager` 及 captain 变体 |
| 明确排除 | `witch`；与村庄袭击没有因果联系的沉没宝库、沙漠神殿、古城遗迹故事 |
| 终局 | 原版波次数量对应的七波村庄袭击，最后一波才正式投入 `ravager` |

### 1.1 叙事原则

1. 每个事件必须回答“村庄为何更接近或更远离袭击战争”，不能只是换皮奖励箱。
2. 玩家选择必须留下可追踪的 `flag`，并在后续开场、地图节点、精英战或终局中至少回响一次。
3. 事件不要求单局全部出现。动态路线按当前缺口插入事件，但至少保证一条路径能覆盖三类研究来源、四种因果选择和四份证言。
4. 混沌激活后仍然讲村庄袭击。异常来自钟、旗帜、军令、村民名册、波次顺序和幻术，不跨主题硬插其他遗迹。
5. 文本只陈述玩家能观察到的事实。混沌机制的系统解释仍由死海古卷按解锁进度提供。

## 2. 六幕结构

| 幕 | 推荐深度 | 叙事问题 | 事件池 |
| --- | --- | --- | --- |
| 第一幕：边境异动 | 1-2 | 村庄是否真的将遭到袭击？ | `village_aid`、`missing_patrol`、`burned_farmstead`、`bell_without_ringer`、`captured_cartographer` |
| 第二幕：村庄结盟 | 2-4 | 玩家保护村庄，还是把危机当作资源？ | `pillager_raid_remnant`、`outpost_supply_line`、`false_refugees`、`stolen_harvest`、`empty_iron_golem` |
| 第三幕：旗帜与军令 | 3-6 | 谁在组织袭击，旗帜代表什么命令？ | `banner_at_crossroads`、`captain_funeral`、`banner_code`、`ravager_tracks`、`divided_militia` |
| 第四幕：幻术渗透 | 5-7 | 袭击者如何让村庄在开战前自行崩溃？ | `vex_in_the_belfry`、`illusioned_well`、`evoker_ritual`、`names_in_smoke`、`false_victory` |
| 第五幕：最后准备 | 7-Boss 前 | 撤离、固守还是诱敌，谁来敲最后一次钟？ | `village_evacuation`、`night_before_raid`、`granary_last_ration`、`last_bell`、`seven_wave_orders` |
| 混沌幕：次序破裂 | 混沌激活后 | 如果旗帜、钟和波次不再服从时间，袭击还从哪里开始？ | 六个 `chaos` 事件 |

## 3. 事件总映射

| 事件 ID | 类型 | 幕 | 研究来源 | 主要证言 | 主要后续 |
| --- | --- | --- | --- | --- | --- |
| `village_aid` | 主线入口 | 1 | `settlement` | `village_appeal` | 援助、民兵、医疗分支 |
| `missing_patrol` | 调查 | 1 | `conflict` | `broken_patrol_order` | 哨站路线、诱饵路线 |
| `burned_farmstead` | 支线 | 1 | `settlement` | `ash_footprints` | 粮食、农户、火攻情报 |
| `bell_without_ringer` | 异常入口 | 1 | `ritual` | `unrung_bell_record` | 钟楼与混沌伏笔 |
| `captured_cartographer` | 营救 | 1 | `conflict` | `raider_route_map` | 动态节点和安全路线 |
| `pillager_raid_remnant` | 主线 | 2 | `conflict` | `scout_testimony` | 哨站、佣兵、爆炸物 |
| `outpost_supply_line` | 战术 | 2 | `conflict` | `outpost_manifest` | 削弱精英、夺取补给 |
| `false_refugees` | 判断 | 2 | `ritual` | `forged_villager_list` | 幻术师伏笔、村民信任 |
| `stolen_harvest` | 资源 | 2 | `settlement` | `granary_tally` | 终局补给或袭击物资 |
| `empty_iron_golem` | 异常 | 2 | `ritual` | `hollow_golem_core` | 铁傀儡限定链、仪式线 |
| `banner_at_crossroads` | 主线 | 3 | `conflict` | `crossroads_banner` | captain 权重与旗帜分支 |
| `captain_funeral` | 条件 | 3 | `settlement` | `captain_death_token` | 降低士气或伪造军令 |
| `banner_code` | 解码 | 3 | `ritual` | `banner_code_sheet` | 波次预告、伏击或误导 |
| `ravager_tracks` | 预警 | 3 | `conflict` | `ravager_shoe_mark` | 末波劫掠兽修正 |
| `divided_militia` | 阵营 | 3 | `settlement` | `militia_roll` | 撤离或固守倾向 |
| `vex_in_the_belfry` | 精英前置 | 4 | `ritual` | `belfry_scratchings` | 恼鬼战、钟楼安全 |
| `illusioned_well` | 异常 | 4 | `ritual` | `well_reflection` | 幻术、污染或识破 |
| `evoker_ritual` | 主线 | 4 | `ritual` | `illusion_formula` | 幻术师、唤魔者、混沌 |
| `names_in_smoke` | 代价 | 4 | `settlement` | `smoke_name_list` | 失踪村民与撤离名单 |
| `false_victory` | 精英后置 | 4 | `conflict` | `premature_victory_report` | 假撤退、下一战伏击 |
| `village_evacuation` | 主线 | 5 | `settlement` | `evacuation_register` | 终局支援方案 |
| `night_before_raid` | 收束 | 5 | `settlement` | `night_watch_log` | 玩家生命、民兵和补给 |
| `granary_last_ration` | 补偿 | 5 | `settlement` | `last_ration_mark` | 弱势修复，不改变主线 |
| `last_bell` | Boss 前 | 5 | `ritual` | `last_bell_vow` | 七波开战方式 |
| `seven_wave_orders` | Boss 门 | 5 | `conflict` | `seventh_wave_order` | 七波顺序与末波修正 |
| `banner_that_remembers` | 混沌 | C | `ritual` | `remembering_banner` | 因果选择补足 |
| `village_with_two_noons` | 混沌 | C | `settlement` | `double_noon_sundial` | 深度与时间错位 |
| `orders_from_no_captain` | 混沌 | C | `conflict` | `ownerless_orders` | captain 异常编队 |
| `bell_beneath_the_bell` | 混沌 | C | `ritual` | `subterranean_bell_tone` | 远古回响与钟楼 |
| `villagers_without_shadows` | 混沌 | C | `settlement` | `shadowless_register` | 身份与名单异常 |
| `seventh_wave_first` | 混沌 | C | `conflict` | `reversed_wave_order` | 精英试炼与终局预演 |

## 4. 文本键契约

所有文本必须通过稳定 ID 映射到事件，不允许只在设计稿中保留无键散文。

| 使用位置 | 键格式 |
| --- | --- |
| 事件名称 | `run_event.<event_id>.name` |
| 开场正文 | `run_event.<event_id>.opening` |
| 条件开场 | `run_event.<event_id>.opening.<flag>` |
| 选项名称 | `run_event.option.<option_id>.name` |
| 选项说明 | `run_event.option.<option_id>.lore` |
| 选项结果 | `run_event.option.<option_id>.result` |
| 后续回响 | `run_event.echo.<event_id>.<flag>` |

现有运行时只有部分 `.name` 与 `.lore` 键。`.opening`、`.result` 和 `.echo` 是后续文本层应新增的正式位置，不应把结果句拼进选项说明。

### 4.1 文本密度标准

| 文本类型 | 建议长度 | 必须包含的信息 |
| --- | --- | --- |
| `.name` | 4-12 个中文字符 | 可快速识别的事件或动作名称；它是 GUI 标签，不扩写成句子 |
| `.opening` | 80-150 个中文字符 | 可见环境、核心异常或危机、玩家必须作出选择的原因 |
| `.opening.<flag>` | 60-120 个中文字符 | 旧选择留下的具体变化，以及它如何改变当前场景 |
| `.lore` | 40-90 个中文字符 | 玩家执行的行为、立即收益、明确代价或风险 |
| `.result` | 70-140 个中文字符 | 选择如何执行、取得什么证据、哪个后续条件因此改变 |
| `.echo` | 40-100 个中文字符 | 旧 flag 在当前节点的可见回响，不能只是重复数值效果 |
| `run_story.*.boss.*` | 55-100 个中文字符 | Flag 如何改变波次，以及玩家能在战斗中观察到什么 |
| `run_story.*.ending.*` | 110-220 个中文字符 | 战斗结果、故事轴结算、村庄现状和仍未解决的后果 |

### 4.2 研究字段的实际归属

- `research_source` 写在事件定义上。
- `causal_flag` 与 `testimony` 写在具体选项上；不能写在事件根节点。
- 各事件标题后的 `testimony=...` 只是该事件的主证言索引，实装时必须按下表落到明确选项。
- 需要驱动后续分支时，选项还必须通过 `SET_FLAG` 产生独立故事 flag。`causal_flag` 只用于混沌研究去重，不代替故事条件。

| 事件 ID | 取得证言的选项 ID | `testimony` | 该选项的 `causal_flag` |
| --- | --- | --- | --- |
| `village_aid` | `recruit_local_help`、`volunteer_guard`、`militia_training` | `village_appeal` | `arm_settlement` |
| `missing_patrol` | `vr_follow_patrol` | `broken_patrol_order` | `pursue_raiders` |
| `burned_farmstead` | `vr_read_ash_trail` | `ash_footprints` | `preserve_evidence` |
| `bell_without_ringer` | `vr_record_bell` | `unrung_bell_record` | `study_anomaly` |
| `captured_cartographer` | `vr_keep_raider_map` | `raider_route_map` | `exploit_enemy_order` |
| `pillager_raid_remnant` | `question_scout` | `scout_testimony` | `pursue_raiders` |
| `outpost_supply_line` | `vr_steal_supply_cart` | `outpost_manifest` | `exploit_enemy_order` |
| `false_refugees` | `vr_test_refugees` | `forged_villager_list` | `expose_deception` |
| `stolen_harvest` | `vr_return_harvest` | `granary_tally` | `protect_settlement` |
| `empty_iron_golem` | `vr_examine_hollow_core` | `hollow_golem_core` | `study_anomaly` |
| `banner_at_crossroads` | `seize_banner`、`hide_banner` | `crossroads_banner` | `exploit_enemy_order` / `preserve_evidence` |
| `captain_funeral` | `vr_forge_captain_survival` | `captain_death_token` | `deceive_raiders` |
| `banner_code` | `vr_decode_banner_code` | `banner_code_sheet` | `study_anomaly` |
| `ravager_tracks` | `vr_reinforce_ravager_route` | `ravager_shoe_mark` | `fortify_settlement` |
| `divided_militia` | `vr_assign_militia_rearguard` | `militia_roll` | `protect_settlement` |
| `vex_in_the_belfry` | `vr_clear_belfry` | `belfry_scratchings` | `destroy_ritual_guard` |
| `illusioned_well` | `vr_enter_well_reflection` | `well_reflection` | `study_anomaly` |
| `evoker_ritual` | `disrupt_ritual` | `broken_focus` | `seal_anomaly` |
| `evoker_ritual` | `study_ritual` | `illusion_formula` | `study_anomaly` |
| `evoker_ritual` | `seize_codex` | `ritual_codex` | `seize_forbidden_text` |
| `names_in_smoke` | `vr_call_names_aloud` | `smoke_name_list` | `preserve_identity` |
| `false_victory` | `vr_shatter_false_victory` | `premature_victory_report` | `expose_deception` |
| `village_evacuation` | `escort_villagers` | `evacuation_register` | `protect_settlement` |
| `night_before_raid` | `vr_night_recon` | `night_watch_log` | `pursue_raiders` |
| `granary_last_ration` | `vr_save_evacuated_rations` | `last_ration_mark` | `protect_settlement` |
| `last_bell` | `vr_ring_bell_early` | `last_bell_vow` | `rally_settlement` |
| `seven_wave_orders` | `vr_publish_wave_orders` | `seventh_wave_order` | `share_evidence` |
| `banner_that_remembers` | `vr_follow_remembered_order` | `remembering_banner` | `study_anomaly` |
| `village_with_two_noons` | `vr_compare_two_noons` | `double_noon_sundial` | `study_anomaly` |
| `orders_from_no_captain` | `vr_sign_ownerless_orders` | `ownerless_orders` | `accept_corruption` |
| `bell_beneath_the_bell` | `vr_answer_lower_bell` | `subterranean_bell_tone` | `amplify_echo` |
| `villagers_without_shadows` | `vr_verify_shadowless_names` | `shadowless_register` | `preserve_identity` |
| `seventh_wave_first` | `vr_fight_reversed_wave` | `reversed_wave_order` | `confront_anomaly` |

## 5. 第一幕：边境异动

### 5.1 `village_aid`

**事件映射：** `phase=border_signs`；`source=settlement`；`testimony=village_appeal`；保留现有运行时 ID。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.village_aid.name` | 事件名称 | 村庄求援 | 打开事件 |
| `run_event.village_aid.opening` | 开场 | 村庄的钟还没有敲响，通往广场的路却已被草垛、面包和装满清水的木桶堵住。村长把一封按满指印的求援信递给你，纸角沾着昨夜林线外的湿泥。几个村民都看见了移动的黑色旗帜，却对它来自哪条路各执一词；如果现在接受求援，你也会被写进袭击者下一份军令。 | 默认 |
| `run_event.option.accept_supplies.name` | 选项 | 接受补给 | A |
| `run_event.option.accept_supplies.lore` | 说明 | 接受草垛、面包和饮水，把尚未受训的村民留在门后。你会以更充足的状态进入下一战，但村庄仍只能依靠你的队伍争取准备时间。 | `causal_flag=protect_settlement` |
| `run_event.option.accept_supplies.result` | 结果 | 村民把原本留给冬天的最后一捆麦子也推上车，又把求援信的副本塞进补给箱。你离开广场时，门闩从近到远一根接一根落下，只有钟楼的门仍然开着。那封信将证明村庄主动寻求过援助，也会让之后的每次取舍都不再只是路过者的选择。 | `flag=village_aid_supplies`；`village_defense +1` |
| `run_event.option.field_medic.name` | 变体选项 | 请求随行医者 | A；当前有效压力偏低 |
| `run_event.option.field_medic.lore` | 说明 | 请求熟悉草药和骨伤的村民随队，在下一场战斗前处理伤口并整理补给。队伍会获得更高的起始优势，但医者本身不能承担正面作战。 | `causal_flag=protect_settlement` |
| `run_event.option.field_medic.result` | 结果 | 医者没有拿走墙边的剑，只背起药草、绷带和一只写满姓名的小木箱。他要求每个同行者先说出自己回村后要找的人，以免战后只剩无法辨认的伤员。临行前，他在求援信上补了一行：村庄不仅需要武器，也需要有人把活着的人带回来。 | `flag=village_medic` |
| `run_event.option.recruit_local_help.name` | 选项 | 招募本地援手 | B |
| `run_event.option.recruit_local_help.lore` | 说明 | 公开招募愿意参战的村民，把农具、盾牌和现有卡牌编入同一条防线。你会获得平原村庄牌池奖励，但训练声和集结痕迹也会让袭击者更快确认目标。 | `causal_flag=arm_settlement` |
| `run_event.option.recruit_local_help.result` | 结果 | 铁匠把锄头和斧头重新磨出锋刃，农夫则清空晒谷场，按钟声练习集合和撤退。没有人把这支队伍称作军队，但名册上第一次出现了“民兵”两个字。村庄从等待救援的地点变成了公开参战的一方，林线外的旗帜也在当晚向这里靠近了一段。 | `flag=village_allied`；`village_defense +2`；`raid_threat +1` |
| `run_event.option.volunteer_guard.name` | 变体选项 | 接纳年轻守卫 | B；低费单位不足 |
| `run_event.option.volunteer_guard.lore` | 说明 | 接纳一名只有旧剑和木盾的年轻志愿者，让他填补队伍缺少的低费位置。这个选择会立刻增加可用战力，也会把一个尚未准备好的人带进真正的袭击。 | `causal_flag=arm_settlement` |
| `run_event.option.volunteer_guard.result` | 结果 | 志愿者握剑的手从登记名字起就没有停止发抖，但他拒绝把位置让给更年长的人。铁匠替他收紧盾带，医者则在名册上圈住了他的名字。队伍出发时，他仍然害怕，却已经能在钟声响起前找到自己应该站的位置。 | `flag=village_guard` |
| `run_event.option.militia_training.name` | 变体选项 | 训练临时民兵 | B；牌组较大 |
| `run_event.option.militia_training.lore` | 说明 | 暂缓赶路，用现有队伍示范结阵、轮换和伤员撤离。村庄会提供牌池奖励与少量训练报酬，但公开操练会同时提高敌方对这里的重视。 | `causal_flag=arm_settlement` |
| `run_event.option.militia_training.result` | 结果 | 训练从最简单的三件事开始：不要追出钟声范围，不要让受伤者独自后退，不要因为第一面倒下的旗帜就认为战斗结束。黄昏时，村民已经能在不同钟声下完成集合、让路和替换前排。训练名册被锁进钟楼，它后来会决定谁负责撤离，谁留下守住最后一条街。 | `flag=militia_trained` |
| `run_event.echo.village_aid.village_allied` | 后续回响 | 你曾让这里的人公开拿起武器，如今每一扇窗后都有人记录道路上的旗帜和脚步。村民不再把你当作偶然经过的救援者，而会用当初的招募名册要求你兑现共同防守的承诺。 | 后续村庄事件 |

### 5.2 `missing_patrol`

**事件映射：** `phase=border_signs`；`source=conflict`；`testimony=broken_patrol_order`；新事件。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.missing_patrol.name` | 事件名称 | 失踪的巡逻队 | 打开事件 |
| `run_event.missing_patrol.opening` | 开场 | 村外的泥路上散着没有沾血的弩箭、排列整齐的靴印和一张被撕成两半的巡逻命令。脚印原本朝向村庄，却在树林边同时转向北方，连掉落物的位置都像故意摆给追踪者看。命令残页只留下“等待旗帜”四个字，而负责这条路的村民巡逻队整夜未归。 | 默认 |
| `run_event.option.vr_follow_patrol.name` | 选项 | 沿靴印追踪 | A |
| `run_event.option.vr_follow_patrol.lore` | 说明 | 沿北向靴印继续追踪，查明失踪巡逻队和真正集结点的位置。这样会提高哨站与精英事件权重，但能取得敌方补给线和进军路线的可靠证据。 | `causal_flag=pursue_raiders` |
| `run_event.option.vr_follow_patrol.result` | 结果 | 靴印在一处被新折树枝遮住的坡道前突然消失，坡顶不断传来木门开合和箱子拖动的声音。你在草根下找到另一半巡逻命令，上面标着三个抵达时间，却没有一个对应今天。失踪者可能已被带进哨站，而这条隐蔽坡道会成为追查补给线的第一条真实路线。 | `flag=patrol_trail_found`；`raid_threat +1` |
| `run_event.option.vr_stage_false_trail.name` | 选项 | 制造假踪迹 | B |
| `run_event.option.vr_stage_false_trail.lore` | 说明 | 利用残页伪造新的集合命令，再把靴印引向废弃采石场。下一场袭击主题战会因敌方分兵而获得起始优势，但真正的失踪者暂时无法被追查。 | `causal_flag=deceive_raiders` |
| `run_event.option.vr_stage_false_trail.result` | 结果 | 你用泥水补全印章，把错误坐标写进残页，并让脚印在采石场入口故意变得清晰。雨水最终会抹掉这套骗局，但在那之前，至少一支等待旗帜的编队会沿错误命令离开主路。村民记下了伪造方法，以后还可以用同一种缺口识别敌方是否采用了这份假命令。 | `flag=false_patrol_trail`；`village_defense +1` |
| `run_event.echo.missing_patrol.patrol_trail_found` | 后续回响 | 北面坡道上的脚印比上次更多，还夹杂着货车和铁笼留下的深痕。失踪巡逻队显然只是撞见了更大编队的边缘，坡顶那扇反复开合的木门仍在吞吐补给。 | `outpost_supply_line` 开场变体 |
| `run_event.echo.missing_patrol.false_patrol_trail` | 后续回响 | 远处先响起集合号，随后传来石块坍塌和彼此指责的叫喊。有人终于发现采石场没有出口，而他们错过的时间已经变成村庄可以利用的防守间隙。 | 下一次普通战 |

### 5.3 `burned_farmstead`

**事件映射：** `phase=border_signs`；`source=settlement`；`testimony=ash_footprints`；新事件。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.burned_farmstead.name` | 事件名称 | 烧毁的农舍 | 打开事件 |
| `run_event.burned_farmstead.opening` | 开场 | 农舍只剩熏黑的梁柱，屋后的麦田却完整得反常，连靠墙的干草都没有被火星碰到。灰烬中摆着几串过分清晰的靴印，方向正好避开粮仓和地窖，像是在邀请追兵离开真正重要的地方。断裂的门框上还钉着半枚黑色指印，与村庄粮仓账本上的污迹十分相似。 | 默认 |
| `run_event.option.vr_rescue_farmers.name` | 选项 | 搜救农户 | A |
| `run_event.option.vr_rescue_farmers.lore` | 说明 | 放弃立即追踪纵火者，逐处搜索地窖、水槽和灌木中的幸存者。村庄会得到更多可用人手和目击证言，但敌方货车将获得继续前进的时间。 | `causal_flag=protect_settlement` |
| `run_event.option.vr_rescue_farmers.result` | 结果 | 你在倒塌的水槽下找到两名农户，又从地窖通风口救出一个被烟呛伤的孩子。他们一致记得纵火者没有抢粮，也没有搜房，只反复询问从农舍能否看见钟楼。农户把沾灰的脚印画在求援信背面，这份目击记录会在粮车或火攻再次出现时证明两者属于同一计划。 | `flag=farmers_rescued`；`village_defense +2` |
| `run_event.option.vr_read_ash_trail.name` | 选项 | 识破灰烬诱饵 | B |
| `run_event.option.vr_read_ash_trail.lore` | 说明 | 拒绝沿显眼靴印追击，转而封存灰烬、检查完好粮仓和麦田背面的车辙。你会取得火攻与补给路线情报，但无法及时确认农舍内是否还有幸存者。 | `causal_flag=preserve_evidence` |
| `run_event.option.vr_read_ash_trail.result` | 结果 | 真正的车辙藏在麦田背面，被人用新割的麦秆草草覆盖。痕迹深得不像普通粮车，车轴边还落着弩箭箱的铁扣和少量火药粉。你拓下灰中脚印并记住缺损车轮的间距；以后只要再次看见同样的货车，就能把这场纵火与袭击补给线连在一起。 | `flag=ash_trail_decoded`；`raid_threat +1` |
| `run_event.echo.burned_farmstead.farmers_rescued` | 后续回响 | 被救出的农户一眼认出粮车左后轮的三角缺口，并说纵火当晚正是这辆车停在麦田背面。他们的证言把原本孤立的火灾变成了一条可以追查的运输记录。 | `stolen_harvest` 条件开场 |
| `run_event.echo.burned_farmstead.ash_trail_decoded` | 后续回响 | 哨站货单上的车轴宽度、铁扣编号和灰烬中的痕迹完全吻合。纵火不是临时劫掠，而是为了掩护一批按波次配送的弩箭与火药。 | `outpost_supply_line` 条件开场 |

### 5.4 `bell_without_ringer`

**事件映射：** `phase=border_signs`；`source=ritual`；`testimony=unrung_bell_record`；混沌前置但不要求混沌激活。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.bell_without_ringer.name` | 事件名称 | 无人敲响的钟 | 打开事件 |
| `run_event.bell_without_ringer.opening` | 开场 | 正午刚过，村庄的钟在所有人面前自行响了一次。钟楼门从清晨起就锁着，钟锤被两股麻绳固定，灰尘上也没有新的脚印；唯一的变化，是钟腹内侧多出一道像被指甲反复描过的新鲜弧痕。村民争论这是一场幻术还是提前到来的警报，而第二声似乎正在地下等待。 | 默认 |
| `run_event.option.vr_seal_bell.name` | 选项 | 封住钟楼 | A |
| `run_event.option.vr_seal_bell.lore` | 说明 | 用木板、铁链和封蜡封住钟楼及绳索，禁止任何人继续接触异常。这样会降低近期混沌事件权重，却也放弃记录钟声结构和划痕来源的机会。 | `causal_flag=seal_anomaly` |
| `run_event.option.vr_seal_bell.result` | 结果 | 最后一块木板钉上后，村长在封蜡上盖下印章，确认没有人能在不留下痕迹的情况下进入。钟没有摆动，木板后却传来一次极轻的震颤，随后地面也用更低的一声回应。你阻止了村民接近它，却没有证明声音来自被封住的钟楼。 | `flag=bell_sealed`；`ancient_echo -1` |
| `run_event.option.vr_record_bell.name` | 选项 | 记录钟声 | B |
| `run_event.option.vr_record_bell.lore` | 说明 | 拆开固定绳索，测量余震与声响间隔，并拓下钟腹全部划痕。你会获得仪式来源和更多远古回响，但观察过程可能让异常完成下一次敲击。 | `causal_flag=study_anomaly` |
| `run_event.option.vr_record_bell.result` | 结果 | 清理铜锈后，所谓裂纹显露为七道相互覆盖的弧线，每一道都对应不同力度和方向。前六道能在钟楼结构中找到回声，第七道却指向地面以下，像记录了一次尚未发生的敲击。你把拓片、时间和所有在场证言装订在一起，它将成为仪式来源最早的一份完整记录。 | `flag=bell_pattern_recorded`；`ancient_echo +2` |
| `run_event.echo.bell_without_ringer.bell_sealed` | 后续回响 | 封板背后再次传出沉闷钟声，铁链和封蜡却都没有移动。紧接着，脚下的土层传来更低、更长的回应，仿佛真正等待被封住的并不是上面的钟。 | 混沌事件伏笔 |
| `run_event.echo.bell_without_ringer.bell_pattern_recorded` | 后续回响 | 你把军令铺在钟腹拓片旁，第七道弧线与最后一页的行军标记完全重合。袭击者似乎不是借钟声计时，而是在等待一记尚未发生的钟声替他们开启末波。 | `seven_wave_orders` 条件开场 |

### 5.5 `captured_cartographer`

**事件映射：** `phase=border_signs`；`source=conflict`；`testimony=raider_route_map`；新事件。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.captured_cartographer.name` | 事件名称 | 被俘的制图师 | 打开事件 |
| `run_event.captured_cartographer.opening` | 开场 | 一辆没有马匹的囚车停在岔路口，车轮被石块固定，像是押送者故意留下的路标。制图师被锁在车内，手指因长时间绘图染成黑色；车板上钉着一张把村庄出口逐一标红的地图，其中三条路根本不存在。地图背面还有队长印章和被墨涂黑的第七行。 | 默认 |
| `run_event.option.vr_free_cartographer.name` | 选项 | 解救制图师 | A |
| `run_event.option.vr_free_cartographer.lore` | 说明 | 破坏车锁并护送制图师返回村庄，让他重新绘制撤离路和敌方假路线。未来动态路线会更偏向尚未取得的情报事件，但你不能带走完整敌图。 | `causal_flag=protect_settlement` |
| `run_event.option.vr_free_cartographer.result` | 结果 | 制图师获救后先把地图折成四份，逐一指出三条虚构道路和一条通往袭击粮道的隐蔽坡路。他保留村庄部分重画撤离图，把带印章的敌方部分交给你作为证言。回村后，他将在每次路线变化时标出缺失情报，让动态节点不再无缘无故偏离这场袭击。 | `flag=cartographer_freed`；`village_defense +1` |
| `run_event.option.vr_keep_raider_map.name` | 选项 | 留下袭击地图 | B |
| `run_event.option.vr_keep_raider_map.lore` | 说明 | 解开制图师后让他自行返回，你则保留带有队长印章的完整部署图。战术事件和精英战收益会提高，但失去他为村庄重画安全撤离路线的帮助。 | `causal_flag=exploit_enemy_order` |
| `run_event.option.vr_keep_raider_map.result` | 结果 | 地图背面列着各队长的旗帜颜色、货车编号和抵达顺序，前六行都有明确坐标。第七行被反复涂黑，墨层下仍能摸到一个向钟楼延伸的压痕。制图师离开前警告你，这张图不是为了找到村庄，而是为了确保每一波都在正确时间看见同一面旗。 | `flag=raider_map_kept`；`raid_threat +1` |
| `run_event.echo.captured_cartographer.cartographer_freed` | 后续回响 | 制图师的新地图在村庄背面添了一条只供撤离的窄路，并标清哪些拐角无法让货车和劫掠兽通过。它不能保住房屋，却能让一支没有火把的队伍避开所有旗帜观察点。 | `village_evacuation` 条件回响 |
| `run_event.echo.captured_cartographer.raider_map_kept` | 后续回响 | 货车底板烙着地图上同样的队长印记，缺口、颜色和编号都分毫不差。部署图由此从一份可疑战利品变成了能够追踪整条补给线的有效证据。 | `outpost_supply_line` 条件回响 |

## 6. 第二幕：村庄结盟

### 6.1 `pillager_raid_remnant`

**事件映射：** `phase=village_alliance`；`source=conflict`；`testimony=scout_testimony`；保留现有运行时 ID。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.pillager_raid_remnant.name` | 事件名称 | 袭击残部 | 打开事件 |
| `run_event.pillager_raid_remnant.opening` | 开场 | 一支失去旗帜的袭击小队躲在废弃棚屋里，弩被拆开放在桌上，说明他们暂时不准备迎战。他们既不敢返回哨站，也不愿靠近村庄，争吵的焦点不是战利品，而是谁弄丢了代表编队资格的旗帜。门外堆着尚未送出的军令和一只装有村庄草图的箭袋，这批残部可能成为情报来源，也可能在得到新旗帜后重新归队。 | 默认 |
| `run_event.option.hire_merc.name` | 条件选项 | 雇佣卫道士 | A；当前有效压力偏低 |
| `run_event.option.hire_merc.lore` | 说明 | 以不追究旧战绩和分享战利品为条件，换取一名卫道士暂时倒戈。你会立刻获得强力单位和少量防守优势，但村民必须接受一个曾经参与袭击的人进入队伍。 | `causal_flag=bargain_with_raiders` |
| `run_event.option.hire_merc.result` | 结果 | 卫道士把旧臂章扔进火里，却拒绝交出腰间的斧头，也没有承诺在战后留下。他指出棚屋里谁知道哨站路线，又要求自己的名字不要写进村民名册。这个交易能增强眼前的队伍，却会让村庄内部一直怀疑他究竟在等待赦免，还是等待下一面旗帜。 | `flag=hired_mercenary`；`raid_threat +1`；`village_defense +1` |
| `run_event.option.question_scout.name` | 选项 | 盘问斥候 | A |
| `run_event.option.question_scout.lore` | 说明 | 隔离斥候，利用残页和地图逼问哨站路线、旗帜规则与下一次集合时间。你会获得一张 `pillager` 卡和冲突证言，但盘问也会暴露你已掌握多少情报。 | `causal_flag=pursue_raiders` |
| `run_event.option.question_scout.result` | 结果 | 斥候反复否认村庄已被列为目标，最后却在旗帜问题上露出破绽：没有旗帜的队伍不会被算进下一波，也得不到补给。他在泥地画出哨站坡道、三处换旗点和一条只供货车通行的林路。这份口供使袭击从模糊威胁变成了可以追踪的组织体系。 | `flag=scouted_outpost`；`raid_threat +1` |
| `run_event.option.loot_outpost.name` | 条件选项 | 搜刮废弃哨站 | B；深度 2+ |
| `run_event.option.loot_outpost.lore` | 说明 | 沿残部透露的路线潜入废弃哨站，带走 TNT、金币和未发出的补给。收益直接而可观，但缺失的箱子会让袭击者确认有人正在系统性破坏他们的准备。 | `causal_flag=exploit_enemy_order` |
| `run_event.option.loot_outpost.result` | 结果 | 哨站仓库看似废弃，箱内火药却保持干燥，金币也按七份分装。最底层压着一张新货单，钟、粮仓和铁傀儡被依次画叉，末尾还留着一个尚未填写的目标。你带走了能立即使用的资源，也留下了足以让所有队长提高戒备的空箱和脚印。 | `flag=looted_outpost`；`raid_threat +2` |
| `run_event.option.mark_safe_path.name` | 选项 | 标记安全路线 | B |
| `run_event.option.mark_safe_path.lore` | 说明 | 不碰仓库和军令，只记录塔顶弩手换岗、林间巡逻空隙与可遮蔽货车视线的小路。下一战会得到起始优势，且村民拥有一条更安全的通信路线。 | `causal_flag=protect_settlement` |
| `run_event.option.mark_safe_path.result` | 结果 | 你把哨站观察死角逐一画在村民地图上，村民再用不起眼的白石子标出转向位置。从村庄看，这只是一条普通林间小路；从塔顶看，它始终藏在屋檐、树干和坡度之后。没人带走一件战利品，但消息和伤员终于可以在不惊动弩手的情况下往返。 | `flag=safe_raid_path`；`village_defense +1` |
| `run_event.echo.pillager_raid_remnant.scouted_outpost` | 后续回响 | 被盘问的斥候没有说谎：每辆货车都停在林线外，直到护送者确认头车升起了对应旗帜才继续前进。旗帜不仅代表队长身份，也在控制整条补给线的节奏。 | `outpost_supply_line` 开场 |

### 6.2 `outpost_supply_line`

**事件映射：** `phase=village_alliance`；`source=conflict`；`testimony=outpost_manifest`；新事件；可由 `patrol_trail_found`、`scouted_outpost` 或 `raider_map_kept` 提高权重。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.outpost_supply_line.name` | 事件名称 | 哨站补给线 | 打开事件 |
| `run_event.outpost_supply_line.opening` | 开场 | 三辆货车正按固定间距驶入林间：头车装满弩箭和备用弩，第二辆压着七封不同颜色的粮袋，第三辆的加固铁笼里不断传出沉重撞击。护送者几乎不看道路，只盯着头车旗帜是否仍朝正确方向展开。只要旗帜倒下，补给线就会停；只要铁笼打开，这次截击就不再只是抢夺物资。 | 默认 |
| `run_event.outpost_supply_line.opening.raider_map_kept` | 条件开场 | 敌方地图上的时刻、车轴间距和林道转弯分毫不差，连头车会在哪块石头前减速都已标出。三辆货车即将进入最狭窄的路段，而负责接应的队长仍未出现；这既是最好的截击窗口，也说明地图的第七行可能另有一支看不见的护卫。 | `flag=raider_map_kept` |
| `run_event.option.vr_cut_supply_line.name` | 选项 | 截断整条补给线 | A |
| `run_event.option.vr_cut_supply_line.lore` | 说明 | 同时破坏头车旗帜、车轴和后方退路，触发一场完整的 Village Raid 精英战。胜利后，后续 captain 编队和远程单位会因缺少补给而承受持续削弱。 | `causal_flag=destroy_enemy_supply` |
| `run_event.option.vr_cut_supply_line.result` | 结果 | 头车横在林道中央，弩箭箱、粮袋和七种封蜡混成一道无法迅速清理的障碍。护送编队被击溃后，第三辆铁笼始终没有完全打开，里面的撞击也在旗帜倒下时突然停止。你烧毁车轴并带走货单，确保这批物资既不能抵达队长手中，也不能被下一波重新回收。 | `flag=supply_line_broken`；`village_defense +2` |
| `run_event.option.vr_steal_supply_cart.name` | 选项 | 只夺粮车 | B |
| `run_event.option.vr_steal_supply_cart.lore` | 说明 | 利用林道岔口只带走粮车，避免与整支护送编队正面交战。你会取得金币、补给和完整货单，但敌方弩箭、铁笼与大部分军力仍能继续前进。 | `causal_flag=exploit_enemy_order` |
| `run_event.option.vr_steal_supply_cart.result` | 结果 | 粮车被无声推入侧路，护送者直到下一次清点间距才发现中间少了一辆。粮袋下藏着七枚颜色不同的封蜡，每枚都对应一波交付和一个队长印章，货单还注明村庄收成将被补进缺额。你获得了资源和完整记录，也把一辆所有袭击者都认得的车带回了村庄。 | `flag=supply_cart_stolen`；`raid_threat +1` |
| `run_event.echo.outpost_supply_line.supply_line_broken` | 后续回响 | 后来的袭击者只能把剩余弩箭集中给最前面的编队，后续队伍携带的备用武器明显不足。被烧毁的货单让队长无法确认缺口来自哪一波，补给混乱会持续到正式袭击。 | 后续战斗修正 |
| `run_event.echo.outpost_supply_line.supply_cart_stolen` | 后续回响 | 村庄粮仓多了足够撑过前几波的口粮，也多了一辆从远处就能被认出的敌方货车。它既能成为补给，也可能成为诱饵；每个看见车辙的队长都会知道失窃物资最终去了哪里。 | `stolen_harvest` / Boss 回响 |

### 6.3 `false_refugees`

**事件映射：** `phase=village_alliance`；`source=ritual`；`testimony=forged_villager_list`；新事件；幻术主题。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.false_refugees.name` | 事件名称 | 黄昏的难民 | 打开事件 |
| `run_event.false_refugees.opening` | 开场 | 黄昏时，一群自称来自邻村的难民在围墙外请求开门。他们能准确说出附近每条路、每处水井和哨站换岗时间，却没有一个人能描述故乡的钟是什么声音；递上的名册虽然写着不同名字，笔锋和墨迹却像出自同一只手。真正的幸存者可能混在其中，而幻术也可能正等着村庄因恐惧把所有人拒之门外。 | 默认 |
| `run_event.option.vr_test_refugees.name` | 选项 | 用钟声辨认 | A |
| `run_event.option.vr_test_refugees.lore` | 说明 | 把难民分开，让每个人独立描述故乡钟声、村庄布局和同行者姓名，再用真实钟声观察幻象反应。这个过程较慢，却能保留真正幸存者并取得仪式证言。 | `causal_flag=expose_deception` |
| `run_event.option.vr_test_refugees.result` | 结果 | 前两次敲钟时，所有人都给出几乎相同的回答；第三次改变节奏后，两个影子突然朝相反方向逃走，对应的人形也在门前消散。剩下的难民这才敢报出被幻术要求忘掉的真名，并指出名册是一个从不与自己影子重合的人写的。伪造名册被保存下来，成为幻术渗透村庄的第一份直接证据。 | `flag=false_refugees_exposed`；`ancient_echo +1` |
| `run_event.option.vr_shelter_all.name` | 选项 | 全部接纳 | B |
| `run_event.option.vr_shelter_all.lore` | 说明 | 不在袭击迫近时把求生者留在墙外，先让所有人进入受监视的住所。村庄会获得更多劳力和防守人手，但下一场战斗可能因潜伏幻术而出现额外伏击。 | `causal_flag=accept_uncertainty` |
| `run_event.option.vr_shelter_all.result` | 结果 | 村门关闭后，难民被安排进靠近广场的空屋，每个人都领到食物、床位和一个临时编号。夜间清点时，名册末尾多出一行没人承认写过的名字，墨迹始终像刚落笔一样湿。你选择先保护可能无辜的人，也把一个无法确认身份的存在留在了钟声范围内。 | `flag=refugees_sheltered`；`village_defense +2`；`raid_threat +1` |
| `run_event.echo.false_refugees.false_refugees_exposed` | 后续回响 | 之前的检验留下了规律：真正的钟声会让幻象短暂忘记自己扮演的身份，影子也会先于外形做出错误反应。面对新的异常，村民开始先看脚下，再相信眼前的胜利或倒影。 | `illusioned_well` / `false_victory` |
| `run_event.echo.false_refugees.refugees_sheltered` | 后续回响 | 临时名册里的陌生名字出现在屋顶炊烟中，笔画顺序与那行始终未干的墨迹完全一致。被接纳的人都还在屋内，这意味着名字可能属于从未真正进门的另一个存在。 | `names_in_smoke` 条件开场 |

### 6.4 `stolen_harvest`

**事件映射：** `phase=village_alliance`；`source=settlement`；`testimony=granary_tally`；新事件。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.stolen_harvest.name` | 事件名称 | 被盗的收成 | 打开事件 |
| `run_event.stolen_harvest.opening` | 开场 | 粮仓门锁、窗栓和封蜡都完好无损，里面却少了整整七排按冬季份额码放的麦捆。账本数字没有被改，只有每一页边缘都印着相同的黑色指纹，仿佛有人在盗走粮食前逐页确认过未来用量。后门外的车辙通向袭击补给线，而管理员坚持昨夜从未听见车轮。 | 默认 |
| `run_event.option.vr_return_harvest.name` | 选项 | 把粮食还给村庄 | A |
| `run_event.option.vr_return_harvest.lore` | 说明 | 沿车辙截回粮车，把能够确认来源的麦捆重新封存为终局补给。村庄防御和存续能力会提高，但敌人会知道你优先保护的是粮仓而非追击主力。 | `causal_flag=protect_settlement` |
| `run_event.option.vr_return_harvest.result` | 结果 | 被截回的麦捆仍按七种封蜡分组，其中几袋已经写上敌方编队编号。粮仓重新装满后，管理员把账本第七页单独撕下交给你：上面提前记着一笔“袭击后幸存者口粮”，数量与失窃份额完全相同。这页记录证明有人不仅知道粮食会被盗，还在按一个尚未发生的结果管理村庄。 | `flag=harvest_recovered`；`village_defense +2` |
| `run_event.option.vr_poison_raider_rations.name` | 选项 | 调换袭击口粮 | B |
| `run_event.option.vr_poison_raider_rations.lore` | 说明 | 不追回全部粮食，而是调换封蜡，在敌方份额中混入腐坏口粮和难以察觉的杂物。村庄拿回的资源较少，但下一次精英战会因补给问题降低初始压力。 | `causal_flag=sabotage_raiders` |
| `run_event.option.vr_poison_raider_rations.result` | 结果 | 你只取回足以证明失窃的几袋麦子，其余货物重新封好，继续沿原路线驶向哨站。被调换的口粮不会立刻让任何人倒下，却会在长途行军和连续作战时拖慢整支编队。村民必须接受少拿回一些收成，以换取敌人在最需要体力时才发现无法追查的代价。 | `flag=raider_rations_spoiled`；`raid_threat -1` |
| `run_event.echo.stolen_harvest.harvest_recovered` | 后续回响 | 粮仓最后烤出的面包来自你追回的那批麦子，袋口仍留着敌方封蜡被刮除后的痕迹。每一口补给都提醒守卫，村庄能撑到终局并不是因为资源充足，而是因为有人把它从军令里抢了回来。 | `granary_last_ration` 条件回响 |
| `run_event.echo.stolen_harvest.raider_rations_spoiled` | 后续回响 | 敌方队伍比军令标注的时间更迟，间距也因停顿和争抢逐渐拉开。最先抵达的队长不断催促后方，却不知道问题来自几天前那批看似封存完好的粮袋。 | 下一次精英战 |

### 6.5 `empty_iron_golem`

**事件映射：** `phase=village_alliance`；`source=ritual`；`testimony=hollow_golem_core`；新事件；只使用 Village Raid 限定铁傀儡链。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.empty_iron_golem.name` | 事件名称 | 空心的铁傀儡 | 打开事件 |
| `run_event.empty_iron_golem.opening` | 开场 | 铁傀儡仍站在村口原来的位置，外壳没有伤痕，脚边也没有战斗痕迹，却对村民、敌意和钟声都毫无反应。拨开胸前藤蔓后，可以看见核心位置少了一整块铁，空腔里被塞入一面反复折叠的灾厄旗帜。旗布每次展开都会露出不同命令，像有什么东西正借傀儡的沉默练习控制守卫。 | 默认 |
| `run_event.option.vr_restore_golem.name` | 选项 | 修复核心 | A |
| `run_event.option.vr_restore_golem.lore` | 说明 | 立即移除并封存旗帜，消耗铁材补回核心结构。终局将获得可靠的铁傀儡支援，但被破坏的折叠顺序无法继续研究。 | `causal_flag=restore_defense` |
| `run_event.option.vr_restore_golem.result` | 结果 | 新铁块嵌入胸腔后，傀儡先低头确认脚边村民，又抬头看了很久钟楼，最后缓慢移到道路与房屋之间。被取出的旗帜在封存箱里停止变换，只留下“忘记保护对象”这一句未完成命令。村庄重新获得了最坚固的守卫，也失去了观察命令如何接管它的唯一完整样本。 | `flag=golem_restored`；`village_defense +2` |
| `run_event.option.vr_examine_hollow_core.name` | 选项 | 检查空腔仪式 | B |
| `run_event.option.vr_examine_hollow_core.lore` | 说明 | 暂不修复傀儡，保留旗帜折叠方式、核心空腔和所有残留仪式痕迹。你会取得显著远古回响，却在接下来的准备中失去铁傀儡支援。 | `causal_flag=study_anomaly` |
| `run_event.option.vr_examine_hollow_core.result` | 结果 | 旗帜每展开一层都会改变一次文字，直到最后露出完整命令：让守卫在钟响之前忘记自己保护谁。空腔尺寸与普通铁块完全一致，边缘却没有拆卸划痕，像核心从未被放进去过。你记录了折叠次序和残留回声，这份证据随后能与唤魔者法阵中央的缺口直接对应。 | `flag=hollow_core_studied`；`ancient_echo +2` |
| `run_event.echo.empty_iron_golem.golem_restored` | 后续回响 | 修复后的傀儡始终守在钟楼与村民之间，即使没有敌人也不再返回原来的巡逻路线。它似乎记得自己曾经被掏空，因此每次钟响都会先确认身后仍有需要保护的人。 | `last_bell` / Boss 支援 |
| `run_event.echo.empty_iron_golem.hollow_core_studied` | 后续回响 | 唤魔者法阵中央留下了与傀儡空腔完全相同的铁块缺口，边缘同样没有取出痕迹。两个地点像共享了一块从未真正存在的核心，旗帜命令则可能是让这块空缺在守卫体内生效的方法。 | `evoker_ritual` 条件开场 |

## 7. 第三幕：旗帜与军令

### 7.1 `banner_at_crossroads`

**事件映射：** `phase=banner_orders`；`source=conflict`；`testimony=crossroads_banner`；保留现有运行时 ID；深度 3+。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.banner_at_crossroads.name` | 事件名称 | 路口旗帜 | 打开事件 |
| `run_event.banner_at_crossroads.opening` | 开场 | 一面完好的灾厄旗帜插在三岔路中央，旗杆周围没有尸体、车辙或任何插旗时留下的脚印。风每次转向，白色纹路都会比旗布更早改变方向，依次指向村庄、哨站和钟楼。路过的巡逻队似乎都在远处等待它做出最终选择，而第一个碰到旗杆的人可能会被他们误认成新的队长。 | 默认 |
| `run_event.option.burn_banner.name` | 选项 | 烧毁旗帜 | A |
| `run_event.option.burn_banner.lore` | 说明 | 在路口烧毁旗布与旗杆，破坏这处集结信号。下一场 Village Raid 战会获得起始优势，普通战中的 captain 混入也会减少，但观察路口的人都会知道是谁拒绝了命令。 | `causal_flag=destroy_enemy_order` |
| `run_event.option.burn_banner.result` | 结果 | 火焰先吞掉黑色底布，白色纹路却在灰烬上停留了很久，仍依次指向三条道路。旗帜烧到只剩木杆时，远处接连响起三声节奏互不一致的号角，原本等待统一指令的编队开始各自移动。你毁掉了一个可靠的集结点，也让袭击者明确知道村庄正在主动反抗。 | `flag=banner_burned`；`village_defense +2`；`raid_threat -1` |
| `run_event.option.seize_banner.name` | 选项 | 夺取旗帜 | B |
| `run_event.option.seize_banner.lore` | 说明 | 直接拔起旗帜，保留其完整纹路和队长指挥能力，并获得一张 captain 卡。后续 captain 与精英战权重会提高，因为附近编队将继续追踪这面仍然有效的旗。 | `causal_flag=exploit_enemy_order` |
| `run_event.option.seize_banner.result` | 结果 | 旗杆离开地面的瞬间，林中几道正在移动的影子同时停下，像是在等待持旗者发出下一道命令。旗布在你手中仍会自行转向，每次都比远处号角早一拍指明编队位置。你夺走了袭击者的指挥工具，却没有解除它对旧部队的召集，之后每次使用都可能同时暴露自己。 | `flag=stolen_banner`；`raid_threat +2` |
| `run_event.option.hide_banner.name` | 条件选项 | 隐藏旗帜 | B；`village_defense >= 3` |
| `run_event.option.hide_banner.lore` | 说明 | 用普通布包住旗面，从非巡逻路线把它运进钟楼地窖，再在防线后研究。你仍会获得 captain 卡和证言，且立即风险较低，但旗帜会在村庄内部持续寻找能够响应它的人。 | `causal_flag=preserve_evidence` |
| `run_event.option.hide_banner.result` | 结果 | 旗帜被三层布包裹，锁进钟楼地窖最深处，入口由民兵轮流记录。午夜前，包裹没有破损，旗杆却自行换了三次朝向，依次指向民兵名册、铁傀儡和头顶的钟。你保存了完整证据，也把一个仍在工作的敌方命令源带进了防线中心。 | `flag=hidden_banner`；`raid_threat +1`；`village_defense +1` |
| `run_event.echo.banner_at_crossroads.banner_burned` | 后续回响 | 没有统一旗帜后，几支袭击队在岔路上互相质疑对方的波次和队长身份，甚至为一张残缺军令短暂交战。阵形因此松散，但新的队长也开始尝试用更强硬的方式重新建立秩序。 | 后续战斗 |
| `run_event.echo.banner_at_crossroads.stolen_banner` | 后续回响 | 被夺走的旗帜仍在对看不见的编队发出集合信号，每当你改变方向，林线外就有脚步作出回应。没人知道赶来的单位会服从持旗者、旧队长，还是只把这面旗当作必须夺回的目标。 | `captain_funeral` / 混沌伏笔 |

### 7.2 `captain_funeral`

**事件映射：** `phase=banner_orders`；`source=settlement`；`testimony=captain_death_token`；新事件；在击败 `raid_banner_patrol` 或拥有 `stolen_banner` 后提高权重。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.captain_funeral.name` | 事件名称 | 队长的葬礼 | 打开事件 |
| `run_event.captain_funeral.opening` | 开场 | 村民把一名袭击队长的遗物整齐摆在钟下：断弩、染黑的臂章、旗杆尖和刻着波次编号的木牌。没有人愿意把这称为葬礼，但争论的声音比悼词更低。有人主张立刻焚毁全部信物，让民兵看到队长也会死亡；另一些人则认为，只要印章仍在发令，敌人就可能继续服从一个已经不存在的人。 | 默认 |
| `run_event.option.vr_bury_captain_tokens.name` | 选项 | 销毁队长信物 | A |
| `run_event.option.vr_bury_captain_tokens.lore` | 说明 | 在钟下公开焚毁臂章、印章和编号牌，用可见的死亡打破 captain 不可替代的威慑。民兵士气会提高，后续队长增援减少，但无法再利用这套身份系统欺骗敌军。 | `causal_flag=reject_enemy_order` |
| `run_event.option.vr_bury_captain_tokens.result` | 结果 | 臂章先卷曲，印章随后裂开，刻着波次的木牌最后才从中间烧断。围观村民开始还保持沉默，直到有人把断裂编号钉在自己的盾牌内侧，其他人才陆续照做。这个仪式没有让袭击消失，却让防线第一次相信旗帜背后的人同样会失败和死亡。 | `flag=captain_tokens_destroyed`；`village_defense +2` |
| `run_event.option.vr_forge_captain_survival.name` | 选项 | 伪造队长仍在 | B |
| `run_event.option.vr_forge_captain_survival.lore` | 说明 | 保留印章和臂章，以队长身份发出一份要求重新集结的假命令。下一场敌军会因等待而延迟，但后续旗帜与军令事件将更危险，因为伪造身份可能被某种异常继续使用。 | `causal_flag=deceive_raiders` |
| `run_event.option.vr_forge_captain_survival.result` | 结果 | 你故意在坐标中留下一处只有知情者能识别的错误，再用真正印章封好命令，钉到巡逻必经的路牌上。天黑前，两支队伍都绕开村庄前往错误集结点，同时派人寻找失踪队长。骗局已经生效，但那枚印章随后在无人触碰时又压出了一份相同军令。 | `flag=captain_survival_forged`；`raid_threat +1` |
| `run_event.echo.captain_funeral.captain_tokens_destroyed` | 后续回响 | 民兵仍把烧焦编号钉在盾牌内侧，每次看见新旗帜都会先摸一下那块断木。它不能提供数值上的护甲，却让所有人记得 captain 的秩序依赖具体信物，也就存在可以被摧毁的弱点。 | `divided_militia` |
| `run_event.echo.captain_funeral.captain_survival_forged` | 后续回响 | 新军令使用了与你伪造时完全相同的印章，连故意写错的坐标和缺失笔画也一并复制。它不像敌人识破了骗局，更像某种没有队长的命令系统把你的伪造当成了真实来源。 | `orders_from_no_captain` |

### 7.3 `banner_code`

**事件映射：** `phase=banner_orders`；`source=ritual`；`testimony=banner_code_sheet`；新事件；需要任一 banner flag 或 `outpost_manifest`。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.banner_code.name` | 事件名称 | 旗帜暗号 | 打开事件 |
| `run_event.banner_code.opening` | 开场 | 把缴获的几面残旗按封蜡颜色并排后，原本互不相连的白色纹路拼成了一张不完整的村庄图。图上没有道路和地形，只有钟楼、粮仓、铁傀儡以及七个不断重复的位置；每次交换两面旗，标记的波次也会随之改变。它既可能是一套行军暗号，也可能在用旗布模拟尚未发生的袭击。 | 默认 |
| `run_event.option.vr_decode_banner_code.name` | 选项 | 逐段解码 | A |
| `run_event.option.vr_decode_banner_code.lore` | 说明 | 保持原始线脚和旗帜次序，逐段比对封蜡、地图和巡逻口供。你会取得后续波次与 captain 编队情报并增加远古回响，但无法立即利用旗帜误导敌人。 | `causal_flag=study_anomaly` |
| `run_event.option.vr_decode_banner_code.result` | 结果 | 前六组纹路都能对应具体入口、队长颜色和抵达顺序，唯独第七组不指向村外，而是画在钟楼内部。更异常的是，只要把记录时间改为另一日，第七组就会成为第一组。你保存了完整排列和解码表，它将揭示军令、钟声与波次之间并非普通的先后关系。 | `flag=banner_code_decoded`；`ancient_echo +2` |
| `run_event.option.vr_rewrite_banner_code.name` | 选项 | 改写暗号 | B |
| `run_event.option.vr_rewrite_banner_code.lore` | 说明 | 拆线并重排白色纹路，把其中一支编队引向无法进入村庄的错误入口。下一次精英战会减少一组敌人，但原始暗号将被永久破坏。 | `causal_flag=deceive_raiders` |
| `run_event.option.vr_rewrite_banner_code.result` | 结果 | 改过的旗帜重新升起后，一队掠夺者立即脱离道路，按新纹路转向废弃沟渠。另一队却没有跟随，而是停在远处观察持旗者，仿佛它识别出了线脚中的人为错误。你成功分散了一部分兵力，也提醒了更聪明的 captain：自己的通信已经被敌人读懂。 | `flag=banner_code_rewritten`；`raid_threat -1` |
| `run_event.echo.banner_code.banner_code_decoded` | 后续回响 | 解码表证明第七个位置不是常规进攻路线，而像一条从钟腹内部向外逐步展开的道路。每当故事中的时间或旗帜顺序变化，这条路都会尝试提前到第一位。 | 混沌伏笔 |
| `run_event.echo.banner_code.banner_code_rewritten` | 后续回响 | 一支队伍迟迟没有抵达，因为它仍在地图边缘执行那条不存在的进攻路线。正式波次因此少了一组敌人，但远处持续的号角说明他们尚未意识到命令永远无法完成。 | Boss 波次修正 |

### 7.4 `ravager_tracks`

**事件映射：** `phase=banner_orders`；`source=conflict`；`testimony=ravager_shoe_mark`；新事件；`ravager` 只作预警，不在此事件直接成为常规奖励。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.ravager_tracks.name` | 事件名称 | 劫掠兽的足迹 | 打开事件 |
| `run_event.ravager_tracks.opening` | 开场 | 村外田埂被踩成连续深沟，粗木围栏不是被撞开，而是在相同高度从中间整齐折断。巨大的蹄印绕村一周，在每处窄门和转角前都停留过，随后返回北方；较小的靴印则一直走在旁边记录。敌人还没有投入真正的劫掠兽，但显然已经在测量哪一段墙、哪一条街和哪一波最适合让它冲入。 | 默认 |
| `run_event.option.vr_reinforce_ravager_route.name` | 选项 | 加固预定路线 | A |
| `run_event.option.vr_reinforce_ravager_route.lore` | 说明 | 根据蹄印停顿、围栏断口和街道宽度，把铁块、栅栏与废旧车轴集中到预测入口。末波劫掠兽的首次冲击会被削弱，但其他区域获得的材料更少。 | `causal_flag=fortify_settlement` |
| `run_event.option.vr_reinforce_ravager_route.result` | 结果 | 新墙由不同材料拼成，并不整齐，却让每根主柱都正对蹄印最深、最可能发力的位置。村民还在墙后留出第二道斜向缓冲区，避免首次撞击直接打开通往钟楼的直线。斥候把加固图画进末波记录，所有守卫都知道真正的考验不会出现在前六波。 | `flag=ravager_route_fortified`；`village_defense +2` |
| `run_event.option.vr_hunt_ravager_scouts.name` | 选项 | 追击驯兽斥候 | B |
| `run_event.option.vr_hunt_ravager_scouts.lore` | 说明 | 沿小型靴印追击负责测路、标墙和训练劫掠兽的编队。战斗胜利后末波护卫会减少，但主动出击也会提高袭击者对你的威胁判断。 | `causal_flag=pursue_raiders` |
| `run_event.option.vr_hunt_ravager_scouts.result` | 结果 | 最后一名斥候倒下时，测量工具和村庄墙体草图散落在泥地，所有薄弱点都被红线标出。林线后的咆哮没有靠近，只沿北侧缓慢移动，像失去引路者后无法确认哪条路线属于末波。你带走了蹄铁印模和路线图，正式战斗中它仍会出现，却不再拥有完整护送编队。 | `flag=ravager_scouts_defeated`；`raid_threat +1` |
| `run_event.echo.ravager_tracks.ravager_route_fortified` | 后续回响 | 最后一波的足音压过号角时，所有守卫都知道它会撞上哪堵墙，也知道第一道墙本来就不需要永远站立。真正的防线是墙后的斜角、退路和已经对准撞击点的单位。 | Boss 末波 |
| `run_event.echo.ravager_tracks.ravager_scouts_defeated` | 后续回响 | 劫掠兽最终仍随末波抵达，但身边少了负责测距、引路和维持冲锋方向的护卫。它的力量没有凭空消失，行动却更容易被道路和守卫重新引导。 | Boss 末波 |

### 7.5 `divided_militia`

**事件映射：** `phase=banner_orders`；`source=settlement`；`testimony=militia_roll`；新事件；拥有 `village_allied`、`militia_trained` 或 `village_guard` 时提高权重。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.divided_militia.name` | 事件名称 | 分裂的民兵 | 打开事件 |
| `run_event.divided_militia.opening` | 开场 | 临时民兵在钟下分成两圈，争执从守哪条街扩大到村庄究竟由房屋还是居民构成。一半人要求守住每间房，认为空屋会让袭击者长驱直入；另一半人坚持先护送老人和孩子离开，因为没有幸存者的胜利毫无意义。双方都握着同一份训练名册，也都认为对方的退让会让村庄更快崩溃。 | 默认 |
| `run_event.option.vr_assign_militia_rearguard.name` | 选项 | 编成撤离后卫 | A |
| `run_event.option.vr_assign_militia_rearguard.lore` | 说明 | 按训练表现把民兵编成小队，每队负责一条撤离巷道、一批村民和一个明确集合点。`village_evacuation` 权重及护送收益会提高，但房屋正面防守将更加薄弱。 | `causal_flag=protect_settlement` |
| `run_event.option.vr_assign_militia_rearguard.result` | 结果 | 训练名册被拆成小队，每页只保留一条巷道、几户需要带走的人和一名最后撤退的后卫。争执没有完全结束，却第一次变成了每个人都能执行的职责。钟响后，他们不会追逐看得见的敌人，而会确保名单上的人真正走过安全路线。 | `flag=militia_rearguard`；`village_defense +2` |
| `run_event.option.vr_hold_every_house.name` | 选项 | 分守每间房 | B |
| `run_event.option.vr_hold_every_house.lore` | 说明 | 把房屋、院墙和巷口改造成多个可以独立坚持的小据点。终局前几波会获得分散支援，但撤离路线更难统一，护送选择收益也会降低。 | `causal_flag=fortify_settlement` |
| `run_event.option.vr_hold_every_house.result` | 结果 | 每扇门都画上自己的防守记号，窗后堆好箭、石块和应急面包，邻近房屋约定不同的敲击回应。钟一响，这些据点不会再等待统一命令，而会各自阻挡经过的敌人。村庄因此更难被一次冲垮，也更难在局势恶化时迅速撤空。 | `flag=militia_house_defense`；`raid_threat +1` |
| `run_event.echo.divided_militia.militia_rearguard` | 后续回响 | 撤离队伍后方始终有人举着没有图案的盾，按名册逐户确认，没有因为远处战斗擅自离开路线。他们保护的不是某一栋建筑，而是村庄仍能在别处继续存在的可能。 | `village_evacuation` |
| `run_event.echo.divided_militia.militia_house_defense` | 后续回响 | 袭击开始前，村庄里先后响起几十道门闩落下、窗板合拢和盾牌靠墙的声音。即使钟楼命令中断，每间房也会按照自己的记号继续防守，直到约定的撤退信号真正出现。 | Boss 前 |

## 8. 第四幕：幻术渗透

### 8.1 `vex_in_the_belfry`

**事件映射：** `phase=illusion_infiltration`；`source=ritual`；`testimony=belfry_scratchings`；新事件；可作为 `evoker_vanguard` 精英战前置。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.vex_in_the_belfry.name` | 事件名称 | 钟楼里的恼鬼 | 打开事件 |
| `run_event.vex_in_the_belfry.opening` | 开场 | 钟楼门从内部反锁，门轴周围没有撬动痕迹，木墙后却不断传出铁器刮擦和短促笑声。每当有人靠近，钟摆就会逆着风开始摆动，墙缝里闪过一把尺寸与持有者极不相称的明亮铁剑。恼鬼没有立刻冲出，它们似乎在等待钟声，把这座本应发出警报的建筑改造成召唤和伏击的中心。 | 默认 |
| `run_event.option.vr_clear_belfry.name` | 选项 | 强攻钟楼 | A |
| `run_event.option.vr_clear_belfry.lore` | 说明 | 破门进入狭窄钟楼，触发以恼鬼为核心的精英遭遇。胜利后钟楼能在终局正常使用，后续飞行单位权重降低，但队伍必须承受近距离穿墙攻击。 | `causal_flag=destroy_ritual_guard` |
| `run_event.option.vr_clear_belfry.result` | 结果 | 最后一只恼鬼在钟腹旁消散，手中的铁剑落向木地板却没有发出任何撞击声，仿佛武器也只是仪式的一部分。清理灰尘后，铜钟内侧显出七组成排抓痕，每组都对应一次波次间隔。钟楼重新回到村庄手中，同时留下了恼鬼为何围绕钟声行动的直接证据。 | `flag=belfry_cleared`；`village_defense +2` |
| `run_event.option.vr_lure_vex_away.name` | 选项 | 用假钟声引开 | B |
| `run_event.option.vr_lure_vex_away.lore` | 说明 | 在远离村庄的树林布置铜片和绳索，制造与钟声相近的连续回响。你能避免眼前战斗并让钟楼暂时安静，但被引走的恼鬼可能在后续精英战重新出现。 | `causal_flag=deceive_raiders` |
| `run_event.option.vr_lure_vex_away.result` | 结果 | 第一声假钟响起时，墙缝中的铁剑反光同时转向树林；第三声后，数道灰白身影穿过墙体追了出去。真正的钟楼终于安静，却没有人立刻打开那扇仍从内部上锁的门。你解决了眼前的占领，却只是把一群仍受钟声驱使的敌人移到了无法持续观察的地方。 | `flag=vex_lured_away`；`raid_threat -1` |
| `run_event.echo.vex_in_the_belfry.belfry_cleared` | 后续回响 | 清理后的钟绳重新垂到广场，民兵可以在不开门的情况下发出统一警报。钟腹七组抓痕仍然存在，提醒所有人恼鬼不是偶然闯入，而是在提前排练整场袭击的节奏。 | `last_bell` |
| `run_event.echo.vex_in_the_belfry.vex_lured_away` | 后续回响 | 树林深处偶尔传来你布置的假钟声，紧接着便是铁剑穿过枝叶和树干的尖锐响动。被引走的恼鬼还在追逐一个不存在的钟楼，也可能在任何一次真正钟声响起时重新找到方向。 | 后续精英战 |

### 8.2 `illusioned_well`

**事件映射：** `phase=illusion_infiltration`；`source=ritual`；`testimony=well_reflection`；新事件；只轻触 `wild_corruption`。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.illusioned_well.name` | 事件名称 | 井中的第二个村庄 | 打开事件 |
| `run_event.illusioned_well.opening` | 开场 | 水井没有映出围在井边的人，而是映出同一座村庄的另一种状态：所有门都向外敞开，钟被倒扣在广场，静止的袭击者沿街站成七排。倒影里的天空比现实晚一个时辰，水中村民却在重复你们尚未做出的动作。有人认为这是侦察未来的机会，也有人担心每一次观看都在帮助那个村庄取代现实。 | 默认 |
| `run_event.option.vr_break_well_illusion.name` | 选项 | 打碎水面幻象 | A |
| `run_event.option.vr_break_well_illusion.lore` | 说明 | 用石块、木板和封蜡彻底封井，打断水面作为幻术焦点的作用。后续幻术师权重会降低，但村庄在袭击准备期间失去最方便的水源。 | `causal_flag=seal_anomaly` |
| `run_event.option.vr_break_well_illusion.result` | 结果 | 第一块石头落下时，倒影中的街道先碎成波纹，现实水面过了片刻才真正晃动。井口封死前，底部传来一声极远的钟响，倒扣的水中铜钟也像从另一侧被人扶正。你切断了持续观察的窗口，却无法确认被封住的是一个幻象、一个预告，还是另一座同样在看向这里的村庄。 | `flag=well_illusion_broken`；`ancient_echo -1` |
| `run_event.option.vr_enter_well_reflection.name` | 选项 | 观察另一座村庄 | B |
| `run_event.option.vr_enter_well_reflection.lore` | 说明 | 让水面保持稳定，逐排记录倒影中队长、幻术师和防线的位置。你会获得远古回响与波次情报，但主动注视会提高幻术伏击和轻度环境腐化的风险。 | `causal_flag=study_anomaly` |
| `run_event.option.vr_enter_well_reflection.result` | 结果 | 你从第一排数到第七排，把每面旗帜、每条空街和倒扣铜钟的位置都画进记录。就在笔尖标下最后一个空位时，水中的一名村民停止重复现实动作，抬头准确看向井外的你，并在水面内侧写下当天并不存在的日期。观察提供了完整波次证据，也让另一侧确认有人正在回应。 | `flag=well_reflection_studied`；`ancient_echo +2`；`wild_corruption +1` |
| `run_event.echo.illusioned_well.well_illusion_broken` | 后续回响 | 封井石缝里仍偶尔透出移动水光，却再也无法拼成完整街道或清晰人影。村民取水更加困难，但至少没有人会在低头时看见自己提前经历一次失败。 | 后续村庄事件 |
| `run_event.echo.illusioned_well.well_reflection_studied` | 后续回响 | 你已经在井水中完整看过一次七波袭击，记得每面旗帜倒下的位置和最后一个空位。真正危险的不是那幅景象可能属于未来，而是后来发生的细节开始逐项与记录吻合。 | `false_victory` / 混沌事件 |

### 8.3 `evoker_ritual`

**事件映射：** `phase=illusion_infiltration`；`source=ritual`；保留现有运行时 ID；深度 5+；现有三个选项分别产出不同证言。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.evoker_ritual.name` | 事件名称 | 唤魔者仪式 | 打开事件 |
| `run_event.evoker_ritual.opening` | 开场 | 林中空地竖着七面朝内的灾厄旗帜，每一面下面都摆着来自村庄的物件：麦粒、门栓、铁片和写过名字的纸。唤魔者没有召唤尖牙，而是让旗帜依次复述村庄钟声，使同一段回响在不同位置出现。法阵边缘站着一个始终无法与自己影子重合的人，它似乎在记录哪种钟声最容易让守卫忘记目标。 | 默认 |
| `run_event.evoker_ritual.opening.hollow_core_studied` | 条件开场 | 法阵中央嵌着一块与铁傀儡空腔完全吻合的铁块，表面没有拆卸痕迹，也无法确认它何时离开村庄。每当旗帜复述一次钟声，铁块就向内凹陷一点，像正在学习如何变成那个从未存在过的核心缺口。 | `flag=hollow_core_studied` |
| `run_event.option.disrupt_ritual.name` | 选项 | 打断仪式 | A |
| `run_event.option.disrupt_ritual.lore` | 说明 | 同时破坏旗帜朝向、法阵焦点和用于复述钟声的村庄物件。你会获得金币与下一战优势，并降低幻术混入，但只能保存被打断后的残缺证言。 | `causal_flag=seal_anomaly`；`testimony=broken_focus` |
| `run_event.option.disrupt_ritual.result` | 结果 | 前几面旗帜倒下时仍在重复不同钟声，直到中央焦点被破坏，所有回响才在同一瞬间停止。那个不与影子重合的人从空地边缘消失，只留下一道指向村庄的影子和半页未完成公式。你终止了仪式的当前结果，却无法知道它已经把多少错误钟声送进后续波次。 | `flag=ritual_disrupted`；`village_defense +1`；`ancient_echo -1` |
| `run_event.option.study_ritual.name` | 选项 | 研究幻术 | B |
| `run_event.option.study_ritual.lore` | 说明 | 保持法阵运转，记录旗帜次序、影子偏移和钟声分配方式，并获得一张 `illusioner` 卡。远古回响及幻术精英权重会提高，因为你允许仪式完成更多步骤。 | `causal_flag=study_anomaly`；`testimony=illusion_formula` |
| `run_event.option.study_ritual.result` | 结果 | 你抄下的并不是一句咒语，而是一套让不同目标听见不同钟声、看见不同波次的排列方法。公式把旗帜当作位置，把村民名字当作接收者，最后一行则要求观察者也被写入阵列。带走记录时，你已经能识别幻术师的手法，却不能确定自己听到的离场钟声是否真实。 | `flag=learned_illusion`；`ancient_echo +2`；`raid_threat +1` |
| `run_event.option.seize_codex.name` | 条件选项 | 夺取灾厄法典 | B；`raid_threat >= 4` |
| `run_event.option.seize_codex.lore` | 说明 | 趁法阵运转时夺取记录全部排列、队长印章和仪式结果的完整灾厄法典，并获得 `evoker_captain`。下一战会承受额外压力，因为守护法典的编队会立即追击。 | `causal_flag=seize_forbidden_text`；`testimony=ritual_codex` |
| `run_event.option.seize_codex.result` | 结果 | 法典封面没有标题，只有一面会随持有者转向的白色小旗，书页也不按固定顺序装订。每次翻到同一页，记录的波次和村民名字都会改变，唯有末页始终留出一个队长位置。你夺走了最完整的证据，也让袭击者把回收法典和消灭持有者列为同一优先命令。 | `flag=seized_codex`；`ancient_echo +2`；`raid_threat +2` |
| `run_event.echo.evoker_ritual.ritual_disrupted` | 后续回响 | 幻术焦点被破坏后，袭击者不得不用真正的号角和可见旗帜重新集结，编队间的延迟因此变得可以观察。残缺公式仍证明他们曾试图让村庄在开战前听见彼此不同的命令。 | 后续战斗 |
| `run_event.echo.evoker_ritual.learned_illusion` | 后续回响 | 当同一时刻传来两次钟声时，你已经能从回声方向、影子偏移和旗帜反应判断其中一次只存在于特定目标耳中。知道幻术原理不能自动解除它，却能阻止整个村庄同时相信错误的那一声。 | 混沌/终局回响 |

### 8.4 `names_in_smoke`

**事件映射：** `phase=illusion_infiltration`；`source=settlement`；`testimony=smoke_name_list`；新事件；`refugees_sheltered` 或 `farmers_rescued` 时提高权重。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.names_in_smoke.name` | 事件名称 | 烟里的名字 | 打开事件 |
| `run_event.names_in_smoke.opening` | 开场 | 傍晚的炊烟没有随风散去，而是在屋顶上方逐笔拼成一串村民名字，排列顺序与任何现存名册都不同。每当有人读出其中一个，纸上对应墨迹便会变淡，远处还会多出一道朝林线移动的人影。村民不敢继续点名，却也不能任由失踪者被某种仪式从记录中逐渐抹去。 | 默认 |
| `run_event.names_in_smoke.opening.refugees_sheltered` | 条件开场 | 烟中第一个形成的名字，正是临时难民名册上那行无人承认写过、墨迹始终未干的字。被安置的难民都能当面应答，这意味着烟里正在点名的可能不是他们，而是借他们身份进入村庄的另一个存在。 | `flag=refugees_sheltered` |
| `run_event.option.vr_call_names_aloud.name` | 选项 | 逐一应答名字 | A |
| `run_event.option.vr_call_names_aloud.lore` | 说明 | 按烟中文字逐一呼名，要求仍在村中的本人亲自应答，并由邻居确认住址与旧交易。这样能识别失踪者和幻象，提高撤离事件质量，但也可能让仪式听见更多真实名字。 | `causal_flag=preserve_identity` |
| `run_event.option.vr_call_names_aloud.result` | 结果 | 大多数名字都从屋内、围墙或粮仓得到本人回应，每次真实应答都会让烟中字迹短暂散开。没有回应的几个人被单独写入撤离名册，旁边注明最后出现地点和认识他们的人。仪式没能直接抹去这些身份，村庄也第一次拥有一份区分失踪、死亡与幻象的可靠记录。 | `flag=missing_villagers_identified`；`village_defense +2` |
| `run_event.option.vr_follow_smoke_names.name` | 选项 | 追随消散的烟 | B |
| `run_event.option.vr_follow_smoke_names.lore` | 说明 | 不继续点名，而是沿最低的一缕烟追查施术者、旗帜或法阵焦点。你可能触发仪式战，也会获得更直接的幻术证据与远古回响。 | `causal_flag=pursue_ritual_source` |
| `run_event.option.vr_follow_smoke_names.result` | 结果 | 烟迹越过屋顶和麦田，最终钻进林间一面卷起的灾厄旗帜。展开旗布后，内侧写着失踪者尚未经历的死法，文字还会随着村中选择不断改写。你没有确认所有人的现状，却找到了把姓名变成袭击预测的仪式载体。 | `flag=smoke_source_found`；`ancient_echo +2` |
| `run_event.echo.names_in_smoke.missing_villagers_identified` | 后续回响 | 撤离名册不再只是一串需要划掉的姓名：每个被叫到的人必须亲自回答，无法回答者则由两名认识他的人确认最后位置。即使幻术再次改写文字，村庄也保留了一套不依赖单页墨迹的身份记录。 | `village_evacuation` |
| `run_event.echo.names_in_smoke.smoke_source_found` | 后续回响 | 旗帜内侧的死法仍在变化，有些因你加强防线而被划去，有些又出现在尚未发生的波次后。它记录的不是既定死亡，而是在不断尝试把各种可能结果写成命令。 | 混沌事件 |

### 8.5 `false_victory`

**事件映射：** `phase=illusion_infiltration`；`source=conflict`；`testimony=premature_victory_report`；新事件；优先出现在一场 Village Raid 精英战之后。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.false_victory.name` | 事件名称 | 过早的胜利 | 打开事件 |
| `run_event.false_victory.opening` | 开场 | 一场精英战后，敌方号角突然全部停止，林中的旗帜也从近到远一面接一面倒下。村民开始走出掩体，甚至有人把面包和火把搬到广场准备庆祝；但战场上的尸体没有影子，缴获的弩没有弦，伤口也没有流血。胜利可能只是幻术师为下一次伏击准备的开门信号。 | 默认 |
| `run_event.option.vr_shatter_false_victory.name` | 选项 | 揭穿假胜利 | A |
| `run_event.option.vr_shatter_false_victory.lore` | 说明 | 立即连续敲钟，要求所有人检查影子、武器和伤口后返回岗位。这样能避免伏击并记录幻术师的撤退模式，但会打断村民刚刚形成的士气。 | `causal_flag=expose_deception` |
| `run_event.option.vr_shatter_false_victory.result` | 结果 | 第一声钟让人群停下，第二声钟后，尸体、无弦弩和倒下旗帜同时褪成灰色薄雾。真正的号角仍在更远处继续集结，几道不重合的影子则沿雾气撤向林线。庆祝被迫结束，却没有任何人因为假胜利打开防线；村民也学会了先验证战场，再相信沉默。 | `flag=false_victory_exposed`；`village_defense +1` |
| `run_event.option.vr_exploit_false_retreat.name` | 选项 | 假装相信撤退 | B |
| `run_event.option.vr_exploit_false_retreat.lore` | 说明 | 假装相信敌人已经撤退，让村庄照常点灯和摆出宴席，真正守卫则在无光处布置反伏击。下一次精英战会更危险，但成功后获得更高收益。 | `causal_flag=deceive_raiders` |
| `run_event.option.vr_exploit_false_retreat.result` | 结果 | 广场火把按庆祝方式点亮，空桌摆上最少量食物，门窗故意留出足够明显的缝隙。真正的守卫全部躲在没有灯的屋后，彼此只用训练过的敲击传令。幻术师以为村庄正在放下武器，而村民第一次把自己的日常生活也变成了一场有意识的诱饵。 | `flag=false_retreat_exploited`；`raid_threat +1` |
| `run_event.echo.false_victory.false_victory_exposed` | 后续回响 | 此后每当敌方突然沉默，村民都会先检查尸体是否有影子、弩是否有弦、伤口是否真实，再决定是否离开岗位。胜利不再由号角停止来证明，而由所有仍能回应钟声的人共同确认。 | 后续战斗 |
| `run_event.echo.false_victory.false_retreat_exploited` | 后续回响 | 幻术师躲在林线后等待庆祝变成混乱，村民则藏在暗处等待它为了确认成果而现身。双方都认为自己掌握了下一步，区别只在于谁先把假象当成已经完成的事实。 | 下一次精英战 |

## 9. 第五幕：最后准备

### 9.1 `village_evacuation`

**事件映射：** `phase=final_preparation`；`source=settlement`；`testimony=evacuation_register`；保留现有运行时 ID；深度 7+。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.village_evacuation.name` | 事件名称 | 村民撤离 | 打开事件 |
| `run_event.village_evacuation.opening` | 开场 | 斥候确认主力将在天亮前抵达，林线后的火把已经多到无法继续按巡逻队计数。钟下摊着三份互相排斥的方案：护送居民离开，把每间房变成独立据点，或留下空屋和火光把敌人引入预设街道。无论选择哪一种，村庄都必须在袭击开始前决定自己要保护的是居民、土地，还是一次能够反击的机会。 | 默认 |
| `run_event.village_evacuation.opening.cartographer_freed` | 条件开场 | 被救出的制图师展开那条只供撤离的窄路，逐段标出遮蔽物、集合点和无法让货车或劫掠兽通过的弯角。它绕开了敌方地图上的全部旗帜观察点，却只能容许一支队伍单向通过，一旦中途回头就会堵住所有后来者。 | `flag=cartographer_freed` |
| `run_event.option.escort_villagers.name` | 选项 | 护送村民撤离 | A |
| `run_event.option.escort_villagers.lore` | 说明 | 按撤离名册分批护送居民、伤员和必要口粮离开，只留下足够操作防线的人。你会获得面包与下一战优势，终局中的村民风险降低，但可用民兵支援也明显减少。 | `causal_flag=protect_settlement` |
| `run_event.option.escort_villagers.result` | 结果 | 撤离队没有点火把，每到岔路只由制图师短暂揭开遮布确认方向，后卫则逐个核对烟中名单和难民名册。最后一个孩子离开前回头看了一眼仍未敲响的钟，随后窄路重新被树枝遮住。村庄变得安静而空旷，之后每一处被守住的建筑都不再以居民生命作为代价。 | `flag=villagers_evacuated`；`village_defense +2` |
| `run_event.option.fortify_village.name` | 选项 | 固守村庄 | B |
| `run_event.option.fortify_village.lore` | 说明 | 让居民退入经过加固的核心区域，拆取门板、车轮和铁材完善多层防线。你会获得面包、金币及完整民兵支援，但公开固守会提高敌方威胁和终局伤亡风险。 | `causal_flag=fortify_settlement` |
| `run_event.option.fortify_village.result` | 结果 | 通往广场的道路被缩成数个窄口，外侧房门拆去加固钟楼和墙角，粮食则按波次分到不同据点。争论撤离的人不再发言，因为所有可用时间都被投入修墙、搬运和登记伤员位置。村庄保留了最多的即时战力，也把居民、房屋和终局成败绑在了同一条防线上。 | `flag=village_fortified`；`village_defense +1`；`raid_threat +1` |
| `run_event.option.lure_raiders.name` | 条件选项 | 诱敌入村 | B；`raid_threat >= 4` |
| `run_event.option.lure_raiders.lore` | 说明 | 先疏散大部分居民，再利用缴获军令、敌方货车、TNT 和灯火制造仍在固守的假象。前几波会被引入更集中、更危险的预设街道，你也会获得额外金币与爆炸物。 | `causal_flag=exploit_enemy_order` |
| `run_event.option.lure_raiders.result` | 结果 | 屋内只留下点燃的炉火、半开的箱子和从窗边经过的人形假影，缴获货车则停在最显眼的街口。真正守卫藏在钟声难以直接传到的侧巷，以预先约定的火光和引线确认时机。村庄表面像是仓促放弃防守，实际上每一条看似开放的道路都在把敌人送向同一处交叉火力。 | `flag=lured_raiders`；`raid_threat +2` |
| `run_event.echo.village_evacuation.villagers_evacuated` | 后续回响 | 袭击者进入街道时，窗后没有惊慌的人影，也没有能够被挟持来动摇守卫的居民。空村庄失去了许多即时支援，却让每个留下的人都能只考虑如何结束战斗。 | Boss 前 |
| `run_event.echo.village_evacuation.village_fortified` | 后续回响 | 每条巷口都有人守，每扇门后都准备了替补和撤退路线，每一声钟也都能得到不同据点回应。村庄把全部人口和资源押在防线上，任何局部失守都会立刻影响真实居民。 | Boss 前 |
| `run_event.echo.village_evacuation.lured_raiders` | 后续回响 | 第一批袭击者看见敞开的门、敌方货车和屋内假火光，便按军令加速进入预设街道。等他们发现窗后没有居民时，退路已经被后来者堵住，引线也从两侧同时点燃。 | Boss 第 1 波 |

### 9.2 `night_before_raid`

**事件映射：** `phase=final_preparation`；`source=settlement`；`testimony=night_watch_log`；新事件；Boss 前固定候选之一。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.night_before_raid.name` | 事件名称 | 袭击前夜 | 打开事件 |
| `run_event.night_before_raid.opening` | 开场 | 入夜后，村庄附近听不见任何动物叫声，连拴在屋后的牲畜也始终望着北面。守夜人每隔一刻就在木板上刻一道线，林中火把也按相同间隔多出一列，说明敌人正在有纪律地集结而非休息。守卫已经连续准备数日，最后几个时辰究竟用来恢复体力还是换取更多情报，将直接决定他们如何迎接第一声号角。 | 默认 |
| `run_event.option.vr_rest_before_raid.name` | 选项 | 轮流休息 | A |
| `run_event.option.vr_rest_before_raid.lore` | 说明 | 按小队安排轮换休息，停止一切非必要外出，让医者处理伤口并重新分配食物。玩家状态和前两波会更稳定，但你放弃最后一次确认敌方编队的机会。 | `causal_flag=preserve_defenders` |
| `run_event.option.vr_rest_before_raid.result` | 结果 | 没有人真正睡熟，远处每一次号角都会让屋内的人同时睁眼，但至少每名守卫都在钟响前闭过一次眼、吃过一口热食。医者重新包扎旧伤，队长核对替补位置，守夜记录则停在最后一次已确认的火把数量。你用未知换取了体力，让第一波到来时防线不必靠疲惫的人硬撑。 | `flag=defenders_rested`；`village_defense +1` |
| `run_event.option.vr_night_recon.name` | 选项 | 夜间侦察 | B |
| `run_event.option.vr_night_recon.lore` | 说明 | 趁最后的黑暗绕过林线，记录旗帜颜色、队长位置和前几波编队。Boss 开场会显示更多波次信息，但玩家因整夜行动以较低状态入场。 | `causal_flag=pursue_raiders` |
| `run_event.option.vr_night_recon.result` | 结果 | 你从不同方向确认了六支队伍和六面能够对应军令的旗帜，甚至记下弩手与卫道士的轮换顺序。第七处集结地没有火把、命令声或清晰身影，只从黑暗里传出反复试探地面的沉重足音。侦察记录补全了前六波，却让末页那块空白比任何已知敌人都更具体。 | `flag=night_recon_completed`；`raid_threat +1` |
| `run_event.echo.night_before_raid.defenders_rested` | 后续回响 | 第一声钟响起前，轮换休息的小队已经自行醒来，按昨夜确认的位置完成交接。没有人精力充沛，但也没有人因为连续守夜在第一波到来时才匆忙寻找武器。 | Boss 开场 |
| `run_event.echo.night_before_raid.night_recon_completed` | 后续回响 | 前六波的旗帜、单位和抵达顺序都与你夜里记下的情报一致，BossBar 上的预告因此不再只是猜测。正因如此，第七波没有文字、只有足音的空白显得更加无法忽视。 | Boss 波次 UI |

### 9.3 `granary_last_ration`

**事件映射：** `phase=final_preparation`；`source=settlement`；`testimony=last_ration_mark`；新事件；仅在玩家生命、压力或牌组状态明显落后时作为补偿节点插入。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.granary_last_ration.name` | 事件名称 | 粮仓最后一餐 | 打开事件 |
| `run_event.granary_last_ration.opening` | 开场 | 粮仓管理员把最后几块能够直接食用的面包摆在空木箱上，旁边是撤离名册和前线守卫名单。账本规定这些粮食应随居民离开，但负责第一道防线的人已经两餐没有得到完整补给；如果他们撑不过开场，账本也不会再有人翻开。这个补偿节点不会凭空创造资源，只要求玩家决定谁承担匮乏。 | 默认 |
| `run_event.granary_last_ration.opening.harvest_recovered` | 条件开场 | 桌上的面包来自你亲自追回的那批收成，袋口仍有敌方封蜡被刮去的痕迹。管理员没有提出建议，只把那页提前记录“袭击后口粮”的账本翻到正面，让你决定当初抢回这些麦子究竟要保住哪一批人。 | `flag=harvest_recovered` |
| `run_event.option.vr_feed_defenders.name` | 选项 | 分给守卫 | A |
| `run_event.option.vr_feed_defenders.lore` | 说明 | 把最后口粮切分给玩家和前线守卫，获得恢复及前两波防御补偿。这个选择不会产生金币，也会减少撤离者能够带走的储备。 | `causal_flag=preserve_defenders` |
| `run_event.option.vr_feed_defenders.result` | 结果 | 面包被切得很薄，按站位而非身份逐片分发，仍足以让每名守卫在开战前吃到一口。管理员把减少的份额如实记入撤离账本，没有把这次选择伪装成没有代价的英雄行为。前线获得了撑过开场的体力，离开村庄的人则必须更快找到下一处补给。 | `flag=defenders_fed`；`village_defense +1` |
| `run_event.option.vr_save_evacuated_rations.name` | 选项 | 留给撤离者 | B |
| `run_event.option.vr_save_evacuated_rations.lore` | 说明 | 不取得任何即时恢复，把面包与种子完整留给撤离队。若终局获胜，故事结算和村庄存续结果会提高；若失败，这批粮食仍能帮助幸存者继续前进。 | `causal_flag=protect_settlement` |
| `run_event.option.vr_save_evacuated_rations.result` | 结果 | 木箱重新清点、封蜡并写上接收者姓名，随后被送上最后一辆离村的车。前线守卫看着补给离开，没有人假装这个选择会让接下来的战斗更容易。你保留的不是一次战斗优势，而是无论村庄是否守住，都有人能带着粮食和种子重新开始的底线。 | `flag=evacuee_rations_saved`；`village_defense +2` |
| `run_event.echo.granary_last_ration.defenders_fed` | 后续回响 | 前线守卫刚咽下最后一口面包，第一支弩箭便越过围墙钉进空木箱。他们没有因此变得无敌，只是不必在最初几波同时对抗饥饿、疲惫和敌军。 | Boss 开场 |
| `run_event.echo.granary_last_ration.evacuee_rations_saved` | 后续回响 | 即使钟楼最终失守，撤离者仍带着足够走到下一座村庄的粮食、种子和完整账本。这份储备不能改写战斗结果，却能阻止一次失败变成所有幸存者此后的长期饥荒。 | 结局文本 |

### 9.4 `last_bell`

**事件映射：** `phase=final_preparation`；`source=ritual`；`testimony=last_bell_vow`；新事件；Boss 前收束。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.last_bell.name` | 事件名称 | 最后一声钟 | 打开事件 |
| `run_event.last_bell.opening` | 开场 | 袭击号角已在林线外连续响起，村庄的钟却保持沉默，所有守卫都在等最后一个统一信号。村民把钟绳交到你手里：现在敲响，可以让全部据点按计划上墙，也会让七支编队同时确认目标；继续等待，则能把第一批敌人放进射程，却要求前线在没有公开命令的情况下承受压力。 | 默认 |
| `run_event.last_bell.opening.belfry_cleared` | 条件开场 | 钟楼已经清理干净，门锁、绳索和钟锤都能正常使用，只有恼鬼留下的七组抓痕仍绕着钟腹。它们与波次间隔一一对应，仿佛这口钟在你接过绳索前已经排练过七次不同的开战方式。 | `flag=belfry_cleared` |
| `run_event.option.vr_ring_bell_early.name` | 选项 | 提前敲钟 | A |
| `run_event.option.vr_ring_bell_early.lore` | 说明 | 在敌军进入村界前敲响完整警报，让所有民兵、支援和据点按训练同时就位。前几波会更稳定，但敌方旗帜也会立刻确认村庄及钟楼位置。 | `causal_flag=rally_settlement` |
| `run_event.option.vr_ring_bell_early.result` | 结果 | 第一记钟声越过屋顶时，所有门按训练同时打开，民兵、铁傀儡和后卫各自进入名册规定的位置。第二记钟声抵达林线，远处七面旗帜也几乎同时转向村庄，原本尚在调整的队伍开始加速。你用明确目标换来了完整准备，让双方都不再需要猜测战斗何时真正开始。 | `flag=bell_rung_early`；`village_defense +2`；`raid_threat +1` |
| `run_event.option.vr_hold_last_bell.name` | 选项 | 延迟敲钟 | B |
| `run_event.option.vr_hold_last_bell.lore` | 说明 | 保持钟楼沉默，让第一批敌人相信村庄尚未完成准备，等他们进入预设街道或射程后再发出信号。第一波更危险，随后防线会获得反击与位置优势。 | `causal_flag=deceive_raiders` |
| `run_event.option.vr_hold_last_bell.result` | 结果 | 前线只能靠屋后敲击和手势维持纪律，直到第一批脚步真正越过预设标记，你才拉下钟绳。钟声从敌人背后落下，暗处门窗同时打开，埋伏沿街道两侧合拢。第一波已经深入防线，但从这一刻起，袭击者再也无法把钟声简单理解成村民刚刚发现危险。 | `flag=bell_held_until_contact`；`raid_threat +1` |
| `run_event.echo.last_bell.bell_rung_early` | 后续回响 | 每一波开始前，钟都会先响一次，让守卫完成轮换，也让敌方队长确认下一次进攻已经被看见。稳定的节奏减少了混乱，却不给任何一方留下误判开战时机的空间。 | Boss 波次 |
| `run_event.echo.last_bell.bell_held_until_contact` | 后续回响 | 袭击者无法再确定下一次钟声代表发现敌人、启动陷阱还是故意诱导。每一波进入街道前都会短暂犹豫，而守卫也必须承受延迟命令带来的更高执行压力。 | Boss 波次 |

### 9.5 `seven_wave_orders`

**事件映射：** `phase=final_preparation`；`source=conflict`；`testimony=seventh_wave_order`；新事件；Boss 门事件，只在七波袭击前出现一次。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.seven_wave_orders.name` | 事件名称 | 七波军令 | 打开事件 |
| `run_event.seven_wave_orders.opening` | 开场 | 来自斥候、货车、旗帜和仪式现场的军令残页终于能够拼成完整顺序。前六页写明队长、兵种、路线与抵达时间，第七页没有文字，只有一枚压透纸背的巨大蹄印；所有页脚却都要求编队等待村庄钟声，而不是己方号角。有人已经把这场防守、村庄的反应和敌军七次投入写进同一套计划。 | 默认 |
| `run_event.seven_wave_orders.opening.bell_pattern_recorded` | 条件开场 | 把第七页放到无人敲响之钟的拓片旁，纸上弧线与钟腹最后一道划痕完全一致，连起点方向都指向地下。那道划痕不是袭击发生后的损伤，而像军令在更早的时候就记录了末波等待的信号。 | `flag=bell_pattern_recorded` |
| `run_event.option.vr_publish_wave_orders.name` | 选项 | 公布完整军令 | A |
| `run_event.option.vr_publish_wave_orders.lore` | 说明 | 把前六页编队和末页蹄印公开给所有守卫，并抄到盾牌与波次板上。BossBar 将持续显示下一波主要敌人，防线获得稳定信息收益，但敌方顺序不会因此改变。 | `causal_flag=share_evidence` |
| `run_event.option.vr_publish_wave_orders.result` | 结果 | 军令按实际波次拆分，被抄在每面盾牌背后、钟楼木板和各据点的轮换表上。没有人能够为最后一页补上兵种名称，于是那枚所有人都认得的蹄印被原样保留。公开情报没有削弱敌军，却让每名守卫知道当前承受的是第几波、下一次需要为谁让出位置。 | `flag=wave_orders_published`；`village_defense +2` |
| `run_event.option.vr_alter_seventh_order.name` | 选项 | 篡改第七页 | B |
| `run_event.option.vr_alter_seventh_order.lore` | 说明 | 使用缴获印章伪造末波集结坐标，让部分护卫提前转向错误入口。前六波保持不变，末波护卫减少；混沌激活时，这次改写可能反过来产生波次次序异常。 | `causal_flag=deceive_raiders` |
| `run_event.option.vr_alter_seventh_order.result` | 结果 | 新坐标写入第七页并盖章后，纸上原本压透背面的蹄印缓慢向旁边挪了一格，仿佛它读懂了修改并正在选择新的撞击路线。前六页没有任何变化，说明骗局只会在末波生效。你成功改写了战术位置，也证明这份军令并非完全被动的记录。 | `flag=seventh_order_altered`；`ancient_echo +1` |
| `run_event.echo.seven_wave_orders.wave_orders_published` | 后续回响 | 没有一波完全出乎预料：旗帜颜色、主要单位和队长位置都与公开军令一致。真正的压力来自每一波都比纸面描述更近、更快，而且守卫必须在知道危险名称的情况下仍然站住。 | Boss 过程 |
| `run_event.echo.seven_wave_orders.seventh_order_altered` | 后续回响 | 第七波没有因军令被篡改而消失，巨大的足音仍按末页时间抵达。区别在于它先撞上的不是村庄正门，而是那个被伪造为集结点、已经提前加固或放空的位置。 | Boss 末波 |

## 10. 混沌幕：次序破裂

以下事件仅在 `chaos_world_active=true` 后进入动态事件池。它们承担混沌研究缺口，但仍限定在 Village Raid 的叙事边界内。

共同规则：

- 混沌事件不能直接解释相变公式，也不能替代死海古卷。
- 每个事件至少提供一项主题内证言，并明确对应 `settlement`、`conflict` 或 `ritual`。
- 动态路线缺少某类来源、因果选择、证言或 `ancient_echo` 时，优先插入能补足缺口的事件。
- `seventh_wave_first` 只生成末波次序的投影试炼，不提前投放真实 `ravager`，不会绕过正式七波 Boss。

### 10.1 `banner_that_remembers`

**事件映射：** `phase=chaos_intrusion`；`source=ritual`；`testimony=remembering_banner`；需要任一 banner flag。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.banner_that_remembers.name` | 事件名称 | 记得上一任主人的旗帜 | 打开事件 |
| `run_event.banner_that_remembers.opening` | 开场 | 那面本应被烧毁、夺走或锁入地窖的灾厄旗帜重新出现在最初的三岔路口，连线脚、破损和泥点都与记忆中的状态一致。它不再随风转向，而是缓慢指向已经死亡或从未出现的队长位置，每次停下，林中都会有一支不存在于军令的编队回应。旗帜似乎记住的不是某个持有者，而是一条拒绝承认结果已经改变的命令。 | 默认；开场按既有 banner flag 替换首个动词 |
| `run_event.banner_that_remembers.opening.banner_burned` | 条件开场 | 你亲手烧毁的旗帜完好无损地立在原来的灰堆中央，灰烬仍保留当时火焰蔓延的形状，旗布却没有焦痕或烟味。更异常的是，白色纹路正在重复燃烧前最后一次转向，仿佛那场破坏只发生在周围世界，从未发生在旗帜自身。 | `flag=banner_burned` |
| `run_event.banner_that_remembers.opening.stolen_banner` | 条件开场 | 你夺走的旗帜仍被完整保存在手中或仓库，路口却立着另一面从线脚到封蜡都完全相同的旗。两面旗帜不受风向影响，同时指向彼此，附近脚印也在两个位置之间反复出现，像编队无法判断哪一个才是原本的命令源。 | `flag=stolen_banner` |
| `run_event.option.vr_cut_memory_threads.name` | 选项 | 割断旧线脚 | A |
| `run_event.option.vr_cut_memory_threads.lore` | 说明 | 对照最初记录，从旧破损、补线和封蜡处逐层拆开旗布，尝试切断它保存军令的物理顺序。这样能够封闭异常并减少响应编队，但会破坏最完整的混沌样本。 | `causal_flag=seal_anomaly` |
| `run_event.option.vr_cut_memory_threads.result` | 结果 | 每割断一道与旧记录吻合的线脚，林中就少一声回应号角，一串朝路口延伸的脚印也会从末端开始消失。最后一针断开后，白色纹路失去方向，旗布第一次只随真实风向摆动。你保留了拆线次序和残余纤维，证明某些命令能把因果保存在物件结构中，也证明这种记忆可以被逐层解除。 | `flag=banner_memory_severed`；`ancient_echo +1` |
| `run_event.option.vr_follow_remembered_order.name` | 选项 | 执行被记住的命令 | B |
| `run_event.option.vr_follow_remembered_order.lore` | 说明 | 不改变旗帜结构，让它继续指路，追踪一支在正常军令、地图和侦察记录中都不存在的编队。你将触发混沌试炼并取得更完整证言，也可能被写入其命令链。 | `causal_flag=study_anomaly` |
| `run_event.option.vr_follow_remembered_order.result` | 结果 | 旗帜带你连续穿过三次地形、路牌和脚印完全相同的路口，每次只有太阳位置稍微后退。第四次，路边站着一支没有队长却维持相邻增益阵形的巡逻队，他们的军令把你的到达写在命令发出之前。试炼结束后，旗帜回到手中，而记录里多出一段属于你脚步的行军节奏。 | `flag=remembered_order_followed`；`ancient_echo +2` |
| `run_event.echo.banner_that_remembers.banner_memory_severed` | 后续回响 | 失去线脚记忆的旗帜仍会被风吹动，也仍保留灾厄图案，却不再让任何编队改变方向或补全旧阵形。村民由此知道，灰烬、复制品和重新出现都不等于命令必然继续生效。 | 后续战斗 |
| `run_event.echo.banner_that_remembers.remembered_order_followed` | 后续回响 | 那支原本不存在的编队把你的脚步、停顿和转向全部写入下一份军令，时间甚至早于你决定跟随旗帜。之后出现的无主命令不再只描述袭击者，也开始把观察者作为队列中的一个位置。 | `orders_from_no_captain` |

### 10.2 `village_with_two_noons`

**事件映射：** `phase=chaos_intrusion`；`source=settlement`；`testimony=double_noon_sundial`；混沌动态节点。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.village_with_two_noons.name` | 事件名称 | 有两个正午的村庄 | 打开事件 |
| `run_event.village_with_two_noons.opening` | 开场 | 太阳仍停在头顶，日晷影针尚未移动，村庄钟却第二次敲响正午。第一次正午留在街上的村民还在搬运木板，第二次正午的同一批人又从屋里走出，手中拿着已经被用掉的材料；两边都拥有连续记忆，也都认为对方迟到了整整一天。两段时间正在争夺同一座村庄的物资、名册和袭击结果。 | 默认 |
| `run_event.option.vr_compare_two_noons.name` | 选项 | 对照两次正午 | A |
| `run_event.option.vr_compare_two_noons.lore` | 说明 | 隔离两批村民，逐项比较日晷、名册、物资和守夜记录，寻找两段时间分裂前唯一不同的选择。调查会增加远古回响，却能提供混沌因果如何改变村庄的直接证言。 | `causal_flag=study_anomaly` |
| `run_event.option.vr_compare_two_noons.result` | 结果 | 两批村民对清晨以前的记忆完全一致，物资差异也都能追溯到同一个瞬间：第一次正午，路口旗帜朝向村庄；第二次正午，它朝向钟楼内部。日晷底座下出现两层重叠刻痕，分别记录两个正午都认为自己是唯一结果。你没有立刻消除其中一个，却找到了事件选择如何让同一地点分出不同因果的实体证据。 | `flag=double_noon_compared`；`ancient_echo +2` |
| `run_event.option.vr_end_second_noon.name` | 选项 | 让第二次正午结束 | B |
| `run_event.option.vr_end_second_noon.lore` | 说明 | 不再调查分裂原因，提前敲响傍晚钟，关闭所有门窗并要求两批村民停止共享街道。村庄将被迫选择一条时间继续，异常权重下降，但另一种结果会永久失去。 | `causal_flag=reject_anomaly` |
| `run_event.option.vr_end_second_noon.result` | 结果 | 傍晚钟声与头顶正午阳光同时落下，两批村民分别进入自己认为属于家的房屋。门窗全部关闭后，街上多余人影像被看不见的夕阳拉长，最终缩进门缝消失。村庄重新只剩一份名册和一套物资，日晷却永久留下两根影针，证明被拒绝的下午没有完全从世界中抹去。 | `flag=second_noon_ended`；`village_defense +1`；`ancient_echo +1` |
| `run_event.echo.village_with_two_noons.double_noon_compared` | 后续回响 | 此后每次钟响，你都会同时确认太阳、日晷和守夜记录，因为三者不再保证属于同一个时刻。比较结果也提醒你，混沌不是凭空复制村庄，而是在某个选择处分开原本唯一的后续。 | 后续混沌事件 |
| `run_event.echo.village_with_two_noons.second_noon_ended` | 后续回响 | 村庄选择了一条时间继续，居民也逐渐停止谈论另一个正午。只有日晷的第二根影针仍在没有阳光的夜里移动，记得那段被关在门外的下午可能走向何处。 | 结局文本 |

### 10.3 `orders_from_no_captain`

**事件映射：** `phase=chaos_intrusion`；`source=conflict`；`testimony=ownerless_orders`；可补 conflict 来源和因果选择。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.orders_from_no_captain.name` | 事件名称 | 没有队长的军令 | 打开事件 |
| `run_event.orders_from_no_captain.opening` | 开场 | 清晨，每面仍在场的灾厄旗帜下都多出一张封好的新军令，纸张干燥得像从未经历昨夜露水。印章属于尚未出现、甚至不在队长名册中的持有者，落款日期却早于村庄建成；所有命令都要求部队服从“首个仍在场的旗帜单位”。命令不再需要一个真实队长，只需要有人或某物满足它对位置的描述。 | 默认 |
| `run_event.orders_from_no_captain.opening.captain_survival_forged` | 条件开场 | 新军令使用了你在队长葬礼后伪造的印章，连故意留下的缺角、错误坐标和墨水晕痕都一模一样。那份骗局没有被识破，而是被一个没有队长的系统当成合法源头，复制到了早于原件的日期。 | `flag=captain_survival_forged` |
| `run_event.option.vr_destroy_ownerless_orders.name` | 选项 | 销毁无主军令 | A |
| `run_event.option.vr_destroy_ownerless_orders.lore` | 说明 | 在巡逻队读取前收集并焚毁全部无主军令，同时破坏对应旗帜的封蜡。后续 captain 协同会降低，但你将失去追查命令如何在没有签发者时产生的机会。 | `causal_flag=destroy_enemy_order` |
| `run_event.option.vr_destroy_ownerless_orders.result` | 结果 | 第一张纸烧毁时，一面旗帜失去方向；最后一枚印章熔化后，附近所有旗帜同时垂下，编队也短暂忘记谁应该站在最前面。灰烬中的日期和文字仍能被辨认，却不再生成新的副本。你切断了这批无主命令的即时作用，只留下它们确实曾先于签发者存在的最低限度证据。 | `flag=ownerless_orders_destroyed`；`raid_threat -1`；`ancient_echo +1` |
| `run_event.option.vr_sign_ownerless_orders.name` | 选项 | 在军令上署名 | B |
| `run_event.option.vr_sign_ownerless_orders.lore` | 说明 | 在空白落款处写下自己的名字并盖上缴获印章，观察命令会把签名者、持旗者还是最近单位视为队长。此举会触发高难混沌战，也会主动接受命令系统对你的记录。 | `causal_flag=accept_corruption` |
| `run_event.option.vr_sign_ownerless_orders.result` | 结果 | 墨迹尚未完全干透，林中所有旗帜便同时转向你，周围编队重新排列出以你为中心的攻击路线。它们没有臣服，也没有把你当作真正队长，只是在确认一份新军令所定义的优先目标。试炼结束后，每张空白副本都出现了你的名字，说明签署行为已经被写进后续命令的生成条件。 | `flag=ownerless_orders_signed`；`raid_threat +2`；`ancient_echo +2` |
| `run_event.echo.orders_from_no_captain.ownerless_orders_destroyed` | 后续回响 | 失去无主军令后，captain 只能依靠真实号角、可见旗帜和距离维持阵形，命令延迟重新变得可以利用。灰烬不会告诉你最初是谁签发了它们，但至少不再有新编队凭空补入队列。 | 后续战斗 |
| `run_event.echo.orders_from_no_captain.ownerless_orders_signed` | 后续回响 | 之后缴获的每份军令都开始在目标、签发者或队长栏出现你的名字，有时三处同时存在。袭击系统没有承认你拥有指挥权，只把你的存在变成了一条可以反复结算的命令参数。 | Boss/结局回响 |

### 10.4 `bell_beneath_the_bell`

**事件映射：** `phase=chaos_intrusion`；`source=ritual`；`testimony=subterranean_bell_tone`；`bell_sealed` 或 `bell_pattern_recorded` 时提高权重。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.bell_beneath_the_bell.name` | 事件名称 | 钟下之钟 | 打开事件 |
| `run_event.bell_beneath_the_bell.opening` | 开场 | 地面总会先轻微震动，片刻后钟楼才发出能够听见的声音；每次真正铜钟响起，地下都会以更低、更长的一声回应。村民在广场挖开表土，只找到一圈与钟口大小完全相同的旧石痕，没有金属、空洞或能够产生回声的结构。两口钟像隔着地层和时间彼此校准，正在把七波之外的另一段节奏带进村庄。 | 默认 |
| `run_event.bell_beneath_the_bell.opening.bell_sealed` | 条件开场 | 被木板、铁链和封蜡锁住的钟楼始终没有摆动，地下回应却准时穿过广场，连封蜡都因震动出现细裂。这一次，它不再等待上面的铜钟先开口，反而像在尝试让被封住的钟成为自己的回声。 | `flag=bell_sealed` |
| `run_event.option.vr_silence_upper_bell.name` | 选项 | 让地上的钟沉默 | A |
| `run_event.option.vr_silence_upper_bell.lore` | 说明 | 拆下钟锤、固定钟摆并把钟绳从广场撤走，主动切断上下两种声音的应答关系。远古回响会降低，但终局失去依赖正常钟声的部分支援和提示。 | `causal_flag=seal_anomaly` |
| `run_event.option.vr_silence_upper_bell.result` | 结果 | 钟锤被多人抬离钟楼，钟摆也用木架固定，村民随后退到广场边缘等待。地下仍按原间隔响了一次，声音在旧石痕中绕行，却没有任何铜声回答；第二次预定震动最终没有出现。你让异常失去完成回路的对象，也让整个村庄在正式袭击中必须依赖旗帜、火光和人工传令。 | `flag=upper_bell_silenced`；`ancient_echo -1` |
| `run_event.option.vr_answer_lower_bell.name` | 选项 | 回答地下钟声 | B |
| `run_event.option.vr_answer_lower_bell.lore` | 说明 | 按地下回声的精确节奏主动敲响村庄钟，记录两者如何补全一组不属于七波军令的间隔。你会显著放大远古回响，也可能让新的阶段获得进入现实的完整信号。 | `causal_flag=amplify_echo` |
| `run_event.option.vr_answer_lower_bell.result` | 结果 | 前七次敲击都能由地下回声补成完整间隔，记录板上的波形也逐步闭合。第八次钟锤尚未落下，所有在场者却同时听见一声来自自己脚下的铜响，钟腹随即出现一道向下延伸的新裂纹。你取得了最清晰的回响证言，也让七波之外那段原本缺失的节奏第一次完整发生。 | `flag=lower_bell_answered`；`ancient_echo +3` |
| `run_event.echo.bell_beneath_the_bell.upper_bell_silenced` | 后续回响 | 正式袭击开始后，村民无法再依靠熟悉钟声判断集合、撤退和波次，只能观察旗帜、火光与人工传令。地下偶尔仍有震动，却始终得不到能够把它放大的铜声回答。 | Boss 修正 |
| `run_event.echo.bell_beneath_the_bell.lower_bell_answered` | 后续回响 | 七波军令之外多出一段所有人都听见、却没有实际钟锤动作的间隔。它像一个尚未获得名称的阶段，既不属于上一波结束，也不属于下一波开始，却开始影响旗帜与单位的状态。 | 混沌研究回响 |

### 10.5 `villagers_without_shadows`

**事件映射：** `phase=chaos_intrusion`；`source=settlement`；`testimony=shadowless_register`；主题内身份异常。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.villagers_without_shadows.name` | 事件名称 | 没有影子的村民 | 打开事件 |
| `run_event.villagers_without_shadows.opening` | 开场 | 清晨点名时，几名站在阳光下的村民没有留下任何影子，火把光也会绕过他们落在墙上。他们记得自己的房屋、旧交易、亲属和名字，能够回答所有用于识别幻术的问题；只有名册上的签名比昨天多出一层略微错位的重叠笔迹。村庄必须判断身份是否由记忆决定，以及一个完全可信却不再服从光线的人还能否进入防线。 | 默认 |
| `run_event.villagers_without_shadows.opening.missing_villagers_identified` | 条件开场 | 没有影子的正是烟中名单里曾无人应答、后来又自行归来的那些名字，他们能准确复述你当时的点名顺序。撤离记录证明这些人曾经失踪，当前记忆却声称他们从未离开过村庄。 | `flag=missing_villagers_identified` |
| `run_event.option.vr_verify_shadowless_names.name` | 选项 | 逐项核对身份 | A |
| `run_event.option.vr_verify_shadowless_names.lore` | 说明 | 用旧交易、住址、亲属、钟声记忆和烟中名单逐项验证身份，只隔离无法相互印证的部分。可信者将被保留在村庄，你也会取得一份完整的无影名册与远古回响。 | `causal_flag=preserve_identity` |
| `run_event.option.vr_verify_shadowless_names.result` | 结果 | 所有关于过去和当前的问题都得到正确回答，邻居也能证明这些记忆并非临时拼凑。直到有人询问明天如何守城，没有影子的人分别给出七种互不相容、却都与某页军令吻合的答案。你允许他们留下，同时把每份回答和重叠签名完整记录下来，承认身份可以真实而未来仍被多条因果撕开。 | `flag=shadowless_verified`；`village_defense +1`；`ancient_echo +2` |
| `run_event.option.vr_exile_shadowless.name` | 选项 | 拒绝无影者入村 | B |
| `run_event.option.vr_exile_shadowless.lore` | 说明 | 在异常扩散到更多名册和居民前，将无影者送出钟声范围并拒绝其参加防守。混沌事件权重会降低，但村庄失去真实劳力，也会削弱存续结局。 | `causal_flag=reject_anomaly` |
| `run_event.option.vr_exile_shadowless.result` | 结果 | 无影者带着自己的物品和一份被划出主名册的记录离开，没有争辩，也没有在村口回头。黄昏后，广场上却多出几道没有主人的影子，每逢钟声便朝他们离开的方向移动。你把无法解释的人赶出防线，却没有把异常与他们一起送走。 | `flag=shadowless_exiled`；`ancient_echo -1`；`village_defense -1` |
| `run_event.echo.villagers_without_shadows.shadowless_verified` | 后续回响 | 无影者与其他居民一起站上防线，能搬运、应答和遵守每条命令，只是箭矢穿过火光时仍不会在他们脚边留下黑色。他们的行动证明身份没有消失，七种未来则持续提醒守卫结果尚未收束。 | Boss/结局回响 |
| `run_event.echo.villagers_without_shadows.shadowless_exiled` | 后续回响 | 村庄少了几名熟悉道路和家门的人，却多出几道会在钟响时自行移动的空影。它们不能拿起武器，也无法被点名，却总比正式波次早一步站到将要失守的位置。 | Boss/结局回响 |

### 10.6 `seventh_wave_first`

**事件映射：** `phase=chaos_intrusion`；`source=conflict`；`testimony=reversed_wave_order`；混沌高难试炼；不投放真实 `ravager`。

| 文本 ID | 显示位置 | 中文文本 | 对应分支/条件 |
| --- | --- | --- | --- |
| `run_event.seventh_wave_first.name` | 事件名称 | 最后一波先到了 | 打开事件 |
| `run_event.seventh_wave_first.opening` | 开场 | 正式袭击尚未开始，村外却先出现只应属于第七波的巨大蹄印、队长旗和低沉号角，前六波的道路仍保持空白。真正的劫掠兽并不在场，编队中央只有一个被幻术和军令共同围出的巨大空位，周围单位仍按末波方式替它让路、承伤和保护。次序已经提前抵达，内容却尚未跟上。 | 默认 |
| `run_event.seventh_wave_first.opening.seventh_order_altered` | 条件开场 | 编队中央的空位没有走向原军令位置，而是严格沿你篡改后的坐标移动，甚至绕过了后来才建成的障碍。纸上的修改比真正末波更早抵达战场，证明改写不仅改变路线，也改变了哪一种结果先被世界执行。 | `flag=seventh_order_altered` |
| `run_event.option.vr_fight_reversed_wave.name` | 选项 | 击溃倒置波次 | A |
| `run_event.option.vr_fight_reversed_wave.lore` | 说明 | 正面击溃由 captain、幻术师和唤魔者围绕空位组成的混沌精英编队。胜利会计入研究精英战并提供大量远古回响，但无法提前消灭正式末波的真实 `ravager`。 | `causal_flag=confront_anomaly` |
| `run_event.option.vr_fight_reversed_wave.result` | 结果 | 编队即使失去单位也会继续围绕中央空位补齐阵形，直到最后一个 captain 倒下，保护目标才向内坍缩成没有实体的蹄印。原地只留下一枚写着“第一波”的末波封蜡和完整倒置军令。你战胜的是次序投影而非真正劫掠兽，但已经用一场真实精英胜利证明异常能够被进入、承受和击溃。 | `flag=reversed_wave_defeated`；`ancient_echo +3` |
| `run_event.option.vr_redirect_reversed_wave.name` | 选项 | 把空位引向哨站 | B |
| `run_event.option.vr_redirect_reversed_wave.lore` | 说明 | 使用已解码或改写的旗帜暗号，把编队保护的空位重新定义到北方哨站。你能避免直接试炼并削弱后续精英战，但不会获得精英胜场记录。 | `causal_flag=exploit_enemy_order` |
| `run_event.option.vr_redirect_reversed_wave.result` | 结果 | 新旗号升起后，所有单位同时向外让出一条路，围着那个不存在的目标转向北方。地面蹄印仍留在原处，沉重脚步声却从编队前方而非中央传来，像结果正在拖着原因移动。它们最终消失在哨站方向，把一次本应落在村庄的异常冲撞带回了自己的集结地。 | `flag=reversed_wave_redirected`；`ancient_echo +2` |
| `run_event.echo.seventh_wave_first.reversed_wave_defeated` | 后续回响 | 正式袭击开始时，守卫已经见过一次末波保护阵形，知道 captain、幻术师和唤魔者会如何围绕中央目标行动。那次中央什么都没有，这一次真实劫掠兽会补上空位，因此经验能减少陌生感，却不能取消真正的冲击。 | Boss 末波 |
| `run_event.echo.seventh_wave_first.reversed_wave_redirected` | 后续回响 | 北方哨站传来一场看不见的冲撞、旗杆折断和命令混乱的声音，仿佛不存在的目标也能破坏真实建筑。正式袭击因此晚了一拍，部分编队还在等待那支永远不会从哨站返回的末波投影。 | Boss 开场 |

## 11. 动态路线与研究缺口映射

混沌激活后的路线刷新必须先限定 `story_pack=village_raid`，再按缺口挑选事件。仅当本包没有合法候选时，才能走具有明确转场文本的跨包事件；首版不需要这种退路，因为本包已能独立覆盖全部研究条件。

| 当前缺口 | 首选事件 | 次选事件 | 说明 |
| --- | --- | --- | --- |
| 缺 `settlement` 来源 | `village_with_two_noons` | `villagers_without_shadows`、`names_in_smoke` | 都直接围绕村民、名册和村庄时间 |
| 缺 `conflict` 来源 | `orders_from_no_captain` | `seventh_wave_first`、`banner_at_crossroads` | 军令、编队、队长与波次 |
| 缺 `ritual` 来源 | `bell_beneath_the_bell` | `banner_that_remembers`、`evoker_ritual` | 钟、旗帜和幻术仪式 |
| 缺因果选择 | 选择玩家尚未取得的 `causal_flag` 选项 | `banner_that_remembers` | 每个事件的 A/B 使用不同因果类别 |
| 缺证言 | 选择对应 `testimony` 尚未取得的事件 | 任一混沌事件 | 同一证言不得重复计数 |
| `ancient_echo < 6` | `seventh_wave_first`、`bell_beneath_the_bell` | `village_with_two_noons`、`orders_from_no_captain` | 高回响事件必须同时带来高风险或资源代价 |
| 总胜场不足 | 插入 Village Raid 普通战 | `outpost_supply_line` 战斗分支 | 不用纯文本事件伪造胜场 |
| 精英胜场不足 | `seventh_wave_first` 战斗分支 | `vex_in_the_belfry`、`raid_banner_patrol` | 只在真实胜利后计数 |

### 11.1 路线可见性

- 混沌激活前，节点继续显示正常类型和主题预告。
- 激活时保留已完成节点与当前节点，只重建下一深度到 Boss 之间的路线。
- 激活后的未抵达深层节点只显示“钟声”“旗影”“军令残页”等包内模糊提示，不显示精确事件名称、敌人牌组或研究收益。
- 同一深度只重建一次；断线、重进 GUI、重新打开地图不能重掷事件。
- `runSeed + depth + storyPack + 固定盐` 决定候选次序，避免通过读档筛选最轻松路径。

## 12. 战斗与终局回响映射

事件 flag 不应全部转成数值增减。优先选择能在七波过程中被看见或读到的修正。

| Flag | 战斗/终局映射 | 对应文本键 | 中文文本 |
| --- | --- | --- | --- |
| `village_allied` / `militia_trained` | 前两波提供一次村民防线支援 | `run_story.village_raid.boss.militia_ready` | 训练名册上的村民已经按钟声进入位置。第一排守卫受压时，民兵会从预定巷口补入防线并护送伤员后撤；他们不会追出村庄，也不会因为一面倒旗就提前庆祝。 |
| `supply_line_broken` | 前三波远程敌人数或初始手牌减少 | `run_story.village_raid.boss.supply_broken` | 被截断的货车没有抵达编队，前几波只能把有限弩箭集中给最早出场的单位。后续远程敌人携带的备用武器明显不足，队长也无法按原货单补齐缺口。 |
| `banner_burned` | 首个 captain 延后一波出现 | `run_story.village_raid.boss.banner_burned` | 路口集结旗已化为灰烬，最早抵达的袭击者无法确认哪支队伍拥有指挥权。首名 captain 仍会出现，却必须先重新建立命令链，因此比军令记录晚一波加入战场。 |
| `stolen_banner` | 玩家获得一次利用旗帜打乱邻接增益的机会 | `run_story.village_raid.boss.banner_stolen` | 被夺取的旗帜仍能让邻近敌人短暂响应错误方向。你可以在一次关键波次中升起它，打乱首个有效 captain 的相邻增益；使用后，所有敌方旗帜都会立即把你标为夺旗目标。 |
| `ravager_route_fortified` | 末波 `ravager` 首次撞击受到削弱 | `run_story.village_raid.boss.ravager_wall` | 末波蹄声沿侦察记录中的路线逼近，最先撞上的正是按足迹加固的斜向墙体。第一道障碍会倒塌，却能吸收部分冲击并把劫掠兽引向守卫已经准备好的第二道防线。 |
| `belfry_cleared` | 钟楼不会在中段生成额外恼鬼支援 | `run_story.village_raid.boss.belfry_clear` | 钟楼门、绳索和内部空间都已被清理，恼鬼无法再从旧仪式位置补入中段波次。七组抓痕仍随钟声震动，但这一次，钟楼只向村庄传递警报。 |
| `villagers_evacuated` | 玩家生命受损时不连带村庄结局惩罚 | `run_story.village_raid.boss.village_empty` | 屋内没有可被挟持的居民，撤离名册也已随最后一辆车离开。防线受损仍会威胁玩家与建筑，却不会让留在远处的村民因一次突破直接承受结局惩罚。 |
| `village_fortified` | 波间获得少量固定防守补给 | `run_story.village_raid.boss.village_fortified` | 各处房屋已经储存少量面包、箭和替换木板。每波结束后，仍然连通的据点会向主防线送来固定补给；一旦对应巷道失守，这部分支援也会随之中断。 |
| `lured_raiders` | 第一波更集中，预设 TNT 生效 | `run_story.village_raid.boss.ambush_ready` | 空屋、敌方货车和假火光让第一波加速涌入预设街道。敌人分布会更加集中，压力也更早到来；当最后一组进入标记区域后，埋设的 TNT 与两侧伏击将同时启动。 |
| `wave_orders_published` | BossBar 显示下一波主要构成 | `run_story.village_raid.boss.orders_known` | 每面盾牌背后都抄着下一波的主要单位、旗帜颜色与队长顺序。BossBar 会持续公开即将到来的构成，但情报只提供准备时间，不会降低纸上已经确定的敌人数目。 |
| `upper_bell_silenced` | 不播放正常波次钟声，改用旗帜提示 | `run_story.village_raid.boss.bell_silent` | 钟锤已经拆下，熟悉的波次钟声不会出现。守卫必须根据广场旗帜、火光和人工传令判断集合与撤退；地下偶尔仍有震动，却无法再借铜钟把异常回响放大。 |
| `reversed_wave_defeated` | 末波开场揭示文本改变，不额外削弱正式 `ravager` 本体 | `run_story.village_raid.boss.wave_seen_before` | 末波阵形与倒置试炼中的保护结构完全一致，只是中央空位终于由真正的劫掠兽填满。守卫知道 captain 和幻术师会如何替它让路，但此前胜利不会削弱这头第一次真实出现的生物。 |

## 13. 结局文本映射

| 文本 ID | 条件 | 中文文本 |
| --- | --- | --- |
| `run_story.village_raid.ending.defended` | `village_defense` 最高且胜利 | 第七波最后一面旗帜倒下后，村庄的钟又被完整敲响一次。这一次，林中没有号角回答，地下也没有更低的回声补上间隔。守卫从巷口撤回，撤离者沿制图师留下的窄路归来，村民则把失踪、幸存和阵亡者分别写回名册。房屋需要重建，粮仓也几乎见底，但村庄仍由认识这里道路、钟声和名字的人继续生活。 |
| `run_story.village_raid.ending.war_won` | `raid_threat` 最高且胜利 | 这不再是一次等待救援的守城，而是一场围绕村庄展开、主动截断巡逻、补给、旗帜与队长命令的战争。最后一名 captain 倒下后，残余编队无法再确认自己属于哪一波，通往哨站的路上也没有完整队伍能够重新集结。村民保住了村庄，却清楚战争留下的地图、俘虏和仇恨不会随钟声一起结束。下一次面对旗帜时，他们将不再把它看作突然到来的灾难。 |
| `run_story.village_raid.ending.echo_contained` | `ancient_echo` 最高且胜利，未接受混沌 | 七波按真实顺序结束，地下之钟也在最后一次震动后停止回应。被拆开的记忆旗帜只随风摆动，无主军令化为灰烬，第二个正午没有再次覆盖广场。日晷仍保留两根影针，旗布内侧也仍写着曾经可能发生的结果，但这些证据被封存为死海古卷能够解释的研究，而不是继续支配村庄的命令。你没有抹去混沌，只让它失去在这里自行完成下一步的条件。 |
| `run_story.village_raid.ending.echo_carried` | `ancient_echo` 最高且存在 `accept_corruption` 类 flag | 最后一波退去后，几面失去主人的旗帜没有倒下，而是缓慢转向你所在的位置。后来缴获的军令开始在队长、目标和签发者栏重复同一个不属于灾厄者的名字，钟腹第八道裂纹也在你离开时再次震动。村庄获救，异常却没有留在原地；你曾主动签署、放大或接受的因果已经把观察者写进规则。接下来的路线不会只是研究混沌，而要承担它把你视作参与者的结果。 |
| `run_story.village_raid.ending.evacuated` | `villagers_evacuated` 且胜利 | 村庄的外墙、房门和麦田在七波中受到重创，广场上只剩守卫和被拆作工事的建筑。撤离队在远处看到钟楼始终没有倒下，直到约定信号出现才沿窄路返回。每个人带回自己的姓名记录、剩余口粮和需要重建的房屋位置，没有谁被一张被改写的名册从村庄中抹去。胜利保住的不是完好无损的地点，而是居民仍能辨认并重新建立它的共同记忆。 |
| `run_story.village_raid.ending.failed` | 七波失败 | 钟声在某一波中断，旗帜越过最后一道能够维持的防线，幸存守卫只能按撤退名册离开。村庄没有得到一场被重新解释为胜利的结局，失去的房屋、粮食和姓名也不会被简短奖励覆盖。幸存者仍带走缴获军令、路线图、证言和每一波失败位置，把它们交给下一座可能出现在旗帜前方的村庄。失败结束了这次防守，却留下了能够让后来者提前准备的完整警告。 |
| `run_story.village_raid.ending.chaos_unresolved` | 失败且混沌激活 | 防线失守后，袭击者没有按胜利后的常规路线离开：无主旗帜仍在空街集结，地下钟声继续回答已经停止摆动的钟楼，日晷的两根影针则分别指向不同结局。幸存者带走的军令会自行出现新日期，名册也不断补入没有影子的名字。失败没有结束这轮次序，只让尚未解决的混沌离开村庄边界，开始寻找下一处能够完成同一选择的地点。死海古卷将记录哪些条件仍然开放，避免这一结果被误认为普通战败。 |

## 14. 迁移约束

1. 先在 `run_events.json` 注册事件元数据、条件、选项、效果、`research_source`、`causal_flag` 和 `testimony`。
2. 再把本文所有 `run_event.*` 与 `run_story.*` 文本键加入 `InfiniteCardTexts`，中文必须与本文一致；英文可后续翻译，但不能以中文键名代替稳定 ID。
3. 事件结果由专用 `.result` 键显示，不能复用 `.lore`，以免 GUI 预览泄露结果。
4. 条件开场与后续回响只有在对应 flag 存在时使用；没有匹配时回退到基础 `.opening`。
5. 动态路线选择必须先过滤 `story_pack`，再依据主题权重和研究缺口排序。
6. 新事件进入正式池前，要验证所有 option ID 全局唯一、所有文本键存在、所有 flag 至少有一个消费者。
7. 本文件不授权生成、补画或修改任何贴图；Village Raid 的美术仍服从项目资源资产政策。

### 14.1 当前运行时实装状态

| 设计字段/能力 | 当前状态 | 边界 |
| --- | --- | --- |
| 新 `event_id` | 31 个事件已注册到 `RunEventId`，运行时合并读取通用事件与 Village Raid 独立资源 | 未注册的 ID 仍会被加载器拒绝 |
| `story_pack` | 已进入事件 schema，并按本轮最终 Boss 过滤；Village Raid 不再串入其他故事包 | 无 Boss 的测试/调试路线才允许按当前节点主题回退 |
| `phase` | 事件使用深度窗口、前置 flag 和故事数值表达阶段 | 尚未增加独立的六幕枚举字段 |
| 一次性事件 | `unique` 已接入候选过滤，已见事件不会再次进入正式候选 | 调试命令主动指定事件不受随机候选规则约束 |
| `.opening` / `.result` / `.echo` | 已支持基础开场、独立结果、条件回响和中英文本；结果通过普通聊天栏显示 | 事件选项仍使用热栏物品，不新增专用 Screen |
| 条件开场 | 已按 flag 解析开场变体，没有匹配时回退基础 `.opening` | 多个变体同时满足时按资源顺序采用首个匹配项 |
| 动态路线 | 混沌激活后保持 Village Raid 包内主题，并优先补齐回响、因果、来源、证言及战斗目标 | 事件战斗仍以“下一战压力 + 故事 flag”表示，不会在事件界面内嵌一场战斗 |
| Boss flag 消费 | 故事 flag 会随 Boss 修正写入 NBT，并已接入副牌、补给和七波具体构成 | `wave_orders_published`、`upper_bell_silenced` 等演出型 flag 仍需专门 BossBar/音频表现 |
| 结局文本 | 结局键已载入双语叙事资源 | 当前奖励出口尚未按主导故事轴播放独立结局演出 |

运行时资源由 `tools/generate_village_raid_story_runtime.py` 从本文生成。本文的事件表是中文事实来源，修改事件文本、选项或映射后必须重新生成并通过事件数据契约测试。

## 15. 首轮实装切片

为避免一次迁移 31 个事件导致难以验收，推荐按以下批次进入运行时，但不得再把五事件版本视为完整故事包：

1. **批次 A：补足主线。** 在现有五事件基础上加入 `missing_patrol`、`outpost_supply_line`、`banner_code`、`vex_in_the_belfry`、`night_before_raid`、`seven_wave_orders`。
2. **批次 B：补足选择回响。** 加入 `burned_farmstead`、`captured_cartographer`、`stolen_harvest`、`empty_iron_golem`、`ravager_tracks`、`divided_militia`、`granary_last_ration`。
3. **批次 C：补足幻术故事。** 加入 `false_refugees`、`illusioned_well`、`names_in_smoke`、`false_victory`、`captain_funeral`。
4. **批次 D：混沌闭环。** 一次性加入六个混沌事件、包内缺口选择和混沌结局文本，避免只投放一两个异常事件后再次抽到异主题节点。

每批次至少验证：正常路线可达性、条件事件不会死锁、三类来源覆盖、结果文本不提前泄露、断线后 flag 不丢失、Boss 前能够进入七波袭击。
