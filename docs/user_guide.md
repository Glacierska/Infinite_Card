# Infinite Card 使用说明与玩法指南

本文档说明当前版本 Infinite Card Mod 的使用方法、局内交互、基础规则和调试命令。当前项目仍处于原型阶段，重点是验证“Minecraft 世界内卡牌对战”的核心体验。

## 1. 当前玩法定位

Infinite Card 是一个基于 Minecraft 世界交互的卡牌对战原型。玩家不通过传统 GUI 打牌，而是在世界中生成一块战斗棋盘，通过木桶、钟、盔甲架、卡牌物品和实体单位完成一场战斗。

当前核心循环：

```text
创建战斗棋盘
-> 右键木桶抽牌
-> 手持卡牌右键槽位打出
-> 使用道具牌或献祭单位
-> 右键钟结束回合
-> 敌方行动
-> 重复直到胜利或失败
```

## 2. 快速开始

进入游戏后执行：

```mcfunction
/ic arena create
```

这会在玩家脚下附近创建一块 Infinite Card 战斗棋盘，并自动开始一场战斗。

如果已经存在旧棋盘，建议先执行：

```mcfunction
/ic arena restore
```

再重新创建：

```mcfunction
/ic arena create
```

## 3. 战斗棋盘组成

创建 arena 后，世界中会出现以下组件：

### 3.1 己方槽位

绿色槽位是玩家单位槽位。当前共有 4 条 lane，编号逻辑为：

```text
0 1 2 3
```

玩家的生物牌、方块牌只能打到己方绿色槽位。

### 3.2 敌方槽位

红色槽位是敌方单位槽位。敌方行动后会把 incoming 单位部署到这些槽位。

### 3.3 Incoming 区域

橙色槽位是敌方预告区域，上方有 `Incoming` 标签。这里显示即将入场的敌方单位。

### 3.4 Main Deck 木桶

左侧木桶，标签为：

```text
Main Deck
```

普通右键：从主牌堆抽 1 张牌。  
潜行右键：打开木桶，保留调试用途。

### 3.5 Side Deck 木桶

右侧木桶，标签为：

```text
Side Deck
```

普通右键：从副牌堆抽 1 张牌。  
潜行右键：打开木桶，保留调试用途。

### 3.6 End Turn 钟

两个木桶中间有一个钟，标签为：

```text
End Turn
```

普通右键钟：结束当前回合。

### 3.7 多功能书与 Sacrifice Axe

战斗开始时，玩家会自动获得两件临时战斗工具：

```text
Infinite Card Guide
Sacrifice Axe
```

`Infinite Card Guide` 是多功能书，当前包含：

- 当前战斗牌池统计。
- 基础操作说明。

`Sacrifice Axe` 是专用献祭斧。手持该斧左键己方场上的视觉生物，可以献祭该单位。

这两件工具会在战斗开始时发放，并在战斗结束或 arena 恢复时自动移除。

## 4. 基础操作

### 4.1 抽牌

右键 `Main Deck` 或 `Side Deck` 木桶抽牌。

抽牌限制：

- 只有当前回合需要抽牌时才能抽。
- 每回合通常只能从主牌堆或副牌堆中选择一个来源抽 1 张。
- 抽到的牌会进入玩家背包。

若当前不能抽牌，actionbar 会显示失败原因。

### 4.2 打出单位牌

手持卡牌，右键己方绿色槽位。

成功后：

- 消耗手中 1 张对应卡牌。
- 在对应 lane 生成 Minecraft 实体作为视觉单位。
- 同步棋盘状态。
- 播放出牌音效。

失败原因可能包括：

- 材料不足。
- 献祭数不足。
- 槽位已被占用。
- 当前阶段不能打牌。
- 目标不是己方槽位。

### 4.3 使用道具牌

当前已有道具牌：

```text
bread
tnt
```

手持道具牌右键目标槽位即可使用。

`bread`：

- 只能以己方单位为目标。
- 治疗目标单位 2 点生命。

`tnt`：

