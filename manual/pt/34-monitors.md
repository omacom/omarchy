# Monitores

Quase tudo o que diz respeito aos teus ecrãs define-se num único sítio: o painel de ecrã na barra superior, que abres ao clicar no ícone de ecrã ou ao premir `Super + Ctrl + D`. Define a escala, o brilho, a resolução, a taxa de atualização, a rotação e a posição de cada monitor, além do tamanho do texto para todo o ambiente de trabalho. Este capítulo aborda o painel, os atalhos de teclado que o acompanham e o ficheiro de configuração para as poucas coisas que o painel não alcança.

![O painel de ecrã com um controlo deslizante para o tamanho do texto, botões de escala de 1x a 4x e uma disposição de dois monitores](images/monitors-display-panel.webp)

### Escala

A escala é o tamanho com que tudo é desenhado. O Omarchy deixa o Hyprland escolher uma escala para cada monitor, para que um ecrã de menor densidade não seja forçado a 2x. Se a escolha não for do teu agrado, por exemplo num 4K de 27" ou 32", altera-a:

- Escolhe uma escala no painel de ecrã (`Super + Ctrl + D`), ou
- Percorre as principais (1x, 1.25x, 1.6x, 2x, 3x, 4x) com `Super + /` para subir e `Super + Alt + /` para descer.

De qualquer forma, a alteração aplica-se apenas ao monitor onde tens o foco, por isso o ecrã de um portátil e um ecrã externo podem ter cada um a sua própria escala.

As tuas escolhas no painel são guardadas por monitor físico em `~/.local/state/omarchy/monitors/settings`, por isso persistem depois de reiniciar e acompanham o monitor para qualquer porta ou dock a que o ligues a seguir.

#### Quando algumas aplicações saem demasiado grandes

As aplicações GTK e X11 são a exceção à escala por monitor. Partilham uma única escala para todos os ecrãs, definida por uma variável de ambiente chamada `GDK_SCALE`, e começam desenhadas para um ecrã 2x até escolheres uma escala no painel de ecrã. Por isso, num ecrã de 1080p ou 1440p, podem sair demasiado grandes.

A solução é escolheres 1x para esse monitor no painel e depois fechares e voltares a abrir as aplicações demasiado grandes, uma vez que a alteração só chega às aplicações iniciadas depois dela. (Podes fechar todas as janelas de uma só vez com `Ctrl + Alt + Del`!)

Depois de escolheres uma escala, `GDK_SCALE` segue o monitor com a escala mais baixa, por isso, com dois ecrãs diferentes, estas aplicações saem um pouco pequenas no mais denso em vez de demasiado grandes no outro.

### Aumentar ou reduzir o tamanho do texto

A escala do monitor altera o tamanho de tudo. Se só queres texto maior ou menor, usa o controlo deslizante de tamanho do texto no painel de ecrã, ou o comando que está por trás dele:

```
omarchy display text size 14
```

Aceita um tamanho em píxeis entre 9 e 20 e ajusta em conjunto a shell do Omarchy, as aplicações GTK e o teu terminal, para que todo o ambiente de trabalho se mantenha em proporção. Executa-o sem argumentos para veres onde estás, e `omarchy display text size reset` para voltares ao valor predefinido. O Foot é o único que fica para trás: não tem forma de recarregar a sua configuração, por isso os terminais já abertos mantêm o tamanho antigo até abrires um novo.

### Controlar o brilho

O brilho do monitor controla-se com as teclas de função dedicadas para aumentar/reduzir o brilho. Mantém `Shift` premido enquanto as premes para ires para o brilho máximo ou mínimo. As teclas controlam o ecrã onde tens o foco, por isso os monitores externos que falam DDC/CI (o padrão para controlar um monitor através do seu cabo) são ajustados da mesma forma que o ecrã do portátil.

### Estender e espelhar ecrãs de portátil

Quando ligas um ecrã externo ao teu portátil, o ecrã é automaticamente estendido. Podes mudar isso para espelhamento com _Extend_ | _Mirror_ no painel de ecrã, _Trigger > Hardware_ no menu do Omarchy, ou `Super + Ctrl + Alt + Delete`. Isto é especialmente útil se esse ecrã externo for um projetor e quiseres mostrar alguma coisa enquanto estás a trabalhar.

Quando estás a estender, fechar a tampa do portátil desliga automaticamente o ecrã interno, e abrir a tampa volta a ligá-lo. Também podes controlar isto manualmente através de _Trigger > Hardware_ no menu do Omarchy ou de `Super + Ctrl + Delete`.

