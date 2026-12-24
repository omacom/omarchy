# Monitores

Quase tudo o que diz respeito aos teus ecrãs define-se num só lugar: o painel de ecrã na barra superior, que abres ao clicar no ícone do ecrã ou ao premir `Super + Ctrl + D`. É aí que defines a escala, o brilho, a resolução, a taxa de atualização, a rotação e a posição de cada monitor, além do tamanho do texto para todo o ambiente de trabalho. Este capítulo aborda o painel, as teclas de atalho que o acompanham e o ficheiro de configuração para as poucas coisas que o painel não alcança.

![O painel de ecrã com um controlo deslizante para o tamanho do texto, botões de escala de 1x a 4x e um esquema de dois monitores](images/monitors-display-panel.webp)

### Escala

A escala é o tamanho com que tudo é desenhado. O Omarchy deixa o Hyprland escolher uma escala para cada monitor, por isso um ecrã de menor densidade não é forçado a 2x. Se a escolha não for do teu agrado, por exemplo num 4K de 27" ou 32", altera-a:

- Escolhe uma escala no painel de ecrã (`Super + Ctrl + D`), ou
- Percorre as principais (1x, 1.25x, 1.5x, 2x, 3x, 4x) com `Super + /` para subir e `Super + Alt + /` para descer.

De qualquer das formas, a alteração aplica-se apenas ao monitor em que tens o foco, por isso o ecrã do portátil e um ecrã externo podem ter cada um a sua escala.

As tuas escolhas no painel são guardadas por monitor físico em `~/.local/state/omarchy/monitors/settings`, por isso mantêm-se depois de um reinício e acompanham o monitor até à porta ou base de ligação onde o ligares a seguir.

#### Quando algumas aplicações surgem demasiado grandes

As aplicações GTK e X11 são a exceção ao dimensionamento por monitor. Partilham uma só escala para todos os ecrãs, definida por uma variável de ambiente chamada `GDK_SCALE`, e começam desenhadas para um ecrã 2x até escolheres uma escala no painel de ecrã. Por isso, num ecrã de 1080p ou 1440p, podem surgir demasiado grandes.

A solução é escolheres 1x para esse monitor no painel, e depois fechares e reabrires as aplicações demasiado grandes, porque a alteração só chega às aplicações iniciadas depois dela. (Podes fechar todas as janelas de uma só vez com `Ctrl + Alt + Del`!)

Depois de escolheres uma escala, `GDK_SCALE` segue o monitor com a escala mais baixa, por isso, com dois ecrãs diferentes, estas aplicações surgem um pouco pequenas no ecrã mais denso, em vez de demasiado grandes no outro.

### Tornar o texto maior ou menor

A escala do monitor altera o tamanho de tudo. Se só quiseres texto maior ou menor, usa o controlo deslizante para o tamanho do texto no painel de ecrã, ou o comando por trás dele:

```
omarchy display text size 14
```

Isso aceita um tamanho em pixéis entre 9 e 20, e move a shell do Omarchy, as aplicações GTK e o teu terminal em conjunto, por isso todo o ambiente de trabalho mantém as proporções. Executa-o sem nenhum argumento para veres onde estás, e `omarchy display text size reset` para voltares à predefinição. O Foot é o único atrasado: não tem forma de recarregar a sua configuração, por isso os terminais abertos mantêm o tamanho antigo até abrires um novo.

### Controlar o brilho

O brilho do monitor controla-se com as teclas de função dedicadas para aumentar e diminuir o brilho. Mantém `Shift` premido enquanto as carregas para ires ao brilho máximo ou mínimo. As teclas controlam o ecrã em que tens o foco, por isso os monitores externos ajustam-se da mesma forma que o ecrã do portátil, quer através de uma retroiluminação do kernel que o monitor exponha, quer por DDC/CI (a norma para controlar um monitor através do seu cabo).

### Estender e espelhar os ecrãs do portátil

Quando ligas um ecrã externo ao teu portátil, o ecrã é automaticamente estendido. Podes mudar isso para espelhamento, em alternativa, com _Extend_ | _Mirror_ no painel de ecrã, _Trigger > Hardware_ no menu do Omarchy, ou `Super + Ctrl + Alt + Delete`. Isto é especialmente útil se esse ecrã externo for um projetor e quiseres mostrar algo enquanto trabalhas.

Quando estás a estender, ao fechares a tampa do portátil, o ecrã interno desliga-se automaticamente, e ao abrires a tampa ele volta a ligar-se. Também podes controlar isto manualmente através de _Trigger > Hardware_ no menu do Omarchy ou de `Super + Ctrl + Delete`.

