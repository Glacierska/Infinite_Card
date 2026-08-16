# 卡牌图片生成流程

本文档归档 Infinite Card 的卡牌图片生成方案。目标是让完整卡牌图由数据和图层自动合成，而不是手工逐张改 PNG。

## 1. 核心原则

完整卡牌图是生成产物，不是源文件。真正需要维护的是：

1. 卡牌数据：`src/main/resources/data/infinite_card/cards.json`
2. 生物图像素材：`assets/mob_images/`
3. 图层合成模板：`assets/card_art_assets/templates/classic_card_v0_1/layout.json`
4. 图层资源清单：`assets/card_art_assets/resource_manifest.csv`
5. 生成脚本：`tools/render_cards.py` 用于批量生成卡池预览，`tools/render_classic_relic_preview.py` 用于刷新游戏内手持预览物品

任何卡牌数值、费用、sigil、稀有度变化后，都应该重新运行生成流程，而不是直接手动编辑最终卡牌图。

## 2. 当前目录约定

| 路径 | 用途 | 状态 |
| --- | --- | --- |
| `assets/mob_images/` | 从 Minecraft Fandom mob images 下载的完整生物图，按卡牌 id 命名。 | 已建立。 |
| `assets/card_art_assets/item_images/` | 从 Minecraft 1.20.1 资源中提取的道具牌原版贴图，来源键记录在 `cards.json#art_texture`。 | 已建立。 |
| `assets/mob_images/source_manifest.csv` | 生物图来源、URL、尺寸和许可字段。 | 已生成。 |
| `assets/card_art_assets/` | 开发期卡牌美术资源注册中心。 | 已建立。 |
| `assets/card_art_assets/templates/classic_card_v0_1/layout.json` | Classic Card 图层合成模板。 | 已建立。 |
| `assets/card_art_assets/templates/classic_card_v0_1/layers.csv` | 模板图层顺序和素材依赖说明。 | 已建立。 |
| `assets/card_art_assets/card_parts/` | 卡框、内板、标题条、肖像框、数值条、sigil 槽等背景 UI 部件。 | 已建立第一版开发预览。 |
| `assets/card_art_assets/style_candidates/` | 完整卡牌风格候选图。 | 已生成 zombie 三方向候选。 |
| `assets/card_art_assets/icons/` | 费用、攻击、生命、护甲、费用徽章和 sigil 图标。 | 已建立第一版开发预览。 |
| `assets/card_art_assets/card_backs/` | 卡牌背面模式图层。 | 已生成 Adventure/Run 背面。 |
| `assets/card_art_assets/generated/` | 脚本生成的卡牌预览图、总览图和渲染报告。 | 已生成 53 张卡牌预览。 |

废弃目录：

| 路径 | 原因 |
| --- | --- |
| `docs/entity_portraits/` | 历史废弃目录，已移除。直接裁切 `textures/entity` 的 UV 展开图不可维护，非人形生物裁切错误率高。后续不作为卡牌素材来源。 |

## 3. 图层合成流程

生成单张卡牌图时，渲染器按以下顺序工作：

1. 读取 `cards.json` 中的卡牌条目。
2. 生物牌根据 `card.id` 找到 `assets/mob_images/{id}.png`；道具牌根据 `art_texture` 使用 `assets/card_art_assets/item_images/{id}.png`。
3. 读取 `layout.json` 获取画布尺寸、肖像窗、费用区、标题条、sigil 槽、数值条等坐标。
4. 按 `layers.csv` 中的图层顺序绘制背景、边框、肖像、费用、标题、sigil、攻击、生命、稀有度。
5. 输出 2 倍开发/检视预览图到 `assets/card_art_assets/generated/{id}.png`，当前尺寸为 `256x384`。
6. 运行注入脚本后，同步 GUI 预览到 `src/main/resources/assets/infinite_card/textures/gui/cards/{id}.png`，并同步物品模型贴图到 `src/main/resources/assets/infinite_card/textures/item/test_cards/{id}.png`，当前物品贴图为 `512x512`。
7. 仓库蜡封不再生成卡牌贴图或物品模型变体。蜡封记录与位置静默写入物品 NBT，手持/物品栏仍显示基础卡牌；只有检视界面读取 NBT 后动态绘制蜡封。

## 4. 数据到图层的字段映射

| 卡牌字段 | 图层用途 |
| --- | --- |
| `id` | 生物图文件名、输出文件名、缺图诊断键。 |
| `id` 派生标题 | 标题条文本。当前贴图使用英文 id 派生名；正式多语言卡面仍应避免把唯一语言烘焙进贴图。 |
| `cost.materials` | 左上费用数字。图标使用 hunger/material 图标层。 |
| `cost.sacrifices` | 献祭费用。为 `0` 时隐藏献祭徽章。 |
| `attack` | 底部攻击数字。 |
| `health` | 底部生命数字。 |
| `rarity` | 卡框色条、边框强调、奖励界面稀有度提示。 |
| `sigils` | 中下方 sigil 图标槽，最多显示核心 3 个；超出时需要折叠或另行设计。 |

