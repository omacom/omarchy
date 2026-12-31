# Criar o seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. O seu coração é um ficheiro de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para cada aplicação a que aplica tema. Desde que o seu tema esteja dentro dessa pasta, é incluído no menu de seleção de temas.

Há três formas de criar um:

- **Com um agente.** Escolha _Vibe Studios > Theme_ no painel de agentes, abra o Theme Studio a partir do lançador de aplicações, ou execute `omarchy studio theme`, e descreva um visual, um ambiente ou um lugar. O Theme Studio desenha o tema como um ambiente de trabalho enquanto o seu agente está a trabalhar nele. Clique no ambiente de trabalho para ver o menu e os painéis, e outra vez para ver apenas o papel de parede, altere qualquer cor ou papel de parede por si, e prima _Apply theme_ quando gostar do resultado. Assinale _A full theme_ para obter um tema com tudo o que um tema pode conter: claro e escuro, cantos das janelas, espaçamentos e bordos, animações, terminais transparentes, menus, cursores e logótipos. _In this theme_ mostra o que um tema tem e acrescenta o que lhe falta, para que um tema simples possa crescer mais tarde.
- **À mão.** Copie um dos temas existentes como base (veja em `/usr/share/omarchy/themes`), depois ajuste ao seu gosto.
- **Com o Aether.** A aplicação Aether incluída permite-lhe criar um novo tema com uma GUI encantadora para brincar com as cores e procurar fundos. Inicie-a a partir da grelha de aplicações com `Super + Alt + Space`.

### O que o colors.toml tematiza

O ficheiro principal que tem de ajustar é o `colors.toml`. Define o conjunto de cores que é utilizado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e ecrã de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- O Neovim, o Helix, o VSCode e o Obsidian
- As aplicações Qt, os ícones das aplicações, o método de introdução e o seletor de partilha de ecrã
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se estiver a criar um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois, esse modo será automaticamente associado ao modo claro em todas as aplicações. (Colocar um ficheiro vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Ecrãs de arranque e de início de sessão

O ecrã que pede a palavra-passe do disco no arranque, e o ecrã de início de sessão, desenham o logótipo do Omarchy na cor `accent` do seu tema sobre o seu `background`, com o campo da palavra-passe em `foreground` e `red` para uma palavra-passe errada. Não há nada extra para incluir para eles, mas um tema pode incluir: um `splash/unlock.png` toma o lugar do logótipo, e um `splash/shutdown.png` o ícone do ecrã de encerramento. As imagens pequenas até 320 por 200 píxeis são tratadas como pixel art e ampliadas em passos inteiros; as imagens maiores são apresentadas de forma suave em resolução total (até 1920 por 1200 para o desbloqueio e 960 por 540 para o encerramento). Para fazer uma imagem mover-se, adicione os fotogramas seguintes ao lado dela como `unlock-2.png`, `unlock-3.png` e assim por diante (ou `shutdown-2.png`), até 16 do mesmo tamanho: a imagem de desbloqueio é reproduzida enquanto o disco está a ser desbloqueado, e a imagem de encerramento até a máquina se desligar. Um `unlock.png` ou `preview-unlock.png` ao lado do `colors.toml` não é utilizado. Nos Macs com Apple Silicon, o ecrã da palavra-passe do disco mantém o aspeto predefinido do Omarchy, seja qual for o tema.

### Som de arranque

Um tema pode recebê-lo com um som quando inicia sessão. Adicione um `startup.mp3`, `startup.ogg` ou `startup.wav` com cerca de dois segundos à raiz do seu tema; qualquer coisa para além de dois segundos e meio é cortada. Os sons de arranque estão desativados até os ativar em _Appearance > Sounds > Startup_, onde também é reproduzido o som do tema atual para que o possa ouvir. Para o ouvir novamente, execute `omarchy theme startup sound play`.

### Ícones, cursores, uma proteção de ecrã e tipos de letra

Um tema pode ir além das cores e trazer os seus próprios elementos de cada tipo. São mostrados enquanto o seu tema estiver ativo, e aquilo que as pessoas tinham escolhido por si volta com o tema seguinte:

- `icons/` contém ícones de aplicações, organizados como [um conjunto de ícones](39-themes.md). Para utilizar um conjunto que o Omarchy já tem, indique o nome dele no `theme.toml`: `name = "Cutout"` em `[icons]`.
- `cursors/` contém cursores do rato, organizados como um conjunto de cursores.
- `screensaver/` contém um `screensaver.mp4` que se repete em ciclo, ou um shader `screensaver.frag` para a placa gráfica desenhar.
- `fonts/` contém tipos de letra para a barra, os menus e as notificações. `family`, o nome do tipo de letra, e `file`, o seu ficheiro na pasta, permitem escolher um: em `[font]` no `shell.toml` para um tema com um `colors.toml`, ou em `[shell.font]` para um tema com um `theme.toml`, que contém todo o tema e toma o lugar do `colors.toml`. O terminal mantém o tipo de letra que as pessoas escolheram, a menos que um `theme.toml` tenha um `font` em `[terminal]`.

### Aplicar temas a aplicações que o Omarchy não abrange

Se utilizar uma aplicação que não está na lista acima, pode ensinar o Omarchy a aplicar-lhe um tema por si com um modelo. Coloque um ficheiro em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}`, e o resto da paleta como marcadores de posição. Sempre que mudar de tema, o ficheiro é regenerado com as cores desse tema.

Nessa pasta há um `alacritty.toml.tpl.sample` totalmente comentado para servir de base. Lista todas as variáveis que pode utilizar, mais os modificadores `_strip` e `_rgb` para aplicações que querem as suas cores sem o `#` ou como RGB decimal. Os seus modelos têm prioridade sobre os do próprio Omarchy, por isso também pode utilizar isto para substituir a forma como um tema é aplicado a uma aplicação integrada.

