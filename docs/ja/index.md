---
title: 通知
description: 通知とおやすみモードのコントロールを使用してください。
---
`argvus-notifications` は通知コマンドと Dunst の設定を提供します。その公開インターフェースには以下が含まれます:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` は通知カードの角の半径をピクセル単位で設定します。レイアウト設定がこの半径を適用するために使用し、ユーザーはコントロールセンターから変更します。


通知履歴は通知抑制中も表示されます。アプリごとにまとめ、初期状態では折りたたんで最新のプレビューを表示します。グループを開き、タイトルを選ぶと全文を読めます。グループ単位または履歴全体を削除できます。更新時も展開状態を維持します。通知抑制中はテーマの再読み込みを引き続き延期します。

ポップアップは幅 280–380 px のカードで、高さは内容に応じて最大 160 px です。通知は超過件数の表示とともに最大2件表示されます。各カードには 48 px のアイコン、テーマのアクセントカラーで表示されるアプリ名、太字のタイトル、本文が表示されます。送信元が進捗値を指定すると進捗バーが表示されます。アプリ名を指定しない送信元（「notify-send」と報告するもの）ではアプリ名の行は表示されません。重要な通知はテーマの重要通知用背景を使い、より目立つ枠線になります。

カードの角は、ウィンドウの角に合わせます。Sticky モードでは角は四角く、コントロールセンターの枠線設定で Rounded が有効な場合は同じ半径で角が丸くなります（Spaced ではデフォルトで有効です）。カードの背景は、透過効果が有効なら半透明、無効なら不透明になります。

カードには、アプリケーションが送信したアイコンまたは画像が表示されます。既知のアプリケーション（ブラウザ、Discord、Spotify、Telegram、Slack、Steam など。`[argvus-app-*]` ルールで定義）がアイコンを送信しない場合は、そのアプリケーション自身のアイコンを使用します。それ以外の送信元には、緊急度に応じて選ばれた汎用アイコンが使われます。ARGVUS 自身が送信する通知には、ARGVUS という名前と、その件名に対応するアイコンが表示されます。パッケージには非表示のアイコンテーマ `argvus-notifications` がインストールされるため、Flatpak がインストールされていても、パッケージ化されたアプリケーションのアイコンが見つかります。また、パッケージは `papirus-icon-theme` に依存します。既存のインストールでは、`icon_theme` がまだ以前のパッケージ値のままである場合、または古いカードレイアウトを移行する場合にのみ、ログインまたは設定の再読み込み時にアイコンルールが追加されます。カスタマイズされた `icon_theme` は保持され、その場合はアイコンルールも追加されません。

他のアプリケーションにフォールバックアイコンを設定するには、`$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc` にある自分の `dunstrc` にルールを追加します。下の例を参照してください。Dunst のルールでは、`icon` は一致条件であり、表示されるアイコンではありません。表示するアイコンは `default_icon` で指定します。

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

既存のインストール: ユーザーの `dunstrc` にある値のうち、以前のパッケージの既定値と同じものは、ログインまたは設定の再読み込み時に新しいカードの値に更新されます。カスタマイズされた値は保持されます。ユーザーが全体の `format` キーを変更している場合、古いサイズと間隔の値はそのまま残ります。`corner_radius`、`icon_corner_radius`、`progress_bar_corner_radius` キーは ARGVUS が管理します。

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
