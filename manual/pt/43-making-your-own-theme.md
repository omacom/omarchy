# Criar o Seu Próprio Tema

Um tema é uma pasta em `~/.config/omarchy/themes`. O seu coração é um ficheiro de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para cada aplicação que tematiza. Desde que o seu tema esteja dentro dessa pasta, fica incluído no menu de seleção de temas.

Há três formas de criar um:

- **Com um agente.** Escolha _Vibe Studios > Theme_ no painel de agentes, abra o Theme Studio a partir do lançador de aplicações, ou execute `omarchy studio theme`, e descreva um visual, um estado de espírito ou um lugar. O Theme Studio desenha o tema como um ambiente de trabalho enquanto o seu agente está a trabalhar nele. Clique no ambiente de trabalho para ver o menu e os painéis, e clique outra vez para ver apenas o papel de parede, altere qualquer cor ou papel de parede como quiser, e prima _Aplicar tema_ quando gostar do resultado. Assinale _Um tema completo_ para obter um tema com tudo o que um tema pode ter: claro e escuro, cantos das janelas, intervalos e margens, animações, terminais translúcidos, menus, cursores e logótipos. _Neste tema_ mostra o que um tema tem e acrescenta o que lhe falta, por isso um tema simples pode crescer mais tarde.
- **À mão.** Copie um dos temas existentes como base (procure em `/usr/share/omarchy/themes`), depois ajuste ao seu gosto.
- **Com o Aether.** A aplicação Aether incluída permite-lhe criar um novo tema através de uma GUI encantadora para brincar com as cores e procurar fundos. Inicie-a a partir da grelha de aplicações com `Super + Alt + Space`.

### O que o `colors.toml` tematiza

O ficheiro principal que tem de ajustar é `colors.toml`. Define o conjunto de cores utilizado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e ecrã de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- O Neovim, o Helix, o VSCode e o Obsidian
- As aplicações Qt, os ícones das aplicações, o método de introdução e o seletor de partilha de ecrã
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se estiver a fazer um tema em modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois, fica automaticamente emparelhado com o modo claro para todas as aplicações. (Deixar um ficheiro vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Ecrãs de arranque e de início de sessão

O ecrã que pede a palavra-passe da unidade no arranque, e o ecrã de início de sessão, desenham o logótipo do Omarchy na cor `accent` do seu tema sobre o seu `background`, com o campo da palavra-passe em `foreground` e `red` para uma palavra-passe errada. Não há nada extra para incluir para eles, mas um tema pode incluir: um `splash/unlock.png` ocupa o lugar do logótipo, e um `splash/shutdown.png` ocupa o lugar do ícone do ecrã de encerramento. Desenhe-os como pixel art com até 320 por 200 píxeis e 16 cores. Os maiores são reduzidos para esse tamanho. Um `unlock.png` ou `preview-unlock.png` ao lado do `colors.toml` não é utilizado. Nos Mac com Apple Silicon, o ecrã da palavra-passe da unidade mantém o aspeto predefinido do Omarchy, seja qual for o tema.

### Som de arranque

Um tema pode recebê-lo com um som quando inicia sessão. Acrescente um `startup.mp3`, `startup.ogg` ou `startup.wav` com cerca de dois segundos à raiz do seu tema; tudo o que passar dos dois segundos e meio é cortado. Os sons de arranque estão desligados até os ligar em _Aparência > Sons > Arranque_, que também reproduz o som do tema atual para poder ouvi-lo. Para o ouvir outra vez, execute `omarchy theme startup sound play`.

### Ícones, cursores, uma proteção de ecrã e tipos de letra

Um tema pode ir além das cores e trazer os seus próprios exemplares de cada um destes elementos. Aparecem enquanto o seu tema estiver ativo, e aquilo que as pessoas tinham escolhido por si volta com o tema seguinte:

- `icons/` contém ícones de aplicações, organizados como [um conjunto de ícones](39-themes.md).
- `cursors/` contém cursores do rato, organizados como um conjunto de cursores.
- `screensaver/` contém um `screensaver.mp4` que se repete em ciclo, ou um shader `screensaver.frag` para a placa gráfica desenhar.
- `fonts/` contém tipos de letra para a barra, os menus e as notificações. `family`, o nome do tipo de letra, e `file`, o seu ficheiro na pasta, escolhem um: em `[font]` no `shell.toml` para um tema com um `colors.toml`, ou em `[shell.font]` para um tema com um `theme.toml`, que contém todo o tema e ocupa o lugar do `colors.toml`. O terminal mantém o tipo de letra que as pessoas escolheram.

### Tematizar aplicações que o Omarchy não abrange

Se utilizar uma aplicação que não está na lista acima, pode ensinar o Omarchy a tematizá-la através de um modelo. Deixe um ficheiro em `~/.config/omarchy/themed/` com o nome da configuração que gera mais uma extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}`, e o resto da paleta como marcadores de posição. Sempre que mudar de tema, o ficheiro é regenerado com as cores desse tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para copiar. Enumera todas as variáveis que pode utilizar, mais os modificadores `_strip` e `_rgb` para aplicações que querem as suas cores sem o `#` ou como RGB decimal. Os seus modelos têm prioridade sobre os do próprio Omarchy, por isso também pode utilizar isto para substituir a forma como uma aplicação integrada é tematizada.

