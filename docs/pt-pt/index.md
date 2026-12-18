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

`argvus notifications corners RADIUS` define o raio dos cantos dos cartões de notificação, em pixels. As definições de esquema usam-no para aplicar o raio; os utilizadores alteram-no através do Centro de Controlo.

O histórico permanece visível durante o Não Perturbe. As notificações são agrupadas por aplicação, inicialmente recolhidas, com a pré-visualização mais recente. Expanda um grupo para consultar as mensagens e selecione um título para ler o texto completo. Limpe um grupo ou todo o histórico. As atualizações preservam os grupos abertos. A recarga do tema continua adiada durante o Não Perturbe.

Os avisos são cartões com 280–380 px de largura e altura dinâmica até 160 px; duas notificações podem aparecer junto ao indicador de excedentes. Cada cartão mostra um ícone de 48 px, o nome da aplicação na cor de destaque do tema, o título a negrito e o texto da mensagem. Aparece uma barra de progresso quando o remetente indica um valor. Os remetentes que não indicam o nome da aplicação (identificam-se como «notify-send») não mostram a linha do nome. As notificações críticas usam o fundo crítico do tema e uma moldura mais visível.

Os cantos dos cartões seguem os cantos das janelas: quadrados no modo Sticky e arredondados com o mesmo raio quando Rounded está ativo nas definições de bordas do Centro de Controlo (Spaced ativa por omissão). O fundo do cartão é translúcido quando o efeito de transparência está ativo e opaco quando está desativado.

O cartão mostra o ícone ou a imagem enviada pela aplicação. Quando uma aplicação conhecida (navegadores, Discord, Spotify, Telegram, Slack, Steam e outras, definidas pelas regras `[argvus-app-*]`) não envia nenhum, usa-se o ícone próprio dela; qualquer outro remetente recebe um ícone genérico escolhido pela urgência. As notificações enviadas pelo próprio ARGVUS mostram o nome ARGVUS e um ícone para o assunto. O pacote instala um tema de ícones oculto `argvus-notifications`, para que os ícones de aplicações empacotadas sejam encontrados mesmo com o Flatpak instalado, e depende de `papirus-icon-theme`. As instalações existentes recebem as regras de ícones no início de sessão ou na recarga da configuração apenas enquanto `icon_theme` ainda tiver o valor empacotado anterior, ou quando o layout antigo do cartão estiver a ser migrado; um `icon_theme` personalizado é mantido e, nesse caso, as regras de ícones também não são acrescentadas.

Para dar um ícone de reserva a outra aplicação, acrescente uma regra ao seu próprio `dunstrc` em `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`, como no exemplo abaixo. Numa regra do Dunst, `icon` é uma condição de correspondência, não o ícone apresentado; quem define o ícone é `default_icon`.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

Instalações existentes: os valores do `dunstrc` do utilizador que ainda são iguais a um valor predefinido de um pacote anterior são atualizados para o novo cartão no início de sessão ou na recarga da configuração; os valores personalizados são mantidos. Se o utilizador personalizou a chave global `format`, os valores antigos de tamanho e espaçamento permanecem como estão. As chaves `corner_radius`, `icon_corner_radius` e `progress_bar_corner_radius` são geridas pelo ARGVUS.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
