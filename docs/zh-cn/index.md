---
title: 通知
description: 使用通知和免打扰控制。
---
`argvus-notifications` 提供通知命令和 Dunst 配置。它的公共接口包括：

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` 以像素为单位设置通知卡片的圆角半径。布局设置使用它来应用该半径；用户通过控制中心进行更改。


勿扰模式下历史记录仍然可见。通知按应用分组，默认折叠并显示最新预览。展开分组后选择标题即可阅读完整内容。可以清除单个分组或全部历史。更新保留已展开的分组。勿扰期间仍推迟重新加载主题。

弹窗为宽 280–380 px 的卡片，高度动态调整至最多 160 px；最多两条通知可与溢出提示同时显示。每张卡片显示 48 px 图标、主题强调色的应用名称、加粗标题和消息正文。发送方提供进度值时会显示进度条。未提供应用名称的发送方（报告为 "notify-send"）不显示名称行。紧急通知使用主题的紧急背景和更明显的边框。

卡片圆角跟随窗口圆角：Sticky 模式下为直角；在控制中心的边框设置中启用 Rounded 时，使用相同半径的圆角（Spaced 默认启用）。启用透明效果时卡片背景为半透明，禁用时为不透明。

卡片会显示应用程序发送的图标或图片。如果已知应用（浏览器、Discord、Spotify、Telegram、Slack、Steam 等，由 `[argvus-app-*]` 规则定义）未发送图标，则使用该应用自己的图标；其他发送者则根据紧急程度获得通用图标。ARGVUS 自身发送的通知会显示名称 ARGVUS，并带有与其主题对应的图标。软件包会安装隐藏的 `argvus-notifications` 图标主题，使即使安装了 Flatpak，也能找到已打包应用的图标，并依赖 `papirus-icon-theme`。现有安装仅在登录或重新加载配置时，且 `icon_theme` 仍为之前的软件包默认值，或旧的卡片布局正在迁移时，才会获得图标规则；已自定义的 `icon_theme` 会被保留，此时也不会添加图标规则。

要为其他应用添加备用图标，请在您自己的 `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc` 中添加一条规则，如下例所示。在 Dunst 规则中，`icon` 是匹配条件，而不是要显示的图标；要显示的图标由 `default_icon` 指定。

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

现有安装：用户 `dunstrc` 中仍与旧版打包默认值相同的值，会在登录或重新加载配置时更新为新卡片；已自定义的值保留。若用户自定义了全局 `format` 键，旧的尺寸和间距值保持不变。`corner_radius`、`icon_corner_radius` 和 `progress_bar_corner_radius` 键由 ARGVUS 管理。

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
