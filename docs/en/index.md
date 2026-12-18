---
title: Notifications
description: Use notification and do-not-disturb controls.
---

`argvus-notifications` provides the notification command and Dunst configuration. Its public interface includes:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` sets the corner radius of the notification cards, in pixels. The layout settings use it to apply the radius; users change it through the Control Center.

Notification history remains visible during Do Not Disturb. Entries are grouped by application and collapsed initially, with the latest preview. Expand a group to browse its messages, then select a title to read the full text. Clear one group or the entire history. Updates preserve expanded groups. Theme reload remains deferred during Do Not Disturb.

Pop-ups are cards 280–380 px wide with a dynamic height up to 160 px; two notifications can appear alongside the overflow indicator. Each card shows a 48 px icon, the application name in the theme accent color, the title in bold and the message text. A progress bar appears when the sender gives a value. Senders that do not give an application name (they report `notify-send`) show no name line. Critical notifications use the theme's critical background and a more visible border.

Card corners follow the window corners: square in Sticky mode, and rounded with the same radius when Rounded is enabled in the Control Center borders settings (Spaced enables it by default). The card background is translucent when the transparency effect is enabled, and opaque when it is disabled.

Existing installations: values in the user's `dunstrc` that still equal an earlier packaged default are updated to the new card at login or configuration reload; customized values are kept. If the user customized the global `format` key, the old size and spacing values are left as they are. The `corner_radius`, `icon_corner_radius` and `progress_bar_corner_radius` keys are managed by ARGVUS.

A card shows the icon or image sent by the application. When a known application (browsers, Discord, Spotify, Telegram, Slack, Steam and others, defined by the `[argvus-app-*]` rules) sends none, its own icon is used; any other sender gets a generic icon chosen by urgency. Notifications sent by ARGVUS itself show the name ARGVUS and an icon for their subject. The package installs a hidden `argvus-notifications` icon theme, so the icons of packaged applications are found even when Flatpak is installed, and it depends on `papirus-icon-theme`. Existing installations get the icon rules at login or configuration reload only while `icon_theme` still has its earlier packaged value, or when the old card layout is migrated; a customized `icon_theme` is kept, and the icon rules are not added either.

To give another application a fallback icon, add a rule to your own `dunstrc` at `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`, as in the example below. In a Dunst rule, `icon` is a match condition, not the icon to show; `default_icon` sets the icon.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

The packaged Dunst configuration opens its action menu with the ARGVUS GTK selector.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