## 5. 生成器行为要求

渲染脚本应该满足：

1. 缺少生物图或道具原版贴图时生成占位图，并在报告里列出 `missing_art`。
2. 缺少 sigil 图标时生成空槽或 `?` 占位，并在报告里列出 `missing_sigil_icon`。
3. 所有输出图都可以被重复覆盖，避免历史图片污染判断。
4. 生成器不修改 `cards.json`，只读取数据。
5. 生成器输出 `render_report.csv`，列出每张卡使用了哪些素材、是否有缺失、最终尺寸。
6. 生成器不应从代码层硬编码大量坐标；坐标应优先来自 `layout.json`。

## 6. 许可与发布注意

`assets/mob_images/` 当前来自 Minecraft Fandom，适合开发预览和设计讨论。若未来要把这些图片打包进 Modrinth 发布 jar，必须先确认授权、署名和再分发条件。

更稳妥的正式发布路线有两种：

1. 游戏运行时用 Minecraft 实体渲染管线生成卡牌肖像，不随 jar 分发 Fandom 图片。
2. 制作一套自有原创卡牌插图和图标，再替换开发期 Fandom 素材。

## 7. 仍未完成

1. 还没有 Gradle task 包装 `tools/render_cards.py`。
2. `assets/card_art_assets/icons/` 还没有正式可发布图标；当前是开发预览版，部分使用 vanilla 贴图或本地绘制占位。
3. `bread`、`tnt`、`fireball_block`、`wool` 已直接接入 Minecraft 原版贴图；`end_crystal` 仍按方块/Boss 卡资源单独处理。
4. 当前完整卡图已经接入游戏资源包，但仍属于开发期美术资源，正式发布前需要替换或审查素材授权。
5. Fandom 生物图的发布授权尚未审查，不能默认进入发布 jar。
6. 蜡封卡现在通过 `WarehouseSealedCard` 与 `WarehouseSealPlacement` 表达，不再依赖 `CustomModelData` 变体。未来增加更多蜡封样式时，应扩展检视界面的动态渲染与 NBT 字段，而不是生成 `卡牌数 x 蜡封数` 的模型覆盖。

## 8. 当前风格方向

当前先采用 `classic_relic` 简约手持版作为第一版游戏内预览方向。它保留深色木框、金色角钉、暖色内板、卡面投影和凹槽阴影，但移除了随机噪点，避免卡牌在物品栏缩小时显得脏乱。

手持版不是完整阅读模型：顶部费用使用可自扩展的材料/献祭图标长条，不显示费用数字；标题槽延伸到右侧作为装饰性结构。检视页使用同模板的高清资源版本，保证名称和攻击/生命数字在放大检视时保持清晰。

由于 Minecraft `item/generated` 会按贴图透明区域生成手持物品侧面，手持版卡牌的主轮廓内部必须保持不透明。当前生成脚本会在输出前执行轮廓封口，填补费用栏、标题栏、能力槽和卡牌侧边可能暴露的透明缝隙。

当前游戏内预览物品不再使用 `item/generated` 的默认厚度，而是使用自定义薄片模型。模型只映射卡牌有效区域，厚度为 `z=7.6` 到 `z=8.4`，即 `0.8`；侧面使用 `classic_relic_card_side.png`。第一人称可见的 `south` 面使用正向 UV，避免手持时整张卡牌水平镜像。

运行以下脚本可以重新生成该候选图和游戏内预览物品贴图：

```powershell
python tools/render_classic_relic_preview.py
```

运行以下脚本可以重新生成全卡池预览图：

```powershell
python tools/render_cards.py
```

当前 `render_cards.py` 生成 `256x384` 的高清卡面；随后运行 `inject_test_card_assets.py` 会生成 `512x512` 的物品模型贴图，并同步 GUI 预览卡面：

```powershell
python tools/inject_test_card_assets.py
```

运行以下脚本可以重新生成卡牌背面模式图层，并同步到客户端资源目录：

```powershell
python tools/render_card_backs.py
```

其中 `textures/gui/card_backs/` 用于检视界面等 GUI 直接绘制，`textures/item/card_backs/` 用于卡牌薄片物品模型的背面贴图。

## 9. 收藏材质原型

收藏材质与卡牌定义中的 `COMMON / UNCOMMON / RARE / BOSS` 相互独立，不修改费用、攻击、生命、sigil 或战斗逻辑。材质通过同一个 `card` 物品的 NBT 和模型数据表达，不注册第二张玩法卡。

材质生成器使用显式 `FinishTemplate` 保存原型，不会自动把某个材质映射到全部卡牌。当前只注册四个 zombie 原型：

