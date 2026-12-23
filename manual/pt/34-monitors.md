# Monitores

Quase tudo sobre os seus ecrãs está definido num único sítio: o painel de ecrã na barra superior, que abre ao clicar no ícone de ecrã ou ao premir `Super + Ctrl + D`. Define a escala, o brilho, a resolução, a taxa de atualização, a rotação e a posição de cada monitor, além do tamanho do texto para todo o ambiente de trabalho. Este capítulo aborda o painel, as teclas de atalho que o acompanham e o ficheiro de configuração para as poucas coisas que o painel não abrange.

![O painel de ecrã com um controlo deslizante de tamanho do texto, botões de escala de 1x a 4x e uma disposição de dois monitores](images/monitors-display-panel.webp)

### Escala

A escala é o tamanho com que tudo é desenhado. O Omarchy deixa o Hyprland escolher uma escala para cada monitor, para que um ecrã de menor densidade não seja forçado a 2x. Se a escolha não for do seu agrado, por exemplo num 27" ou 32" 4K, altere-a:

- Escolha uma escala no painel de ecrã (`Super + Ctrl + D`), ou
- Percorra as principais (1x, 1.25x, 1.6x, 2x, 3x, 4x) com `Super + /` para aumentar e `Super + Alt + /` para diminuir.

De qualquer forma, a alteração aplica-se apenas ao monitor em que está focado, pelo que um ecrã de portátil e um ecrã externo podem ter cada um a sua própria escala.

As suas escolhas no painel são guardadas por monitor físico em `~/.local/state/omarchy/monitors/settings`, pelo que persistem após um reinício e seguem o monitor para qualquer porta ou base de ligação a que seja ligado a seguir.

#### Quando algumas aplicações surgem demasiado grandes

As aplicações GTK e X11 são a exceção à escala por monitor. Partilham uma única escala para todos os ecrãs, definida por uma variável de ambiente chamada `GDK_SCALE`, e começam por ser desenhadas para um ecrã 2x até escolher uma escala no painel de ecrã. Por isso, num ecrã de 1080p ou 1440p, podem surgir demasiado grandes.

A correção é escolher 1x para esse monitor no painel, e depois sair das aplicações demasiado grandes e voltar a abri-las, uma vez que a alteração só chega às aplicações iniciadas depois dela. (Pode fechar todas as janelas de uma vez com `Ctrl + Alt + Del`!)

Depois de escolher uma escala, o `GDK_SCALE` segue o monitor com a escala mais baixa, pelo que, com dois ecrãs diferentes, estas aplicações surgem um pouco pequenas no ecrã mais denso, em vez de demasiado grandes no outro.

### Tornar o texto maior ou menor

A escala do monitor altera o tamanho de tudo. Se só quiser texto maior ou menor, utilize o controlo deslizante de tamanho do texto no painel de ecrã, ou o comando por trás dele:

```
omarchy display text size 14
```

Esse comando aceita um tamanho em píxeis entre 9 e 20, e move em conjunto a shell do Omarchy, as aplicações GTK e o seu terminal, para que todo o ambiente de trabalho se mantenha proporcionado. Execute-o sem argumento para ver onde está, e `omarchy display text size reset` para voltar à predefinição. O Foot é o único retardatário: não tem forma de recarregar a sua configuração, pelo que os terminais em execução mantêm o tamanho antigo até abrir um novo.

### Controlar o brilho

O brilho do monitor é controlado pelas teclas de função dedicadas para aumentar e diminuir o brilho. Mantenha premido `Shift` ao premi-las para ir para o brilho máximo ou mínimo. As teclas controlam o ecrã em que está focado, pelo que os monitores externos são ajustados da mesma forma que o ecrã do portátil, quer através de uma retroiluminação do kernel que o monitor expõe, quer por DDC/CI (a norma para controlar um monitor através do seu cabo).

### Estender e espelhar ecrãs de portátil

Quando liga um ecrã externo ao seu portátil, o ecrã é automaticamente estendido. Pode alterar isso para espelhamento, em vez disso, com _Extend_ | _Mirror_ no painel de ecrã, _Trigger > Hardware_ no menu do Omarchy, ou `Super + Ctrl + Alt + Delete`. Isto é especialmente útil se esse ecrã externo for um projetor, e quiser mostrar algo enquanto está a trabalhar.

Quando está a estender, fechar a tampa do portátil desliga automaticamente o ecrã interno, e abrir a tampa volta a ligá-lo. Também pode controlar isto manualmente através de _Trigger > Hardware_ no menu do Omarchy ou `Super + Ctrl + Delete`.