### Distribuir o seu tema

Para partilhar o seu tema, coloque-o num servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo através de _Appearance > Theme > Install_ no menu do Omarchy (`Super + Space`) com esse URL.

Dê ao repositório o nome `omarchy-[themename]-theme`, e o tema aparece corretamente apenas como `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` torna-se o nome do diretório do tema, por isso há regras para ele:

- Tem de começar com uma letra, um dígito ou um sublinhado.
- O resto pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas em minúsculas por si.
- Qualquer outra coisa, como um espaço, uma aspa ou um carácter não inglês, é recusada no momento da instalação.

Assim, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam-se todos sem problemas.

Pode ter o seu tema adicionado à [página de temas extra](https://omarchy.org/themes/) ao enviar um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar o aspeto do seu ambiente de trabalho, nunca aquilo que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que escreve por si** em `~/.config/omarchy/themes` pode conter o que quiser. É a sua máquina e o seu ficheiro, e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor, e perde o punhado de ficheiros que executariam código na sua máquina.

O que é retirado de um tema instalado, e porquê:

| Ficheiro | Porque é retirado |
| --- | --- |
| Qualquer ficheiro `.lua` | O `hyprland.lua` de um tema é Lua que o seu compositor executa ao iniciar sessão |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração do terminal indica o programa que o seu terminal inicia |
| `vscode.json` | Indica uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, tudo o resto continua a funcionar exatamente como o autor do tema o escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos, as pré-visualizações e quaisquer ícones, cursores, proteção de ecrã e tipos de letra são todos mantidos. Só aquilo que foi retirado é regenerado a partir do `colors.toml` na sua máquina. Por isso, se estiver a distribuir um tema, não o construa em torno desses ficheiros. Em vez disso, coloque o mesmo aspeto num `theme.toml`, e ele funciona para todos os que o instalarem.

O Omarchy distingue os dois tipos consoante o tema tenha ou não o seu próprio repositório git dentro dele, que é o que o `omarchy theme install` deixa para trás quando o clona.

## Um ficheiro para todo o tema

Um `theme.toml` pode conter tudo: as cores, o grau de transparência dos terminais, a disposição das janelas, os espaçamentos, os cantos, as sombras, as animações, as barras de título e as molduras das imagens, a barra, o menu e os painéis, os cursores do rato e o logótipo em About. Também pode dispor a barra, a dock e os ícones no ambiente de trabalho, e as suas disposições voltam quando muda para outro tema. Depois, só as imagens ficam ao lado dele, e os ficheiros mais antigos são ignorados. Também pode conter uma versão clara e uma versão escura do tema:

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
