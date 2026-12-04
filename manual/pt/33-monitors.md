# Monitores

O Omarchy está no seu melhor num ecrã de classe retina com capacidade 2x. É disto que precisas para teres aquelas fontes de programador bonitas e nítidas. É para isto que quase todos os novos portáteis premium com ecrãs de alta resolução estão otimizados. É o que vais querer usar num [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K ou num [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.

O Omarchy deixa o Hyprland escolher uma escala para cada monitor, para que um ecrã de menor densidade não seja forçado a 2x. Se a escolha não for do teu agrado, por exemplo num 4K de 27" ou 32", escolhe uma escala fracionária a partir do painel do ecrã na barra superior (`Super + Ctrl + D`), ou define o valor predefinido para todos os monitores ao abrires `~/.config/hypr/monitors.lua` e ao mudares para a recomendação para essa combinação:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

As aplicações GTK e X11 são a exceção: começam por ser desenhadas para um ecrã 2x até escolheres uma escala no painel do ecrã. Se estiveres a usar um ecrã de 1080p ou 1440p e elas ficarem demasiado grandes, escolhe 1x no painel, ou define-o tu mesmo:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

As alterações ao `GDK_SCALE` aplicam-se às aplicações iniciadas depois da alteração (e o GTK só aceita números inteiros, por isso mantém-no no número inteiro mais próximo da escala do teu monitor). Por isso, certifica-te de que sais das janelas que tens demasiado grandes depois da alteração (ou fecha todas as janelas com `Ctrl + Alt + Del`!).

Também podes percorrer rapidamente os principais rácios de escala do monitor (1x, 1.25x, 1.6x, 2x, 3x, 4x) com `Super + /` para subir e `Super + Alt + /` para descer, ou escolher um a partir do painel do ecrã na barra superior. Estes alteram apenas o monitor em que estás focado, para que o ecrã de um portátil e um ecrã externo possam ter cada um a sua própria escala. O painel também define o brilho, a resolução, a taxa de atualização e a rotação de cada monitor, e tem o cursor de tamanho do texto descrito abaixo. As tuas escolhas são guardadas para esse monitor físico em `~/.local/state/omarchy/monitors/settings`, por isso persistem depois de reiniciar e acompanham o monitor para a porta ou dock a que o ligares a seguir. Têm precedência sobre qualquer regra para o mesmo monitor em `~/.config/hypr/monitors.lua`, que o Omarchy nunca edita. Se preferires definir os teus monitores inteiramente nesse ficheiro, adiciona `omarchy_monitor_panel_settings = false` ao ficheiro, e as alterações do painel só duram até o Hyprland recarregar. Como o `GDK_SCALE` é um valor único para todos os ecrãs, uma escala escolhida define-o a partir do monitor com a escala mais baixa, para que as aplicações X11 fiquem um pouco pequenas no ecrã mais denso em vez de demasiado grandes no outro.

### Tornar o texto maior ou menor

A escala do monitor altera o tamanho de tudo. Se só quiseres texto maior ou menor, há um único controlo para isso:

```
omarchy display text size 14
```

Isto aceita um tamanho em píxeis entre 9 e 20, e move a shell do Omarchy, as aplicações GTK e o teu terminal em conjunto, para que todo o ambiente de trabalho se mantenha em proporção. Executa-o sem argumento para veres onde estás, e `omarchy display text size reset` para voltares ao valor predefinido. O Foot é o único que fica para trás: não tem forma de recarregar a configuração, por isso os terminais em execução mantêm o tamanho antigo até abrires um novo.

### Estender e espelhar ecrãs de portátil

Quando ligas um ecrã externo ao teu portátil, o ecrã é automaticamente estendido. Mas podes mudar isso para espelhamento com _Extend_ | _Mirror_ no painel do ecrã na barra superior, _Trigger > Hardware_ no menu do Omarchy, ou `Super + Ctrl + Alt + Delete`. Isto é especialmente útil se esse ecrã externo for um projetor, e quiseres mostrar alguma coisa enquanto estás a trabalhar.

Quando estás a estender, fechar a tampa do portátil desliga automaticamente o ecrã interno. Abrir a tampa volta a ligá-lo. Também podes controlar isto manualmente com _Trigger > Hardware_ no menu do Omarchy ou `Super + Ctrl + Delete`.

Enquanto o portátil estiver ligado à corrente, fechar a tampa nunca o põe a dormir, por isso um portátil ligado a uma dock mantém-se ativo mesmo que o ecrã externo se desligue por breves instantes. Sem nenhum ecrã externo ligado, fechar a tampa com o portátil ligado à corrente apenas o bloqueia. Com bateria, fechar a tampa suspende como habitualmente.

### Organizar vários ecrãs

O Hyprland funciona muito bem com vários ecrãs. O painel do ecrã na barra superior desenha-os onde eles estão: arrasta um contra o lado de outro para o moveres para lá, e a disposição é guardada com as restantes definições de cada monitor. Para tudo o que o painel não cobre, lê mais sobre como os dispor na [documentação de monitores do Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). No Omarchy, estas definições vão para `~/.config/hypr/monitors.lua` como entradas `hl.monitor` — o ficheiro vem com exemplos comentados para manter um monitor desligado, modos que o painel não oferece, cor de 10 bits e taxa de atualização variável.

Cada monitor tem os seus próprios espaços de trabalho de 1 a 10, por isso `Super + 1` significa sempre o primeiro espaço de trabalho do monitor em que estás. Nos bastidores, o Hyprland continua a numerar os espaços de trabalho por todos os monitores: o ecrã do teu portátil (ou o primeiro monitor) fica com 1–10, o monitor seguinte com 11–20, e assim por diante, e cada monitor mantém o seu bloco de cada vez que o ligas. Usa esses números se escreveres [regras de espaços de trabalho](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ou regras de janelas para um monitor específico, para que o espaço de trabalho 12 seja o segundo espaço de trabalho do teu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` indica que bloco cada monitor tem.

As teclas de setas funcionam entre monitores que partilham uma aresta na tua disposição. Ecrãs que só se tocam num canto, ou que têm um intervalo entre si, não são vizinhos, por isso usa `Ctrl + Alt + Tab` para passares entre eles.

| Tecla de atalho | Entre monitores |
| --- | --- |
| `Super + Arrow` | Move o foco para o monitor desse lado quando já não há nenhuma janela nessa direção |
| `Super + Shift + Arrow` | Troca com uma janela no monitor desse lado |
| `Super + Alt + Arrow` | Move a janela para um grupo no monitor desse lado |
| `Super + Shift + Ctrl + Arrow` | Move a janela para o monitor desse lado, para o espaço de trabalho que ele está a mostrar |
| `Super + Shift + Alt + Arrow` | Move o espaço de trabalho para o monitor desse lado, a manter o número dele se estiver livre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Move o foco para o monitor seguinte ou anterior, seja qual for a disposição |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ficam no monitor em que estás |

Também podes ver o [Hyprmon](https://github.com/erans/hyprmon/), se quiseres uma TUI para te ajudar com o posicionamento de vários ecrãs.

### Controlar o brilho

O brilho do monitor é controlado pelas teclas de função dedicadas para aumentar e diminuir o brilho. Se mantiveres o shift premido enquanto carregas nestas teclas, vais para o brilho máximo ou mínimo. As teclas controlam o ecrã em que estás focado, por isso os monitores externos que falam DDC/CI são ajustados da mesma forma que o ecrã do portátil.

### Ecrãs Apple

Se estiveres a usar um ecrã Apple, as teclas de brilho normais do teclado também funcionam automaticamente, se estiveres focado no ecrã Apple. Isto é feito através do comando `asdcontrol`.

Repara que, se estiveres a usar um ecrã Apple 6K XDR, podes ver um ecrã fantasma na listagem de `hyprctl monitors`. Podes desligar isto com algo como `hl.monitor({ output = "DP-2", disabled = true })` em `~/.config/hypr/monitors.lua`.

Em máquinas Intel, deves fazer a ligação a ecrãs Apple com um cabo Thunderbolt normal. Noutras máquinas sem Thunderbolt, normalmente vais ter de usar um [cabo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para isto funcionar.
