# Teclado, Rato, Trackpad

As disposições do teclado e os idiomas de entrada escolhem-se no menu do Omarchy (`Super + Space`), em _Setup > Keyboard_. Tudo o que é mais fino, como a velocidade de repetição das teclas, a sensibilidade do ponteiro, a deslocação natural e os gestos do trackpad, define-se em _Setup > Input_, que abre as suas definições de entrada no seu editor. Tudo o que definir aí substitui as predefinições do Omarchy.

## Disposições do teclado

Escolha as disposições com que escreve, como inglês e francês, em _Setup > Keyboard > Keyboard Inputs_. As opções são as mesmas que o instalador apresentou. Com mais do que uma, prima `Super + I` para as percorrer e `Super + Shift + I` para recuar, ou utilize o indicador do teclado que aparece à direita da barra superior.

## Afinar o teclado, o rato e o trackpad

O Hyprland permite-lhe configurar todas as entradas em grande detalhe. Pode tornar a repetição do teclado supersonicamente rápida ou fazer o trackpad usar a deslocação natural. Aqui está um exemplo do que colocar em _Setup > Input_:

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

Pode [consultar todas as opções de entrada](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wiki do Hyprland.

### A tecla de composição

A tecla CapsLock funciona como um Caps Lock normal, e `Shift + CapsLock` é a tecla de composição, a tecla que inicia os [emojis rápidos](10-hotkeys.md#quick-emojis) e outros [preenchimentos rápidos](10-hotkeys.md#quick-completions). Se preferir colocar a tecla de composição noutro local, substitua `omarchy:shift_caps_compose` em `kb_options`. Por exemplo, isto desloca a tecla de composição para o Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Utilizar o Alt como Super

Em alguns teclados, não é prático usar a tecla Windows ou Cmd como Super. Pode trocá-la com o Alt através desta alteração:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Teclas de função

A fila superior de um teclado de portátil envia, por predefinição, as teclas multimédia (volume, brilho, etc.), e manter premido `Fn` dá acesso a F1-F12. `Fn + Esc` bloqueia no sentido inverso até voltar a premi-lo.

A maioria dos teclados memoriza esse bloqueio por si. Os portáteis ASUS e os teclados de estilo Apple deixam isso a cargo do Linux, que os inicia com as teclas multimédia em cada arranque. Para que comecem antes com F1-F12, execute `omarchy device keyboard toprow fnkeys` (e `omarchy device keyboard toprow mediakeys` para voltar atrás). Em alguns portáteis, só produz efeito após um reinício. Os Macs com Apple Silicon mantêm a sua própria definição.

## Gestos do trackpad

Deslize os dedos no trackpad para se deslocar pelo ambiente de trabalho:

| Gesto | Ação |
| --- | --- |
| Três dedos para a esquerda / direita | Área de trabalho anterior / seguinte, incluindo as vazias |
| Três dedos para cima | Alterna a consola de IA |
| Três dedos para baixo | Abre o menu do Omarchy |
| Quatro dedos para a esquerda / direita | Move a janela ativa para a área de trabalho anterior / seguinte |
| Quatro dedos para baixo | Alterna o ecrã inteiro |

Para alterar um, desative-o em _Setup > Input_ antes de adicionar o seu próprio [gesto do trackpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), uma vez que o Hyprland não aceita dois gestos com os mesmos dedos e na mesma direção:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Para desativar todos os gestos do Omarchy, defina `omarchy_default_gestures = false` perto do topo de `~/.config/hypr/hyprland.lua`, antes de serem carregadas as predefinições do Omarchy.

Nos portáteis Dell XPS com um touchpad háptico, também pode definir a força do clique como baixa, média ou alta em _Trigger > Hardware > Touchpad Haptics_.

## Escrever em chinês, japonês e coreano

Estas línguas escrevem-se através de um método de entrada: escreve sons ou traços num teclado normal e o método de entrada transforma-os em carateres. O Omarchy configura um para si e atribui a todas as línguas os mesmos atalhos de comutação.

### Como configurar

Ao instalar, selecione japonês, coreano, chinês (Simplificado, Pinyin), Taiwan (Zhuyin) ou Hong Kong (Cangjie) quando o instalador lhe pedir o teclado. O Omarchy configura o teclado e o método de entrada correspondente automaticamente, incluindo durante a configuração offline no primeiro arranque.

| Escolha no instalador | Método de entrada |
| --- | --- |
| Japonês | Mozc |
| Japonês (teclado dos EUA) | Mozc com uma disposição de teclado dos EUA |
| Coreano | Hangul normal de dois conjuntos |
| Chinês (Simplificado, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, no seu esquema Zhuyin normal |
| Hong Kong (Cangjie) | Cangjie, com as formas de carateres de Hong Kong |

Depois da instalação, adicione ou remova métodos de entrada em _Setup > Keyboard > Input Methods_. Tal como _Keyboard Inputs_, o seletor abre dentro do menu do Omarchy com as suas seleções atuais assinaladas. Clique ou prima `Enter` para ativar ou desativar uma opção, e cada alteração aplica-se de imediato. Desselecionar um método de entrada remove-o do ciclo sem o desinstalar, e a disposição do teclado continua disponível.

Selecionar um idioma de entrada não altera o idioma do ambiente de trabalho. Inversamente, escolher japonês, coreano ou chinês em _Setup > Region > Language_ adiciona o respetivo método de entrada quando ainda não tem nenhum.

### Alternar enquanto escreve

A escrita começa em modo latino.

| Tecla | O que faz |
| --- | --- |
| `Super + I` | Passa para o método de entrada ou disposição de teclado seguinte |
| `Super + Shift + I` | Volta atrás, por isso, com três configurados, pode deslocar-se entre dois vizinhos |
| Tocar em `Shift` sozinho | Sai de um método de entrada como o Pinyin para as letras latinas, e volta com o toque seguinte, tal como funcionam o Sogou, o Microsoft Pinyin e o macOS. `Shift` mais uma letra continua a escrever uma maiúscula. |
| 全角/半角 (teclados japoneses) | Alterna a entrada em japonês |
| 変換 / 無変換 (teclados japoneses) | Liga / desliga a entrada em japonês |
| 한/영 (coreano) | Liga e desliga o Hangul |
| 한자 (coreano) | Converte para Hanja |

Com o coreano, 한/영 e 한자 funcionam quer o seu teclado tenha teclas dedicadas quer envie Right Alt e Right Ctrl para essas funções, como acontece em muitos portáteis. Por isso, aí, Right Alt e Right Ctrl não são simples modificadores, e o ditado alterna antes com `Alt + Space`.

O indicador do teclado aparece à direita da barra superior assim que tiver mais do que uma disposição de teclado ou método de entrada. Clique nele para alternar os idiomas de entrada; o japonês mostra あ para hiragana. Se também tiver várias disposições de teclado, clique com o botão direito no indicador para as percorrer.

Para escolher entre as opções de carateres japoneses, mude para japonês, escreva uma palavra como `nihongo` e, em seguida, prima `Space` duas vezes. Prima `Enter` para aceitar a sua escolha.

### É bom saber

- As teclas Hangul, Zhuyin e Cangjie mantêm as suas posições normais mesmo quando escreve letras latinas com Dvorak, Colemak ou AZERTY. Se as suas não mantiverem, porque adicionou Hangul ou Chewing numa versão mais antiga do Omarchy, desselecione-o e volte a selecioná-lo em _Setup > Keyboard > Input Methods_ para deslocar as suas teclas para aí. O Omarchy não mexe num motor que já utiliza para escrever.
- `Ctrl + Space` continua disponível para o Tmux e o Herdr, e `Shift + CapsLock` continua a ser a tecla de composição.
- `Super + I` funciona a par de quaisquer teclas de comutação do Fcitx que já utilize, e as suas teclas de comutação personalizadas são preservadas. Pode substituir o atalho em _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy e Array vêm no mesmo pacote que o Cangjie e aparecem no seletor _Input Methods_.
- Os métodos de entrada e a tecla de composição funcionam ambos sobre o serviço [Fcitx5](https://fcitx-im.org/) já em execução em todas as sessões. Para disposições ou teclas de motor alternativas, instale a sua ferramenta de definições com `omarchy pkg add fcitx5-configtool` e inicie-a a partir de um terminal.

### A partir do terminal

`omarchy setup keyboard` e `omarchy setup input` abrem os mesmos seletores que o menu. Para adicionar diretamente um idioma, utilize `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ou `cangjie5`.