### Distribuir o seu tema

Para partilhar o seu tema, coloque-o num servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo através de _Aparência > Tema > Instalar_ no menu do Omarchy (`Super + Space`) com esse URL.

Dê ao repositório o nome `omarchy-[themename]-theme`, e o tema aparece corretamente apenas como `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` torna-se o nome do diretório do tema, por isso há regras para ele:

- Tem de começar por uma letra, um dígito ou um underscore.
- O resto pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas em minúsculas por si.
- Qualquer outra coisa, como um espaço, uma aspa ou um carácter não inglês, é recusada no momento da instalação.

Por isso, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam-se todos sem problemas.

Pode fazer com que o seu tema seja acrescentado à [página de temas extra](https://omarchy.org/themes/) ao enviar um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar o aspeto do seu ambiente de trabalho, nunca aquilo que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que escreve por si** em `~/.config/omarchy/themes` pode conter tudo o que quiser. É a sua máquina e o seu ficheiro, e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor, e perde o pequeno conjunto de ficheiros que executariam código na sua máquina.

O que é descartado de um tema instalado, e porquê:

| Ficheiro | Por que é descartado |
| --- | --- |
| Qualquer ficheiro `.lua` | O `hyprland.lua` de um tema é Lua que o seu compositor executa no início de sessão |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração do terminal indica o programa que o seu terminal inicia |
| `vscode.json` | Indica uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, tudo o resto continua a funcionar exatamente como o autor do tema o escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos, as pré-visualizações, e quaisquer ícones, cursores, proteção de ecrã e tipos de letra são todos mantidos. Só aquilo que foi descartado é regenerado a partir do `colors.toml` na sua máquina. Por isso, se estiver a distribuir um tema, não o construa em torno desses ficheiros. Coloque o mesmo visual num `theme.toml`, e funciona para todos os que o instalarem.

O Omarchy distingue os dois tipos conforme o tema tenha ou não o seu próprio repositório git dentro dele, que é o que o `omarchy theme install` deixa para trás quando faz a clonagem.

## Um ficheiro para todo o tema

Um `theme.toml` pode conter tudo: as cores, o grau de transparência dos terminais, a disposição das janelas, intervalos, cantos, sombras, animações, barras de título e molduras de imagens, a barra, o menu e os painéis, os cursores do rato, e o logótipo em Acerca de. Depois, só as imagens ficam ao seu lado, e os ficheiros mais antigos são ignorados. Também pode conter uma versão clara e uma versão escura do tema:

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

Alterne entre elas com `omarchy theme mode light` e `omarchy theme mode dark`. [Todas as definições estão listadas aqui](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
