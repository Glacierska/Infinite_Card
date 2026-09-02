# Infinite Card 文档总览

这个目录是 Infinite Card 的项目知识库。代码、`cards.json`、`balance/*.csv` 和运行时资源仍然是最终事实来源；文档用于让玩家、开发者、设计师和 AI 助手快速理解当前系统。

## 推荐阅读顺序

1. [玩家 Wiki](player_wiki/README.md)：面向玩家和服主的发布用说明。
2. [当前游戏设计说明](wiki/game_design.md)：当前玩法、战斗、Boss、路线、奖励、收藏和长期方向。
3. [主题包系统](content_theme_packs.md)：跨 Adventure、PvP、Expedition 和 Siege 的内容包规划单位，首个主题包为 Village Raid。
4. [PvE 平行故事线](pve_storyline_system.md)与 [Village Raid 完整故事包](story_packs/village_raid_story_pack.md)：run 内世界局势层、事件边界、完整文本和事件映射。
5. [Village Raid Boss 平衡复盘](village_raid_boss_balance_review.md)：七波袭击 Boss 的实际强度来源、问题定位、推荐调参方案和验收指标。
6. [混沌熵与越界 Sigil](chaos_entropy_system.md)：五个相位、动态试炼、混沌法典、灰域、夏波莉莉的葡萄、超凡升天、零和赌契、生命联结和小数战斗值。
7. [项目结构地图](wiki/project_map.md)：代码目录、热点文件、资源路径和验证命令。
8. [开发任务板](wiki/development_tasks.md)：当前 P0/P1/P2 任务和已经冻结的设计方向。
9. [卡牌图片生成流程](card_art_pipeline.md)：卡牌美术、图层合成、资源目录和生成脚本。
10. [资源资产与运行时资源管理规范](resource_asset_policy.md)：资源分层、manifest、debug-only 和校验脚本。
11. [模式系统规格](mode_system_design.md)：PvP、私人服务器联动、模式候选、跨模式入口和后续深化边界。
12. [据点防守完整概念](siege_mode.md)：第四模式的状态机、建造、卡牌部署、波次、恢复和实现顺序。
13. [发布记录工作流](release_recording.md)：每个构建版本的 changelog、截图和平台文案记录方式。
14. [版本更新记录](CHANGELOG.md)：面向 GitHub、Modrinth 和小黑盒发布的英文 changelog。
14. [学院 Hogwarts 建筑参考采集清单](academy_hogwarts_reference_capture_checklist.md)：参考地图的截图、中文结构识别、切割边界和模板维护规范。
15. [学院建筑范式与实体映射规范](academy_architecture_paradigm.md)：室内需求驱动外部框架扩展、实体分类、平移/拉伸规则和大礼堂范式。
16. [另一座城堡三视图结构采集清单](castle_three_view_structure_checklist_zh.md)：三视图建筑识别、中文结构说明、实体分类和 schematic 切割前置条件。
17. [Hogwarts 目标点切割候选](hogwarts_cut_candidates_200_100_580.md)：`(-200,100,580)` 周边的告示牌证据、候选包围盒和核验状态。
18. [平原事件范式方案](plains_event_paradigm.md)：`PLAINS` 边境事件的主题边界、八事件骨架、状态轴、v2 数据契约和实施验收。

## 玩家与发布

