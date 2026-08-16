# 生物状态显示系统草案

本文定义战斗单位被挂上状态后的显示规范和第一阶段实现范围。目标是把状态显示从中英文文本和系统 emoji 中解耦，改为 Minecraft 客户端资源内置的像素图标。

## 目标

- 生物头顶状态不显示中英文状态名。
- 不依赖操作系统 emoji，避免不同客户端字体显示不一致。
- 状态显示靠近生物名，降低信息分散。
- 图标资源由模组客户端资源包提供，后续新增状态只扩展图标表和映射。

## 头顶显示格式

单位主名牌格式：

```text
生物名 攻击/生命 [图标×数值] [图标×数值]
```

示例说明：

```text
僵尸 2/1 [燃烧图标×1]
蜘蛛 1/2 [蛛网图标×1]
凋零骷髅 3/2 [凋零图标×1] [燃烧图标×1]
```

玩家实际看到的是自定义图标，而不是“燃烧”“蛛网”等文字。

## 字符资源方案

状态图标使用 Unicode 私用区字符，并通过 Minecraft bitmap font 注入客户端：

```text
assets/infinite_card/font/status_icons.json
assets/infinite_card/textures/font/status_icons.png
```

第一阶段私用区分配：

| 状态 | 字符 | 含义 |
| --- | --- | --- |
| burning | `\uE101` | 燃烧 |
| poison | `\uE102` | 中毒 |
| wither | `\uE103` | 凋零 |
| webbed | `\uE104` | 蛛网/束缚 |
| cursed | `\uE105` | 诅咒 |
| gray_area | `\uE105` | 灰域沉默，复用诅咒图标并使用灰色 |
| mire | `\uE106` | 泥沼 |
| vulnerable | `\uE107` | 易伤/破甲，预留 |
| infested | `\uE108` | 寄生，预留 |
| shielded | `\uE109` | 护盾，预留 |
| marked | `\uE10A` | 标记，预留 |
| attack | `\uE10B` | 攻击数值图标 |
| health | `\uE10C` | 生命数值图标 |

## 状态数值含义

`×数值` 的含义由状态自身决定：

| 状态 | 数值含义 |
| --- | --- |
| burning | 剩余燃烧回合数 |
| poison | 当前实现为 1，单位完成下一次攻击尝试后移除 |
| wither | 凋零状态层数，当前实现为 1 |
| mire | 当前实现为 1，单位完成下一次攻击尝试后移除 |
| webbed | 剩余束缚回合数 |
| cursed | 剩余被削弱攻击次数 |
| gray_area | 持续到灰域来源失效，固定显示为 `[图标 * ∞]` |

## Sigil 双行

状态仍显示在单位主名牌中。Sigil 名称使用独立的盔甲架标签：第一行只显示普通 Sigil，第二行只显示越界 Sigil。每个越界 Sigil 名称后追加表示熵权的罗马数字 `I` / `II` / `III` / `IV`。越界 Sigil 颜色固定为灰域深灰、夏波莉莉的葡萄金色、超凡升天青色、零和赌契暗红、生命联结绿色。任一分类为空时不生成空标签行，后续 lane 状态和 Boss 警告从实际标签行数之后继续堆叠。

## 排序规则

头顶状态按固定优先级排列，避免刷新后图标顺序跳动：

```text
burning -> poison -> wither -> mire -> webbed -> cursed -> vulnerable -> infested -> shielded -> marked
```

## 与完整状态系统的关系

当前阶段只实现显示层统一，不强制一次性重构全部状态结算逻辑。

现有状态来源仍保持不变：

- `burningTurns`
- `webbedTurns`
- `cursedAttacks`
- `StatusEffect.POISON`
- `StatusEffect.WITHER`
- `StatusEffect.MIRE`

后续正式重构生物状态系统时，这些字段应收拢到统一的 `UnitStatusState`，但 UI 层可以继续复用本文件定义的图标字符和显示格式。
