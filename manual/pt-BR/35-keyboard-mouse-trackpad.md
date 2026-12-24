# Teclado, Mouse, Trackpad

Os layouts de teclado e os idiomas de entrada são escolhidos no menu do Omarchy (`Super + Space`), em _Setup > Keyboard_. Tudo que é mais detalhado, como a velocidade de repetição das teclas, a sensibilidade do ponteiro, a rolagem natural e os gestos do trackpad, é definido em _Setup > Hardware > Input_, que abre suas configurações de entrada no seu editor. Qualquer coisa que você definir ali substitui os padrões do Omarchy.

## Layouts de teclado

Escolha os layouts com os quais você digita, como inglês e francês, em _Setup > Keyboard > Layouts_. As opções são as mesmas que o instalador ofereceu. Com mais de um, pressione `Super + I` para percorrer os layouts e `Super + Shift + I` para voltar, ou use o indicador de teclado que aparece à direita da barra superior.

## Ajustando teclado, mouse e trackpad

O Hyprland permite configurar todas as suas entradas em grande detalhe. Você pode deixar a repetição do teclado supersonicamente rápida ou fazer o trackpad usar a rolagem natural. Veja um exemplo do que colocar em _Setup > Hardware > Input_:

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

O CapsLock funciona como um Caps Lock normal, e `Shift + CapsLock` é a tecla compose, a tecla que inicia os [emojis rápidos](10-hotkeys.md#quick-emojis) e [outros preenchimentos](10-hotkeys.md#quick-completions). Se você preferir que a tecla compose fique em outro lugar, substitua `omarchy:shift_caps_compose` em `kb_options`. Por exemplo, isto move a tecla compose para o Alt direito:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Usando o Alt como Super

Em alguns teclados, não é conveniente usar a tecla Windows ou Cmd como Super. Você pode trocá-la pelo Alt com esta alteração:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Teclas de função

A fileira superior de um teclado de laptop envia as teclas de mídia (volume, brilho e assim por diante) por padrão, e manter `Fn` pressionada oferece F1-F12. `Fn + Esc` trava isso ao contrário até você pressioná-la novamente.

A maioria dos teclados se lembra desse travamento sozinha. Laptops ASUS e teclados no estilo Apple deixam isso para o Linux, que os inicia nas teclas de mídia a cada inicialização. Para que eles iniciem em F1-F12, execute `omarchy device keyboard toprow fnkeys` (e `omarchy device keyboard toprow mediakeys` para voltar). Em alguns laptops, isso entra em vigor após uma reinicialização. Macs com Apple Silicon mantêm sua própria configuração.

## Gestos do trackpad

Deslize no trackpad para se mover pela área de trabalho:

| Gesto | Ação |
| --- | --- |
| Três dedos para a esquerda / direita | Workspace anterior / seguinte, incluindo os vazios |
| Três dedos para cima | Alternar o console de IA |
| Três dedos para baixo | Abrir o menu do Omarchy |
| Quatro dedos para a esquerda / direita | Mover a janela ativa para o workspace anterior / seguinte |
| Quatro dedos para baixo | Alternar a tela cheia |

Para alterar um gesto, desative-o em _Setup > Hardware > Input_ antes de adicionar seu próprio [gesto do touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), já que o Hyprland não aceita dois gestos com os mesmos dedos e a mesma direção:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Para desligar todos os gestos do Omarchy, defina `omarchy_default_gestures = false` perto do topo de `~/.config/hypr/hyprland.lua`, antes que os padrões do Omarchy sejam carregados.

Em laptops Dell XPS com touchpad háptico, você também pode definir a força do clique como baixa, média ou alta em _Trigger > Hardware > Touchpad Haptics_.

## Digitando em chinês, japonês e coreano

Esses idiomas são digitados por meio de um método de entrada: você digita sons ou traços em um teclado comum, e o método de entrada os transforma em caracteres. O Omarchy configura um para você e oferece a todos os idiomas os mesmos atalhos de alternância.

### Configurando

Na instalação, selecione Japonês, Coreano, Chinês (Simplificado, Pinyin), Taiwan (Zhuyin) ou Hong Kong (Cangjie) quando o instalador perguntar sobre o seu teclado. O Omarchy configura o teclado e o método de entrada correspondente automaticamente, inclusive durante a configuração offline da primeira inicialização.

| Opção do instalador | Método de entrada |
| --- | --- |
| Japonês | Mozc |
| Japonês (teclado US) | Mozc com um layout de teclado US |
| Coreano | Hangul padrão de dois conjuntos |
| Chinês (Simplificado, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, em seu arranjo Zhuyin padrão |
| Hong Kong (Cangjie) | Cangjie, com as formas de caracteres de Hong Kong |

Após a instalação, adicione ou remova métodos de entrada em _Setup > Keyboard > Input Methods_. Como em _Layouts_, o seletor abre dentro do menu do Omarchy com suas seleções atuais marcadas. Clique ou pressione `Enter` para alternar uma opção, e cada alteração se aplica imediatamente. Desmarcar um método de entrada o remove do ciclo sem desinstalá-lo, e o layout de teclado continua disponível.

Selecionar um idioma de entrada não altera o idioma da área de trabalho. No sentido contrário, escolher Japonês, Coreano ou Chinês em _Setup > Region > Language_ adiciona seu método de entrada quando você ainda não tem nenhum.

### Alternando enquanto você digita

A digitação começa no modo latino.

| Tecla | O que ela faz |
| --- | --- |
| `Super + I` | Passa para o próximo método de entrada ou layout de teclado |
| `Super + Shift + I` | Volta no ciclo, então, com três configurados, você pode se mover entre dois vizinhos |
| Tocar em `Shift` sozinha | Sai de um método de entrada como o Pinyin para as letras latinas, e volta com o próximo toque, do jeito que Sogou, Microsoft Pinyin e macOS funcionam. `Shift` mais uma letra ainda digita uma maiúscula. |
| 全角/半角 (teclados japoneses) | Alterna a entrada japonesa |
| 変換 / 無変換 (teclados japoneses) | Liga / desliga a entrada japonesa |
| 한/영 (coreano) | Liga e desliga o Hangul |
| 한자 (coreano) | Converte para Hanja |

Com o coreano, 한/영 e 한자 funcionam quer o seu teclado tenha teclas dedicadas, quer ele envie Right Alt e Right Ctrl para elas, como muitos laptops fazem. Então, Right Alt e Right Ctrl não são modificadores comuns ali, e o ditado alterna com `Alt + Space`.

O indicador de teclado aparece à direita da barra superior quando você tem mais de um layout de teclado ou método de entrada. Clique nele para alternar os idiomas de entrada; o japonês exibe あ para hiragana. Se você também tiver vários layouts de teclado, clique com o botão direito no indicador para percorrer esses layouts.

Para escolher entre as opções de caracteres japoneses, mude para o japonês, digite uma palavra como `nihongo` e pressione `Space` duas vezes. Pressione `Enter` para aceitar sua escolha.

### É bom saber

- As teclas de Hangul, Zhuyin e Cangjie permanecem em suas posições padrão mesmo quando você digita letras latinas com Dvorak, Colemak ou AZERTY. Se as suas não permanecerem, porque você adicionou Hangul ou Chewing em uma versão mais antiga do Omarchy, desmarque e selecione novamente em _Setup > Keyboard > Input Methods_ para mover suas teclas para lá. O Omarchy deixa em paz um mecanismo com o qual você já digita.
- `Ctrl + Space` continua disponível para Tmux e Herdr, e `Shift + CapsLock` continua sendo a tecla compose.
- `Super + I` funciona junto com quaisquer teclas de alternância do Fcitx que você já usa, e suas teclas de alternância personalizadas são preservadas. Você pode substituir o atalho em _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy e Array vêm no mesmo pacote que o Cangjie e aparecem no seletor _Input Methods_.
- Os métodos de entrada e a tecla compose funcionam ambos sobre o serviço [Fcitx5](https://fcitx-im.org/) que já está em execução em todas as sessões. Para layouts ou teclas alternativos do mecanismo, instale a ferramenta de configurações dele com `omarchy pkg add fcitx5-configtool` e inicie-a a partir de um terminal.

### A partir do terminal

`omarchy setup keyboard` e `omarchy setup input` abrem os mesmos seletores que o menu. Para adicionar um idioma diretamente, use `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ou `cangjie5`.