O que acontece ao fechares a tampa depende da alimentação e dos ecrãs:

| Situação | Fechar a tampa |
| --- | --- |
| Ligado à corrente, ecrã externo ligado | O portátil mantém-se acordado, mesmo que o ecrã externo se desligue por breves instantes |
| Ligado à corrente, sem ecrã externo | O portátil bloqueia, mas não entra em suspensão |
| Com bateria | O portátil suspende como habitualmente |

### Organizar vários ecrãs

O painel de ecrã desenha os teus ecrãs onde eles estão: arrasta um até o encostares ao lado de outro para o moveres para aí, e a disposição é guardada com as outras definições de cada monitor.

Para tudo o que o painel não cobre, adiciona entradas `hl.monitor` a `~/.config/hypr/monitors.lua`. O ficheiro traz exemplos comentados para manter um monitor desligado, modos que o painel não oferece, cor de 10 bits e taxa de atualização variável, e [a documentação de monitores do Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) tem o resto. Também podes dar uma vista de olhos ao [Hyprmon](https://github.com/erans/hyprmon/), se quiseres um TUI para te ajudar no posicionamento de vários ecrãs.

O Omarchy nunca edita `monitors.lua`, e as escolhas feitas no painel têm precedência sobre qualquer regra para o mesmo monitor nesse ficheiro. Se preferires definir os teus monitores inteiramente nesse ficheiro, adiciona `omarchy_monitor_panel_settings = false` ao mesmo e as alterações do painel durarão apenas até o Hyprland recarregar.

### Mover-se entre ecrãs

As teclas das setas funcionam entre monitores que partilham uma aresta na tua disposição. Ecrãs que só se tocam num canto, ou que têm um espaço entre si, não são vizinhos, por isso usa `Ctrl + Alt + Tab` para passares entre eles.

| Tecla de atalho | Entre monitores |
| --- | --- |
| `Super + Arrow` | Move o foco para o monitor desse lado assim que já não houver nenhuma janela nessa direção |
| `Super + Shift + Arrow` | Troca com uma janela no monitor desse lado |
| `Super + Alt + Arrow` | Move a janela para um grupo no monitor desse lado |
| `Super + Shift + Ctrl + Arrow` | Move a janela para o monitor desse lado, para a área de trabalho que ele está a mostrar |
| `Super + Shift + Alt + Arrow` | Move a área de trabalho para o monitor desse lado, e mantém o seu número se este estiver livre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Move o foco para o monitor seguinte ou anterior, seja qual for a disposição |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Mantêm-se no monitor em que estás |

### Áreas de trabalho em cada monitor

Cada monitor tem as suas próprias áreas de trabalho de 1 a 10, por isso `Super + 1` significa sempre a primeira área de trabalho do monitor em que estás.

Só precisas do resto disto se escreveres [regras de áreas de trabalho](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) do Hyprland ou regras de janelas para um monitor específico. Nos bastidores, o Hyprland continua a numerar as áreas de trabalho por todos os monitores: o ecrã do teu portátil (ou o primeiro monitor) fica com 1–10, o monitor seguinte com 11–20, e assim sucessivamente, e cada monitor mantém o seu bloco sempre que o ligas. Usa esses números nas tuas regras, por isso a área de trabalho 12 é a segunda área de trabalho do teu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` indica que bloco tem cada monitor.

### Ecrãs Apple

Se estás a usar um ecrã Apple, as teclas normais do teclado para o brilho também funcionam automaticamente quando tens o foco nele. Isto faz-se através da retroiluminação do kernel, quando o ecrã expõe uma, e através do comando `asdcontrol` nos restantes casos.

Em máquinas Intel, liga aos ecrãs Apple com um cabo Thunderbolt normal. Noutras máquinas sem Thunderbolt, normalmente terás de usar um [cabo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para que funcione. Esse cabo é também o que faz com que as colunas e a webcam de um Studio Display funcionem de forma fiável.

Se estás a usar um ecrã Apple 6K XDR, poderás ver um ecrã fantasma na tua lista de `hyprctl monitors`. Podes desativar isso com algo como `hl.monitor({ output = "DP-2", disabled = true })` em `~/.config/hypr/monitors.lua`.

### Que monitor comprar

O Omarchy está no seu melhor num ecrã de classe retina com capacidade para 2x. É disto que precisas para teres aqueles tipos de letra de programador bonitos e nítidos, e é para isto que quase todos os novos portáteis premium com ecrãs de alta resolução estão otimizados. Num computador de secretária, isto significa um [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" e 5K ou um [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" e 6K.
