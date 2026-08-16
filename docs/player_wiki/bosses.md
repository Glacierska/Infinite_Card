# Boss 机制

[返回目录](README.md)

Boss 战不完全使用普通 pressure 胜负。Boss 有独立血量、Bossbar、预警 lane 和特殊道具。

## 通用 Boss 规则

- Boss 战中玩家需要处理 Boss 专属机制并击杀 Boss。
- Boss 可能使用预警 lane，玩家需要提前移动、阻挡或准备道具。
- Boss 战可能修改玩家血量显示，玩家生命会通过原版血量栏或 Bossbar 相关 UI 表现。
- 部分 Boss 道具只在对应 Boss 战有意义。

## Ghast

核心机制：火球。

| 内容 | 说明 |
| --- | --- |
| 目标 | 击败 Ghast。 |
| 威胁 | Ghast 会准备火球 lane。 |
| 反制 | 使用 `fireball_block` 可以反弹火球。 |
| 学习点 | 识别预警 lane，提前准备 Boss 道具。 |

## Warden

核心机制：音波与声音。

| 内容 | 说明 |
| --- | --- |
| 目标 | 击败 Warden。 |
| 威胁 | Warden 会准备音波 lane，音波可以穿透单位并伤害玩家。 |
| 反制 | `wool` / `SILENT` 相关工具可帮助处理声音机制。 |
| 附加效果 | 音波命中单位时可能施加 `MIRE`，压制机动和空间类 sigil。 |
| 学习点 | 不是所有攻击都能靠前排完全挡住。 |

## Wither

核心机制：凋零骷髅头、凋零、增援。

| 内容 | 说明 |
| --- | --- |
| 目标 | 击败 Wither。 |
| 威胁 | Wither 可用 skull lane 制造直接伤害或单位伤害。 |
| 状态 | `WITHER` 不造成持续伤害，会禁用死亡爆炸、分裂、虫蚀、死亡产资源和死亡丝缠绕。 |
| 战斗压力 | Wither Boss 会通过增援和持续消耗考验清场能力。 |
| 学习点 | 死亡触发构筑并非永远可靠，需要防凋零。 |

## Ender Dragon

核心机制：俯冲和横扫。

| 内容 | 说明 |
| --- | --- |
| 目标 | 击败 Ender Dragon。 |
| 行动 | Dragon 会在俯冲和横扫之间变化。 |
| 俯冲 | 通常针对单条 lane。 |
| 横扫 | 影响相邻区域或推动单位，要求玩家判断站位。 |
| 学习点 | End 主题强调飞行、空间、移动和 lane 判断。 |

## Boss 调试命令

这些命令主要给服主、测试者或排查问题使用：

```mcfunction
/ic battle boss ghast
/ic battle boss warden
/ic battle boss wither
/ic battle boss dragon
```
