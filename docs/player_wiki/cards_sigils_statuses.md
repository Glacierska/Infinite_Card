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
| `husk` | 生物 | 2/0 | 1/1 | Common | Desert | `ARMOR` |
| `drowned` | 生物 | 2/0 | 1/3 | Common | Ocean Ruins | - |
| `cave_spider` | 生物 | 1/1 | 1/2 | Uncommon | Cave | `POISON` |
| `witch` | 生物 | 2/1 | 1/5 | Uncommon | Swamp | `POISON` |
| `blaze` | 生物 | 2/0 | 2/2 | Uncommon | Nether Fortress | `FLYING`, `BURNING` |
| `pillager` | 生物 | 2/0 | 1/2 | Uncommon | Village Raid | `FOCUS_FIRE` |
| `vindicator` | 生物 | 2/1 | 3/2 | Uncommon | Village Raid | - |
| `wither_skeleton` | 生物 | 2/1 | 2/2 | Uncommon | Nether Fortress | `WITHER` |
| `stray` | 生物 | 2/1 | 1/3 | Uncommon | Frozen | `CURSE` |
| `enderman` | 生物 | 2/1 | 1/3 | Rare | End | `BLINK` |
| `evoker` | 生物 | 3/1 | 2/4 | Rare | Village Raid | `COMMAND` |
| `vex` | 生物 | 0/0 | 0/1 | Uncommon | Village Raid, End | `FLYING`, `TOKEN` |
| `magma_cube` | 生物 | 2/1 | 2/2 | Uncommon | Nether Fortress | `SPLIT`, `BURNING` |
| `iron_golem` | 生物 | 3/1 | 3/6 | Rare | Village Defense | `GUARDIAN` |
| `ravager` | 生物 | 3/2 | 4/5 | Rare | Village Raid | - |
| `warden` | 生物 | 4/3 | 6/10 | Boss | Ancient City | - |
| `wither` | 生物 | 4/3 | 4/22 | Boss | Crypt, Nether Fortress | `FLYING`, `WITHER` |
| `pig` | 生物 | 1/0 | 1/3 | Common | Plains | - |
| `sheep` | 生物 | 1/0 | 1/2 | Common | Plains | - |
| `cow` | 生物 | 2/0 | 2/3 | Common | Plains | - |
| `bee` | 生物 | 1/0 | 1/1 | Common | Plains | `POISON` |
| `wolf` | 生物 | 2/0 | 2/2 | Common | Plains, Frozen | `PACK_TACTICS` |
| `zombie_villager` | 生物 | 2/0 | 1/2 | Common | Plains, Crypt | - |
| `bat` | 生物 | 0/0 | 1/1 | Common | Crypt, Cave, Ancient City | `FLYING` |
| `silverfish` | 生物 | 1/0 | 1/1 | Common | Crypt, Cave, Ancient City | `INFEST` |
| `silverfish_larva` | 生物 | 0/0 | 0/1 | Common | Crypt, Cave, Ancient City | `TOKEN` |
| `frog` | 生物 | 2/0 | 1/3 | Common | Swamp | `MIRE` |
| `tadpole` | 生物 | 0/0 | 0/1 | Common | Swamp | `GROWTH` |
| `rabbit` | 生物 | 0/0 | 1/1 | Common | Desert, Frozen | - |
| `camel` | 生物 | 2/0 | 1/4 | Uncommon | Desert | `GUARDIAN`, `ARMOR` |
| `cod` | 生物 | 0/0 | 1/1 | Common | Ocean Ruins | - |
| `salmon` | 生物 | 1/0 | 1/2 | Common | Ocean Ruins | - |
| `pufferfish` | 生物 | 1/0 | 0/2 | Common | Ocean Ruins | `POISON` |
| `turtle` | 生物 | 1/0 | 0/4 | Common | Ocean Ruins | `GUARDIAN` |
| `guardian` | 生物 | 2/1 | 3/4 | Uncommon | Ocean Ruins, Nether Fortress | `BURNING` |
| `zombified_piglin` | 生物 | 2/0 | 1/2 | Common | Nether Fortress | `BURNING` |
| `ghast` | 生物 | 3/1 | 3/3 | Boss | Nether Fortress, End | `FLYING`, `BURNING` |
| `strider` | 生物 | 2/0 | 1/2 | Common | Nether Fortress | `BURNING` |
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
| `COMMAND` | 每场战斗一次，攻击前在己方空 lane 召唤 `vex`。 |
| `BLINK` | 如果正对有敌人，攻击前尝试横移到相邻空 lane 并形成直接攻击。 |
| `VOID_LOCK` | 同 lane 对方单位攻击 -1。 |
| `INSTABILITY` | 攻击后尝试横移到相邻空 lane。 |
| `EXPLODE_ON_DEATH` | 死亡时爆炸，伤害附近单位。 |
| `POISON` | 造成伤害后使存活目标中毒。 |
| `WITHER` | 造成伤害后使存活目标凋零。 |
| `BURNING` | 造成伤害后点燃存活目标 1 回合。 |
| `CURSE` | 造成伤害后使目标下一次攻击 -1。 |
| `MIRE` | 造成伤害后使目标陷入泥沼。 |
| `RESOURCE_ON_DEATH` | 玩家单位死亡时获得 1 材料。 |
| `WEB_ON_DEATH` | 死亡时网住正对单位，使其跳过下一次攻击。 |
| `SPLIT` | 死亡后在原 lane 生成小型衍生物。 |
| `INFEST` | 死亡后在相邻空 lane 生成 `silverfish_larva`。 |
| `GROWTH` | 每个玩家回合开始生命和生命上限 +1，达到成体生命上限时变形成体。当前蝌蚪成长为青蛙。 |
| `ARMOR` | 第一次受到伤害时减少 1 点伤害。 |
| `TOKEN` | 标记衍生物，不代表可直接构筑的普通 0 费牌。 |
| `SILENT` | Boss 道具相关，主要用于 Warden 声音机制。 |
| `FIREBALL_BLOCK` | Boss 道具相关，用于 Ghast 火球反弹。 |

## 状态规则

| 状态 | 来源 | 效果 |
| --- | --- | --- |
| Burning | `BURNING`、部分 Boss 机制 | 回合开始受到 1 点伤害。 |
| Poison | `POISON` | 目标下一次攻击时禁用 `PACK_TACTICS`、`FOCUS_FIRE`、`COMMAND`，攻击后移除。 |
| Wither | `WITHER`、部分 Boss 机制 | 回合开始受到 1 点伤害，并禁用死亡触发：`EXPLODE_ON_DEATH`、`SPLIT`、`INFEST`、`RESOURCE_ON_DEATH`、`WEB_ON_DEATH`。 |
| Mire | `MIRE`、部分 Boss 机制 | 目标下一次攻击时禁用 `FLYING`、`BLINK`、`INSTABILITY`、`VOID_LOCK`，攻击后移除，不跳过基础攻击。 |
| Webbed | `WEB_ON_DEATH`、部分词缀或机制 | 跳过下一次攻击，然后移除。 |
| Cursed | `CURSE`、部分 Boss 机制 | 下一次攻击 -1，然后移除。 |

## 重要交互

- `WITHER` 可以阻止史莱姆分裂、蠹虫寄生、蜘蛛死亡网住、鸡死亡产材料和苦力怕死亡爆炸。
- `MIRE` 不会让敌人罚站；它只压制飞行、闪现、横移和虚空锁定。
- `POISON` 更适合反制狼群、掠夺者和唤魔者。
- `TOKEN` 牌通常由其它卡或机制生成，不按普通可打出 0 费牌评价。

