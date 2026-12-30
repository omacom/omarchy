# Monitores

Praticamente tudo o que diz respeito aos seus ecrãs está definido num só sítio: o painel de ecrãs na barra superior, que abre ao clicar no ícone do ecrã ou ao premir `Super + Ctrl + D`. Define a escala, o brilho, a resolução, a taxa de atualização, a rotação e a posição de cada monitor, bem como o tamanho do texto de todo o ambiente de trabalho. Este capítulo aborda o painel, as teclas de atalho associadas e o ficheiro de configuração para as poucas coisas que o painel não abrange.

![O painel de ecrãs com um controlo deslizante para o tamanho do texto, botões de escala de 1x a 4x e uma disposição de dois monitores](images/monitors-display-panel.webp)

### Escala

A escala é o tamanho com que tudo é desenhado. O Omarchy deixa o Hyprland escolher uma escala para cada monitor, para que um ecrã de menor densidade não seja forçado a 2x. Se a escolha não for do seu agrado, por exemplo num 4K de 27" ou 32", altere-a:

- Escolha uma escala no painel de ecrãs (`Super + Ctrl + D`), ou
- Percorra as principais (1x, 1.25x, 1.5x, 2x, 3x, 4x) com `Super + /` para aumentar e `Super + Alt + /` para diminuir.

De qualquer forma, a alteração aplica-se apenas ao monitor em que está focado, pelo que o ecrã de um portátil e um ecrã externo podem ter cada um a sua própria escala.

As suas escolhas no painel são guardadas por monitor físico em `~/.local/state/omarchy/monitors/settings`, pelo que persistem após um reinício e acompanham o monitor para a porta ou dock a que for ligado a seguir.

#### Quando algumas aplicações aparecem demasiado grandes

As aplicações GTK e X11 partilham uma única escala para todos os ecrãs. O Omarchy define `GDK_SCALE` a partir da escala mais baixa dos monitores ligados, arredondada para um número inteiro, ainda antes de abrir o painel de ecrãs. Em dois ecrãs diferentes, essas aplicações podem parecer um pouco pequenas no ecrã mais denso.

Se a escala automática não estiver correta para o seu ecrã, escolha uma escala no painel e reinicie as aplicações que parecerem erradas. Se as aplicações abertas a partir do lançador continuarem a usar a escala anterior, termine a sessão e volte a iniciá-la. Também pode definir `GDK_SCALE` com uma linha como `hl.env("GDK_SCALE", "1")` em `~/.config/hypr/monitors.lua`. Uma escala guardada no painel para um monitor ligado tem precedência.

### Tornar o texto maior ou menor

O dimensionamento do monitor altera o tamanho de tudo. Se só quiser texto maior ou menor, use o controlo deslizante para o tamanho do texto no painel de ecrãs, ou o comando que está por trás dele:

```
omarchy display text size 14
```

Esse comando aceita um tamanho em píxeis entre 9 e 20 e ajusta em conjunto a shell do Omarchy, as aplicações GTK e o seu terminal, para que todo o ambiente de trabalho se mantenha proporcional. Execute-o sem argumentos para ver o valor atual e `omarchy display text size reset` para voltar ao valor predefinido. O Foot é a única exceção: não tem forma de recarregar a sua configuração, pelo que os terminais em execução mantêm o tamanho antigo até abrir um novo.

### Controlar o brilho

O brilho do monitor é controlado pelas teclas de função dedicadas para aumentar/diminuir o brilho. Mantenha premido `Shift` ao premi-las para ir para o brilho máximo ou mínimo. As teclas controlam o ecrã em que está focado, pelo que os monitores externos são ajustados da mesma forma que o ecrã do portátil, quer através de uma retroiluminação do kernel que o monitor exponha, quer por DDC/CI (a norma para controlar um monitor através do seu cabo).

### Expandir e espelhar ecrãs de portáteis

Quando liga um ecrã externo ao seu portátil, o ecrã é expandido automaticamente. Pode alterar esse comportamento para espelhamento com _Extend_ | _Mirror_ no painel de ecrãs, _Trigger > Hardware_ no menu do Omarchy ou `Super + Ctrl + Alt + Delete`. Isto é especialmente útil se esse ecrã externo for um projetor e quiser mostrar algo enquanto está a trabalhar.

Quando está a expandir, fechar a tampa do portátil desliga automaticamente o ecrã interno e abrir a tampa volta a ligá-lo. Também pode controlar isto manualmente através de _Trigger > Hardware_ no menu do Omarchy ou com `Super + Ctrl + Delete`.

