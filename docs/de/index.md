---
title: Benachrichtigungen
description: Verwenden Sie Benachrichtigungs- und Nicht-stören-Steuerungen.
---
`argvus-notifications` stellt den Benachrichtigungsbefehl und die Dunst-Konfiguration bereit. Sein öffentliches Interface umfasst:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` legt den Eckradius der Benachrichtigungskarten in Pixeln fest. Die Layout-Einstellungen verwenden ihn, um den Radius anzuwenden; Benutzer ändern ihn über das Kontrollzentrum.


Der Verlauf bleibt bei „Nicht stören“ sichtbar. Benachrichtigungen werden nach Anwendung gruppiert und zunächst mit der neuesten Vorschau eingeklappt. Eine Gruppe aufklappen und einen Titel auswählen, um den vollständigen Text zu lesen. Einzelne Gruppen oder den gesamten Verlauf löschen. Aktualisierungen erhalten geöffnete Gruppen. Das Neuladen des Designs wird bei „Nicht stören“ weiterhin verschoben.

Pop-ups sind Karten mit 280–380 px Breite und dynamischer Höhe bis zu 160 px; zwei Meldungen können neben der Überlaufanzeige erscheinen. Jede Karte zeigt ein 48-px-Symbol, den Anwendungsnamen in der Akzentfarbe des Designs, den Titel fett und den Nachrichtentext. Ein Fortschrittsbalken erscheint, wenn der Absender einen Wert angibt. Absender ohne Anwendungsnamen (sie melden „notify-send“) zeigen keine Namenszeile. Kritische Benachrichtigungen verwenden den kritischen Hintergrund des Designs und einen deutlicheren Rahmen.

Die Ecken der Karten folgen den Fensterecken: quadratisch im Sticky-Modus, und abgerundet mit demselben Radius, wenn „Rounded“ in den Rahmen-Einstellungen des Kontrollzentrums aktiviert ist (Spaced aktiviert es standardmäßig). Der Kartenhintergrund ist transparent, wenn der Transparenzeffekt aktiviert ist, und undurchsichtig, wenn er deaktiviert ist.

Eine Karte zeigt das Symbol oder Bild, das die Anwendung sendet. Wenn eine bekannte Anwendung (Browser, Discord, Spotify, Telegram, Slack, Steam und andere, festgelegt durch die `[argvus-app-*]`-Regeln) keines sendet, wird ihr eigenes Symbol verwendet; jeder andere Absender erhält ein allgemeines Symbol, das nach Dringlichkeit gewählt wird. Benachrichtigungen, die ARGVUS selbst sendet, zeigen den Namen ARGVUS und ein Symbol für ihren Gegenstand. Das Paket installiert ein verborgenes Symbolthema `argvus-notifications`, damit Symbole gepackter Anwendungen auch dann gefunden werden, wenn Flatpak installiert ist, und es hängt von `papirus-icon-theme` ab. Bestehende Installationen erhalten die Symbolregeln beim Anmelden oder beim Neuladen der Konfiguration nur, solange `icon_theme` noch den früheren Paketwert hat oder das alte Kartenlayout migriert wird; ein angepasstes `icon_theme` bleibt erhalten, und dann werden auch die Symbolregeln nicht hinzugefügt.

Um einer anderen Anwendung ein Ersatzsymbol zu geben, fügen Sie in Ihrer eigenen `dunstrc` unter `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc` eine Regel hinzu, wie im Beispiel unten. In einer Dunst-Regel ist `icon` eine Vergleichsbedingung und nicht das angezeigte Symbol; `default_icon` legt das Symbol fest.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

Bestehende Installationen: Werte in der `dunstrc` des Benutzers, die noch einem früheren Paketstandard entsprechen, werden beim Anmelden oder beim Neuladen der Konfiguration auf die neue Karte aktualisiert; angepasste Werte bleiben erhalten. Hat der Benutzer den globalen Schlüssel `format` angepasst, bleiben die alten Größen- und Abstandswerte unverändert. Die Schlüssel `corner_radius`, `icon_corner_radius` und `progress_bar_corner_radius` verwaltet ARGVUS.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
