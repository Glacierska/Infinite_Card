# 竞技对战

[返回目录](README.md)

竞技是 build `09011401` 正式开放的 PvP 模式。它与冒险共用永久仓库，但使用独立构筑、邀请和结算流程，不会推进冒险路线。

## 开始对战

1. 在模式入口选择竞技。
2. 打开 `PvP 构筑`，选择官方预设或保存自己的合法牌组。
3. 使用对手物品循环选择可参与的在线玩家。
4. 发送邀请；对方可在消息栏接受或拒绝。
5. 邀请接受后双方确认“准备”，棋盘才会创建。

玩家处于冒险、其他战斗或待处理 PvP 会话时不能加入新的决斗。邀请会在 30 秒后过期；双方准备前取消不计为已完成比赛。

## 构筑规则

| 项目 | 规则 |
| --- | --- |
| 主牌组 | 12 张 |
| 副牌组 | 8 张 |
| 普通卡复制上限 | 3 |
| 罕见卡复制上限 | 2 |
| 稀有/传奇复制上限 | 1 |
| 鸡复制上限 | 6 |
| 禁止构筑 | Boss 卡、机制生成的衍生卡 |

双方起手 4 张，后手额外获得 1 张鸡作为补偿。出牌费用、材料成长、献祭和大部分 Sigil 交互与通用 [战斗规则](battle_rules.md) 一致。

## 压力与回合

- 每次行动限时 90 秒，超时会自动结束当前行动。
- 压力达到 `+10` 或 `-10` 后，落后一方获得一个完整反击回合；若不能扳回则结算胜负。
- 压力达到 `+12` 或 `-12` 时立即突破并结算胜负。
- 玩家可以投降，也可以提议和棋；和棋必须由对方接受。

## 断线与恢复

战斗中断线有 90 秒重连宽限。及时返回会恢复到当前决斗；超过宽限时间按投降判负。准备阶段断线则终止尚未开始的会话。

## 比赛记录

使用热栏中的“比赛记录”查看最近比赛和牌组统计。当前记录是简要战绩，包含胜负、对手与最终压力；它不等同于逐回合录像。

## 命令入口

常用命令包括：

```mcfunction
/ic game pvp invite <玩家>
/ic game pvp accept <挑战者>
/ic game pvp reject <挑战者>
/ic game pvp ready
/ic game pvp status
/ic game pvp surrender
/ic game pvp cancel
/ic game exit
/ic spectate <玩家>
/ic spectate status
/ic spectate stop
/ic duel <玩家>
/ic duel deck <牌组ID>
/ic duel ready
/ic duel status
/ic duel surrender
/ic duel offer_draw
/ic duel accept_draw
/ic duel reject_draw
/ic duel cancel
```

正常游玩优先使用热栏和消息栏入口；命令主要用于无 GUI 操作或恢复。
