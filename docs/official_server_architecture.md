# 官方服务器架构开发记录

状态：架构基线；入口和初始角色配置已开始实施。最后整理：2026-08-27。

本文是官方服务器后续开发的有序决策记录。它不改变当前单机或 LAN 的玩法，也不授权删除、覆盖或自动迁移任何玩家数据。`assets/`、`tools/` 的公开策略不在本文范围内。

## 1. 范围与不变量

- 目标是 Minecraft 1.20.1 Fabric Dedicated Server 上的官方、可验证、多玩家服务，而不是将公共 Mod 的开发版直接当作正式服核心。
- 当前正式开放玩法只包括 Adventure/PvE 和 Competitive/PvP。`EXPEDITION`、`SIEGE` 继续保持实现保留、正式入口关闭；依据是 [CardGameMode](../src/main/java/org/max/infinite_card/settings/CardGameMode.java) 的 `available()`。
- 公共玩家 Mod 必须能继续独立发布和更新；私有官方服务器扩展不得被打入公共 Mod JAR。
- 官方服不允许玩家在任意位置生成棋盘。战斗视觉场地是服务器授权的对局资源，不是玩家可创建的世界建筑。
- 任何资产、卡牌实例、奖励、货币、对局结果、角色权限和管理员动作均以服务端为准。

## 2. 当前代码基线

### 2.1 棋盘与玩法入口

- PvE [BattleArenaManager](../src/main/java/org/max/infinite_card/world/BattleArenaManager.java) 的 `createArena`、`createArenaForExistingBattle` 以 `player.getBlockPos().down()` 作为场地原点。它保存并恢复玩家附近的世界，但不具备全服槽位分配或并发隔离语义。
- PvE 节点选择后由 [InfiniteCardNetworking](../src/main/java/org/max/infinite_card/network/InfiniteCardNetworking.java) 调用 `createArenaForExistingBattle`；背包入口与恢复路径在 [AdventureInventoryManager](../src/main/java/org/max/infinite_card/inventory/AdventureInventoryManager.java)。
- PvP 已有会话、ready、重连和关闭流程，入口在 [PvpDuelManager](../src/main/java/org/max/infinite_card/pvp/PvpDuelManager.java)；但 [PvpArenaManager](../src/main/java/org/max/infinite_card/world/PvpArenaManager.java) 的 `ensureArena` 仍以 A 方玩家脚下为原点。
- [InfiniteCardWorldCommand](../src/main/java/org/max/infinite_card/command/InfiniteCardWorldCommand.java) 中 `/ic arena create` 当前只要求运行时启用。直接战斗、调试和强制结算命令在 [InfiniteCardCommand](../src/main/java/org/max/infinite_card/command/InfiniteCardCommand.java) 中，官方服不能将它们作为普通玩家入口。

### 2.2 已有服务器边界

- 根 Gradle 工程构建公共 Mod；`:official-server` 是独立的 Fabric 服务器扩展子项目。`officialServer` 只构建扩展，`:official-server:deployOfficialServerMods` 部署匹配的公共与私有 JAR，见 [build.gradle](../build.gradle) 和 [official-server/build.gradle](../official-server/build.gradle)。
- 私有扩展的 Fabric 元数据为 `environment: server`，见 [fabric.mod.json](../official-server/src/main/resources/fabric.mod.json)。它不应包含客户端可见资源或把私有逻辑复制进公共产物。
- 现阶段仍使用世界 `PersistentState` 作为公共玩法状态后端，见 [InfiniteCardPersistence](../src/main/java/org/max/infinite_card/persistence/InfiniteCardPersistence.java)。私有扩展已有 JSON 阶段性仓库，但尚非数据库事务型正式账本。
- 已有 `official_hello`、官方 PVE action envelope、run ID/revision 的协议基础，见 [server/protocol-v1.md](../server/protocol-v1.md)。它不是账户、运营或 PvP 恢复的完整实现。

## 3. 构建与发布边界

### 3.1 必须独立构建的内容

| 内容 | 构建/发布方式 | 是否随公共 Mod 发布 |
| --- | --- | --- |
| 公共玩家 Mod、客户端界面、共享规则 API、默认本地/LAN 场地策略 | 根工程 `build` | 是 |
| 私有官方服务器扩展、权威场地分配、账户账本适配器、官方命令与运营逻辑 | `:official-server:build` | 否 |
| 正式服部署对 | `:official-server:deployOfficialServerMods` | 仅复制至 `server/mods` |
| 大厅世界、战斗世界模板、正式服配置和数据包 | 独立的版本化 server-content 发布包 | 否 |
| PostgreSQL、备份任务、可选 Web API/管理面板 | 独立服务或基础设施部署 | 否 |

