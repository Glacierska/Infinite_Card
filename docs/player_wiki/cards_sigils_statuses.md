# 卡牌、印记与状态

[返回目录](README.md)

服务器可以通过 `cards.json` 覆盖官方默认数值。因此本页表格表示默认卡池；实际数值以服务器配置、游戏内卡池 GUI 和图鉴为准。

费用格式：

```text
材料/献祭
```

## 默认卡池

| ID | 类型 | 费用 | 攻/血 | 稀有度 | 主题 | Sigils |
| --- | --- | --- | --- | --- | --- | --- |
| `chicken` | 生物 | 0/0 | 0/1 | Common | Plains | `RESOURCE_ON_DEATH` |
| `zombie` | 生物 | 2/0 | 1/3 | Common | Plains | - |
| `skeleton` | 生物 | 2/0 | 2/1 | Common | Plains | - |
| `creeper` | 生物 | 2/0 | 1/1 | Common | Plains | `EXPLODE_ON_DEATH` |
| `slime` | 生物 | 2/0 | 1/2 | Common | Swamp | `SPLIT` |
| `slimelet` | 生物 | 0/0 | 1/1 | Common | Swamp | `TOKEN` |
| `spider` | 生物 | 1/1 | 1/2 | Common | Cave | `WEB_ON_DEATH` |
| `husk` | 生物 | 3/0 | 2/2 | Common | Desert | `ARMOR` |
| `drowned` | 生物 | 3/1 | 3/2 | Common | Ocean Ruins | `PIERCING` |
| `cave_spider` | 生物 | 1/1 | 1/2 | Uncommon | Cave | `POISON` |
| `witch` | 生物 | 2/1 | 1/5 | Uncommon | Swamp | `POISON` |
| `blaze` | 生物 | 2/0 | 2/2 | Uncommon | Nether Fortress | `FLYING`, `BURNING` |
| `pillager` | 生物 | 2/0 | 1/2 | Uncommon | Village Raid | `FOCUS_FIRE` |
| `vindicator` | 生物 | 2/1 | 3/2 | Uncommon | Village Raid | - |
| `wither_skeleton` | 生物 | 2/1 | 2/2 | Uncommon | Nether Fortress | `WITHER` |
| `stray` | 生物 | 2/1 | 1/3 | Uncommon | Frozen | `CURSE` |
| `enderman` | 生物 | 2/1 | 1/3 | Rare | End, Swamp | `BLINK` |
| `evoker` | 生物 | 3/1 | 2/4 | Rare | Village Raid | `COMMAND` |
| `vex` | 生物 | 0/0 | 2/1 | Uncommon | Village Raid, End | `FLYING`, `TOKEN` |
| `pillager_captain` | 生物 | 3/0 | 2/3 | Legendary | Village Raid | `FOCUS_FIRE`, `RAID_BANNER` |
| `vindicator_captain` | 生物 | 3/1 | 4/3 | Legendary | Village Raid | `RAID_BANNER` |
| `evoker_captain` | 生物 | 4/1 | 2/4 | Legendary | Village Raid | `COMMAND`, `RAID_BANNER` |
| `ravager_captain` | 生物 | 4/2 | 5/6 | Legendary | Village Raid | `RAID_BANNER` |
| `illusioner` | 生物 | 3/1 | 1/4 | Rare | Village Raid | `CHAOS` |
| `illusioner_captain` | 生物 | 4/1 | 2/4 | Legendary | Village Raid | `CHAOS`, `RAID_BANNER` |
| `magma_cube` | 生物 | 2/1 | 2/2 | Uncommon | Nether Fortress | `SPLIT`, `BURNING` |
| `magma_cubelet` | 生物 | 0/0 | 1/1 | Common | Nether Fortress | `TOKEN`；由岩浆怪分裂生成 |
| `iron_golem` | 生物 | 3/1 | 3/6 | Rare | Village Defense | `GUARDIAN` |
| `ravager` | 生物 | 3/2 | 4/5 | Rare | Village Raid | - |
| `warden` | 生物 | 4/3 | 6/10 | Boss | Ancient City | - |
| `wither` | 生物 | 4/3 | 4/22 | Boss | Crypt, Nether Fortress | `FLYING`, `WITHER` |
| `pig` | 生物 | 1/0 | 1/3 | Common | Plains | - |
| `sheep` | 生物 | 0/1 | 1/2 | Common | Plains | `HYPNOSIS` |
| `cow` | 生物 | 2/0 | 2/3 | Common | Plains | - |
| `bee` | 生物 | 1/0 | 1/1 | Common | Plains | `POISON` |
| `wolf` | 生物 | 2/0 | 2/2 | Common | Plains, Frozen | `PACK_TACTICS` |
| `zombie_villager` | 生物 | 2/0 | 1/2 | Common | Plains, Crypt | `SACRIFICE_ON_DEATH` |
| `bat` | 生物 | 0/0 | 1/1 | Common | Crypt, Cave, Ancient City | `FLYING` |
| `silverfish` | 生物 | 1/0 | 1/1 | Common | Crypt, Cave, Ancient City | `INFEST` |
| `silverfish_larva` | 生物 | 0/0 | 0/1 | Common | Crypt, Cave, Ancient City | `TOKEN` |
| `frog` | 生物 | 2/0 | 1/3 | Common | Swamp | `MIRE` |
| `tadpole` | 生物 | 0/0 | 0/1 | Common | Swamp | `GROWTH` |
| `rabbit` | 生物 | 0/0 | 1/1 | Common | Desert, Frozen | - |
| `camel` | 生物 | 2/0 | 1/4 | Uncommon | Desert | `GUARDIAN`, `ARMOR` |
| `cod` | 生物 | 0/0 | 1/1 | Common | Ocean Ruins | - |
| `salmon` | 生物 | 1/0 | 1/2 | Common | Ocean Ruins | - |
| `pufferfish` | 生物 | 1/0 | 0/2 | Common | Ocean Ruins | `POISON`, `THORNS` |
| `turtle` | 生物 | 1/0 | 0/4 | Common | Ocean Ruins | `GUARDIAN`, `REACH` |
| `guardian` | 生物 | 2/1 | 3/4 | Uncommon | Ocean Ruins, Nether Fortress | `BURNING` |
| `zombified_piglin` | 生物 | 2/0 | 1/2 | Common | Nether Fortress | `BURNING` |
| `ghast` | 生物 | 3/1 | 3/3 | Boss | Nether Fortress, End | `FLYING`, `BURNING` |
| `strider` | 生物 | 2/0 | 1/3 | Common | Nether Fortress | `GUARDIAN`, `BURNING` |
| `endermite` | 生物 | 1/0 | 1/1 | Common | End | `INSTABILITY` |
| `shulker` | 生物 | 2/1 | 1/2 | Uncommon | End, Ocean Ruins | `GUARDIAN`, `VOID_LOCK` |
| `end_crystal` | 方块 | 0/0 | 0/3 | Boss | End | - |
| `ender_dragon` | 生物 | 4/3 | 5/26 | Boss | End | `FLYING` |
| `bread` | 道具 | 1/0 | - | Common | Utility | 治疗 |
| `tnt` | 道具 | 2/0 | - | Uncommon | Utility, Nether Fortress | 范围伤害 |
| `fireball_block` | 道具 | 0/0 | - | Uncommon | Boss Item | 反弹 Ghast 火球 |
| `wool` | 道具 | 1/0 | - | Uncommon | Boss Item | 静音 |

