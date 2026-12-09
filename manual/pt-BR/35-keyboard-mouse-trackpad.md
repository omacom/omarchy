# Teclado, Mouse, Trackpad

Os layouts de teclado e os idiomas de entrada são escolhidos no menu do Omarchy (`Super + Space`), em _Setup > Keyboard_. Tudo que é mais detalhado, como a velocidade de repetição das teclas, a sensibilidade do ponteiro, a rolagem natural e os gestos do trackpad, é definido em _Setup > Input_, que abre suas configurações de entrada no seu editor. Tudo que você definir ali substitui os padrões do Omarchy.

## Layouts de teclado

Escolha os layouts com os quais você digita, como inglês e francês, em _Setup > Keyboard > Keyboard Inputs_. As opções são as mesmas que o instalador ofereceu. Com mais de um, pressione `Super + I` para alternar entre eles e `Super + Shift + I` para voltar, ou use o indicador de teclado que aparece à direita da barra superior.

## Ajustando teclado, mouse e trackpad

O Hyprland permite configurar todas as suas entradas em grande detalhe. Você pode tornar a repetição do teclado supersônica de tão rápida ou fazer o trackpad usar a rolagem natural. Aqui está um exemplo do que colocar em _Setup > Input_:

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

Você pode [ver todas as opções de entrada](https://wiki.hypr.land/Configuring/Basics/Variables/#input) no wiki do Hyprland.

### A tecla compose

CapsLock funciona como um Caps Lock normal, e `Shift + CapsLock` é a tecla compose, a tecla que inicia [emojis rápidos](10-hotkeys.md#quick-emojis) e [outros completamentos](10-hotkeys.md#quick-completions). Se você preferir ter a tecla compose em outro lugar, substitua `omarchy:shift_caps_compose` em `kb_options`. Por exemplo, isto move a tecla compose para Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Usando Alt como Super

Em alguns teclados, não é conveniente usar a tecla Windows ou Cmd como Super. Você pode trocá-la com Alt usando esta mudança:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Teclas de função

A fileira superior de um teclado de laptop envia as teclas de mídia (volume, brilho e assim por diante) por padrão, e manter `Fn` pressionada dá acesso a F1-F12. `Fn + Esc` trava isso no sentido inverso até você pressioná-la de novo.

A maioria dos teclados lembra essa trava por conta própria. Laptops ASUS e teclados no estilo Apple deixam isso para o Linux, que os inicia nas teclas de mídia a cada inicialização. Para que eles iniciem em F1-F12, execute `omarchy device keyboard toprow fnkeys` (e `omarchy device keyboard toprow mediakeys` para voltar). Em alguns laptops, isso entra em vigor após uma reinicialização. Macs com Apple Silicon mantêm sua própria configuração.

## Gestos do trackpad

Deslize no trackpad para se mover pela área de trabalho:

| Gesto | Ação |
| --- | --- |
| Três dedos para a esquerda / direita | Workspace anterior / seguinte, incluindo os vazios |
| Três dedos para cima | Alternar o console de IA |
| Três dedos para baixo | Abrir o menu do Omarchy |
| Quatro dedos para a esquerda / direita | Mover a janela ativa para o workspace anterior / seguinte |
| Quatro dedos para baixo | Alternar a tela cheia |

Para alterar um, desative-o em _Setup > Input_ antes de adicionar seu próprio [gesto de touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), já que o Hyprland não aceita dois gestos com os mesmos dedos e na mesma direção:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Para desligar todos os gestos do Omarchy, defina `omarchy_default_gestures = false` perto do topo de `~/.config/hypr/hyprland.lua`, antes que os padrões do Omarchy sejam carregados.

Em laptops Dell XPS com um touchpad háptico, você também pode definir a força do clique como low, mid ou high em _Trigger > Hardware > Touchpad Haptics_.

## Digitando em chinês, japonês e coreano

Essas línguas são digitadas por meio de um método de entrada: você digita sons ou traços em um teclado comum, e o método de entrada os transforma em caracteres. O Omarchy configura um para você e dá a todas as línguas as mesmas teclas de atalho para alternar.

### Configurando

Na instalação, selecione Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) ou Hong Kong (Cangjie) quando o instalador perguntar sobre o seu teclado. O Omarchy configura o teclado e o método de entrada correspondente automaticamente, incluindo durante a configuração offline na primeira inicialização.

| Opção do instalador | Método de entrada |
| --- | --- |
| Japonês | Mozc |
| Japonês (teclado US) | Mozc com um layout de teclado US |
| Coreano | Hangul padrão de dois conjuntos |
| Chinês (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, em seu arranjo Zhuyin padrão |
| Hong Kong (Cangjie) | Cangjie, com formas de caracteres de Hong Kong |

Depois da instalação, adicione ou remova métodos de entrada em _Setup > Keyboard > Input Methods_. Como em _Keyboard Inputs_, o seletor abre dentro do menu do Omarchy com suas seleções atuais marcadas. Clique ou pressione `Enter` para alternar uma opção, e cada mudança é aplicada imediatamente. Desmarcar um método de entrada o remove do ciclo sem desinstalá-lo, e o layout de teclado continua disponível.

Selecionar um idioma de entrada não altera o idioma da área de trabalho. No sentido contrário, escolher japonês, coreano ou chinês em _Setup > Region > Language_ adiciona seu método de entrada quando você ainda não tem nenhum.

### Alternando enquanto digita

A digitação começa no modo latino.

| Tecla | O que ela faz |
| --- | --- |
| `Super + I` | Alterna para o próximo método de entrada ou layout de teclado |
| `Super + Shift + I` | Alterna para trás, então, com três configurados, você pode se mover entre dois vizinhos |
| Tocar em `Shift` sozinha | Sai de um método de entrada como o Pinyin para as letras latinas, e volta na próxima vez que você toca, do jeito que Sogou, Microsoft Pinyin e macOS funcionam. `Shift` mais uma letra ainda digita uma maiúscula. |
| 全角/半角 (teclados japoneses) | Alterna a entrada em japonês |
| 変換 / 無変換 (teclados japoneses) | Liga / desliga a entrada em japonês |
| 한/영 (coreano) | Liga e desliga o Hangul |
| 한자 (coreano) | Converte para Hanja |

Com o coreano, 한/영 e 한자 funcionam quer seu teclado tenha teclas dedicadas quer ele envie Right Alt e Right Ctrl para elas, como muitos laptops fazem. Por isso, Right Alt e Right Ctrl não são modificadores comuns nessa situação, e o ditado alterna com `Alt + Space`.

O indicador de teclado aparece à direita da barra superior quando você tem mais de um layout de teclado ou método de entrada. Clique nele para alternar os idiomas de entrada; o japonês exibe あ para hiragana. Se você também tiver vários layouts de teclado, clique com o botão direito no indicador para alternar entre eles.

Para escolher entre as opções de caracteres japoneses, alterne para o japonês, digite uma palavra como `nihongo` e pressione `Space` duas vezes. Pressione `Enter` para aceitar sua escolha.

### Bom saber

- As teclas de Hangul, Zhuyin e Cangjie permanecem em suas posições padrão mesmo quando você digita letras latinas com Dvorak, Colemak ou AZERTY. Se as suas não permanecerem, porque você adicionou Hangul ou Chewing em uma versão mais antiga do Omarchy, desmarque-o e selecione-o de novo em _Setup > Keyboard > Input Methods_ para mover suas teclas para lá. O Omarchy não mexe em um mecanismo que você já usa para digitar.
- `Ctrl + Space` continua disponível para Tmux e Herdr, e `Shift + CapsLock` continua sendo a tecla compose.
- `Super + I` funciona junto com quaisquer teclas de alternância do Fcitx que você já usa, e suas teclas de alternância personalizadas são preservadas. Você pode substituir a tecla de atalho em _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy e Array vêm no mesmo pacote que o Cangjie e aparecem no seletor _Input Methods_.
- Os métodos de entrada e a tecla compose rodam no serviço [Fcitx5](https://fcitx-im.org/) que já está rodando em todas as sessões. Para layouts ou teclas de mecanismos alternativos, instale sua ferramenta de configurações com `omarchy pkg add fcitx5-configtool` e inicie-a a partir de um terminal.

### Pelo terminal

`omarchy setup keyboard` e `omarchy setup input` abrem os mesmos seletores que o menu. Para adicionar um idioma diretamente, use `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ou `cangjie5`.