公共 Mod 允许包含很小的、稳定的服务接口，例如 `ArenaPlacementPolicy`、协议 DTO 和默认本地实现；私有扩展提供官方实现。不要让公共 Mod 编译期依赖私有扩展。

### 3.2 版本兼容规则

- 发布清单必须同时记录 `publicModVersion`、`officialExtensionVersion`、`protocolVersion`、`rulesetVersion`、`cardDataVersion`、`contentVersion` 与数据库 schema 版本。
- 公共 JAR 与私有扩展必须精确匹配；当前扩展已声明对应公共 Mod 版本依赖。
- server-content 包与服务器扩展通过 manifest/checksum 匹配。模板不匹配时禁止新对局分配，不自动重置正在使用的槽位。
- PostgreSQL 是运行依赖，不是 Gradle 子模块；可选 Web API 仅在确有站外账户、排行榜或只读运营需求后单独构建和部署。

当前扩展已实现 manifest 的首个运行时门槛：启动时从部署目录读取
`server/content/academy/v1/manifest.json`，校验 `mode`、`rulesetVersion` 和
`cardDataVersion` 与官方服务器配置一致。校验失败时，`OfficialArenaPlacementProvider`
拒绝新的 PVE/PVP 槽位预留，`/icadmin status` 显示内容不可用；它不导入模板、不覆盖世界、
不清理活跃槽位，也不改变玩家资产。checksum、模板 bounds、槽位租约持久化和自动隔离仍属于后续
实现，不能把当前白盒校验误认为完整内容发布系统。

为避免临时坐标意外成为正式服场地，`official-arena-layout.json` 现以
`combatAllocationEnabled: false` 创建，旧配置中缺失该字段时也按关闭处理。显式开启时拒绝
`minecraft:overworld`。在专用 `combat` 世界、模板导入与恢复、槽位租约持久化、重启恢复/隔离
尚未完成前，正式服不得开启该开关；内容 manifest 匹配不代表这些运行时前提已经满足。

`officialServerContentZip` 将 `server/content` 产出为独立的版本化服务端内容包。该任务仅打包
manifest 和布局说明，不导入、覆盖或修改任何 Minecraft 世界；部署者必须在备份和审查后显式
解压至服务器根目录。公共 Mod 与私有扩展构建仍保持独立。

## 4. 大厅、地图与资源生成

### 4.1 三类资源，三条发布路径

1. **玩家可见 Mod 资源**：卡牌纹理、GUI、语言、音频等继续由公共 Mod JAR 提供。客户端必须使用与官方服兼容的公共版本；私有扩展不携带客户端素材。
2. **正式服场地模板**：使用纯服务端的结构模板与配置定义战斗槽位。早期可完全使用原版方块，不依赖额外资源包；后续结构 NBT/JSON 放入私有扩展的 `data/` 或独立私有 datapack。
3. **大厅世界内容**：作为版本化世界模板发布，而非每次启动在玩家脚下程序化生成。首次部署显式导入；升级必须备份、dry-run 校验和管理员确认，绝不覆盖现有 `world`。

### 4.2 推荐世界布局

- `hub`：玩家登录、仓库、卡组、PVE 入口、PvP 匹配、公告与客服入口。它是可维护的官方主城，不放置实际战斗棋盘。
- `combat`：独立战斗维度或独立受保护世界，预生成网格化槽位。首版可选择独立受保护世界以降低 Fabric 动态维度风险；接口不绑定具体实现，后续可迁移到战斗维度。
- `admin`：管理员调试场地，与正式 `PVE_STANDARD`、`PVE_TUTORIAL`、`PVP_DUEL` 槽位完全隔离。

Adventure 的“地图”继续是服务器控制的 Run 地图/UI，不需要把随机节点变成可自由探索的实体世界地图。玩家选择战斗节点后才被送入 `combat` 中已预留的槽位；非战斗节点在大厅/界面中处理，从而不提前泄露隐藏节点。

### 4.3 场地槽位与恢复

每个槽位保存 `slotId/type/dimension/origin/bounds/templateVersion/status/leaseId/runOrMatchId/participants/stateVersion/cleanupDeadline`，并采用：

`AVAILABLE -> RESERVED -> PREPARING -> ACTIVE -> RESOLVING -> CLEANUP -> AVAILABLE`

另有 `RECOVERY_REQUIRED` 和 `QUARANTINED`。重连只能依据持久化的 `runId|matchId -> slotId` 恢复；停服恢复时孤儿槽位清理，快照或模板不一致的槽位隔离。正式场地从模板恢复，不再依赖还原玩家周边自然世界。

## 5. 权限、角色与命令

### 5.1 双层权限