O que fechar a tampa faz depende da alimentação e dos ecrãs:

| Situação | Fechar a tampa |
| --- | --- |
| Ligado à corrente, ecrã externo ligado | O portátil mantém-se acordado, mesmo que o ecrã externo se desligue brevemente |
| Ligado à corrente, sem ecrã externo | O portátil bloqueia, mas não adormece |
| A utilizar bateria | O portátil suspende como habitualmente |

### Organizar vários ecrãs

O painel de ecrã desenha os seus ecrãs onde eles estão: arraste um contra o lado de outro para o mover para lá, e a disposição é guardada com as restantes definições de cada monitor.

Para qualquer coisa que o painel não abranja, adicione entradas `hl.monitor` a `~/.config/hypr/monitors.lua`. O ficheiro traz exemplos comentados para manter um monitor desligado, modos que o painel não oferece, cor de 10 bits e taxa de atualização variável, e [a documentação de monitores do Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) tem o resto. Também pode consultar o [Hyprmon](https://github.com/erans/hyprmon/), se quiser uma TUI para o ajudar com o posicionamento de vários ecrãs.

O Omarchy nunca edita `monitors.lua`, e as escolhas feitas no painel têm precedência sobre qualquer regra para o mesmo monitor nesse ficheiro. Se preferir definir os seus monitores inteiramente nesse ficheiro, adicione `omarchy_monitor_panel_settings = false` ao mesmo, e as alterações do painel só durarão até o Hyprland recarregar.

### Mover-se entre ecrãs

As teclas de seta funcionam entre monitores que partilham uma aresta na sua disposição. Ecrãs que só se tocam num canto, ou que têm um espaço entre si, não são vizinhos, pelo que utilize `Ctrl + Alt + Tab` para passar entre eles.

| Tecla de atalho | Entre monitores |
| --- | --- |
| `Super + Arrow` | Move o foco para o monitor desse lado, quando já não houver nenhuma janela nessa direção |
| `Super + Shift + Arrow` | Troca com uma janela no monitor desse lado |
| `Super + Alt + Arrow` | Move a janela para um grupo no monitor desse lado |
| `Super + Shift + Ctrl + Arrow` | Move a janela para o monitor desse lado, para a área de trabalho que ele está a mostrar |
| `Super + Shift + Alt + Arrow` | Move a área de trabalho para o monitor desse lado, mantendo o seu número se estiver livre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Move o foco para o monitor seguinte ou anterior, qualquer que seja a disposição |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Mantêm-se no monitor em que está |

### Áreas de trabalho em cada monitor

Cada monitor tem as suas próprias áreas de trabalho 1 a 10, pelo que `Super + 1` significa sempre a primeira área de trabalho do monitor em que está.

Só precisa do resto disto se escrever [regras de áreas de trabalho](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) do Hyprland ou regras de janelas para um monitor específico. Nos bastidores, o Hyprland continua a numerar as áreas de trabalho entre todos os monitores: o ecrã do seu portátil (ou primeiro monitor) fica com 1–10, o monitor seguinte com 11–20, e assim por diante, e cada monitor mantém o seu bloco sempre que o liga. Utilize esses números nas suas regras, pelo que a área de trabalho 12 é a segunda área de trabalho do seu segundo monitor. `~/.local/state/omarchy/monitors/workspaces` lista que bloco cada monitor tem.

### Ecrãs Apple

Se estiver a utilizar um ecrã Apple, as teclas normais de brilho do teclado também funcionam automaticamente quando está focado nele. Isto é feito através da retroiluminação do kernel quando o ecrã expõe uma, e através do comando `asdcontrol` caso contrário.

Em máquinas Intel, ligue a ecrãs Apple com um cabo Thunderbolt normal. Noutras máquinas sem Thunderbolt, terá normalmente de utilizar um [cabo DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) para que funcione. Esse cabo é também o que faz com que as colunas e a webcam de um Studio Display funcionem de forma fiável.

Se estiver a utilizar um ecrã Apple 6K XDR, poderá ver um ecrã fantasma na sua listagem `hyprctl monitors`. Pode desligar isso com algo como `hl.monitor({ output = "DP-2", disabled = true })` em `~/.config/hypr/monitors.lua`.

### Que monitor comprar

O Omarchy está no seu melhor num ecrã de classe retina capaz de 2x. É disto que precisa para obter aquelas fontes de programador bonitas e nítidas, e é para isto que quase todos os novos portáteis premium com ecrãs de alta resolução estão otimizados. Num computador de secretária, isso significa um 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ou um 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