## Sigil 规则

| Sigil | 效果 |
| --- | --- |
| `FLYING` | 若正对防守者没有 `REACH`，可以越过单位直接攻击。 |
| `REACH` | 可以阻止 `FLYING` 越过。 |
| `GUARDIAN` | 拦截相邻空 lane 的直接攻击。 |
| `PACK_TACTICS` | 攻击力增加，数值等于己方场上 `PACK_TACTICS` 单位数量。 |
| `FOCUS_FIRE` | 正对 lane 有防守者时攻击 +1。 |
| `RAID_BANNER` | 己方场上首个生效旗帜单位使相邻友方攻击 +1。 |
| `COMMAND` | 每场战斗一次，攻击前在己方空 lane 召唤 `vex`。 |
| `BLINK` | 如果正对有敌人，攻击前尝试横移到相邻空 lane 并形成直接攻击。 |
| `VOID_LOCK` | 同 lane 对方单位攻击 -1。 |
| `INSTABILITY` | 攻击后尝试横移到相邻空 lane。 |
| `EXPLODE_ON_DEATH` | 死亡时爆炸，伤害附近单位。 |
| `POISON` | 造成伤害后使存活目标中毒。 |
| `THORNS` | 每次受到攻击后对攻击者返还 1 点伤害；反击会触发自身的攻击状态词条，但不会递归触发反伤。 |
| `WITHER` | 造成伤害后使存活目标凋零。 |
| `BURNING` | 造成伤害后点燃存活目标 1 回合。 |
| `CURSE` | 造成伤害后使目标下一次攻击 -1。 |
| `MIRE` | 造成伤害后使目标陷入泥沼。 |
| `HYPNOSIS` | 造成伤害后使目标催眠。处于催眠状态的生物不能被献祭。若目标血量归零，则保持在场但不再阻挡对位；延迟期间该生物不能进行任何行动，并在第二个催眠施加方回合行动前死亡。 |
| `CHAOS` | 造成伤害后，随机将既有负面状态施加给一个存活敌方单位。 |
| `RESOURCE_ON_DEATH` | 玩家单位死亡时获得 1 材料。 |
| `SACRIFICE_ON_DEATH` | 玩家单位死亡时获得 1 点献祭。 |
| `WEB_ON_DEATH` | 死亡时网住正对单位，使其跳过下一次攻击。 |
| `SPLIT` | 死亡后在原 lane 生成小型衍生物。 |
| `INFEST` | 死亡后在相邻空 lane 生成 `silverfish_larva`。 |
| `GROWTH` | 每个玩家回合开始生命和生命上限 +1，达到成体生命上限时变形成体。当前蝌蚪成长为青蛙。 |
| `ARMOR` | 完全免疫第一次受到的普通攻击伤害；真伤仍会绕过护甲。 |
| `PIERCING` | 攻击造成的全部伤害作为真伤，绕过护甲和伤害吸收；若被攻击单位因此死亡，溢出伤害直接结算给对方玩家，攻击敌方单位时则结算给 Boss。 |
| `TOKEN` | 标记衍生物，不代表可直接构筑的普通 0 费牌。 |
| `SILENT` | Boss 道具相关，主要用于 Warden 声音机制。 |
| `FIREBALL_BLOCK` | Boss 道具相关，用于 Ghast 火球反弹。 |
| `GRAY_AREA` | 按熵权沉默三路内相应混沌相的双方 Sigil；熵权 3 沉默失序相及以下单位，熵权 4 覆盖全场。被沉默单位作为来源的金血、Buff、免疫和持续 Sigil 效果也会停效，但普通 Debuff 保留。 |
| `SHABRIRI_GRAPE` | 每个所属方回合开始时，来源标记的攻击 Buff 累计增加 100 个百分点，并截断到熵权对应的 +75%/+150%/+225%/+300% 上限；附加部分为贯穿真伤。癫火对除持有者外的所有友方各造成 1 点真伤，不施加 `BURNING`。 |
| `TRANSCENDENT_ASCENSION` | 首次生成时获得基础生命 50%/100%/150%/200% 的来源标记伤害吸收（金血），总耐久为 150%/200%/250%/300%；普通伤害经护甲处理后先扣金血，真伤绕过护甲与金血。原有净化和临时 Debuff 免疫机制保留，高熵权会扩展给友方。 |
| `ZERO_SUM_WAGER` | 每个所属方回合开始时，双方各有 50% 概率承担 2/3/5/8 点真伤。己方从持有者自身开始，敌方从对位开始；溢出伤害按左、右向外追债。 |
| `LIFE_LINK` | 将 50%/75%/100%/100% 的普通伤害按距离由近到远转移给其他存活友方，无法承担的余量返回持有者；真伤不转移。熵权 3、4 还会转移 Debuff。 |
| `DISSONANCE` | 失调：叠相标记。通过混沌接触后，单位在同类型 Sigil 中等概率抽取副词条；每次所属方行动结束时锁定其中一个，头顶只显示当前生效词条。 |