- **Minecraft 平台层**：`ops.json` 与控制台仅用于极少数受信任服务器所有者。正式服保持 `online-mode=true`，以 Minecraft UUID 作为身份键。
- **应用角色层**：官方扩展维护 UUID 到角色的授予记录、授予者、原因、时间、失效时间和审计事件。建议角色为 `PLAYER`、`MODERATOR`、`GAME_MASTER`、`CONTENT_OPERATOR`、`SERVER_ADMIN`；角色不是客户端可写数据。

`SERVER_ADMIN` 应仅授予服主与少量基础设施管理员。`GAME_MASTER` 可处理卡死对局、隔离槽位和补偿工单，但不可直接绕过资产账本；涉及发卡、改货币、回滚数据的动作需要更高角色、维护窗口、理由和审计。

当前私有扩展已实现 UUID-only `official-admins.json`、`PLAYER` 默认拒绝，以及
`/icadmin whoami|status|reload` 的最小命令面。它不将 `ops.json` 自动映射为应用角色；
控制台或平台 OP 只能重载这份角色配置。角色调整、封禁、补偿、资产操作和只读审计查询仍
必须在审计服务完成后增加，不能借用这组初始命令绕过账本。

当前维护模式由私有扩展的 `official-maintenance.json` 控制，默认关闭。启用后，登录回调
只拒绝新加入的非 `SERVER_ADMIN` 玩家，不会踢出在线玩家，不会修改或终止进行中的 PVE/PVP
对局；这使运营者能够先排空服务器再做受控维护。`/icadmin maintenance status` 用于只读查看，
`/icadmin maintenance reload` 仅限 `SERVER_ADMIN`、控制台或平台所有者；配置校验或读取失败时
保留上一份已加载配置。维护状态的切换、管理员绕过和最终停服仍须纳入后续持久化审计。

### 5.2 命令注册策略

| 命令面 | 正式服策略 |
| --- | --- |
| `/ic` 玩家命令 | 仅公开仓库、卡组、Run、匹配、状态和帮助等安全操作；所有写操作走服务端验证与 request ID。 |
| `/icadmin` | 独立管理员根命令，按应用角色检查，提供状态、槽位、对局、维护、封禁和只读审计查询。 |
| `/ic arena`、`/ic battle`、`/ic debug` | LOCAL/LAN 开发和测试环境可保留；OFFICIAL 不向普通玩家注册。直接开局、boss、强制胜负、调试奖励和调试卡包不得成为正式服路径。 |
| 控制台 | 可执行部署、维护和紧急停止；高风险资产变更仍应调用同一审计服务。 |

官方模式必须在所有命令、GUI、网络包、物品回调和重连路径使用同一 `OfficialGameplayGate`。只隐藏命令并不能阻止网络或物品入口绕过规则。

## 6. 必要运营系统

### 6.1 货币与经济账本

当前公共持久化已挂接仓库、蜡封仓库和卡包仓库，但不是正式服钱包/交易账本，见 [InfiniteCardPersistence](../src/main/java/org/max/infinite_card/persistence/InfiniteCardPersistence.java)。首版只引入一种不可交易的官方软货币，例如 `gold`，用于明确配置的 PVE 奖励、商店和官方解锁；不要同时引入多币种、玩家交易、拍卖行或真实货币购买。

每笔资产变化使用不可变账本：`entryId/playerUuid/currency/delta/reason/runOrMatchId/requestId/balanceAfter/rulesetVersion/createdAt`。结算与卡牌实例变更放在同一事务；幂等键重复时返回首次结果。余额只是账本投影，不能成为客户端提交值。

### 6.2 消息系统

现有玩法已经使用 `MessageBar` 发送战斗、引导、PvP ready 与结果信息；正式服需要在其上统一消息服务，而不是散落的 `sendMessage`。

当前私有扩展已提供配置驱动的全服公告最小实现：公告仅从
`official-announcements.json` 读取，通过受角色检查的 `/icadmin announcement` 命令按
稳定 ID 广播；客户端不能提交公告文本或伪造系统发送者。公告配置重载及广播均记录操作人和
公告 ID。聊天、私信、mute、举报和持久化运营消息仍未实现。

- 通道：`SYSTEM`、`RUN`、`PVP`、`MODERATION`、`ANNOUNCEMENT`、`SUPPORT`。
- 投递范围：单玩家、对局参与者、队列、全服、角色组；每条消息带本地化 key、参数、优先级、过期时间和去重键。
- 规则：禁止客户端选择系统消息类型或伪造发送者；聊天限流、屏蔽词、mute、举报和审计独立于战斗消息。
- 首版只实现系统公告、玩法反馈、管理员私信/静默处理和基础聊天治理；邮件、跨服聊天与站外推送后置。

### 6.3 首发必需但不应膨胀的能力