| 文档 | 用途 | 状态 |
| --- | --- | --- |
| [player_wiki/README.md](player_wiki/README.md) | 玩家和服主完整 Wiki。 | 发布前重点维护。 |
| [user_guide.md](user_guide.md) | 玩家快速入口，保留用于旧链接和短说明。 | 轻量维护。 |
| [CHANGELOG.md](CHANGELOG.md) | 英文版本更新记录。 | 每次发版前更新。 |
| [release_recording.md](release_recording.md) | 每个发布版本的截图、changelog、平台文案和构建版本绑定流程。 | 每次发版时使用。 |
| [versioning_and_distribution.md](versioning_and_distribution.md) | 版本号、目标 MC 版本、分发和移植检查。 | 发版前更新。 |
| [academy_hogwarts_reference_capture_checklist.md](academy_hogwarts_reference_capture_checklist.md) | Hogwarts Castle 参考采集、建筑特征标记、陈设组合和模板维护流程。 | 学院建筑重构阶段维护。 |
| [academy_architecture_paradigm.md](academy_architecture_paradigm.md) | 建筑实体映射、延展算子、风格验收和 schematic 切割边界规范。 | 学院建筑范式和模板切割时维护。 |
| [castle_three_view_structure_checklist_zh.md](castle_three_view_structure_checklist_zh.md) | 另一座城堡三视图的结构识别、中文切割说明和补充采集要求。 | 新城堡参考分析时维护。 |

## 开发 Wiki

| 文档 | 用途 | 维护建议 |
| --- | --- | --- |
| [wiki/README.md](wiki/README.md) | 开发 Wiki 入口和维护规则。 | 系统级文档调整后同步更新。 |
| [wiki/project_map.md](wiki/project_map.md) | 源码包、热点文件、运行时资源路径。 | 包结构或资源路径变化时更新。 |
| [wiki/game_design.md](wiki/game_design.md) | 当前游戏内容快照。 | 玩法、Boss、节点、奖励、收藏变化时更新。 |
| [wiki/development_tasks.md](wiki/development_tasks.md) | 活任务板。 | 只记录当前有效任务和已冻结方向。 |
| [wiki/card_config.md](wiki/card_config.md) | `cards.json` 配置和网页编辑器说明。 | 卡牌配置格式或编辑器流程变化时更新。 |
| [wiki/player_global_config.md](wiki/player_global_config.md) | 面向玩家/服主的全局配置文件说明。 | 设置项、权限和语言策略变化时更新。 |
| [wiki/vibe_coding_playbook.md](wiki/vibe_coding_playbook.md) | AI/开发协作规则、常见功能路径、验证命令。 | 工作流或验证命令变化时更新。 |
| [official_server_architecture.md](official_server_architecture.md) | 官方服务器的构建隔离、场地槽位、权限、经济、消息与实施顺序。 | 官方服架构变更时更新。 |
| [wiki/creature_status_ui.md](wiki/creature_status_ui.md) | 生物头顶状态图标显示规范。 | 状态图标或显示格式变化时更新。 |

## 系统设计

