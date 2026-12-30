# Teclado, Rato, Trackpad

As disposições do teclado e os idiomas de entrada escolhem-se no menu do Omarchy (`Super + Space`), em _Setup > Keyboard_. Tudo o que é mais fino, como a velocidade de repetição das teclas, a sensibilidade do ponteiro, a deslocação natural e os gestos do trackpad, define-se em _Setup > Hardware > Input_, que abre as definições de entrada no seu editor. Tudo o que definir aí substitui os valores predefinidos do Omarchy.

## Disposições do teclado

Escolha as disposições com que escreve, como inglês e francês, em _Setup > Keyboard > Layouts_. As opções são as mesmas que o instalador apresentou. Com mais do que uma, prima `Super + I` para percorrer as disposições e `Super + Shift + I` para voltar atrás, ou utilize o indicador do teclado que surge à direita da barra superior.

## Afinar o teclado, o rato e o trackpad

O Hyprland permite configurar todos os dispositivos de entrada ao pormenor. Pode tornar a repetição do teclado supersonicamente rápida ou fazer com que o trackpad utilize a deslocação natural. Eis um exemplo do que colocar em _Setup > Hardware > Input_:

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

### A tecla de composição

A tecla CapsLock funciona como um Caps Lock normal, e `Shift + CapsLock` é a tecla de composição, a tecla que inicia os [emojis rápidos](10-hotkeys.md#quick-emojis) e as [outras conclusões](10-hotkeys.md#quick-completions). Se preferir colocar a tecla de composição noutro sítio, substitua `omarchy:shift_caps_compose` em `kb_options`. Por exemplo, isto move a tecla de composição para Alt da direita:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Utilizar Alt como Super

Em alguns teclados, não dá jeito utilizar a tecla Windows ou Cmd como Super. Pode trocá-la com Alt com esta alteração:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Teclas de função

A linha superior de um teclado de portátil envia as teclas multimédia (volume, brilho e assim por diante) por predefinição, e manter `Fn` premida dá-lhe F1-F12. `Fn + Esc` fixa o comportamento inverso até voltar a premi-la.

A maioria dos teclados guarda esse bloqueio sozinha. Os portáteis ASUS e os teclados de estilo Apple deixam isso a cargo do Linux, que os inicia com as teclas multimédia em cada arranque. Para que iniciem antes com F1-F12, execute `omarchy device keyboard toprow fnkeys` (e `omarchy device keyboard toprow mediakeys` para voltar atrás). Em alguns portáteis, a alteração só produz efeito depois de reiniciar. Os Mac com Apple Silicon mantêm a sua própria definição.

## Gestos do trackpad

Faça gestos de deslize no trackpad para se mover pelo ambiente de trabalho:

| Gesto | Ação |
| --- | --- |
| Três dedos para a esquerda / direita | Área de trabalho anterior / seguinte, incluindo as vazias |
| Três dedos para cima | Ativar/desativar a consola de IA |
| Três dedos para baixo | Abrir o menu do Omarchy |
| Quatro dedos para a esquerda / direita | Mover a janela ativa para a área de trabalho anterior / seguinte |
| Quatro dedos para baixo | Ativar/desativar o ecrã inteiro |

Para alterar um deles, anule-o em _Setup > Hardware > Input_ antes de adicionar o seu próprio [gesto do touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), uma vez que o Hyprland não aceita dois gestos com os mesmos dedos e na mesma direção:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Para desligar todos os gestos do Omarchy, defina `omarchy_default_gestures = false` perto do topo de `~/.config/hypr/hyprland.lua`, antes de os valores predefinidos do Omarchy serem carregados.

Em portáteis Dell XPS com um touchpad háptico, pode também definir a força do clique como baixa, média ou alta em _Trigger > Hardware > Touchpad Haptics_.

## Escrever em chinês, japonês e coreano

Estas línguas escrevem-se através de um método de entrada: escreve sons ou traços num teclado normal e o método de entrada transforma-os em caracteres. O Omarchy configura um método para si e dá a todas as línguas as mesmas teclas de atalho para alternar.

### Configuração

Na instalação, selecione japonês, coreano, chinês (simplificado, Pinyin), Taiwan (Zhuyin) ou Hong Kong (Cangjie) quando o instalador lhe pedir o teclado. O Omarchy configura automaticamente o teclado e o método de entrada correspondente, incluindo durante a configuração do primeiro arranque sem ligação.

| Escolha no instalador | Método de entrada |
| --- | --- |
| Japonês | Mozc |
| Japonês (teclado dos EUA) | Mozc com uma disposição de teclado dos EUA |
| Coreano | Hangul padrão de dois conjuntos |
| Chinês (simplificado, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, na sua disposição Zhuyin padrão |
| Hong Kong (Cangjie) | Cangjie, com as formas de caracteres de Hong Kong |

Depois da instalação, adicione ou remova métodos de entrada em _Setup > Keyboard > Input Methods_. Tal como _Layouts_, o seletor abre dentro do menu do Omarchy com as suas seleções atuais assinaladas. Clique ou prima `Enter` para ativar ou desativar uma opção, e cada alteração aplica-se de imediato. Desmarcar um método de entrada remove-o do ciclo sem o desinstalar, e a disposição do teclado continua disponível.

Selecionar um idioma de entrada não altera o idioma do ambiente de trabalho. No sentido inverso, escolher japonês, coreano ou chinês em _Setup > Region > Language_ adiciona o respetivo método de entrada quando ainda não tem nenhum.

### Alternar enquanto escreve

A escrita começa no modo latino.

| Tecla | O que faz |
| --- | --- |
| `Super + I` | Percorre ciclicamente até ao método de entrada ou à disposição de teclado seguinte |
| `Super + Shift + I` | Volta atrás no ciclo, pelo que, com três configurados, pode mover-se entre dois vizinhos |
| Tocar apenas em `Shift` | Sai de um método de entrada como Pinyin para as letras latinas e volta a entrar com o toque seguinte, tal como funciona no Sogou, no Microsoft Pinyin e no macOS. `Shift` mais uma letra continua a escrever uma maiúscula. |
| 全角/半角 (teclados japoneses) | Ativa/desativa a entrada japonesa |
| 変換 / 無変換 (teclados japoneses) | Liga / desliga a entrada japonesa |
| 한/영 (coreano) | Liga e desliga o Hangul |
| 한자 (coreano) | Converte para Hanja |

Com o coreano, 한/영 e 한자 funcionam quer o seu teclado tenha teclas dedicadas, quer envie Alt da direita e Ctrl da direita para essas funções, como acontece em muitos portáteis. Por isso, Alt da direita e Ctrl da direita não são modificadores simples nesse caso, e o ditado alterna antes com `Alt + Space`.

O indicador do teclado surge à direita da barra superior quando tem mais do que uma disposição de teclado ou método de entrada. Clique nele para alternar os idiomas de entrada; o japonês apresenta あ para hiragana. Se também tiver várias disposições de teclado, clique com o botão direito no indicador para percorrer essas disposições.

Para escolher entre opções de caracteres japoneses, mude para japonês, escreva uma palavra como `nihongo` e, em seguida, prima `Space` duas vezes. Prima `Enter` para aceitar a sua escolha.

### Convém saber

- As teclas de Hangul, Zhuyin e Cangjie mantêm-se nas posições padrão mesmo quando escreve letras latinas com Dvorak, Colemak ou AZERTY. Se as suas não se mantiverem, porque adicionou Hangul ou Chewing numa versão mais antiga do Omarchy, desmarque-o e volte a marcá-lo em _Setup > Keyboard > Input Methods_ para mover as respetivas teclas para essas posições. O Omarchy não mexe num motor com o qual já escreve.
- `Ctrl + Space` continua disponível para Tmux e Herdr, e `Shift + CapsLock` continua a ser a tecla de composição.
- `Super + I` funciona em conjunto com quaisquer teclas de alternância do Fcitx que já utilize, e as suas teclas de alternância personalizadas são preservadas. Pode substituir a tecla de atalho em _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy e Array vêm no mesmo pacote que Cangjie e surgem no seletor _Input Methods_.
- Os métodos de entrada e a tecla de composição funcionam ambos sobre o serviço [Fcitx5](https://fcitx-im.org/) que já está a correr em todas as sessões. Para disposições ou teclas alternativas do motor, instale a sua ferramenta de definições com `omarchy pkg add fcitx5-configtool` e inicie-a a partir de um terminal.

### A partir do terminal

Os comandos `omarchy setup keyboard` e `omarchy setup input` abrem os mesmos seletores que o menu. Para adicionar um idioma diretamente, utilize `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ou `cangjie5`.
