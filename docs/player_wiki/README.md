# Infinite Card 玩家 Wiki

这是 Infinite Card 的玩家与服主 Wiki。它用于发布到 GitHub 后直接解释当前游戏内容和规则，不包含源码开发流程、模拟器调参流程或设计草案。

如果服务器使用了自定义 `cards.json`，卡牌数值以服务器实际配置和游戏内卡池 GUI/图鉴为准；本 Wiki 记录官方默认内容和当前规则。

## 快速导航

| 页面 | 内容 |
| --- | --- |
| [安装与开始](getting_started.md) | 安装需求、开始 run、热栏入口、语言与基础设置。 |
| [路线与局外流程](run_flow.md) | 地图节点、难度、压力、奖励、休整和事件。 |
| [战斗规则](battle_rules.md) | 四条 lane、抽牌、费用、献祭、incoming、压力、胜负、状态显示。 |
| [卡牌、印记与状态](cards_sigils_statuses.md) | 默认卡池、所有 sigil、Poison/Wither/Mire/Burning 等状态。 |
| [混沌系统](chaos_system.md) | 混沌世界、相变、混沌法典、死海古卷和越界 Sigil。 |
| [Boss 机制](bosses.md) | Ghast、Warden、Wither、Ender Dragon 的战斗目标和特殊机制。 |
| [事件与战斗词缀](events_affixes.md) | 当前路线事件、条件分支、战斗词缀。 |
| [服主配置与命令](server_config_commands.md) | 全局配置文件、玩家权限、恢复命令、调试命令。 |

## 推荐阅读顺序

1. 新玩家先读 [安装与开始](getting_started.md)。
2. 不知道怎么打牌时读 [战斗规则](battle_rules.md)。
3. 想理解构筑和怪物能力时读 [卡牌、印记与状态](cards_sigils_statuses.md)。
4. 接触到混沌事件后再读带剧透的 [混沌系统](chaos_system.md)。
5. 服主发布服务器前读 [服主配置与命令](server_config_commands.md)。

## 游戏一句话说明

Infinite Card 是一个 Minecraft 1.20.1 Fabric 卡牌战斗模组。它把卡牌战斗放进 Minecraft 世界内：玩家在四条牌道上抽牌、出牌、献祭、使用道具、处理敌方 incoming，沿着 roguelike 路线获得奖励、事件和 Boss 战。
