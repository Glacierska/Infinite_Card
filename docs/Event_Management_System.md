# 事件管理系统

本文档说明路线事件系统的运行结构、配置格式和扩展方式。当前系统目标是让事件根据路线主题、牌组构筑、压力、历史选择等状态动态变化，而不是固定二选一。

## 运行流程

1. 玩家进入 `EVENT` 节点。
2. `RunEventResolver.selectEvent` 从事件库中筛选满足条件的事件，并按权重随机选择。
3. `RunState.openEvent` 记录当前事件，并把事件加入 `seenEventIds`。
4. 快捷栏生成 A/B 两个选项。每个选项会通过条件判断选择当前最合适的分支。
5. 玩家选择后，`RunEventResolver.resolve` 执行该分支的效果。
6. `RunState` 记录 `chosenEventOptionIds` 和 `eventFlags`，供后续事件继续判断。

## 配置文件

默认配置在：

`src/main/resources/data/infinite_card/run_events.json`

配置失败时，代码会回退到内置事件定义，避免运行崩溃。

## 事件结构

```json
{
  "id": "lava_rift",
  "base_weight": 1,
  "theme_weights": {
    "NETHER_FORTRESS": 4
  },
  "conditions": [],
  "options": []
}
```

- `id`：事件 ID，目前需要对应 `RunEventId` 枚举。
- `base_weight`：基础出现权重。
- `theme_weights`：路线主题额外权重。
- `conditions`：事件出现条件。
- `options`：事件选项分支。

## 选项结构

```json
{
  "choice": "B",
  "id": "absorb_flame",
  "name_key": "run_event.option.absorb_flame.name",
  "lore_key": "run_event.option.absorb_flame.lore",
  "item": "fire_charge",
  "priority": 10,
  "recommend_score": 4,
  "conditions": [
    { "type": "MIN_BURNING_COUNT", "value": 2 }
  ],
  "effects": [
    { "type": "GAIN_CARD_POOL", "pool": "BURNING" }
  ]
}
```

- `choice`：当前 UI 支持 `A` 和 `B`。
- `id`：分支 ID，会记录进历史。
- `name_key` / `lore_key`：本地化文本 key。
- `item`：快捷栏显示物品。
- `priority`：同一个 A/B 下多个分支同时满足时，取优先级最高的。
- `recommend_score`：自动推荐选项时的基础倾向。
- `conditions`：该分支出现条件。
- `effects`：选择后执行的效果。

## 条件类型

当前支持：

- `MIN_DEPTH` / `MAX_DEPTH`
- `MIN_EFFECTIVE_PRESSURE` / `MAX_EFFECTIVE_PRESSURE`
- `MIN_DECK_SIZE` / `MAX_DECK_SIZE`
- `MIN_ITEM_COUNT` / `MAX_ITEM_COUNT`
- `MIN_DEATH_TRIGGER_COUNT` / `MAX_DEATH_TRIGGER_COUNT`
- `MIN_BURNING_COUNT` / `MAX_BURNING_COUNT`
- `MIN_LOW_COST_COUNT` / `MAX_LOW_COST_COUNT`
- `THEME`
- `FLAG_PRESENT` / `FLAG_ABSENT`
- `EVENT_SEEN` / `EVENT_NOT_SEEN`

## 效果类型

当前支持：

- `GAIN_CARD_POOL`：从指定卡池获得 1 张牌。
- `GAIN_CARD`：获得指定卡牌。
- `NEXT_BATTLE_PRESSURE`：修改下一场起始压力。
- `NEXT_BATTLE_PRESSURE_BY_DEPTH`：根据深度修改下一场起始压力。
- `GAIN_GOLD`：获得金币。
- `SET_FLAG`：设置 run flag。

## 当前卡池

事件卡池由 `RunEventCardPool` 定义：

- `ITEM`
- `COMMON_CREATURE`
- `PLAINS_VILLAGE`
- `DEATH_TRIGGER`
- `HIGH_COST`
- `BURNING`
- `SWAMP`
- `OCEAN_RUINS`
- `DESERT_TEMPLE`
- `VILLAGE_RAID`
- `ANCIENT_CITY`
- `END`

奖励池会过滤 boss、token 和 end crystal。

## 当前事件

