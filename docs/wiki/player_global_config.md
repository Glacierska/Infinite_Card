# Player Global Config

`config/infinite_card/config.json` 是面向玩家和服主的全局配置文件，用来控制 Infinite Card 的默认开关和玩家可调整范围。

它不同于 `cards.json`：

- `cards.json` 控制卡牌数值、费用、主题和 sigil。
- `config.json` 控制玩家可见的全局行为和权限。

## 默认位置

```text
config/infinite_card/config.json
```

如果使用自定义客户端或服务器实例，配置文件会位于该实例目录下的同一路径：

```text
<instance>/config/infinite_card/config.json
```

也可以用 JVM 参数指定路径：

```text
-Dinfinite_card.config=<path>
```

## 示例

```json
{
  "enabledOnStartup": true,
  "defaultLanguage": "zh_cn",
  "defaultDifficulty": "intern",
  "allowPlayerDifficultySelection": true,
  "defaultBgmEnabled": true,
  "allowPlayerBgmToggle": true,
  "defaultFeedbackPromptsEnabled": true,
  "allowPlayerFeedbackToggle": true
}
```

## 字段说明

| Field | Meaning |
| --- | --- |
| `enabledOnStartup` | 服务器启动时 Infinite Card 是否默认启用。 |
| `defaultLanguage` | 未保存语言偏好的玩家默认使用的语言。当前支持 `zh_cn` 和 `en_us`，默认 `zh_cn`。 |
| `defaultDifficulty` | 新玩家默认难度，可用 `newcomer`、`intern`、`veteran`。 |
| `allowPlayerDifficultySelection` | 是否允许玩家在游戏内自行切换难度。关闭后强制使用 `defaultDifficulty`。 |
| `defaultBgmEnabled` | 新玩家默认是否开启 Infinite Card BGM。 |
| `allowPlayerBgmToggle` | 是否允许玩家自行开关 BGM。关闭后强制使用 `defaultBgmEnabled`。 |
| `defaultFeedbackPromptsEnabled` | 新玩家默认是否开启反馈问卷提示。 |
| `allowPlayerFeedbackToggle` | 是否允许玩家自行开关反馈问卷提示。关闭后强制使用 `defaultFeedbackPromptsEnabled`。 |

## 命令

```mcfunction
/ic config path
/ic config reload
```

- `/ic config path`：显示当前配置文件路径。
- `/ic config reload`：重新读取配置，并按 `enabledOnStartup` 同步当前运行开关。

## 设计原则

全局配置只控制玩家权限和默认体验，不直接改卡牌数值、事件内容或出怪节奏。内容平衡仍应通过 `cards.json`、`run_events.json` 和模拟配置维护。
