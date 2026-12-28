# Criar o seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. O seu coração é um ficheiro de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para cada aplicação que tematiza. Desde que o seu tema esteja dentro dessa pasta, fica incluído no menu de seleção de temas.

Há três formas de fazer um:

- **Com um agente.** Escolha _Vibe Studios > Tema_ no painel de agentes, abra o Theme Studio a partir do lançador de aplicações, ou execute `omarchy studio theme`, e descreva um aspeto, um ambiente ou um lugar. O Theme Studio desenha o tema como um ambiente de trabalho enquanto o seu agente trabalha nele. Clique no ambiente de trabalho para ver o menu e os painéis, e outra vez para ver apenas o papel de parede, altere qualquer cor ou papel de parede por si, e prima _Aplicar tema_ quando gostar dele. Selecione _Um tema completo_ para obter um com tudo o que um tema pode conter: claro e escuro, cantos das janelas, intervalos e margens, animações, terminais transparentes, menus, cursores e logótipos. _Neste tema_ mostra o que um tema tem e adiciona o que lhe falta, por isso um tema simples pode crescer mais tarde.
- **À mão.** Copie um dos temas existentes como base (veja em `/usr/share/omarchy/themes`), depois ajuste ao seu gosto.
- **Com o Aether.** A aplicação Aether incluída permite-lhe criar um novo tema através de uma GUI encantadora para brincar com as cores e procurar fundos. Inicie-a a partir da grelha de aplicações com `Super + Alt + Space`.

### O que o colors.toml tematiza

O ficheiro principal que tem de ajustar é `colors.toml`. Define o conjunto de cores que é usado para gerar configurações para:

- Todo o shell do Omarchy (barra superior, menu, notificações, OSD e ecrã de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- Aplicações Qt, os ícones das aplicações, o método de introdução e o seletor de partilha de ecrã
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se estiver a fazer um tema em modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois, será automaticamente associado ao modo claro para todas as aplicações. (Deixar um ficheiro vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Ecrãs de arranque e de início de sessão

O ecrã que pede a palavra-passe da unidade no arranque, e o ecrã de início de sessão, desenham o logótipo do Omarchy na cor `accent` do seu tema sobre o seu `background`, com o campo da palavra-passe em `foreground` e `red` para uma palavra-passe errada. Não há nada extra para incluir para eles, mas um tema pode: um `splash/unlock.png` ocupa o lugar do logótipo, e um `splash/shutdown.png` o ícone do ecrã de encerramento. Desenhe-os como pixel art até 320 por 200 píxeis e 16 cores. Os maiores são reduzidos para esse tamanho. Um `unlock.png` ou `preview-unlock.png` ao lado de `colors.toml` não é usado. Nos Macs com Apple Silicon, o ecrã da palavra-passe da unidade mantém o aspeto predefinido do Omarchy seja qual for o tema.

### Som de arranque

Um tema pode recebê-lo com um som quando inicia sessão. Adicione um `startup.mp3`, `startup.ogg` ou `startup.wav` com cerca de dois segundos à raiz do seu tema; tudo o que passar dos dois segundos e meio é cortado. Os sons de arranque estão desligados até os ativar em _Aparência > Sons > Arranque_, que também reproduz o som do tema atual para que o possa ouvir. Para o ouvir outra vez, execute `omarchy theme startup sound play`.

### Ícones, cursores, uma proteção de ecrã e tipos de letra

Um tema pode ir além das cores e trazer os seus próprios de cada um. Aparecem enquanto o seu tema estiver ativo, e o que as pessoas tinham escolhido por si volta com o seguinte:

- `icons/` guarda ícones de aplicações, dispostos como [um conjunto de ícones](39-themes.md).
- `cursors/` guarda cursores do rato, dispostos como um conjunto de cursores.
- `screensaver/` guarda um `screensaver.mp4` em ciclo, ou um shader `screensaver.frag` para a placa gráfica desenhar.
- `fonts/` guarda tipos de letra para a barra, menus e notificações. `family`, o nome do tipo de letra, e `file`, o seu ficheiro na pasta, permitem escolher um: em `[font]` em `shell.toml` para um tema com um `colors.toml`, ou em `[shell.font]` para um com um `theme.toml`, que contém o tema completo e ocupa o lugar de `colors.toml`. O terminal mantém o tipo de letra que as pessoas escolheram, a menos que um `theme.toml` tenha um `font` em `[terminal]`.

### Tematizar aplicações que o Omarchy não abrange

Se usar uma aplicação que não está na lista acima, pode ensinar o Omarchy a tematizá-la por si com um modelo. Deixe um ficheiro em `~/.config/omarchy/themed/` com o nome da configuração que gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}`, e o resto da paleta como marcadores de posição. Sempre que mudar de tema, o ficheiro é regenerado com as cores desse tema.

Existe um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para copiar. Lista todas as variáveis que pode usar, mais os modificadores `_strip` e `_rgb` para aplicações que querem as suas cores sem o `#` ou como RGB decimal. Os seus modelos têm prioridade sobre os do Omarchy, por isso também pode usar isto para substituir a forma como uma aplicação integrada é tematizada.

### Distribuir o seu tema

Para partilhar o seu tema, coloque-o num servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo através de _Aparência > Tema > Instalar_ no menu do Omarchy (`Super + Space`) com esse URL.

Dê ao repositório o nome `omarchy-[themename]-theme`, e o tema aparece corretamente como apenas `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` passa a ser o nome do diretório do tema, por isso há regras para ele:

- Tem de começar com uma letra, um dígito ou um underscore.
- O resto pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas para minúsculas por si.
- Qualquer outra coisa, como um espaço, uma aspa ou um caráter não inglês, é recusada no momento da instalação.

Por isso, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam-se todos sem problemas.

Pode fazer com que o seu tema seja adicionado à [página de temas extra](https://omarchy.org/themes/) ao enviar um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar o aspeto do seu ambiente de trabalho, nunca o que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que escreve por si** em `~/.config/omarchy/themes` pode conter o que quiser. É a sua máquina e o seu ficheiro, e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor, e perde o pequeno conjunto de ficheiros que iria executar código na sua máquina.

O que é descartado de um tema instalado, e porquê:

| Ficheiro | Porque é descartado |
| --- | --- |
| Qualquer ficheiro `.lua` | O `hyprland.lua` de um tema é Lua que o seu compositor executa ao iniciar sessão |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração do terminal indica o programa que o seu terminal inicia |
| `vscode.json` | Indica uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, tudo o resto continua a funcionar exatamente como o autor do tema o escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos, as pré-visualizações, e quaisquer ícones, cursores, proteção de ecrã e tipos de letra são todos mantidos. Só o que foi descartado é regenerado a partir de `colors.toml` na sua máquina. Por isso, se estiver a distribuir um tema, não o construa em torno desses ficheiros. Em vez disso, coloque o mesmo aspeto num `theme.toml`, e ele funcionará para todos os que o instalarem.

O Omarchy distingue os dois tipos por o tema ter ou não o seu próprio repositório git dentro dele, que é o que o `omarchy theme install` deixa para trás quando clona.

## Um ficheiro para todo o tema

Um `theme.toml` pode conter tudo: as cores, quão transparentes são os terminais, a disposição das janelas, intervalos, cantos, sombras, animações, barras de título e molduras de imagens, a barra, o menu e os painéis, os cursores do rato e o logótipo em Acerca de. Também pode organizar a barra, a dock e os ícones no ambiente de trabalho, e os seus voltam quando mudar para outro tema. Depois, só as imagens ficam ao lado dele, e os ficheiros mais antigos são ignorados. Também pode conter uma versão clara e uma escura do tema:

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

Alterne entre eles com `omarchy theme mode light` e `omarchy theme mode dark`. [Todas as definições estão listadas aqui](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