当前已实现 8 个路线事件：

- `abandoned_minecart`：矿车补给、道具稀缺补偿、低费/死亡触发偷渡生物。
- `village_aid`：压力恢复、平原/村庄援手、缺低费站场和大牌组分支。
- `broken_altar`：高费牌、亡语牌、亡语构筑成型后的高风险高费奖励。
- `lava_rift`：燃烧构筑入口、TNT、燃烧构筑成型后的下一战降压。
- `mossy_hatchery`：沼泽/成长主题入口，低费站场不足时可拿蝌蚪但提高下一战压力。
- `sunken_vault`：海底废墟主题入口，深层可拿守卫者并承担压力，道具不足时给补给。
- `sealed_chamber`：沙漠神殿主题入口，低费站场成型时可拿骆驼降压，深层可用压力换沙漠牌和金币。
- `pillager_raid_remnant`：袭击主题入口，高压力时可招募卫道士，或搜刮 TNT/标记安全路线。

海底遗迹主题包（`ocean_ruins`）的 Adventure 事件资源位于 `data/infinite_card/ocean_ruins_events.json`，包含 8 个唯一事件；每个事件固定 A/B 两个选项，每个选项固定 4 个独立随机出口。事件选择会按最终 Boss 主题路由到该包，出口奖励统一使用海底遗迹主题卡池与压力/金币模板。

## 扩展建议

如果只是改数值、权重、条件或选项效果，优先改 `run_events.json`。

如果要新增事件 ID，需要：

1. 在 `RunEventId` 中新增枚举。
2. 在 `run_events.json` 中添加事件定义。
3. 在 `InfiniteCardTexts` 中添加事件名、描述、旧式 A/B 文本和新 option 文本。
4. 如果需要新效果或新条件，再扩展 `RunEventEffectType` 或 `RunEventConditionType`。

后续建议优先补的效果：

- 删除卡牌。
- 替换同稀有度卡牌。
- 给指定卡牌加 attack/health。
- 给指定卡牌添加 sigil。
- 下一场附加 affix。

## 当前已配置的条件分支概念

当前配置文件里不只包含“燃烧构筑 -> 吸收火焰”，还包含一批平行分支：

- 物品稀缺：废弃矿车 A 从普通搜刮升级为“补满空背包”。
- 低费生物较多：废弃矿车 B 从放出单个偷渡者升级为“召集偷渡小队”。
- 当前压力较高：村庄援助 A 从普通补给升级为“战地医护”。
- 缺少低费站场：村庄援助 B 从招募本地援手升级为“志愿守卫”。
- 大牌组：村庄援助 B 可升级为“民兵训练”。
- 缺少亡语：破损祭坛 B 从普通亡誓升级为“初血亡誓”。
- 亡语构筑成型：破损祭坛 B 可升级为“回响亡誓”。
- 缺少低费稳定器：破损祭坛 A 可升级为“打破封印”。
- 没有燃烧牌：熔岩裂隙 A 从研究余烬升级为“点燃第一粒火星”。
- 燃烧构筑成型：熔岩裂隙 B 从携带爆炸物升级为“吸收火焰”。
- 低费站场不足：苔藓孵化池 A 从普通沼泽奖励升级为“捞取卵袋”，获得蝌蚪但提高下一战压力。
- 海底深层路线：沉没宝库 A 从普通废墟奖励升级为“唤醒守卫者”，获得守卫者并提高下一战压力。
- 道具稀缺：沉没宝库 B 从拿金币升级为“深海搜刮”，获得 PvE 道具资源和金币。
- 低费生物较多：密闭墓室 A 从普通沙漠奖励升级为“加入商队”，获得骆驼并降低下一战压力。
- 沙漠深层路线：密闭墓室 B 从拿金币升级为“搜刮石棺”，获得沙漠牌和金币但提高下一战压力。
- 高压力袭击路线：袭击余部 A 从盘问斥候升级为“雇佣佣兵”，获得卫道士并降低下一战压力。
- 中后段袭击路线：袭击余部 B 从标记安全路线升级为“搜刮哨站”，获得 TNT 资源和金币。

同一个 A/B 下如果多个分支同时满足，会选择 `priority` 最高的分支。因此可以通过配置表达“更紧急的牌组问题优先被事件回应”。
