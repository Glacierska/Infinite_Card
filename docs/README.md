# Infinite Card 文档总览

这个目录是 Infinite Card 的项目知识库。代码和配置仍然是最终事实来源；文档用于让开发者、设计师和 AI 助手快速理解系统、协作流程和当前设计意图。

## 推荐阅读顺序

1. [项目总览](yuque/00_project_brief.md)：给新成员或设计师看的项目入口。
2. [当前游戏设计说明](wiki/game_design.md)：当前玩法、战斗、Boss、地图、奖励和反馈系统。
3. [系统设计细节](Plugin_Details_for_Designers.md)：更详细的系统结构和出怪节奏说明。
4. [项目结构地图](wiki/project_map.md)：代码目录、热点文件和修改位置。
5. [开发任务板](wiki/development_tasks.md)：当前优先级和近期完成内容。
6. [平衡模拟系统：两层判定设计](balance_simulation_two_layer_design.md)：当前模拟器如何区分卡牌强度和平衡节奏。
7. [战斗词缀系统草案](battle_affix_system_design.md)：用于增加单局变化的战斗修饰器设计。

## 开发 Wiki

| 文档 | 用途 | 维护建议 |
| --- | --- | --- |
| [wiki/README.md](wiki/README.md) | Wiki 入口和维护规则。 | 系统级文档调整后同步更新。 |
| [wiki/project_map.md](wiki/project_map.md) | 代码结构、主要包、热点文件、资源路径。 | 包结构或热点文件变化时更新。 |
| [wiki/game_design.md](wiki/game_design.md) | 当前游戏内容快照。 | 玩法、Boss、节点、奖励变化时更新。 |
| [wiki/development_tasks.md](wiki/development_tasks.md) | 活任务板和近期完成记录。 | 每轮较大开发后整理。 |
| [wiki/card_config.md](wiki/card_config.md) | `cards.json` 配置和网页编辑器说明。 | 卡牌配置格式或编辑器流程变化时更新。 |
| [wiki/player_global_config.md](wiki/player_global_config.md) | 面向玩家/服主的全局配置文件说明。 | 玩家默认设置、权限开关或配置命令变化时更新。 |
| [wiki/vibe_coding_playbook.md](wiki/vibe_coding_playbook.md) | AI/开发协作规则、常见功能路径、验证命令。 | 工作流或验证命令变化时更新。 |

## 设计与玩法文档

| 文档 | 用途 | 状态 |
| --- | --- | --- |
| [Plugin_Details_for_Designers.md](Plugin_Details_for_Designers.md) | 给设计师看的完整系统设计细节，包括出怪节奏逻辑。 | 活跃维护。 |
| [player_wiki/README.md](player_wiki/README.md) | 面向玩家和服主的发布用 Wiki，解释主要游戏机制、卡牌、状态、Boss、事件、词缀、配置和命令。 | 玩家测试和 GitHub 发布前重点维护。 |
| [user_guide.md](user_guide.md) | 玩家快速入口，链接到完整玩家 Wiki。 | 保留用于旧链接和快速开始。 |
| [design_direction.md](design_direction.md) | 设计方向和工程方向。 | 战略文档，低频维护。 |
| [long_term_roadmap.md](long_term_roadmap.md) | 长期功能路线图。 | 大版本规划时更新。 |
| [versioning_and_distribution.md](versioning_and_distribution.md) | 版本号、发布和分发规则。 | 发版前更新。 |
| [mob_card_deck.md](mob_card_deck.md) | 怪物卡、道具、印记、状态和主题牌组参考。 | 需注意：卡牌数值最终以 `cards.json` 为准，此文档需要定期刷新。 |
| [battle_affix_system_design.md](battle_affix_system_design.md) | 战斗词缀系统草案，包括首批词缀、选择规则、UI 展示和模拟器接入。 | 进入实现后持续更新。 |
| [affix_ai_handoff_template.md](affix_ai_handoff_template.md) | 给其他 AI 审查/迭代战斗词缀用的固定格式投喂模板，包含当前卡牌与 sigil 生态约束。 | AI 协作时使用。 |
| [run_event_ai_handoff_template.md](run_event_ai_handoff_template.md) | 给其他 AI 审查/迭代地图事件节点用的固定格式投喂模板，包含当前卡组、当前事件、路线状态、pressure 和奖励池约束。 | AI 协作时使用。 |
| [affix_review_project_grounded.json](affix_review_project_grounded.json) | 基于当前卡牌数值和 sigil 重新收敛后的词缀 JSON。 | 可作为下一轮 AI 投喂或实现前审查输入。 |

