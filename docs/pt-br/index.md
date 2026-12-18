---
title: Notificações
description: Use notificações e não perturbe.
---

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` define o raio dos cantos dos cartões de notificação, em pixels. As configurações de layout usam-no para aplicar o raio; os usuários o alteram pelo Centro de Controle.

O histórico permanece visível durante o Não Perturbe. As notificações são agrupadas por aplicativo, inicialmente recolhidas, com a prévia mais recente. Expanda um grupo para consultar suas mensagens e selecione um título para ler o texto completo. Limpe um grupo ou todo o histórico. As atualizações preservam os grupos abertos. A recarga do tema continua adiada durante o Não Perturbe.

Os avisos são cartões com 280–380 px de largura e altura dinâmica de até 160 px; duas notificações podem aparecer junto ao indicador de excedentes. Cada cartão mostra um ícone de 48 px, o nome do aplicativo na cor de destaque do tema, o título em negrito e o texto da mensagem. Uma barra de progresso aparece quando o remetente informa um valor. Remetentes que não informam o nome do aplicativo (eles se identificam como “notify-send”) não exibem a linha do nome. Notificações críticas usam o fundo crítico do tema e uma borda mais visível.

Os cantos dos cartões seguem os cantos das janelas: quadrados no modo Sticky e arredondados com o mesmo raio quando Rounded está ativado nas configurações de bordas do Centro de Controle (Spaced ativa por padrão). O fundo do cartão é translúcido quando o efeito de transparência está ativado e opaco quando está desativado.

Instalações existentes: os valores do `dunstrc` do usuário que ainda são iguais a um padrão de pacote anterior são atualizados para o novo cartão no login ou na recarga da configuração; valores personalizados são mantidos. Se o usuário personalizou a chave global `format`, os valores antigos de tamanho e espaçamento permanecem como estão. As chaves `corner_radius`, `icon_corner_radius` e `progress_bar_corner_radius` são gerenciadas pelo ARGVUS.

O cartão mostra o ícone ou a imagem enviada pelo aplicativo. Quando um aplicativo conhecido (navegadores, Discord, Spotify, Telegram, Slack, Steam e outros, definidos pelas regras `[argvus-app-*]`) não envia nenhum, usa-se o ícone próprio dele; qualquer outro remetente recebe um ícone genérico escolhido pela urgência. As notificações enviadas pelo próprio ARGVUS mostram o nome ARGVUS e um ícone para o assunto. O pacote instala um tema de ícones oculto `argvus-notifications`, para que os ícones de aplicativos empacotados sejam encontrados mesmo com o Flatpak instalado, e depende de `papirus-icon-theme`. As instalações existentes recebem as regras de ícones no login ou na recarga da configuração somente enquanto `icon_theme` ainda tiver o valor empacotado anterior, ou quando o layout antigo do cartão estiver sendo migrado; um `icon_theme` personalizado é mantido e, nesse caso, as regras de ícones também não são adicionadas.

Para dar um ícone de reserva a outro aplicativo, adicione uma regra ao seu próprio `dunstrc` em `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`, como no exemplo abaixo. Em uma regra do Dunst, `icon` é uma condição de correspondência, não o ícone exibido; quem define o ícone é `default_icon`.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

A configuração distribuída do Dunst abre o menu de ações no seletor GTK do ARGVUS.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
