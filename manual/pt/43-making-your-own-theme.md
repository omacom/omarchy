# Criar o Teu Próprio Tema

Um tema é uma pasta em `~/.config/omarchy/themes`. O seu coração é um ficheiro de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para cada aplicação a que aplica o tema. Desde que o teu tema esteja dentro dessa pasta, fica incluído no menu de seleção de temas.

Há três formas de criar um:

- **Com um agente.** Escolhe _Vibe Studios > Theme_ no painel de agentes, abre o Theme Studio a partir do lançador de aplicações ou executa `omarchy studio theme` e descreve um visual, um ambiente ou um lugar. O Theme Studio desenha o tema como um ambiente de trabalho enquanto o teu agente está a trabalhar nele. Clica no ambiente de trabalho para veres o menu e os painéis, e outra vez para veres só o papel de parede, muda qualquer cor ou papel de parede tu mesmo e carrega em _Aplicar tema_ quando gostares do resultado. Assinala _Um tema completo_ para obteres um com tudo o que um tema pode conter: claro e escuro, cantos das janelas, espaços e margens, animações, terminais com transparência, menus, cursores e logótipos. _Neste tema_ mostra o que um tema tem e acrescenta o que lhe falta, para que um tema simples possa crescer mais tarde.
- **À mão.** Copia um dos temas existentes como base (procura em `/usr/share/omarchy/themes`) e depois ajusta-o a teu gosto.
- **Com o Aether.** A aplicação Aether incluída permite-te criar um tema novo com uma GUI agradável para brincares com as cores e procurares fundos. Abre-a a partir da grelha de aplicações com `Super + Alt + Space`.

### O que o colors.toml abrange

O ficheiro principal que tens de ajustar é o `colors.toml`. Define o conjunto de cores usado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e ecrã de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- O Neovim, o Helix, o VSCode e o Obsidian
- As aplicações Qt, os ícones das aplicações, o método de introdução e o seletor de partilha de ecrã
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se estiveres a fazer um tema em modo claro, define `mode = "light"` no topo do teu `colors.toml`. Depois, ele fica automaticamente emparelhado com o modo claro para todas as aplicações. (Deixar um ficheiro vazio chamado `light.mode` na raiz do teu tema também resulta.)

### Ecrãs de arranque e de início de sessão

O ecrã que pede a palavra-passe da unidade no arranque e o ecrã de início de sessão desenham o logótipo do Omarchy na cor `accent` do teu tema sobre o seu `background`, com o campo da palavra-passe em `foreground` e `red` para uma palavra-passe errada. Não há nada extra para incluíres para eles, e o `unlock.png` ou o `preview-unlock.png` de um tema não é usado. Nos Macs com Apple Silicon, o ecrã da palavra-passe da unidade mantém o aspeto predefinido do Omarchy, seja qual for o tema.

### Som de arranque

Um tema pode receber-te com um som quando inicias sessão. Adiciona um `startup.mp3`, `startup.ogg` ou `startup.wav` com cerca de dois segundos à raiz do teu tema; tudo o que passar dos dois segundos e meio é cortado. Os sons de arranque estão desligados até os ligares em _Aparência > Sons > Arranque_, que também reproduz o som do tema atual para o poderes ouvir. Para o ouvires outra vez, executa `omarchy theme startup sound play`.

### Aplicar temas a aplicações que o Omarchy não abrange

Se usas uma aplicação que não está na lista acima, podes ensinar o Omarchy a aplicar-lhe um tema tu mesmo com um modelo. Deixa um ficheiro em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl` e escreve a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, de `{{ color0 }}` a `{{ color15 }}` e o resto da paleta como marcadores de posição. Sempre que mudas de tema, o ficheiro é regenerado com as cores desse tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para copiares. Lista todas as variáveis que podes usar, mais os modificadores `_strip` e `_rgb` para aplicações que querem as suas cores sem o `#` ou como RGB decimal. Os teus modelos têm prioridade sobre os do próprio Omarchy, por isso também podes usar isto para substituíres a forma como uma aplicação integrada recebe o tema.

### Distribuir o teu tema

Para partilhares o teu tema, coloca-o num servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo com _Aparência > Tema > Instalar_ no menu do Omarchy (`Super + Space`) com esse URL.

Dá ao repositório o nome `omarchy-[themename]-theme` e o tema aparece corretamente como apenas `[themename]` no menu de seleção de temas depois da instalação. Esse `[themename]` passa a ser o nome da pasta do tema, por isso há regras para ele:

- Tem de começar com uma letra, um dígito ou um underscore.
- O resto pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são passadas a minúsculas automaticamente.
- Qualquer outra coisa, como um espaço, uma aspa ou um caráter não inglês, é recusada no momento da instalação.

Por isso, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam-se todos sem problemas.

Podes fazer com que o teu tema seja acrescentado à [página de temas extra](https://omarchy.org/themes/) ao enviares um pull request para o [repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar o aspeto do teu ambiente de trabalho, nunca aquilo que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema escrito por ti** em `~/.config/omarchy/themes` pode conter o que quiseres. É a tua máquina e o teu ficheiro, e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor e perde o punhado de ficheiros que executariam código na tua máquina.

O que é descartado de um tema instalado e porquê:

| Ficheiro | Porque é descartado |
| --- | --- |
| Qualquer ficheiro `.lua` | O `hyprland.lua` de um tema é Lua que o teu compositor executa ao iniciar sessão |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração do terminal indica o programa que o teu terminal arranca |
| `vscode.json` | Indica uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, tudo o resto continua a funcionar exatamente como o autor do tema o escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos e as pré-visualizações são todos mantidos. Só o que foi descartado é regenerado a partir do `colors.toml` na tua máquina. Por isso, se estiveres a distribuir um tema, não o construas à volta desses ficheiros. Coloca o mesmo aspeto num `theme.toml` e ele funciona para toda a gente que o instalar.

O Omarchy distingue os dois tipos pela existência ou não de um repositório git próprio dentro do tema, que é o que o `omarchy theme install` deixa para trás quando clona.

## Um ficheiro para o tema inteiro

Um `theme.toml` pode conter tudo: as cores, o grau de transparência dos terminais, a disposição das janelas, espaços, cantos, sombras e animações, a barra, o menu e os painéis, os cursores do rato e o logótipo em Acerca de. Depois, só as imagens ficam ao lado dele e os ficheiros mais antigos são ignorados. Também pode conter uma versão clara e uma versão escura do tema:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Alterna entre elas com `omarchy theme mode light` e `omarchy theme mode dark`. [Todas as definições estão listadas aqui](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
