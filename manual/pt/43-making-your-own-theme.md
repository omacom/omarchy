# Criar o seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. O seu coração é um ficheiro de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para cada aplicação a que aplica tema. Desde que o seu tema esteja dentro dessa pasta, fica incluído no menu de seleção de temas.

Há três formas de criar um:

- **Com um agente.** Escolha _Vibe Studios > Theme_ no painel de agentes, abra o Theme Studio a partir do lançador de aplicações ou execute `omarchy studio theme`, e descreva um visual, um ambiente ou um lugar. O Theme Studio desenha o tema como um ambiente de trabalho enquanto o seu agente está a trabalhar nele. Alterne entre as janelas, o menu e os painéis, e apenas o papel de parede, altere qualquer cor ou papel de parede por si e prima _Apply theme_ quando gostar do resultado. Escolha _Full theme_ para obter um com tudo o que um tema pode conter: claro e escuro, cantos das janelas, espaçamentos e contornos, animações, terminais translúcidos, menus, cursores e logótipos. _Add to this theme_ acrescenta o que falta a um tema, para que um tema simples possa crescer mais tarde.
- **À mão.** Copie um dos temas existentes como base (procure em `/usr/share/omarchy/themes`) e depois ajuste-o a seu gosto.
- **Com o Aether.** A aplicação Aether incluída permite-lhe criar um novo tema com uma GUI encantadora para brincar com as cores e procurar fundos. Inicie-a a partir da grelha de aplicações com `Super + Alt + Space`.

### O que o colors.toml tematiza

O ficheiro principal que tem de ajustar é o `colors.toml`. Define o conjunto de cores que é usado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e ecrã de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- As aplicações Qt, os ícones das aplicações, o método de introdução e o seletor de partilha de ecrã
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se estiver a fazer um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois, fica automaticamente emparelhado com o modo claro para todas as aplicações. (Deixar um ficheiro vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Ecrãs de arranque e de início de sessão

O ecrã que pede a palavra-passe da unidade no arranque, e o ecrã de início de sessão, desenham o logótipo do Omarchy na cor `accent` do seu tema sobre o seu `background`, com o campo da palavra-passe no seu `foreground` e `red` para uma palavra-passe errada. Não há nada extra a incluir para eles, mas um tema pode: um `splash/unlock.png` ocupa o lugar do logótipo, e um `splash/shutdown.png` o ícone do ecrã de encerramento. Imagens pequenas até 320 por 200 píxeis são tratadas como pixel art e ampliadas em passos inteiros; imagens maiores são apresentadas de forma suave em resolução total (até 1920 por 1200 para o desbloqueio e 960 por 540 para o encerramento). Para fazer uma mover-se, junte os fotogramas seguintes ao lado dela como `unlock-2.png`, `unlock-3.png` e assim por diante (ou `shutdown-2.png`), até 16 do mesmo tamanho: a imagem de desbloqueio é reproduzida enquanto a unidade é desbloqueada, e a imagem de encerramento até a máquina se desligar. Um `unlock.png` ou `preview-unlock.png` ao lado do `colors.toml` não é usado. Nos Macs com Apple Silicon, o ecrã da palavra-passe da unidade mantém o aspeto predefinido do Omarchy, seja qual for o tema.

### Som de arranque

Um tema pode recebê-lo com um som quando inicia sessão. Adicione um `startup.mp3`, `startup.ogg` ou `startup.wav` de cerca de dois segundos à raiz do seu tema; tudo o que passar de dois segundos e meio é cortado. Os sons de arranque estão desligados até os ligar em _Appearance > Sounds > Startup_, que também reproduz o som do tema atual para o poder ouvir. Para o ouvir outra vez, execute `omarchy theme startup sound play`.

### Ícones, cursores, uma proteção de ecrã e tipos de letra

Um tema pode ir além das cores e trazer os seus próprios de cada um destes. Ficam visíveis enquanto o seu tema estiver ativo, e aquilo que as pessoas tinham escolhido por si volta com o tema seguinte:

- `icons/` guarda ícones de aplicações, organizados como [um conjunto de ícones](39-themes.md). Para usar um conjunto que o Omarchy já tem, indique o nome dele no `theme.toml`: `name = "Cutout"` em `[icons]`. Com ambos, os seus ícones ficam por cima desse conjunto.
- `cursors/` guarda cursores do rato, organizados como um conjunto de cursores.
- `screensaver/` guarda um `screensaver.mp4` que se repete em ciclo, ou um shader `screensaver.frag` para a placa gráfica desenhar.
- `fonts/` guarda tipos de letra para a barra, os menus e as notificações. `family`, o nome do tipo de letra, e `file`, o ficheiro dele na pasta, escolhem um: em `[font]` no `shell.toml`, para um tema com um `colors.toml`, ou em `[shell.font]`, para um com um `theme.toml`, que guarda o tema inteiro e ocupa o lugar do `colors.toml`. O terminal mantém o tipo de letra que as pessoas escolheram, a não ser que um `theme.toml` tenha um `font` em `[terminal]`.

### Aplicar temas a aplicações que o Omarchy não abrange

Se usar uma aplicação que não está na lista acima, pode ensinar o Omarchy a aplicar-lhe um tema por si, com um modelo. Deixe um ficheiro em `~/.config/omarchy/themed/` com o nome da configuração que gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}`, e o resto da paleta como marcadores de posição. Sempre que mudar de tema, o ficheiro é gerado outra vez com as cores desse tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para copiar a partir dele. Lista todas as variáveis que pode usar, mais os modificadores `_strip` e `_rgb` para aplicações que querem as suas cores sem o `#` ou como RGB decimal. Os seus modelos têm prioridade sobre os do próprio Omarchy, por isso também pode usar isto para substituir a forma como uma aplicação integrada recebe o tema.

