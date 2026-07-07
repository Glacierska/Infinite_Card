# 安装与开始

[返回目录](README.md)

## 需求

- Minecraft `1.20.1`
- Fabric Loader
- Fabric API
- Infinite Card mod jar

客户端单人游玩时，把 Fabric API 和 Infinite Card jar 放进实例的 `mods` 文件夹。服务器游玩时，服务端也需要安装相同模组；玩家客户端也应安装 Infinite Card，以获得资源、图标、GUI 和显示效果。

## 开始一次 run

主要入口有三种：

- 按 `R` 打开 Infinite Card run 面板。
- 使用热栏里的 `Infinite Card Run Map` / `Start Infinite Card Run`。
- 如果有命令权限，输入 `/ic run start`。

开始 run 后，系统会给玩家几个锁定热栏物品。它们是主要交互入口，不建议丢弃或移动到箱子里。

## 主要热栏物品

| 物品 | 用途 |
| --- | --- |
| `Infinite Card Run Map` | 打开路线地图、开始 run、查看可选节点。 |
| `Infinite Card Settings` | 切换难度、BGM 等玩家设置。 |
| `Current Card Pool` | 打开当前卡池/牌组 GUI。 |
| `Mob Almanac` | 打开图鉴，查看已发现的生物、sigil、词缀、事件和 BGM。 |
| `Abandon Infinite Card Run` | 在地图状态放弃当前 run。 |

## 基本目标

一局 run 的目标是沿地图前进，完成普通战、精英战、事件、休整和 Boss 战。战斗中你要利用自己的牌组击败敌方压力或 Boss，战斗外通过奖励和事件强化牌组。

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

