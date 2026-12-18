---
title: Notificaciones
description: Usa los controles de notificación y no molestar.
---
`argvus-notifications` proporciona el comando de notificación y la configuración de Dunst. Su interfaz pública incluye:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` define el radio de las esquinas de las tarjetas de notificación, en píxeles. Los ajustes de diseño lo usan para aplicar el radio; los usuarios lo cambian desde el Centro de control.


El historial permanece visible con No molestar. Las notificaciones se agrupan por aplicación, contraídas inicialmente con la vista previa más reciente. Expanda un grupo y seleccione un título para leer el texto completo. Puede borrar un grupo o todo el historial. Las actualizaciones conservan los grupos abiertos. La recarga del tema sigue aplazada con No molestar.

Los avisos son tarjetas de 280–380 px de ancho con altura dinámica de hasta 160 px; pueden aparecer dos junto al indicador de avisos adicionales. Cada tarjeta muestra un icono de 48 px, el nombre de la aplicación en el color de acento del tema, el título en negrita y el texto del mensaje. Aparece una barra de progreso cuando el remitente indica un valor. Los remitentes que no indican un nombre de aplicación (informan «notify-send») no muestran la línea del nombre. Las notificaciones críticas usan el fondo crítico del tema y un borde más visible.

Las esquinas de las tarjetas siguen las esquinas de las ventanas: cuadradas en el modo Sticky, y redondeadas con el mismo radio cuando Rounded está activado en los ajustes de bordes del Centro de control (Spaced lo activa por defecto). El fondo de la tarjeta es translúcido cuando el efecto de transparencia está activado, y opaco cuando está desactivado.

La tarjeta muestra el icono o la imagen que envía la aplicación. Cuando una aplicación conocida (navegadores, Discord, Spotify, Telegram, Slack, Steam y otras, definidas por las reglas `[argvus-app-*]`) no envía ninguno, se usa su propio icono; cualquier otro remitente recibe un icono genérico según la urgencia. Las notificaciones enviadas por el propio ARGVUS muestran el nombre ARGVUS y un icono para su asunto. El paquete instala un tema de iconos oculto `argvus-notifications`, para que se encuentren los iconos de las aplicaciones empaquetadas aunque Flatpak esté instalado, y depende de `papirus-icon-theme`. Las instalaciones existentes reciben las reglas de iconos al iniciar sesión o al recargar la configuración solo mientras `icon_theme` conserve su valor empaquetado anterior, o cuando se migra el diseño de tarjeta antiguo; un `icon_theme` personalizado se conserva y, en ese caso, tampoco se añaden las reglas de iconos.

Para dar un icono de respaldo a otra aplicación, añada una regla a su propio `dunstrc` en `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`, como en el ejemplo siguiente. En una regla de Dunst, `icon` es una condición de coincidencia, no el icono que se muestra; `default_icon` define el icono.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

Instalaciones existentes: los valores del `dunstrc` del usuario que todavía coinciden con un valor predeterminado de un paquete anterior se actualizan a la nueva tarjeta al iniciar sesión o al recargar la configuración; los valores personalizados se conservan. Si el usuario personalizó la clave global `format`, los valores antiguos de tamaño y espaciado se dejan como están. Las claves `corner_radius`, `icon_corner_radius` y `progress_bar_corner_radius` las gestiona ARGVUS.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
