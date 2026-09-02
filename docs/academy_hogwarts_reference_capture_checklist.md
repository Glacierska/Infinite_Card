# Academy Hogwarts Reference Capture Checklist

## 目的

本文件定义 Ancient Card Academy 的建筑参考采集、特征标记和模板维护流程。
当前阶段只学习 `server/template` 中的参考建筑，不修改学院运行时代码，也不让 AI
直接猜整座建筑。只有完成一轮可复核的结构和陈设模板后，才把模板交给 AI Builder
生成或重构学院建筑。

参考源：

- `server/template/Hogwarts Castle - v.1.0.5 - by Gabbel`
  - 完整 Minecraft Java 1.14.4 世界存档。
  - 重点学习室内密度、房间功能分区、楼梯/回廊、灯具、书架、旗帜和储物陈设。
- `server/template/Castle Final.schematic`
  - 旧版 `.schematic`，尺寸约为 `250 x 119 x 250`。
  - 重点学习整体体量、塔楼、拱门、屋顶层级和大型空间比例。

目标版本为 Minecraft Java 1.20.1。参考地图中的方块名称不能直接视为目标方块，
必须记录结构语义，并在映射表中选择 1.20.1 的等价方块。

## 当前阶段边界

- 只采集和标记，不生成新的学院建筑。
- 不覆盖 `server/world` 或 `infinite_card:academy`。
- 不修改区域 ID、spawn、路线、传送和战斗逻辑。
- `sealed_transit_hall` 继续保持玩家不可进入。
- 截图是证据和视觉参考，不是操作指令；最终结构以地图文件和坐标标记为准。

## 截图结构识别说明（切割前必读）

本节用于避免把相邻建筑、装饰表皮或单个立面误认为完整建筑。截图不能单独确定
三维切割边界；正式切割必须同时有区域标记、坐标或已选中的 schematic。

### 大礼堂 `great_hall`

识别特征：长向主体、连续高窗、窗间重复竖向扶壁、统一的檐口带和沿长轴延伸的
主屋脊。大礼堂内部通常具有与外窗一一对应的柱列或空间 bay。

切割应包含：底座、主墙、完整窗户 bay、扶壁、檐口、主坡屋顶、屋脊和两端山墙。

切割时不要把以下部分并入大礼堂主体：

- 只与大礼堂相邻但不共享窗户节奏的高塔墙面。
- 独立尖塔、附属塔楼和远处建筑群。
- 仅用于遮挡或装饰的旗帜、藤蔓、临时方块。
- 无法确认是否属于大厅结构的地下、后勤或维护空间。

如果只能看到正面截图，应先标记为 `great_hall_front_observed`，不能直接导出完整
`great_hall_shell.schem`。

### 塔楼 `tower`

识别特征：具有独立竖向轴线、明确底座、连续墙身、窄窗列、檐口和独立屋顶/尖顶。
塔楼四角和顶部收口通常不可延展；中段墙身和窗列可按层或 bay 记录。

### 屋顶 `roof_cluster`

识别特征：能看到坡面方向、檐口、屋脊、山墙和附属尖顶的完整关系。只拍到一片
屋顶瓦面时，不得把它标记为完整屋顶模板。

### 窗墙 bay `window_bay`

识别特征：一个重复周期内同时包含墙体、窗洞、窗框、窗台、窗间柱和外侧扶壁。
单独的窗户贴图或玻璃区域不算可延展 bay。

### 拱券/回廊 `archway` / `gallery_arcade`

识别特征：必须看清拱脚、拱券层数、柱距、栏杆和回廊净宽。若拱顶被截断或柱脚不可见，
只能记录为局部观察，不能切割为完整模板。

### 中文结构标注要求

每张截图的 `.json` 旁必须增加以下中文字段：

```json
{
  "structureNameZh": "大礼堂外部窗墙 bay",
  "identificationBasisZh": "连续高窗、重复扶壁、长向主屋脊",
  "includedPartsZh": ["墙体", "窗洞", "窗套", "扶壁", "檐口"],
  "excludedPartsZh": ["右侧独立尖塔", "左侧相邻高墙"],
  "cutConfidence": "pending",
  "cutBoundary": "需要提供两个对角坐标或已选 schematic"
}
```

`cutConfidence` 只有在坐标、边界和朝向复核后才能从 `pending` 改为 `observed`。
任何仅凭截图推断的边界必须保持 `pending`，不得用于正式 schematic 切割。

## 阶段一：建立采集工作区

