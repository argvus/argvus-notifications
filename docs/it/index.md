---
title: Notifiche
description: Usa i controlli delle notifiche e della modalità Non disturbare.
---
`argvus-notifications` fornisce il comando di notifica e la configurazione di Dunst. La sua interfaccia pubblica include:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` imposta il raggio degli angoli delle schede di notifica, in pixel. Le impostazioni del layout lo usano per applicare il raggio; gli utenti lo modificano dal Centro di controllo.


La cronologia resta visibile con Non disturbare. Le notifiche sono raggruppate per applicazione, inizialmente chiuse con l’anteprima più recente. Espandere un gruppo e selezionare un titolo per leggere il testo completo. È possibile cancellare un gruppo o tutta la cronologia. Gli aggiornamenti mantengono i gruppi aperti. Il tema viene ancora ricaricato dopo Non disturbare.

Gli avvisi sono schede larghe 280–380 px con altezza dinamica fino a 160 px; due notifiche possono affiancare l’indicatore di eccedenza. Ogni scheda mostra un’icona di 48 px, il nome dell’applicazione nel colore di accento del tema, il titolo in grassetto e il testo del messaggio. Una barra di avanzamento compare quando il mittente fornisce un valore. I mittenti che non forniscono un nome di applicazione (dichiarano «notify-send») non mostrano la riga del nome. Le notifiche critiche usano lo sfondo critico del tema e un bordo più visibile.

Gli angoli delle schede seguono gli angoli delle finestre: squadrati in modalità Sticky, e arrotondati con lo stesso raggio quando Rounded è attivo nelle impostazioni dei bordi del Centro di controllo (Spaced lo attiva per impostazione predefinita). Lo sfondo della scheda è traslucido quando l’effetto di trasparenza è attivo, e opaco quando è disattivato.

La scheda mostra l’icona o l’immagine inviata dall’applicazione. Quando un’applicazione nota (browser, Discord, Spotify, Telegram, Slack, Steam e altre, definite dalle regole `[argvus-app-*]`) non ne invia nessuna, viene usata la sua icona; ogni altro mittente riceve un’icona generica scelta in base all’urgenza. Le notifiche inviate da ARGVUS stesso mostrano il nome ARGVUS e un’icona per il loro argomento. Il pacchetto installa un tema di icone nascosto `argvus-notifications`, così le icone delle applicazioni pacchettizzate vengono trovate anche quando Flatpak è installato, e dipende da `papirus-icon-theme`. Le installazioni esistenti ricevono le regole delle icone al login o al ricaricamento della configurazione solo se `icon_theme` conserva ancora il valore precedente del pacchetto, oppure quando viene migrato il vecchio layout delle schede; un `icon_theme` personalizzato viene mantenuto e, in tal caso, non vengono aggiunte nemmeno le regole delle icone.

Per aggiungere un’icona di ripiego per un’altra applicazione, aggiungi una regola al tuo `dunstrc` in `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`, come nell’esempio seguente. In una regola di Dunst, `icon` è una condizione di corrispondenza e non l’icona da mostrare; l’icona è impostata da `default_icon`.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

Installazioni esistenti: i valori del `dunstrc` dell’utente che corrispondono ancora a un valore predefinito di un pacchetto precedente vengono aggiornati alla nuova scheda al login o al ricaricamento della configurazione; i valori personalizzati vengono mantenuti. Se l’utente ha personalizzato la chiave globale `format`, i vecchi valori di dimensione e spaziatura restano invariati. Le chiavi `corner_radius`, `icon_corner_radius` e `progress_bar_corner_radius` sono gestite da ARGVUS.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