O que acontece ao fechar a tampa depende da alimentação e dos ecrãs:

| Situação | Ao fechar a tampa |
| --- | --- |
| Ligado à corrente, ecrã externo ligado | O portátil mantém-se ativo, mesmo que o ecrã externo se desligue brevemente |
| Ligado à corrente, sem ecrã externo | O portátil bloqueia, mas não entra em suspensão |
| Com bateria | O portátil entra em suspensão como habitualmente |

### Organizar vários ecrãs

O painel de ecrãs desenha os seus ecrãs onde eles se encontram: arraste um contra a lateral de outro para o mover para aí, e a disposição é guardada juntamente com as outras definições de cada monitor.

Para tudo o que o painel não abrange, adicione entradas `hl.monitor` a `~/.config/hypr/monitors.lua`. O ficheiro inclui exemplos comentados para manter um monitor desligado, modos que o painel não oferece, cor de 10 bits e taxa de atualização variável, e [a documentação de monitores do Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) tem o resto. Também pode ver o [Hyprmon](https://github.com/erans/hyprmon/), se quiser uma TUI para o ajudar no posicionamento de vários ecrãs.

O Omarchy nunca edita `monitors.lua`, e as escolhas feitas no painel têm precedência sobre qualquer regra para o mesmo monitor nesse ficheiro. Se preferir definir os seus monitores inteiramente nesse ficheiro, adicione `omarchy_monitor_panel_settings = false` ao mesmo e as alterações do painel irão durar apenas até o Hyprland recarregar.

### Mover-se entre ecrãs

As teclas de setas funcionam entre monitores que partilham uma aresta na sua disposição. Os ecrãs que apenas se tocam num canto, ou que têm um intervalo entre si, não são vizinhos, pelo que deve usar `Ctrl + Alt + Tab` para passar entre eles.

| Tecla de atalho | Entre monitores |
| --- | --- |
| `Super + Arrow` | Muda o foco para o monitor desse lado, assim que já não houver nenhuma janela nessa direção |
| `Super + Shift + Arrow` | Troca com uma janela no monitor desse lado |
| `Super + Alt + Arrow` | Move a janela para um grupo no monitor desse lado |
| `Super + Shift + Ctrl + Arrow` | Move a janela para o monitor desse lado, para o espaço de trabalho que este está a mostrar |
| `Super + Shift + Alt + Arrow` | Move o espaço de trabalho para o monitor desse lado, mantendo o seu número se este estiver livre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Muda o foco para o monitor seguinte ou anterior, independentemente da disposição |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Permanecem no monitor em que se encontra |

### Espaços de trabalho em cada monitor

Cada monitor tem os seus próprios espaços de trabalho de 1 a 10, pelo que `Super + 1` significa sempre o primeiro espaço de trabalho do monitor em que se encontra.

Só precisa do resto desta secção se escrever [regras de espaços de trabalho](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) do Hyprland ou regras de janelas para um monitor específico. Nos bastidores, o Hyprland continua a numerar os espaços de trabalho em todos os monitores: o ecrã do seu portátil (ou o primeiro monitor) recebe 1–10, o monitor seguinte 11–20, e assim sucessivamente, e cada monitor mantém o seu bloco sempre que o liga. Use esses números nas suas regras, para que o espaço de trabalho 12 seja o segundo espaço de trabalho do seu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` indica o bloco que cada monitor tem.

### Ecrãs Apple

Se estiver a utilizar um ecrã Apple, as teclas normais de brilho do teclado também funcionam automaticamente quando está focado nele. Isto é feito através da retroiluminação do kernel, quando o ecrã expõe uma, e através do comando `asdcontrol` nos restantes casos.

Em máquinas Intel, ligue-se a ecrãs Apple com um cabo Thunderbolt normal. Noutras máquinas sem Thunderbolt, normalmente terá de usar um [cabo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para que funcione. Esse cabo é também o que faz com que as colunas e a webcam de um Studio Display funcionem de forma fiável.

Se estiver a utilizar um ecrã Apple 6K XDR, poderá ver um ecrã fantasma na listagem de `hyprctl monitors`. Pode desligar isto com algo como `hl.monitor({ output = "DP-2", disabled = true })` em `~/.config/hypr/monitors.lua`.

### Que monitor comprar

O Omarchy está no seu melhor num ecrã de classe retina com capacidade para 2x. É disto que precisa para obter aqueles tipos de letra de programador bonitos e nítidos, e é para isto que quase todos os novos portáteis premium com ecrãs de alta resolução estão otimizados. No computador de secretária, isto significa um [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K ou um [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.