- 可以以己方或敌方槽位为目标。
- 对目标 lane 附近范围造成伤害。

### 4.4 献祭单位

手持战斗开始时发放的 `Sacrifice Axe`，左键己方场上的视觉生物。

成功后：

- 该 lane 的己方单位被献祭。
- 获得献祭资源。
- 棋盘同步。
- actionbar 显示当前献祭数。

注意：

- 只能献祭己方单位。
- 左键敌方单位会被拒绝。
- 未持专用献祭斧左键己方单位会提示需要献祭斧。

### 4.5 结束回合

右键 `End Turn` 钟。

结束回合后：

- 玩家单位攻击。
- 敌方进行攻击与部署。
- 进入下一玩家回合。
- actionbar 显示新状态。

## 5. 局内状态显示

当前版本会每秒在 actionbar 显示一次战斗状态：

```text
Turn 2 | MAIN_ACTION | Mat 1/2 | Pressure 0 | Draw yes
```

字段含义：

- `Turn`：当前回合数。
- `MAIN_ACTION`：当前战斗阶段。
- `Mat`：当前材料 / 最大材料。
- `Pressure`：压力值。
- `Draw yes/no`：当前是否需要抽牌。

## 6. 胜负与恢复

战斗结束后会在聊天栏提示：

```text
Infinite Card: Victory.
```

或：

```text
Infinite Card: Defeat.
```

当前实现会在战斗结束后恢复 arena 占用的空间，并清理视觉实体、标签和棋盘方块。

## 7. 当前内置卡牌

### 7.1 生物牌

| ID | 类型 | 费用 | 攻击 | 生命 | 说明 |
|---|---|---:|---:|---:|---|
| `chicken` | 生物 | 0 | 0 | 1 | 低成本单位，常见于副牌堆 |
| `zombie` | 生物 | 1 | 1 | 2 | 基础单位 |
| `skeleton` | 生物 | 1 | 1 | 1 | 低生命基础攻击单位，音效为弓箭 |
| `creeper` | 生物 | 1 | 1 | 1 | 带死亡爆炸标签，效果仍在扩展中 |
| `slime` | 生物 | 1 | 1 | 2 | 带分裂标签，效果仍在扩展中 |
| `slimelet` | 生物 | 0 | 1 | 1 | 派生小型单位 |
| `blaze` | 生物 | 2 | 2 | 2 | 较强单位 |
| `iron_golem` | 生物 | 2 + 1 献祭 | 3 | 6 | 高生命高攻击单位 |

### 7.2 道具牌

| ID | 类型 | 费用 | 效果 |
|---|---|---:|---|
| `bread` | 道具 | 1 | 治疗己方单位 2 点生命 |
| `tnt` | 道具 | 2 | 对目标 lane 附近单位造成范围伤害 |

## 8. 主要命令

### 8.0 Roguelike Run 命令

开始一次简单冒险：

```mcfunction
/ic run start
```

查看当前 run 状态：

```mcfunction
/ic run state
```

查看当前 run 地图：

```mcfunction
/ic run map
```

选择一个可用节点：

```mcfunction
/ic run choose <nodeId>
```

放弃当前 run：

```mcfunction
/ic run abandon
```

当前第一版 run 使用固定路线图：

```text
[0] START
 -> [1] BATTLE 或 [2] EVENT
 -> [3] BATTLE 或 [4] REST
 -> [5] ELITE
 -> [6] BOSS
```

节点说明：

- `BATTLE`：普通战斗节点，选择后会生成 arena 并开始战斗。
- `ELITE`：精英战斗节点，敌方牌组更强。
- `BOSS`：Boss 战斗节点，胜利后 run 完成。
- `EVENT`：事件节点，会从废弃矿车、村庄援助、破损祭坛、熔岩裂隙等事件中按主题和当前卡组自动结算一个路线奖励或下一战 pressure 代价。
- `REST`：休息节点，会打开休整选项，可获得金币、招募主题牌或精简重复牌。

