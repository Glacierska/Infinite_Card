# 事件与战斗词缀

[返回目录](README.md)

## 路线事件是什么

事件节点会给玩家 A/B 选择。当前事件系统支持条件分支：同一个 A 或 B 选项可能因为牌组、深度、压力和历史旗标而出现不同版本。

常见效果：

- 获得一张指定卡。
- 从某个主题卡池获得一张卡。
- 获得金币。
- 调整下一场战斗起始 pressure。
- 设置隐藏旗标，让后续事件出现不同分支。

## 当前事件

| 事件 | 主题倾向 | 典型选择 |
| --- | --- | --- |
| Abandoned Minecart | Cave, Nether Fortress, Ancient City | 获得道具；或降低下一战 pressure 并获得普通生物。 |
| Village Aid | Plains, Village Raid | 接受补给降低 pressure；或获得 Plains/Village 主题牌。 |
| Broken Altar | Crypt, Ancient City | 获得高费牌；或承担风险获得死亡触发牌。 |
| Lava Rift | Nether Fortress, Desert Temple | 获得 Burning 牌；或获得 TNT 并提高下一战压力；燃烧构筑可出现吸收火焰分支。 |
| Mossy Hatchery | Swamp, Plains | 获得蝌蚪/沼泽牌；或离开泥沼降低压力。 |
| Sunken Vault | Ocean Ruins | 获得 Ocean 主题牌、Guardian、道具或金币。 |
| Sealed Chamber | Desert Temple | 获得 Desert 主题牌、Camel、金币或承担诅咒风险。 |
| Pillager Raid Remnant | Village Raid, Plains | 获得 Pillager/Vindicator、TNT、金币或安全路线。 |

## 战斗词缀是什么

战斗词缀是附加在单场战斗上的规则修饰器，用于让战斗更有变化。当前已实现的代码级词缀包括：

| 词缀 | 危险度 | 效果 |
| --- | --- | --- |
| `NONE` | 0 | 无额外规则。 |
| `HORDE` | 2 | 敌方牌组更偏向低费普通生物，形成铺场压力。 |
| `REINFORCEMENTS` | 1 | 敌方牌组追加低费主题生物，通常提供额外奖励或风险补偿。 |
| `RICH_VEIN` | 1 | 深度较高时追加低费主题敌人，表现为资源/节奏加速下的额外压力。 |

## 设计中但不一定已进入正式随机池的词缀

部分文档中会出现 `eye_of_the_storm`、`quicksand`、`blood_moon` 等设计草案。这些是后续内容方向，不一定已经在正式战斗选择器中启用。

重要区别：

- `MIRE` 现在是反机动状态，不再跳过攻击。
- 如果某个词缀需要“跳过下一次攻击”，应使用 `webbed` 硬控。