- 铁牌：`InfiniteCardFinish=iron`，模型数据偏移 `1000`。
- 金牌：`InfiniteCardFinish=gold`，模型数据偏移 `2000`。
- 矿晶全息金牌：`InfiniteCardFinish=gold_holo`，模型数据偏移 `3000`。
- 钻石牌：`InfiniteCardFinish=diamond`，模型数据偏移 `4000`；仅使用静态原版钻石色阶，不包含角度特效。
- 四种模板的卡牌 id 都仍是 `zombie`；其他卡牌写入上述 NBT 时会回退普通材质。
- 名称、tooltip 和检视页同时显示原卡牌稀有度与对应收藏材质。
- 正面中央、卡名、费用、数值和生物图层完全复用普通 zombie 卡面。
- 不在原卡外叠加矩形铁板、接缝、铆钉、描边高光或随机金属噪点。
- 直接复用普通卡牌外框已有的像素转角、切面和阴影，只把外层木材像素按亮度顺序映射到 Minecraft 1.20.1 原版铁锭、铁粒、铁块、铁门和铁栅栏的有限色阶。
- 铁质原型不替换模型、外框轮廓或铁皮纹理；生成后只移除画面中六个可见方形钉位，并以邻近铁皮像素覆盖左右及底部紧贴铁皮的棕黑色细边。
- 左上资源条和右上名称条从普通卡面完整恢复，禁止铁质映射侵入这两个 UI 区域；底部左右转角各使用相邻铁皮补齐少量棕灰残留。
- 外层铁框不保留铁门贴图中的偏绿色条纹，统一按原明度映射到中性灰色铁阶；左右下角内缘的暖棕残留采用同样方式转换，保留原有像素阴影层次。
- 资源条和名称条顶部残留的两个奶油色方块使用相邻 UI 像素抹除；Sigil 栏的棕色框体与三个槽口边缘映射为铁色，槽内深色区域保持不变。
- 铁质正面和背面保留透明外沿，不再添加银灰 backing。卡背主体逐像素沿用普通 Adventure 卡背，外框直接复用正面的横梁、侧轨和转角纹理，不再把木框重新着色为银色；它仅复用正面的二值外轮廓，不复用正面的内部透明度。模型按正面逐行像素轮廓生成阶梯式侧面，四个圆角与正背面一致。侧面连接端使用相邻亮铁色、中段保留暗部，厚度固定为 `0.8`，避免接缝、额外银框和旋转错层。
- 四种收藏材质的模型轮廓使用固定八边形裁切，不再按像素颜色猜测外阴影；背面顶部完整复用正面的金属横梁和亮色覆盖片，避免正背纹理结构不一致，并防止残留阴影在倾斜检视时形成额外薄条。
- 名称槽、费用槽、数值槽、肖像框、生物图层和内部木质结构保持普通 zombie 卡面不变；只有最外层卡框发生材质替换。
- 卡背外框和卡牌侧面使用同一套铁系色阶，旋转检视时不会重新出现木质侧边。
- 铁质卡继续使用标准卡牌薄片几何，不增加外挂凸框，立体感完全继承原模型和原卡框已有的像素明暗。
- 卡背继续使用 Adventure 背面。

金质模板复用铁质模板已经稳定的卡面分层、普通 Adventure 卡背主体、圆角侧面和 `0.8` 厚度，只替换材质色阶：

- 色阶取自 Minecraft 1.20.1 原版金锭、金粒、金块、金质胸甲和金剑。
- 费用、名称、Zombie 肖像、数值和内部木质区域继续使用普通卡面。
- 外框、Sigil 槽框、卡背外框和侧面统一使用同一组金质有限色阶。
- 金质 zombie 只作为测试材质原型，不进入普通奖励池，也不生成其他卡牌的金质资源。

矿晶全息金牌是独立于普通金牌的第三个测试 stack，不覆盖 `gold` 资源：

- 静态卡面沿用金框，只把 Zombie 后方的肖像底板改为深灰像素拉丝金属。
- 注入脚本生成 `16` 张透明矿晶断层光带帧；蒙版排除 Zombie 本体及其阴影。
- 同一帧还包含肖像框内沿的局部反光：仅光带中心经过边缘时点亮一段 `2` 纹理像素宽的切角内沿，外框、名称、费用和数值区域始终保持静态。
- 检视页面根据卡牌实际法线选择帧和透明度，水平与垂直旋转共同控制光带位置。
- 正视时反光接近不可见，中等倾角增强，接近侧视时衰减；卡牌静止后特效不自行移动。
- 动态层位于卡面和蜡封之间，只在正面检视时渲染；物品栏使用静态金属底板。

运行 `tools/inject_test_card_assets.py` 会从本机 Fabric Loom 的 Minecraft 1.20.1 客户端 jar 读取模板声明的铁系和金系贴图，刷新三个原型的正面、背面、侧面和 `card.json` 模型覆盖。铁质、金质与矿晶全息金质 zombie 会作为可正常出牌的 stack 出现在 Infinite Card 测试卡牌分类顶部。