| 文档 | 用途 | 状态 |
| --- | --- | --- |
| [Plugin_Details_for_Designers.md](Plugin_Details_for_Designers.md) | 给设计师看的系统细节，包括战斗、出怪、节点、图鉴和语言。 | 活跃维护。 |
| [card_inspect_system.md](card_inspect_system.md) | 卡牌检视界面的入口、布局、数据来源、旋转和蜡封规则。 | 已采用方案。 |
| [content_theme_packs.md](content_theme_packs.md) | 主题包系统，定义同一主题如何平行填充 Adventure、PvP、Expedition 和 Siege。 | 内容扩充事实来源。 |
| [pve_storyline_system.md](pve_storyline_system.md) | PvE 平行故事线、Village Raid 事件包、局势参数和精英模板。 | 已采纳方案。 |
| [story_packs/village_raid_story_pack.md](story_packs/village_raid_story_pack.md) | Village Raid 的 25 个常规事件、6 个混沌事件、逐文本 ID 和事件效果映射。 | Adventure 文本事实来源；新增事件待分批实装。 |
| [chaos_entropy_system.md](chaos_entropy_system.md) | 混沌熵相变、动态节点、法典事务、越界 Sigil、超越系数和一位小数战斗值规则。 | 相位、试炼、献祭、失序池和越界投放均已实现；独立正式图标待制作。 |
| [card_art_pipeline.md](card_art_pipeline.md) | 卡牌图层合成、资源目录、生成脚本和未完成项。 | 美术事实来源。 |
| [resource_asset_policy.md](resource_asset_policy.md) | 资源分层、manifest 字段、debug-only 边界和校验命令。 | 资源治理事实来源。 |
| [ui_style_and_story_mode.md](ui_style_and_story_mode.md) | UI 风格、卡牌表现和剧本模式灵感。 | 设计归档，进入实现前刷新。 |
| [mode_system_design.md](mode_system_design.md) | PvP、私人服务器联动、模式候选、跨模式资源配置、已采纳第四模式和三模式深化顺序。 | P0-03 至 P0-08 事实来源。 |
| [siege_mode.md](siege_mode.md) | 据点防守的完整概念版规则、数据边界、恢复矩阵和实施阶段。 | P0-07 实现事实来源。 |
| [long_term_roadmap.md](long_term_roadmap.md) | 长期功能路线图。 | 大版本规划时更新。 |
| [mob_card_deck.md](mob_card_deck.md) | 怪物卡、道具、印记、状态和主题牌组参考。 | 参考文档；数值以 `cards.json` 为准。 |
| [Event_Management_System.md](Event_Management_System.md) | 路线事件 schema、条件和效果说明。 | 事件系统参考。 |
| [battle_affix_system_design.md](battle_affix_system_design.md) | 战斗词缀系统草案和候选池。 | 进入实现后继续收敛。 |
| [affix_ai_handoff_template.md](affix_ai_handoff_template.md) | 战斗词缀 AI 审查投喂模板。 | 仅 AI 协作时使用。 |
| [run_event_ai_handoff_template.md](run_event_ai_handoff_template.md) | 地图事件 AI 审查投喂模板。 | 仅 AI 协作时使用。 |
| [plains_event_paradigm.md](plains_event_paradigm.md) | 平原边境事件主题包的事件范式和实现契约。 | 设计中，进入实现前复核。 |
| [affix_review_project_grounded.json](affix_review_project_grounded.json) | 词缀候选 JSON 审查输入。 | 词缀实现前复查。 |

## 平衡与模拟

| 文档 | 用途 | 状态 |
| --- | --- | --- |
| [balance_simulation_two_layer_design.md](balance_simulation_two_layer_design.md) | 模拟器两层结构：卡牌强度和出怪节奏。 | 活跃维护。 |
| [spawn_pacing_formulas.md](spawn_pacing_formulas.md) | 出怪价值、波次压力、预算公式。 | 活跃维护。 |
| `../balance/README.md` | 平衡 CSV 的目录说明。 | 平衡入口。 |
| `../balance/*.csv` | 主题关键词、sigil 预算、卡牌主题适配数据。 | 平衡数据源。 |
| `../balance/spawn_value_pacing.json` | 价值债务出怪节奏与校准参数。 | 调整胜率和节奏压力时维护。 |

## 音频

| 文档 | 用途 | 状态 |
| --- | --- | --- |
| [music_system.md](music_system.md) | BGM 状态机、路由、资源结构和未来音频工作。 | 主音频文档。 |
| [bgm_resources.md](bgm_resources.md) | Runtime OGG 和 generated WAV 的快速资源清单。 | 简短速查。 |

## 工具与资源

| 路径 | 用途 | 状态 |
| --- | --- | --- |
| [card_deck_editor.html](card_deck_editor.html) | 卡牌 JSON 网页编辑器，被本地 dashboard 嵌入使用。 | 工具文件。 |
| `../tools/` | 卡牌渲染、音频、平衡模拟和资源注入脚本。 | 工具目录。 |
| `../assets/mob_images/` | 开发预览用完整生物渲染图。 | 发布前需授权审查。 |
| `../assets/card_art_assets/` | 卡牌模板、图层、图标、卡背、蜡封、卡包和生成产物。 | 开发期资源中心。 |
| `../assets/release_assets/` | 发布图、展示图和宣传资产。 | 发布资产目录。 |
| `../assets/release_records/` | 每个构建版本的 changelog、截图副本和平台发布文案。 | 发布记录目录。 |
