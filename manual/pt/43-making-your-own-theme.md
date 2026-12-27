# Criar o Seu Próprio Tema

Um tema é uma pasta em `~/.config/omarchy/themes`. O seu coração é um ficheiro de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para todas as aplicações que tematiza. Desde que o seu tema esteja dentro dessa pasta, é incluído no menu de seleção de temas.

Há três formas de criar um:

- **Com um agente.** Escolha _Vibe Studios > Tema_ no painel de agentes, abra o Theme Studio a partir do lançador de aplicações ou execute `omarchy studio theme`, e descreva um aspeto, um ambiente ou um lugar. O Theme Studio desenha o tema como um ambiente de trabalho enquanto o seu agente está a trabalhar nele. Clique no ambiente de trabalho para ver o papel de parede sem janelas, altere qualquer cor ou papel de parede você mesmo e prima _Aplicar tema_ quando gostar dele.
- **À mão.** Copie um dos temas existentes como base (procure em `/usr/share/omarchy/themes`), depois ajuste-o ao seu gosto.
- **Com o Aether.** A aplicação Aether incluída permite-lhe criar um novo tema com uma GUI adorável para brincar com as cores e procurar fundos. Inicie-a a partir da grelha de aplicações com `Super + Alt + Space`.

### O que o `colors.toml` tematiza

O ficheiro principal que tem de ajustar é o `colors.toml`. Define o conjunto de cores que é utilizado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e ecrã de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- O Neovim, o Helix, o VSCode e o Obsidian
- As aplicações Qt, os ícones das aplicações, o método de introdução e o seletor de partilha de ecrã
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se estiver a criar um tema em modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois, será automaticamente emparelhado com o modo claro para todas as aplicações. (Deixar um ficheiro vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Ecrãs de arranque e de início de sessão

O ecrã que pede a palavra-passe da unidade no arranque, e o ecrã de início de sessão, desenham o logótipo do Omarchy na cor `accent` do seu tema sobre o respetivo `background`, com o campo da palavra-passe em `foreground` e `red` para uma palavra-passe errada. Não há nada extra para incluir para eles, e o `unlock.png` ou o `preview-unlock.png` de um tema não é utilizado. Em Macs com Apple Silicon, o ecrã da palavra-passe da unidade mantém o aspeto predefinido do Omarchy, seja qual for o tema.

### Som de arranque

Um tema pode recebê-lo com um som quando inicia sessão. Adicione um `startup.mp3`, `startup.ogg` ou `startup.wav` com cerca de dois segundos à raiz do seu tema; tudo o que passar dos dois segundos e meio é cortado. Os sons de arranque estão desligados até os ativar em _Aparência > Sons > Arranque_, onde também é reproduzido o som do tema atual para poder ouvi-lo. Para o ouvir outra vez, execute `omarchy theme startup sound play`.

### Tematizar aplicações que o Omarchy não abrange

Se utilizar uma aplicação que não está na lista acima, pode ensinar o Omarchy a tematizá-la você mesmo com um modelo. Coloque um ficheiro em `~/.config/omarchy/themed/` com o nome da configuração que gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` a `{{ color15 }}` e o resto da paleta como marcadores de posição. Sempre que mudar de tema, o ficheiro é regenerado com as cores desse tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para copiar. Lista todas as variáveis que pode utilizar, mais os modificadores `_strip` e `_rgb` para aplicações que querem as suas cores sem o `#` ou em RGB decimal. Os seus modelos têm prioridade sobre os do próprio Omarchy, por isso também pode utilizá-los para substituir a forma como uma aplicação integrada é tematizada.

### Distribuir o seu tema

Para partilhar o seu tema, coloque-o num servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo através de _Aparência > Tema > Instalar_ no menu do Omarchy (`Super + Space`) com esse URL.

Dê ao repositório o nome `omarchy-[themename]-theme`, e o tema aparece corretamente apenas como `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` torna-se o nome do diretório do tema, por isso há regras para ele:

- Tem de começar com uma letra, um dígito ou um sublinhado.
- O resto pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas para minúsculas automaticamente.
- Qualquer outra coisa, como um espaço, uma aspa ou um caráter não inglês, é recusada no momento da instalação.

Assim, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam-se todos sem problemas.

Pode fazer com que o seu tema seja adicionado à [página de temas extra](https://omarchy.org/themes/) ao enviar um pull request para o [repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar o aspeto do seu ambiente de trabalho, nunca o que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que escreve você mesmo** em `~/.config/omarchy/themes` pode conter o que quiser. É a sua máquina e o seu ficheiro, e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor, e perde o punhado de ficheiros que executariam código na sua máquina.

O que é removido de um tema instalado, e porquê:

| Ficheiro | Porque é removido |
| --- | --- |
| Qualquer ficheiro `.lua` | O `hyprland.lua` de um tema é Lua que o seu compositor executa ao iniciar sessão |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração do terminal indica o programa que o seu terminal inicia |
| `vscode.json` | Indica uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, tudo o resto continua a funcionar exatamente como o autor do tema o escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos e as pré-visualizações são todos mantidos. Só o que foi removido é regenerado a partir do `colors.toml` na sua máquina. Por isso, se estiver a distribuir um tema, não o construa em torno desses ficheiros. Coloque o mesmo aspeto num `theme.toml`, e funcionará para todos os que o instalarem.

O Omarchy distingue os dois tipos pela existência, ou não, de um repositório git próprio dentro do tema, que é o que o `omarchy theme install` deixa para trás quando faz a clonagem.

## Um ficheiro para todo o tema

Um `theme.toml` pode conter tudo: as cores, o grau de transparência dos terminais, a disposição das janelas, os intervalos, os cantos, as sombras e as animações, a barra, o menu e os painéis, os cursores do rato e o logótipo em Acerca de. Depois, só as imagens ficam ao seu lado, e os ficheiros mais antigos são ignorados. Também pode conter uma versão clara e uma versão escura do tema:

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