## 平衡与模拟文档

| 文档 | 用途 | 状态 |
| --- | --- | --- |
| [balance_simulation_two_layer_design.md](balance_simulation_two_layer_design.md) | 说明模拟器两层结构：卡牌相对强度决定数值，胜率决定出怪节奏。 | 活跃维护。 |
| [spawn_pacing_formulas.md](spawn_pacing_formulas.md) | 出怪价值、波次压力、预算公式的 LaTeX 说明。 | 活跃维护。 |
| [balance_watchlist.md](balance_watchlist.md) | 旧版模拟器下的风险观察清单。 | 可能过期，建议后续按新报告刷新或归档。 |
| `../balance/*.csv` | 主题关键词、sigil 预算、卡牌主题适配数据。 | 平衡数据源，不在 `docs/` 里但应一起维护。 |
| `../balance/spawn_pacing.json` | 当前模拟器出怪节奏配置。 | 调整胜率和节奏压力时维护。 |

## 音频文档

| 文档 | 用途 | 状态 |
| --- | --- | --- |
| [music_system.md](music_system.md) | BGM 状态机、路由、资源结构、未来音频工作。 | 主音频文档。 |
| [bgm_resources.md](bgm_resources.md) | Runtime OGG 和 generated WAV 的快速资源清单。 | 简短速查，保留。 |

## 工具页面

| 文件 | 用途 | 状态 |
| --- | --- | --- |
| [card_deck_editor.html](card_deck_editor.html) | 卡牌 JSON 网页编辑器，被本地 dashboard 嵌入使用。 | 工具文件，不是普通阅读文档。 |

## 语雀协作目录

`docs/yuque/` 是给两人协作和语雀导入准备的文档空间。

| 文档 | 用途 |
| --- | --- |
| [yuque/README.md](yuque/README.md) | 语雀目录结构和维护原则。 |
| [yuque/00_project_brief.md](yuque/00_project_brief.md) | 项目首页/项目简介。 |
| [yuque/03_collaboration_workflow.md](yuque/03_collaboration_workflow.md) | 双人协作流程。 |
| [yuque/04_design_handoff_template.md](yuque/04_design_handoff_template.md) | 设计交接模板。 |
| [yuque/05_feature_prd_template.md](yuque/05_feature_prd_template.md) | 功能需求模板。 |
| [yuque/06_playtest_feedback_template.md](yuque/06_playtest_feedback_template.md) | 测试反馈模板。 |
| [yuque/07_balance_workflow.md](yuque/07_balance_workflow.md) | 平衡性调整流程。 |
| [yuque/08_decision_log.md](yuque/08_decision_log.md) | 决策记录。 |
| [yuque/09_release_checklist.md](yuque/09_release_checklist.md) | 版本验收清单。 |

## 待确认删除或归档

以下文件我没有删除，需要你确认后再处理：

| 文件 | 建议 | 原因 |
| --- | --- | --- |
| `docs/wiki.zip` | 建议删除或移出仓库。 | 看起来是 `docs/wiki/` 的压缩副本，不是可维护源文档，容易和真实 wiki 漂移。 |
| [balance_watchlist.md](balance_watchlist.md) | 建议刷新后保留，或移动到 `docs/archive/`。 | 内容基于旧版模拟器风险清单；当前模拟器已经拆成“卡牌强度”和“出怪节奏”两层。 |

确认删除前，不会移除这些文件。
