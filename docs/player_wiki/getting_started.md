# 安装与开始

[返回目录](README.md)

适用 build：`09011401`。

## 需求

- Minecraft `1.20.1`
- Fabric Loader
- Fabric API
- Infinite Card `beta-09011401` mod jar

客户端单人游玩时，把 Fabric API 和 Infinite Card jar 放进实例的 `mods` 文件夹。服务器游玩时，服务端也需要安装相同模组；玩家客户端也应安装 Infinite Card，以获得资源、图标、GUI 和显示效果。

## 选择模式

当前正式开放：

- **冒险**：构筑牌组，沿路线完成战斗、事件、休整和 Boss。
- **竞技**：从仓库构筑 PvP 牌组，邀请在线玩家进行决斗。

远征与据守不会出现在正常模式选择中。

## 开始一次冒险

主要入口有两种：

- 使用热栏里的 `Infinite Card Run Map` / `Start Infinite Card Run`。
- 如果有命令权限，输入 `/ic run start`。

开始冒险后，系统会给玩家一组锁定热栏物品。它们是主要交互入口，不建议丢弃或移动到箱子里。

## 主要热栏物品

| 物品 | 用途 |
| --- | --- |
| `Infinite Card Run Map` | 打开路线地图、开始 run、查看可选节点。 |
| `Infinite Card Settings` | 切换难度、BGM 等玩家设置。 |
| `Current Card Pool` | 打开当前卡池/牌组 GUI。 |
| `Mob Almanac` | 打开图鉴，查看已发现的生物、sigil、词缀、事件和 BGM。 |
| `Infinite Card Encyclopedia` | 打开游戏内百科；也可使用 `/ic guide`。 |
| `Abandon Infinite Card Run` | 在地图状态放弃当前 run。 |

竞技模式会改为显示仓库、PvP 构筑、对手选择、邀请、准备/状态和比赛记录等工具。完整流程见 [竞技对战](competitive.md)。

## 基本目标

一局冒险的目标是沿地图前进，完成普通战、精英战、事件、休整和 Boss 战。竞技的目标是在共享压力规则下击败另一名玩家；竞技不使用冒险路线和奖励流程。

## 语言

支持中文和英文：

```mcfunction
/ic lang
/ic lang zh_cn
/ic lang en_us
```

默认语言由服务器配置决定。当前默认配置为中文。

## 遇到卡住怎么办

如果战斗、路线或热栏进入异常状态，优先使用：

```mcfunction
/ic restart
```

它会清理当前玩家的 Infinite Card 运行状态、还原战斗场地，并重新同步热栏入口。

该命令会放弃当前运行状态，正常情况下应优先使用界面提供的返回、取消或放弃入口。