- 白名单/封禁、维护模式、登录兼容检查、角色管理、健康检查、结构化错误日志、审计检索、对局与经济指标。
- 自动备份世界、数据库和 server-content manifest；可验证恢复演练。
- 槽位容量、排队、维护排空、断线超时、补偿工单与隔离处理。
- 配置热加载只限可安全变更的消息、容量和匹配参数；规则、卡牌数据和模板版本通过受控发布与回滚变更。

不作为首发必需项：真实货币支付、玩家市场、跨服网络、公开观战、复杂公会、自动 GM、第三方 RCON 暴露或无认证 Web 管理后台。

已落地的维护模式仅覆盖“拒绝新的普通玩家加入”，尚不等同于完整的维护编排。后续版本需要在
审计账本可用后记录配置切换、发起者和理由，并增加排队停止、新局冻结、在线人数观测、排空期限、
受控关服和恢复验证；这些动作不能通过客户端请求完成。

## 7. 数据、协议与安全基础

### 7.1 权威数据模型

- `PlayerAccount`：UUID、创建/最后登录、角色、状态、数据 schema/revision。
- `WalletLedger`：不可变货币流水及余额投影。
- `CardInstance`：唯一 ID、原始卡 ID、Sigils、相位、蜡封履历、所有权、锁定状态和版本。
- `Deck`/`DeckSnapshot`：玩家构筑与官方构筑隔离；Run/PvP 启动时锁定快照。
- `Run`/`PvpMatch`：ID、种子、规则/卡牌数据版本、参与者、状态/revision、槽位租约、断线和结算信息。
- `AuditEvent`：登录、角色调整、构筑修改、开局、动作、奖励、相变、结算、管理动作和拒绝请求。

### 7.2 协议约束

每个 C2S 突变请求都含 `requestId`、动作类型、目标 `runId|matchId`、`expectedRevision` 与最小输入负载；玩家 UUID 只从已认证连接取得。服务端必须验证包长度、版本、模式、权限、顺序、资产白名单与状态版本，并持久化幂等响应。现有协议基线见 [server/protocol-v1.md](../server/protocol-v1.md)。

## 8. 有序实施路线与验收

### S0：发布与运维基线

冻结构建清单、官方配置、content manifest、备份与维护模式。验收：公共 Mod、私有扩展和内容包可独立构建且版本匹配；部署不覆盖世界或玩家数据。

### S1：权限与入口收口

实现应用角色、`OfficialGameplayGate`、正式/开发命令注册分离。验收：普通玩家无法通过命令、物品、GUI、网络包或重连创建棋盘、开启调试战斗、修改资产或重新启用关闭模式。

### S2：大厅与战斗槽位

导入版本化大厅模板，建立 combat 槽位池、租约、模板恢复与隔离。验收：多个并发 PvE/PvP 对局拥有不同槽位；结束、断线和重启不在玩家当前位置生成棋盘。

### S3：账户、仓库、钱包与消息

将账户、卡牌实例、卡组快照、钱包账本、角色和审计接入事务仓库；先使用可替换后端，正式服使用 PostgreSQL。验收：重复请求、并发修改、断线重放与服务器重启均不会重复发奖励或扣款。

### S4：PVE 权威闭环

Run、地图选择、战斗、混沌、相变、奖励与槽位租约一体化。验收：客户端只提交操作，不能得知隐藏节点或提交最终结果；对局可恢复或按预先公布规则中断。

### S5：PVP 权威闭环

匹配、房间、双人槽位、回合、超时、重连、投降、结算与隐私视图持久化。验收：双方无法看到对方隐藏区；每个 match 只结算一次；服务器重启遵循恢复或明确中止补偿规则。

### S6：运营发布

灰度、回滚、指标、告警、只读观测和演练。验收：能回滚扩展、内容包、规则版本和数据库 migration；有可验证备份恢复记录。

## 9. 实施前必须确认的决策

1. 首版 `combat` 采用独立受保护世界，还是独立维度；建议先前者，接口保持可迁移。
2. 大厅世界由人工地图模板、结构拼装还是完全原版最小大厅；建议先发布版本化人工模板，避免启动时生成复杂建筑。
3. `gold` 的来源、用途、上限、是否可交易；建议首版不可交易、无真实货币兑换。
4. 官方服 PVE/PVP 服务器重启时是完整恢复，还是在尚未完成持久化前统一中断并补偿；必须在上线前写入玩家可见规则。
5. 是否在首发启用公网 Web API；建议先无写入 API，仅保留未来只读观测接口。

在以上五项未确认前，不应开始对应的大规模实现或迁移。任何存档导入只应以显式、可预览、可回滚的迁移任务执行，绝不能在服务器首次启动时自动改写旧 NBT。
