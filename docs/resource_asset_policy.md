# 资源资产与运行时资源管理规范

本文是 Infinite Card 资源管理的事实来源。目标是解决开发素材、生成预览、发布图片和真正打包进 Mod 的运行时资源混在一起的问题。

## 1. 目录边界

| 区域 | 路径 | 是否打包进 jar | 用途 |
| --- | --- | --- | --- |
| 源素材 | `assets/mob_images/`, `assets/generated_audio/` | 否 | 外部参考图、开发预览图、WAV 草稿。 |
| 美术流水线 | `assets/card_art_assets/` | 否 | 卡牌模板、图层、图标、卡背、蜡封、卡包源图和生成预览。 |
| 导出预览 | `assets/card_art_assets/generated/` | 否 | 由脚本生成、可覆盖的卡牌预览图。 |
| 发布素材 | `assets/screenshots/`, `assets/release_assets/`, `assets/release_records/` | 否 | README、Modrinth、小黑盒、GitHub 发布图、版本截图、changelog 和平台文案。 |
| 运行时资源 | `src/main/resources/assets/infinite_card/` | 是 | Fabric 运行时加载的模型、贴图、字体、语言、音效。 |
| 数据资源 | `src/main/resources/data/infinite_card/` | 是 | 默认卡牌数据、loot/data JSON 等服务端资源。 |

原则：

- `assets/` 是开发和发布工作区，不会被 Minecraft 自动加载。
- `src/main/resources/` 是运行时事实来源，会进入构建产物。
- 不要把 AI 原图、候选图、截图或 Fandom 素材直接放进 `src/main/resources/`。
- 不要把运行时模型、贴图或语言文件放进 `docs/`。
- 未经项目 owner 明确授权，不得使用 AI 自动生成、重绘、替换任何贴图、图标、卡背、蜡封、卡包或其他视觉素材；Codex 只能整理、记录、搬运或基于 owner 提供的现成素材做格式化处理。

## 2. 生命周期字段

所有重要资源组登记在：

```text
assets/RESOURCE_MANIFEST.csv
```

关键字段：

| 字段 | 含义 |
| --- | --- |
| `layer` | `source`、`pipeline`、`export`、`release`、`runtime`。 |
| `status` | `active`、`development_preview`、`review_candidate`、`generated`、`deprecated`。 |
| `packaged` | 是否会进入 jar。只有 `runtime` 通常为 `yes`。 |
| `debug_only` | 是否仅用于调试，不进入正常掉落、奖励或玩家流程。 |
| `generator` | 生成或注入它的脚本。手工资源可留空。 |
| `owner` | 主要维护层，例如 `card_art`、`runtime`、`audio`、`debug`。 |

## 3. Debug 资源规则

调试资源允许存在，但必须显式登记：

- `test_card_*.json`
- `debug_*.json`
- `classic_relic_card_preview` 等独立预览物品模型
- 旧实验卡牌 finish：`gold`、`diamond`、`diamond_prism`、`emerald`
- 其他只给 `/ic battle debug ...` 或创造模式调试分类使用的模型/贴图

这些资源必须满足：

- `debug_only=yes`
- 文案或物品名带 `Debug -`
- 不加入正常奖励池、卡包池、仓库自然产出或 run 流程
- 开发资源默认复制到 `build/resources/main`，保证 IntelliJ 直接启动的 `runClient` 不会复用缺少 Debug 模型的旧正式输出；正式 JAR 仍由 `jar` 任务统一排除这些资源。需要检查正式资源暂存目录时，显式使用 `-PincludeDebugCardAssets=false`。
- Debug 专用的 Minecraft 注册对象必须在 `DebugContent.enabled()` 分支内同时创建并注册。禁止先构造 `Item`、`Block` 等侵入式 holder，再在正式环境中只跳过 `Registry.register`；这会导致客户端启动时以 `Some intrusive holders were not registered` 终止。

当前正式掉落的特殊卡牌 finish 只有：

- `iron`
- `gold_holo`
- `diamond_prism_facet`

旧 `gold`、`diamond`、`diamond_prism` 和 `emerald` 只用于开发检视，不应出现在正式掉落、卡包结果或正式玩家存档反序列化结果中。

## 4. 生成流程规则

卡牌资源应遵循：

```text
cards.json / layout.json / layers.csv / source images
-> tools/render_cards.py 或 tools/inject_test_card_assets.py
-> assets/card_art_assets/generated/ 预览
-> src/main/resources/assets/infinite_card/ 运行时资源
```

资源替换时至少检查：

1. 是否更新了源素材或模板。
2. 是否重新生成了预览图。
3. 是否注入了运行时贴图或模型。
4. 是否更新了 `assets/RESOURCE_MANIFEST.csv`。
5. 是否运行了资源校验脚本。

## 5. 校验命令

普通校验：

```powershell
python tools/validate_resource_assets.py
```

严格校验，warning 也视为失败：

```powershell
python tools/validate_resource_assets.py --strict
```

发布前检查正式资源输出：

```powershell
.\gradlew processResources -PincludeDebugCardAssets=false --rerun-tasks
python tools/validate_resource_assets.py --strict --check-formal-build-output
```

当前脚本检查：

- manifest 必要字段和枚举值。
- manifest 路径是否存在。
- `runtime` 路径是否只指向 `src/main/resources/assets/infinite_card/`。
- 非 runtime 资源是否误指向运行时目录。
- `docs/` 是否被当成资源目录使用。
- 运行时 JSON 引用的 `infinite_card:*` 贴图是否存在。
- `test_`、`debug_`、`emerald` 等调试资源是否被 `debug_only` 条目覆盖。
- 旧实验 finish 是否被 `debug_only` 条目覆盖，避免和正式 `gold_holo`、`diamond_prism_facet` 混淆。
- `assets/` 下开发资源是否被 manifest 覆盖。
- 可选检查 `build/resources/main` 是否仍残留 debug-only 文件或语言键。

## 8. AI 贴图授权边界

资源流程中默认禁止主动使用 AI 创作或改写贴图。只有在项目 owner 明确发出授权后，才可以：

1. 以 AI 生成候选图。
2. 用 AI 对既有素材做重绘、变体或风格统一。
3. 把 AI 产出的结果替换为运行时资源或发布素材。

没有授权时，Codex 只允许：

- 记录需求和风格约束。
- 整理 owner 提供的素材。
- 更新 manifest、文档和引用关系。
- 继续使用现成的已授权素材。

## 6. 已知历史例外

`src/main/resources/assets/infinite_card/textures/item/card_packs/candidates/` 名字里仍包含 `candidates`，但当前 `adventure_card_pack.json` 已引用该路径。它已在 manifest 中登记为 legacy runtime path。

后续如果重命名，应同时更新：

- `src/main/resources/assets/infinite_card/models/item/adventure_card_pack.json`
- 相关贴图路径
- `assets/RESOURCE_MANIFEST.csv`

## 7. 删除规则

删除资源前先判断：

- 如果是 `assets/` 开发素材，确认没有生成脚本或 manifest 依赖。
- 如果是 `src/main/resources/` 运行时资源，先查模型 JSON、字体 JSON、sounds.json 和代码引用。
- 如果是历史废弃项，在 manifest 中保留一条 `deprecated` 记录，说明为什么删除。

不要只靠肉眼删除运行时贴图。先跑校验脚本，再进游戏看调试物品或对应 GUI。