O que acontece ao fechar a tampa depende da alimentação e dos ecrãs:

| Situação | Fechar a tampa |
| --- | --- |
| Ligado à corrente, ecrã externo ligado | O portátil mantém-se acordado, mesmo que o ecrã externo se desligue por breves momentos |
| Ligado à corrente, sem ecrã externo | O portátil bloqueia, mas não adormece |
| Com bateria | O portátil suspende como habitualmente |

### Organizar vários ecrãs

O painel de ecrã desenha os teus ecrãs onde eles estão: arrasta um contra o lado de outro para o moveres para lá, e a disposição é guardada com as outras definições de cada monitor.

Para qualquer coisa que o painel não abranja, adiciona entradas `hl.monitor` a `~/.config/hypr/monitors.lua`. O ficheiro traz exemplos comentados para manter um monitor desligado, modos que o painel não oferece, cor de 10 bits e taxa de atualização variável, e [a documentação de monitores do Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) tem o resto. Também podes dar uma vista de olhos ao [Hyprmon](https://github.com/erans/hyprmon/), se quiseres uma TUI para te ajudar no posicionamento de vários ecrãs.

O Omarchy nunca edita `monitors.lua`, e as escolhas feitas no painel têm precedência sobre qualquer regra para o mesmo monitor nesse ficheiro. Se preferires definir os teus monitores inteiramente nesse ficheiro, adiciona-lhe `omarchy_monitor_panel_settings = false`, e as alterações do painel só duram até o Hyprland recarregar.

### Mover entre ecrãs

As teclas de seta funcionam entre monitores que partilham um rebordo na tua disposição. Ecrãs que só se tocam num canto, ou que têm um espaço entre eles, não são vizinhos, por isso usa `Ctrl + Alt + Tab` para passares entre eles.

| Atalho de teclado | Entre monitores |
| --- | --- |
| `Super + Arrow` | Passa o foco para o monitor desse lado quando já não há nenhuma janela nessa direção |
| `Super + Shift + Arrow` | Troca com uma janela no monitor desse lado |
| `Super + Alt + Arrow` | Move a janela para um grupo no monitor desse lado |
| `Super + Shift + Ctrl + Arrow` | Move a janela para o monitor desse lado, para a área de trabalho que ele está a mostrar |
| `Super + Shift + Alt + Arrow` | Move a área de trabalho para o monitor desse lado, mantendo o seu número se estiver livre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Passa o foco para o monitor seguinte ou anterior, qualquer que seja a disposição |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ficam no monitor onde estás |

### Áreas de trabalho em cada monitor

Cada monitor tem as suas próprias áreas de trabalho 1 a 10, por isso `Super + 1` significa sempre a primeira área de trabalho do monitor onde estás.

Só precisas do resto disto se escreveres [regras de áreas de trabalho](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) do Hyprland ou regras de janelas para um monitor específico. Nos bastidores, o Hyprland continua a numerar as áreas de trabalho por todos os monitores: o ecrã do teu portátil (ou o primeiro monitor) fica com 1–10, o monitor seguinte com 11–20, e assim por diante, e cada monitor mantém o seu bloco sempre que o ligas. Usa esses números nas tuas regras, para que a área de trabalho 12 seja a segunda área de trabalho do teu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` indica que bloco cada monitor tem.

### Ecrãs Apple

Se estiveres a usar um ecrã Apple, as teclas normais de brilho do teclado também funcionam automaticamente quando tens o foco nele. Isto é feito através do comando `asdcontrol`.

Em máquinas Intel, liga-te a ecrãs Apple com um cabo Thunderbolt normal. Noutras máquinas sem Thunderbolt, normalmente terás de usar um [cabo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para que funcione. Esse cabo é também o que faz as colunas e a webcam de um Studio Display funcionarem de forma fiável.

Se estiveres a usar um ecrã Apple 6K XDR, poderás ver um ecrã fantasma na tua listagem `hyprctl monitors`. Podes desligar isto com algo como `hl.monitor({ output = "DP-2", disabled = true })` em `~/.config/hypr/monitors.lua`.

### Que monitor comprar

O Omarchy está no seu melhor num ecrã de classe retina com capacidade 2x. É disto que precisas para teres aquelas fontes de programador bonitas e nítidas, e é para isto que quase todos os novos portáteis premium com ecrãs de alta resolução estão otimizados. Na secretária, isso significa um [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K ou um [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.