在项目中建立以下目录；目录名可保持不变，便于脚本和后续 AI 工具读取：

```text
server/template/academy-patterns/
  captures/       # 原始截图，不裁剪、不覆盖
  annotations/    # 结构和陈设标记
  palettes/       # 方块组合与 1.20.1 映射
  templates/      # 可复用结构模板
  reviews/        # 人工复核记录和返工项
```

每份资料使用稳定 ID，例如：

```text
HT-TWR-001       # Hogwarts Tower
HT-ARC-001       # Arcade / gallery
HT-ROF-001       # Roof
HT-INT-001       # Interior room
HT-FRN-001       # Furniture cluster
```

原始文件不得重命名覆盖；修订通过后缀 `-r02`、`-r03` 递增。

## 阶段二：截图采集清单

### A. 塔楼和外部骨架

每个代表性塔楼至少采集：

- 正面截图：能看清底座、墙身、檐口、屋顶和尖顶。
- 侧面截图：能看清扶壁、窗列和墙体进退关系。
- 背面或斜后方截图：确认结构不是只做了正面。
- 俯视截图：能看清屋顶坡度、脊线、塔楼之间的高度差。
- 近景截图：柱脚、窗套、檐口、屋脊和装饰尖塔。
- 带尺寸参照的截图：打开坐标显示，或在画面中放置 1 格/5 格参照。

至少选择三种类型：

1. 圆形主塔。
2. 方形或矩形主楼塔。
3. 窄高尖塔或屋顶附塔。

### B. 室内功能空间

每类至少两处，分别拍入口视角和中心视角：

- 门厅/接待厅。
- 长廊和二层回廊。
- 楼梯井、转角楼梯和平台。
- 大型教室或讲堂。
- 图书馆/书房。
- 塔楼内部房间。
- 仓储、服务台或档案室。
- 屋顶夹层、阁楼和维护通道。

截图必须保留完整墙面、地面和天花板，不能只截单个装饰物。

### C. 重复装饰和陈设组合

对重复出现的组合拍正面和斜侧面特写：

- 柱脚到柱顶的完整骨架。
- 窗洞、窗套、窗台和窗间柱。
- 单层、双层、三层拱券。
- 屋顶边缘、檐口、屋脊和尖顶。
- 吊灯、墙灯和灯具簇。
- 书架、讲台、桌椅和 lectern。
- 箱子、木桶、展示柜和服务柜台。
- 旗帜、徽记、告示板和墙面壁龛。
- 地面拼花、台阶、栏杆和桥廊。

### D. 平面和剖面

- 主要建筑俯视图。
- 每层楼的平面图。
- 典型塔楼的垂直剖面。
- 门洞、楼梯和回廊的宽度标注。
- 主要房间的长、宽、高和净空高度。

## 阶段三：采集规范

每张截图旁边建立同名 `.json` 标记文件。最少包含：

```json
{
  "id": "HT-TWR-001-r01",
  "source": "Hogwarts Castle - v.1.0.5 - by Gabbel",
  "category": "tower",
  "view": "front",
  "minecraftVersion": "1.14.4",
  "scaleReference": "1 block",
  "coordinates": { "world": "reference", "anchor": "pending" },
  "features": [
    "stepped_tower_base",
    "vertical_buttress_ribs",
    "tiered_copper_roof",
    "narrow_window_bays"
  ],
  "confidence": "observed",
  "reviewStatus": "unreviewed"
}
```

坐标已知时必须记录 `min`、`max` 和朝向；坐标未知时使用 `pending`，不得凭截图估算后
当成精确数据。截图中的比例、层高和重复间距应写入 `notes`，例如“柱列间距 4 格，
每两列之间有一条窗洞”。

## 阶段四：建筑特征标记

优先建立以下标记族，每个标记至少收集三个样本后才允许抽象成模板：

| 标记族 | 需要记录的规律 |
| --- | --- |
| `tower_base` | 底座层数、外扩层数、柱脚和扶壁间距 |
| `tower_wall` | 墙身截面、窗列间距、垂直肋条和墙体进退 |
| `tower_roof` | 坡度、檐口宽度、屋脊、尖顶和分层收缩 |
| `buttress` | 扶壁起点、每层外扩量、顶部收口 |
| `window_bay` | 洞口宽高、窗套、窗台、窗间柱和重复节距 |
| `archway` | 拱脚、拱券层数、中心锁石和门洞净宽 |
| `gallery_arcade` | 柱距、栏杆高度、回廊宽度、与主厅的高差 |
| `stair_core` | 楼梯宽度、平台尺寸、转向、扶手和采光 |
| `roof_cluster` | 主屋顶、附屋顶、烟囱/尖塔和高度层级 |