### Distribuir o seu tema

Para partilhar o seu tema, coloque-o num servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo com _Appearance > Theme > Install_ no menu do Omarchy (`Super + Space`) com esse URL.

Dê ao repositório o nome `omarchy-[themename]-theme`, e o tema aparece corretamente apenas como `[themename]` no menu de seleção de temas depois da instalação. Esse `[themename]` torna-se o nome do diretório do tema, por isso há regras para ele:

- Tem de começar com uma letra, um dígito ou um sublinhado.
- O resto pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas em minúsculas por si.
- Qualquer outra coisa, como um espaço, uma aspa ou um caráter não inglês, é recusada no momento da instalação.

Por isso, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam-se todos sem problemas.

Pode fazer com que o seu tema seja acrescentado à [página de temas extra](https://omarchy.org/themes/) ao enviar um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar o aspeto do seu ambiente de trabalho, nunca aquilo que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que escreve por si** em `~/.config/omarchy/themes` pode conter o que quiser. É a sua máquina e o seu ficheiro, e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor, e perde o punhado de ficheiros que executaria código na sua máquina.

O que é descartado de um tema instalado, e porquê:

| Ficheiro | Por que é descartado |
| --- | --- |
| Qualquer ficheiro `.lua` | O `hyprland.lua` de um tema é Lua que o seu compositor executa ao iniciar sessão |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração do terminal indica o programa que o seu terminal arranca |
| `vscode.json` | Indica uma extensão do VSCode para instalar |

A não ser que o tema tenha um `theme.toml`, tudo o resto continua a funcionar exatamente como o autor do tema o escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos, as pré-visualizações e quaisquer ícones, cursores, proteção de ecrã e tipos de letra são todos mantidos. Só o que foi descartado é gerado outra vez a partir do `colors.toml` na sua máquina. Por isso, se estiver a distribuir um tema, não o construa à volta desses ficheiros. Coloque o mesmo aspeto num `theme.toml`, e funciona para todos os que o instalarem.

O Omarchy distingue os dois tipos pela existência de um repositório git próprio dentro do tema, que é o que o `omarchy theme install` deixa para trás ao cloná-lo.

## Um ficheiro para o tema inteiro

Um `theme.toml` pode guardar tudo: as cores, o nível de transparência dos terminais, a disposição das janelas, espaçamentos, cantos, sombras, animações, barras de título e molduras das imagens, a barra, o menu e os painéis, os cursores do rato e o logótipo em About. Também pode organizar a barra, a dock e os ícones no ambiente de trabalho, e os seus voltam quando muda para outro tema. Depois, só as imagens ficam ao lado dele, e os ficheiros mais antigos são ignorados. Também pode guardar uma versão clara e uma versão escura do tema:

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
