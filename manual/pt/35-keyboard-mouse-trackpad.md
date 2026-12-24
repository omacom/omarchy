# Teclado, Rato, Trackpad

Os esquemas de teclado e os idiomas de entrada são escolhidos a partir do menu Omarchy (`Super + Space`), em _Configuração > Teclado_. Tudo o que é mais fino, como a velocidade de repetição das teclas, a sensibilidade do ponteiro, a deslocação natural e os gestos do trackpad, é definido em _Configuração > Entrada_, que abre as suas definições de entrada no seu editor. Tudo o que definir aí substitui os valores predefinidos do Omarchy.

## Esquemas de teclado

Escolha os esquemas com que escreve, como Inglês e Francês, em _Configuração > Teclado > Esquemas_. As opções são as mesmas que o instalador apresentou. Com mais do que um, prima `Super + I` para os percorrer pela ordem e `Super + Shift + I` para voltar atrás, ou utilize o indicador de teclado que aparece à direita da barra superior.

## Afinar o teclado, o rato e o trackpad

O Hyprland permite-lhe configurar todas as suas entradas com grande detalhe. Pode alterar a repetição do teclado para ser supersonicamente rápida ou fazer com que o trackpad utilize a deslocação natural. Eis um exemplo do que colocar em _Configuração > Entrada_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Pode [ver todas as opções de entrada](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wiki do Hyprland.

### A tecla compose

CapsLock funciona como um Caps Lock normal, e `Shift + CapsLock` é a tecla compose, a tecla que inicia os [emojis rápidos](10-hotkeys.md#quick-emojis) e [outras conclusões](10-hotkeys.md#quick-completions). Se preferir ter a tecla compose noutro local, substitua `omarchy:shift_caps_compose` em `kb_options`. Por exemplo, isto move a tecla compose para Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Utilizar Alt como Super

Em alguns teclados, não é conveniente utilizar a tecla Windows ou Cmd como Super. Pode trocá-la por Alt com esta alteração:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Teclas de função

A fila superior de um teclado de portátil envia as teclas multimédia (volume, brilho e assim por diante) por predefinição, e manter `Fn` premido dá acesso a F1-F12. `Fn + Esc` bloqueia no sentido inverso até voltar a premi-la.

A maioria dos teclados lembra-se desse bloqueio por si só. Os portáteis ASUS e os teclados de estilo Apple deixam isso para o Linux, que os inicia nas teclas multimédia a cada arranque. Para que iniciem antes em F1-F12, execute `omarchy device keyboard toprow fnkeys` (e `omarchy device keyboard toprow mediakeys` para voltar atrás). Em alguns portáteis, só produz efeito após um reinício. Os Macs com Apple Silicon mantêm a sua própria definição.

## Gestos do trackpad

Deslize no trackpad para se mover pelo ambiente de trabalho:

| Gesto | Ação |
| --- | --- |
| Três dedos para a esquerda / direita | Área de trabalho anterior / seguinte, incluindo as vazias |
| Três dedos para cima | Ativar/desativar a consola de IA |
| Três dedos para baixo | Abrir o menu Omarchy |
| Quatro dedos para a esquerda / direita | Mover a janela ativa para a área de trabalho anterior / seguinte |
| Quatro dedos para baixo | Ativar/desativar o ecrã inteiro |

Para alterar um, anule-o em _Configuração > Entrada_ antes de adicionar o seu próprio [gesto do trackpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), uma vez que o Hyprland não aceita dois gestos com os mesmos dedos e na mesma direção:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Para desligar todos os gestos do Omarchy, defina `omarchy_default_gestures = false` perto do topo de `~/.config/hypr/hyprland.lua`, antes de os valores predefinidos do Omarchy serem carregados.

Nos portáteis Dell XPS com um touchpad háptico, também pode definir a força do clique para low, mid ou high em _Trigger > Hardware > Touchpad Haptics_.

## Escrever em chinês, japonês e coreano

Estas línguas são escritas através de um método de entrada: escreve sons ou traços num teclado normal, e o método de entrada transforma-os em caracteres. O Omarchy configura um para si e dá a todas as línguas as mesmas teclas de atalho para alternar.

### Configurar

Na instalação, selecione Japonês, Coreano, Chinês (Simplificado, Pinyin), Taiwan (Zhuyin) ou Hong Kong (Cangjie) quando o instalador lhe pedir o seu teclado. O Omarchy configura o teclado e o método de entrada correspondente automaticamente, incluindo durante a configuração offline no primeiro arranque.

| Escolha no instalador | Método de entrada |
| --- | --- |
| Japonês | Mozc |
| Japonês (teclado dos EUA) | Mozc com um esquema de teclado dos EUA |
| Coreano | Hangul padrão de dois conjuntos |
| Chinês (Simplificado, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, na sua disposição Zhuyin padrão |
| Hong Kong (Cangjie) | Cangjie, com formas de caracteres de Hong Kong |

Após a instalação, adicione ou remova métodos de entrada em _Configuração > Teclado > Métodos de Entrada_. Tal como _Esquemas_, o seletor abre dentro do menu Omarchy com as suas seleções atuais assinaladas. Clique ou prima `Enter` para ativar/desativar uma opção, e cada alteração aplica-se imediatamente. Desmarcar um método de entrada remove-o do ciclo sem o desinstalar, e o esquema de teclado continua disponível.

Selecionar um idioma de entrada não altera o idioma do ambiente de trabalho. No sentido inverso, escolher Japonês, Coreano ou Chinês em _Configuração > Região > Idioma_ adiciona o seu método de entrada quando ainda não tem nenhum.

### Alternar enquanto escreve

A escrita começa em modo latino.

| Tecla | O que faz |
| --- | --- |
| `Super + I` | Percorre para o método de entrada ou esquema de teclado seguinte |
| `Super + Shift + I` | Percorre para trás, pelo que, com três configurados, pode mover-se entre dois vizinhos |
| Premir `Shift` isoladamente | Sai de um método de entrada como o Pinyin para letras latinas, e volta ao toque seguinte, da forma como funcionam o Sogou, o Microsoft Pinyin e o macOS. `Shift` mais uma letra continua a escrever uma maiúscula. |
| 全角/半角 (teclados japoneses) | Ativa/desativa a entrada japonesa |
| 変換 / 無変換 (teclados japoneses) | Liga / desliga a entrada japonesa |
| 한/영 (coreano) | Liga e desliga o Hangul |
| 한자 (coreano) | Converte para Hanja |

Com o coreano, 한/영 e 한자 funcionam quer o seu teclado tenha teclas dedicadas, quer envie Right Alt e Right Ctrl para elas, como muitos portáteis fazem. Por isso, Right Alt e Right Ctrl não são modificadores simples nesse caso, e o ditado é antes ativado/desativado com `Alt + Space`.

O indicador de teclado aparece à direita da barra superior assim que tiver mais do que um esquema de teclado ou método de entrada. Clique nele para alternar idiomas de entrada; o japonês apresenta あ para hiragana. Se também tiver vários esquemas de teclado, clique com o botão direito no indicador para os percorrer.

Para escolher entre opções de caracteres japoneses, mude para japonês, escreva uma palavra como `nihongo` e, em seguida, prima `Space` duas vezes. Prima `Enter` para aceitar a sua escolha.

### Bom saber

- As teclas Hangul, Zhuyin e Cangjie mantêm-se nas suas posições padrão mesmo quando escreve letras latinas com Dvorak, Colemak ou AZERTY. Se as suas não estiverem, porque adicionou Hangul ou Chewing numa versão mais antiga do Omarchy, desmarque-o e volte a selecioná-lo em _Configuração > Teclado > Métodos de Entrada_ para mover as suas teclas para lá. O Omarchy deixa em paz um motor que já utiliza para escrever.
- `Ctrl + Space` continua disponível para Tmux e Herdr, e `Shift + CapsLock` continua a ser a tecla compose.
- `Super + I` funciona juntamente com quaisquer teclas de alternância do Fcitx que já utilize, e as suas teclas de alternância personalizadas são preservadas. Pode substituir o atalho em _Configuração > Teclado > Atalhos_.
- Quick, Boshiamy e Array vêm no mesmo pacote que o Cangjie e aparecem no seletor _Métodos de Entrada_.
- Os métodos de entrada e a tecla compose funcionam ambos sobre o serviço [Fcitx5](https://fcitx-im.org/) já em execução em todas as sessões. Para disposições ou teclas de motor alternativas, instale a sua ferramenta de definições com `omarchy pkg add fcitx5-configtool` e inicie-a a partir de um terminal.

### A partir do terminal

`omarchy setup keyboard` e `omarchy setup input` abrem os mesmos seletores que o menu. Para adicionar um idioma diretamente, utilize `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ou `cangjie5`.
