# Criar o Seu Próprio Tema

Um tema é uma pasta em `~/.config/omarchy/themes`. O seu coração é um ficheiro de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para cada aplicação a que aplica o tema. Desde que o seu tema esteja dentro dessa pasta, é incluído no menu de seleção de temas.

Há três formas de criar um:

- **Com um agente.** Escolha _Criar algo fixe > Tema_ no painel de agentes, abra o Theme Studio a partir do lançador de aplicações ou execute `omarchy studio theme`, e descreva um aspeto, um ambiente ou um lugar. O Theme Studio desenha o tema como um ambiente de trabalho enquanto o seu agente está a trabalhar nele. Clique no ambiente de trabalho para ver o papel de parede sem janelas, altere qualquer cor ou papel de parede por si próprio e prima _Aplicar tema_ quando gostar do resultado.
- **À mão.** Copie um dos temas existentes como base (veja em `/usr/share/omarchy/themes`) e depois ajuste-o a seu gosto.
- **Com o Aether.** A aplicação Aether incluída permite-lhe criar um novo tema através de uma GUI agradável para brincar com as cores e procurar fundos. Inicie-a a partir da grelha de aplicações com `Super + Alt + Space`.

### A que é que o colors.toml aplica o tema

O ficheiro principal que tem de ajustar é o `colors.toml`. Define o conjunto de cores que é utilizado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e ecrã de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- O Neovim, o Helix, o VSCode e o Obsidian
- As aplicações Qt, os ícones das aplicações, o método de introdução e o seletor de partilha de ecrã
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se estiver a criar um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois, será automaticamente emparelhado com o modo claro para todas as aplicações. (Deixar um ficheiro vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Ecrãs de arranque e de início de sessão

O ecrã que pede a palavra-passe do disco no arranque e o ecrã de início de sessão desenham o logótipo do Omarchy na cor `accent` do seu tema sobre o respetivo `background`, com o campo da palavra-passe em `foreground` e `red` para uma palavra-passe errada. Não há nada extra para incluir para eles, e o `unlock.png` ou o `preview-unlock.png` de um tema não é utilizado. Nos Macs com Apple Silicon, o ecrã da palavra-passe do disco mantém o aspeto predefinido do Omarchy, seja qual for o tema.

### Aplicar temas a aplicações que o Omarchy não abrange

Se utilizar uma aplicação que não está na lista acima, pode ensinar o Omarchy a aplicar-lhe um tema por si próprio com um modelo. Deixe um ficheiro em `~/.config/omarchy/themed/` com o nome da configuração que gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}` e o resto da paleta como marcadores. Sempre que mudar de tema, o ficheiro é regenerado com as cores desse tema.

Existe um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para copiar. Lista todas as variáveis que pode utilizar, além dos modificadores `_strip` e `_rgb` para aplicações que querem as suas cores sem o `#` ou como RGB decimal. Os seus modelos têm prioridade sobre os do próprio Omarchy, por isso também pode utilizar isto para substituir a forma como o tema é aplicado a uma aplicação integrada.

### Distribuir o seu tema

Para partilhar o seu tema, coloque-o num servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo através de _Aspeto > Tema > Instalar_ no menu do Omarchy (`Super + Space`) com esse URL.

Dê ao repositório o nome `omarchy-[themename]-theme`, e o tema é apresentado corretamente apenas como `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` torna-se o nome do diretório do tema, por isso há regras para ele:

- Tem de começar com uma letra, um dígito ou um underscore.
- O resto pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas em minúsculas por si.
- Qualquer outra coisa, como um espaço, uma aspa ou um caráter não inglês, é recusada no momento da instalação.

Por isso, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam-se todos sem problemas.

Pode fazer com que o seu tema seja adicionado à [página de temas extra](https://omarchy.org/themes/) ao enviar um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar o aspeto do seu ambiente de trabalho, nunca aquilo que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que escreve por si próprio** em `~/.config/omarchy/themes` pode conter tudo o que quiser. A máquina é sua e o ficheiro é seu, e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor e perde o pequeno conjunto de ficheiros que executariam código na sua máquina.

O que é removido de um tema instalado, e porquê:

| Ficheiro | Por que é removido |
| --- | --- |
| Qualquer ficheiro `.lua` | O `hyprland.lua` de um tema é Lua que o seu compositor executa no início de sessão |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração do terminal indica o programa que o seu terminal inicia |
| `vscode.json` | Indica uma extensão do VSCode para instalar |

Tudo o resto continua a funcionar exatamente como o autor do tema o escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos e as pré-visualizações são todos mantidos. Apenas o que foi removido é regenerado a partir do `colors.toml` na sua máquina. Por isso, se estiver a distribuir um tema, não o construa em torno desses ficheiros.

O Omarchy distingue os dois tipos consoante o tema tenha ou não o seu próprio repositório git dentro dele, que é o que o `omarchy theme install` deixa para trás quando faz a clonagem.