Run 战斗胜利后会打开奖励草案，选择奖励后回到地图；失败后 run 失败。

### 8.1 Arena 命令

创建世界棋盘并开始战斗：

```mcfunction
/ic arena create
```

同步棋盘视觉：

```mcfunction
/ic arena sync
```

恢复 arena 占用空间并清理实体：

```mcfunction
/ic arena restore
```

### 8.2 卡牌命令

给予指定卡牌：

```mcfunction
/ic card give <cardId> [count]
```

示例：

```mcfunction
/ic card give zombie 4
/ic card give bread 1
/ic card give tnt 1
```

`cardId` 支持自动补全。

### 8.3 战斗命令

单独开始战斗：

```mcfunction
/ic battle start
```

查看战斗状态：

```mcfunction
/ic battle state
```

获得状态书：

```mcfunction
/ic battle book
```

从命令打出手牌：

```mcfunction
/ic battle play <handIndex> <lane>
```

献祭指定 lane：

```mcfunction
/ic battle sacrifice <lane>
```

使用道具牌：

```mcfunction
/ic battle use <handIndex> <player|enemy> <lane>
```

抽牌：

```mcfunction
/ic battle draw <deck|side>
```

结束回合：

```mcfunction
/ic battle end
```

查看战斗日志：

```mcfunction
/ic battle log
```

查看奖励：

```mcfunction
/ic battle rewards
```

选择奖励：

```mcfunction
/ic battle reward <index>
```

调整压力值：

```mcfunction
/ic battle pressure <amount>
```

开启或关闭 debug 模式：

```mcfunction
/ic battle debug <on|off>
```

## 9. Debug 模式

Debug 模式用于快速测试局内交互。

开启：

```mcfunction
/ic battle debug on
```

关闭：

```mcfunction
/ic battle debug off
```

Debug 模式下：

- 打牌不受材料限制。
- 打牌不受献祭限制。
- 适合测试槽位交互、实体生成、道具效果和回合流程。

建议正式测试费用和献祭系统时关闭 debug：

```mcfunction
/ic battle debug off
```

## 10. 推荐测试流程

### 10.1 快速交互测试

```mcfunction
/ic arena restore
/ic arena create
/ic battle debug on
```

然后：

1. 右键木桶抽牌。
2. 手持单位牌右键绿色槽位。
3. 手持道具牌右键目标槽位。
4. 右键钟结束回合。
5. 观察 actionbar、音效和实体同步。

### 10.2 献祭测试

```mcfunction
/ic arena restore
/ic arena create
/ic battle debug off
/ic card give chicken 1
/ic card give iron_golem 1
```

然后：

1. 打出 `chicken`。
2. 手持战斗开始时发放的献祭斧左键己方鸡。
4. 获得献祭资源。
5. 尝试打出 `iron_golem`。

### 10.3 道具测试

```mcfunction
/ic arena restore
/ic arena create
/ic battle debug on
/ic card give zombie 1
/ic card give bread 1
/ic card give tnt 1
```

然后：

1. 打出 `zombie`。
2. 手持 `bread` 右键己方 zombie 槽位，测试治疗。
3. 等敌方部署后，手持 `tnt` 右键敌方槽位，测试伤害。

## 11. 当前限制

当前版本仍是原型，存在以下限制：

- 没有正式 GUI。
- 奖励选择仍主要依赖命令。
- Roguelike 冒险地图尚未实现。
- 部分卡牌标签已经定义，但具体效果还未全部接入。
- 战斗平衡只是调试级别。
- 木桶抽牌、钟结束回合、斧子献祭是当前主要世界交互方案。

## 12. 后续开发方向

建议后续按以下顺序推进：

1. 优化局内可读性：槽位状态、单位血量变化、伤害反馈。
2. 完善卡牌关键词效果：远程、爆炸、分裂、守护等。
3. 将奖励选择世界化。
4. 接入 Roguelike 冒险状态：地图、节点、牌组成长、事件。
5. 将单场战斗从 debug deck 切换为冒险牌组。
