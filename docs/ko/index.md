---
title: 알림
description: 알림 및 방해 금지 제어를 사용하세요.
---
`argvus-notifications`는 알림 명령과 Dunst 구성을 제공합니다. 그 공개 인터페이스에는 다음이 포함됩니다:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS`는 알림 카드의 모서리 반경을 픽셀 단위로 설정합니다. 레이아웃 설정이 이 반경을 적용하는 데 사용하며, 사용자는 제어 센터에서 변경합니다.


방해 금지 중에도 알림 기록을 표시합니다. 앱별로 묶어 기본적으로 접고 최신 미리보기를 표시합니다. 그룹을 펼친 뒤 제목을 선택하면 전체 내용을 읽을 수 있습니다. 그룹 또는 전체 기록을 지울 수 있습니다. 갱신해도 펼친 그룹을 유지합니다. 방해 금지 중에는 테마 재적용을 계속 미룹니다.

팝업은 너비 280–380 px의 카드이며, 높이는 내용에 따라 최대 160 px입니다. 초과 알림 표시와 함께 최대 두 알림을 표시합니다. 각 카드에는 48 px 아이콘, 테마 강조색의 앱 이름, 굵은 제목, 메시지 본문이 표시됩니다. 발신자가 진행률 값을 제공하면 진행 막대가 나타납니다. 앱 이름을 제공하지 않는 발신자("notify-send"로 보고)는 이름 줄을 표시하지 않습니다. 중요 알림은 테마의 중요 배경을 사용하며 더 뚜렷한 테두리를 가집니다.

카드 모서리는 창 모서리를 따릅니다. Sticky 모드에서는 직각이며, 제어 센터의 테두리 설정에서 Rounded가 켜져 있으면 같은 반경으로 둥글어집니다(Spaced는 기본으로 켭니다). 카드 배경은 투명도 효과가 켜져 있으면 반투명, 꺼져 있으면 불투명합니다.

카드에는 애플리케이션이 보낸 아이콘이나 이미지가 표시됩니다. 알려진 애플리케이션(브라우저, Discord, Spotify, Telegram, Slack, Steam 등, `[argvus-app-*]` 규칙으로 정의됨)이 아이콘을 보내지 않으면 해당 애플리케이션의 아이콘이 사용되며, 그 밖의 발신자에게는 긴급도에 따라 고른 일반 아이콘이 표시됩니다. ARGVUS 자체가 보내는 알림에는 ARGVUS라는 이름과 주제에 맞는 아이콘이 표시됩니다. 패키지는 숨겨진 `argvus-notifications` 아이콘 테마를 설치하므로 Flatpak이 설치되어 있어도 패키지된 애플리케이션의 아이콘을 찾을 수 있으며, `papirus-icon-theme`에 의존합니다. 기존 설치에서는 `icon_theme`이 여전히 이전 패키지 값이거나 이전 카드 레이아웃을 마이그레이션하는 경우에만 로그인 또는 구성 다시 로드 시 아이콘 규칙을 받습니다. 사용자가 바꾼 `icon_theme`은 유지되며, 이 경우 아이콘 규칙도 추가되지 않습니다.

다른 애플리케이션에 대체 아이콘을 지정하려면 `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`에 있는 사용자 `dunstrc`에 아래 예제와 같은 규칙을 추가하십시오. Dunst 규칙에서 `icon`은 일치 조건이며 표시되는 아이콘이 아닙니다. 아이콘은 `default_icon`으로 지정합니다.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

기존 설치: 사용자의 `dunstrc`에서 이전 패키지 기본값과 여전히 같은 값은 로그인 또는 구성 다시 로드 시 새 카드 값으로 업데이트됩니다. 사용자가 직접 바꾼 값은 유지됩니다. 사용자가 전역 `format` 키를 사용자 지정했다면 이전 크기 및 간격 값은 그대로 둡니다. `corner_radius`, `icon_corner_radius`, `progress_bar_corner_radius` 키는 ARGVUS가 관리합니다.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
