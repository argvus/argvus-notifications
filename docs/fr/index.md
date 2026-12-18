---
title: Notifications
description: Utilisez les contrôles de notification et de ne pas déranger.
---
`argvus-notifications` fournit la commande de notification et la configuration de Dunst. Son interface publique comprend :

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` définit le rayon des coins des cartes de notification, en pixels. Les réglages de disposition l’utilisent pour appliquer ce rayon ; les utilisateurs le modifient depuis le Centre de contrôle.


L’historique reste visible en mode Ne pas déranger. Les notifications sont regroupées par application, repliées initialement avec le dernier aperçu. Dépliez un groupe puis sélectionnez un titre pour lire le texte complet. Effacez un groupe ou tout l’historique. Les actualisations conservent les groupes ouverts. Le rechargement du thème reste différé en mode Ne pas déranger.

Les fenêtres de notification sont des cartes de 280–380 px de large, à hauteur dynamique jusqu’à 160 px ; deux notifications peuvent accompagner l’indicateur de dépassement. Chaque carte affiche une icône de 48 px, le nom de l’application dans la couleur d’accent du thème, le titre en gras et le texte du message. Une barre de progression apparaît lorsque l’expéditeur fournit une valeur. Les expéditeurs qui ne fournissent pas de nom d’application (ils annoncent « notify-send ») n’affichent pas de ligne de nom. Les notifications critiques utilisent le fond critique du thème et une bordure plus visible.

Les coins des cartes suivent les coins des fenêtres : carrés en mode Sticky, et arrondis avec le même rayon lorsque Rounded est activé dans les réglages des bordures du Centre de contrôle (Spaced l’active par défaut). Le fond de la carte est translucide lorsque l’effet de transparence est activé, et opaque lorsqu’il est désactivé.

La carte affiche l’icône ou l’image envoyée par l’application. Lorsqu’une application connue (navigateurs, Discord, Spotify, Telegram, Slack, Steam et d’autres, définies par les règles `[argvus-app-*]`) n’en envoie aucune, son icône propre est utilisée ; tout autre émetteur reçoit une icône générique choisie selon l’urgence. Les notifications envoyées par ARGVUS lui-même affichent le nom ARGVUS et une icône correspondant à leur sujet. Le paquet installe un thème d’icônes masqué `argvus-notifications`, afin que les icônes des applications empaquetées soient trouvées même lorsque Flatpak est installé, et il dépend de `papirus-icon-theme`. Les installations existantes reçoivent les règles d’icônes à la connexion ou au rechargement de la configuration seulement tant que `icon_theme` conserve sa valeur empaquetée précédente, ou lorsque l’ancienne mise en page des cartes est migrée ; un `icon_theme` personnalisé est conservé, et les règles d’icônes ne sont alors pas ajoutées non plus.

Pour attribuer une icône de secours à une autre application, ajoutez une règle à votre propre `dunstrc` dans `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`, comme dans l’exemple ci-dessous. Dans une règle Dunst, `icon` est une condition de correspondance et non l’icône affichée ; c’est `default_icon` qui définit l’icône.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

Installations existantes : les valeurs du `dunstrc` de l’utilisateur qui correspondent encore à une valeur par défaut d’un paquet antérieur sont mises à jour vers la nouvelle carte à la connexion ou au rechargement de la configuration ; les valeurs personnalisées sont conservées. Si l’utilisateur a personnalisé la clé globale `format`, les anciennes valeurs de taille et d’espacement restent inchangées. Les clés `corner_radius`, `icon_corner_radius` et `progress_bar_corner_radius` sont gérées par ARGVUS.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