每个模板必须同时记录“结构骨架”和“可替换表皮”。例如塔楼不能只记录“圆塔”，
还要记录截面半径、底座扩张、肋条数量、窗洞节距、屋檐外挑和屋顶收缩规律。

## 阶段五：室内陈设组合标记

陈设以“组合”记录，不以单方块记录。推荐的组合 ID：

| 组合 ID | 典型内容 |
| --- | --- |
| `furniture_reception_bay` | 服务台 + lectern + 座椅 + 灯 + 背墙徽记 |
| `furniture_notice_bay` | 公告板 + 标题框 + 旗帜 + 壁灯 + 座椅 |
| `furniture_library_bay` | 书架 + 柱脚 + 目录台 + 灯具 |
| `furniture_classroom_row` | 讲台 + 书桌 + 座椅 + 侧墙书架 |
| `furniture_gallery_rest` | 栏杆 + 石凳 + 旗帜 + 壁龛 |
| `furniture_tower_chamber` | 中央灯具 + 环形墙龛 + 箱子/展示柜 |
| `furniture_archive_desk` | 档案台 + 分类柜 + lectern + 低照明 |

每个组合记录：

- 占用尺寸和净空尺寸。
- 方块相对位置。
- 朝向和镜像变体。
- 哪些方块是必选，哪些是可选。
- 放置密度和最小重复间距。
- 是否允许出现在主通道、楼梯口或 spawn 附近。

## 阶段六：方块组合与版本映射

建立 `palettes/block-mapping-1.14.4-to-1.20.1.json`，不要只写颜色名称。
每个条目至少包含：

```json
{
  "reference": "stone_brick_stairs",
  "target": "minecraft:stone_brick_stairs",
  "role": "arch_trim",
  "orientationRules": "preserve",
  "approved": true,
  "notes": "用于拱券外层，不作为大面积墙体"
}
```

映射时分三层：

1. **结构层**：墙、柱、扶壁、屋顶和地面。
2. **节奏层**：台阶、楼梯、栏杆、窗套、拱券和铜质镶边。
3. **识别层**：徽记、旗帜、灯具、公告板、书架和服务设施。

先固定结构层，再调整节奏层，最后加入识别层。禁止用识别层方块填充大面积空白
墙面来掩盖骨架问题。

## 阶段七：模板审查和维护

每个模板进入 `templates/` 前必须完成：

- 至少三个独立样本支持同一规律。
- 一张结构标注图和一张方块/组合清单。
- 一次人工复核，确认没有把偶然装饰误认为通用规则。
- 明确尺寸范围、镜像规则和禁用场景。
- 完成 1.14.4 到 1.20.1 的方块映射。
- 标记 `observed`、`inferred` 或 `experimental` 置信度。

维护时只追加修订，不覆盖旧模板：

```text
templates/tower_round_stepped_roof-r01.json
templates/tower_round_stepped_roof-r02.json
reviews/tower_round_stepped_roof-r02.md
```

当新样本与旧模板冲突时，先建立变体，例如 `tower_round_stepped_roof_variant_b`，
不要立即修改主模板。只有三个以上样本支持新规律后，才提升为主模板。

## 阶段八：交给 AI Builder 前的接口

AI Builder 暂时只接收已审查模板，不直接读取整张参考地图。每次生成请求应包含：

- 目标学院区域和边界。
- 允许使用的模板 ID。
- 必须保留的动线和净空。
- 结构层、节奏层、识别层方块集合。
- 禁止复制的参考内容和禁止修改的区域。
- 生成后的验收指标。

首批只接入 `service_desk`，成功后再扩展到 `central_courtyard`、
`adventure_classroom`、`competitive_hall` 和 `collection_archive`。地下
`sealed_transit_hall` 不进入玩家可见建筑生成流程。

## 完成判定

本阶段完成的标准不是“截图数量足够”，而是：

- 至少 3 个塔楼骨架模板通过复核。
- 至少 5 个拱券/窗户/屋顶节奏模板通过复核。
- 至少 7 个室内陈设组合模板通过复核。
- 所有模板都有尺寸、方块角色、镜像规则和置信度。
- 1.20.1 方块映射无未处理的 `pending` 条目。
- 能用模板组合出一个不依赖 AI 猜测的 service desk 草图。
- 草图通过动线、spawn、安全边界和视觉密度检查后，才开始 AI Builder 功能接入。