以上五种越界 Sigil 已注册规则、存档和混沌法典投放，不会进入普通卡池或普通奖励。生物头顶将普通 Sigil 与越界 Sigil 分成两行显示，五种越界 Sigil 使用互不相同的颜色，名称后以 `I` / `II` / `III` / `IV` 显示当前超越系数。完整相变与解锁规则见 [混沌系统](chaos_system.md)。

## 战斗小数

- 卡牌基础配置仍使用整数攻血；单位进入棋盘后，攻击、生命、伤害、治疗和成长统一保留一位小数。
- 百分比攻击加成在固定攻击修正后计算，并归一到一位小数。
- 材料、献祭、压力、回合、路线和波次仍是整数计数。

## 状态规则

| 状态 | 来源 | 效果 |
| --- | --- | --- |
| Burning | `BURNING`、部分 Boss 机制 | 回合开始受到 1 点伤害。 |
| 癫火 | `SHABRIRI_GRAPE` | 每个持有者所属方回合开始时，对除持有者外的全部友方各造成 1 点真伤；不施加或复用 `BURNING`。 |
| Poison | `POISON` | 目标下一次攻击时禁用 `PACK_TACTICS`、`FOCUS_FIRE`、`RAID_BANNER`、`COMMAND`、`BURNING`，攻击后移除。 |
| Wither | `WITHER`、部分 Boss 机制 | 不造成持续伤害；禁用亡语触发：`EXPLODE_ON_DEATH`、`SPLIT`、`INFEST`、`RESOURCE_ON_DEATH`、`SACRIFICE_ON_DEATH`、`WEB_ON_DEATH`。 |
| Mire | `MIRE`、部分 Boss 机制 | 目标下一次攻击时禁用 `FLYING`、`BLINK`、`INSTABILITY`、`VOID_LOCK`，攻击后移除，不跳过基础攻击。 |
| Webbed | `WEB_ON_DEATH`、部分词缀或机制 | 跳过下一次攻击，然后移除。 |
| Cursed | `CURSE`、部分 Boss 机制 | 下一次攻击 -1，然后移除。 |

## 重要交互

- `WITHER` 可以阻止史莱姆分裂、蠹虫虫蚀、蜘蛛死亡网住、鸡死亡产材料、僵尸村民死亡产献祭和苦力怕死亡爆炸。
- 超凡升天的金血只吸收经护甲处理后的普通伤害；癫火与零和赌契的真伤都会绕过金血。
- 灰域会沿来源标记停用越界 Sigil 已产生的持续效果；数值保留，解除沉默后恢复。名称浮标以橙色显示夏波莉莉的附加贯穿伤，并用罗马数字显示越界 Buff 的熵权。
- 灰域沉默状态显示为 `[图标 * ∞]`；生命联结被灰域沉默时立即停止伤害和 Debuff 转移。
- `MIRE` 不会让敌人罚站；它只压制飞行、闪现、横移和虚空锁定。
- `POISON` 更适合反制狼群、掠夺者和唤魔者。
- `TOKEN` 牌通常由其它卡或机制生成，不按普通可打出 0 费牌评价。
