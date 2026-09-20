# 服主配置与命令

[返回目录](README.md)

## 全局配置文件

玩家/服主配置文件位于：

```text
config/infinite_card/config.json
```

如果是自定义客户端或服务器实例，路径在该实例目录下。

配置由服务端权威读取。修改后使用 `/ic config reload`；若校验失败，应保留上一份可用配置并查看服务端日志。不要从客户端提交或覆盖服务器配置。

## 常见配置项

| 字段 | 作用 |
| --- | --- |
| `enabledOnStartup` | 服务器启动时是否默认启用 Infinite Card。 |
| `defaultLanguage` | 新玩家默认语言，当前支持 `zh_cn` 和 `en_us`。 |
| `defaultDifficulty` | 新玩家默认难度：`newcomer`、`intern`、`veteran`、`master`。 |
| `allowPlayerDifficultySelection` | 是否允许玩家自己切换难度。 |
| `defaultBgmEnabled` | 新玩家默认是否开启 BGM。 |
| `allowPlayerBgmToggle` | 是否允许玩家自己开关 BGM。 |

## 玩家常用命令

```mcfunction
/ic run start
/ic run state
/ic run map
/ic run abandon
/ic lang
/ic lang zh_cn
/ic lang en_us
```

## 服主和恢复命令

```mcfunction
/ic status
/ic enable
/ic disable
/ic restart
/ic config path
/ic config reload
```

说明：

- `/ic status` 查看模组运行开关。
- `/ic enable` 启用模组并同步玩家热栏入口。
- `/ic disable` 禁用模组并清理玩家运行状态。
- `/ic restart` 重置当前玩家 Infinite Card 状态，适合处理卡住。
- `/ic config path` 显示配置文件路径。
- `/ic config reload` 重新读取配置。

## 战斗调试命令

这些命令主要用于测试或排查，不建议普通玩家依赖：

```mcfunction
/ic battle start
/ic battle state
/ic battle end
/ic battle log
/ic battle rewards
/ic battle boss ghast
/ic battle boss warden
/ic battle boss wither
/ic battle boss dragon
/ic battle debug chaos list
/ic battle debug chaos contact <lane>
/ic battle debug chaos superposition <lane>
/ic battle debug chaos boundary <lane> <sigil> <weight>
```

混沌调试命令只作用于当前战斗中的己方单位。`contact` 和 `superposition` 主动触发叠相；`boundary` 可直接注入 `GRAY_AREA`、`SHABRIRI_GRAPE`、`TRANSCENDENT_ASCENSION`、`ZERO_SUM_WAGER` 或 `LIFE_LINK`，熵权范围为 1-4。失序相的随机池已经接入正式规则，调试命令只用于观察当前状态，不会替代局外法典事务。

## 发给玩家的最低说明

如果你是服主，发布服务器时至少告诉玩家：

1. 按 `R` 或使用热栏地图物品开始。
2. 战斗中右键桶抽牌，右键绿色 lane 出牌，敲铃结束回合。
3. 卡住时输入 `/ic restart`。
4. 图鉴和当前卡池都在热栏物品里。
