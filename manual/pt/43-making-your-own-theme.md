# Criar o seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. O seu coração é um ficheiro de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para cada aplicação a que aplica um tema. Desde que o seu tema esteja dentro dessa pasta, fica incluído no menu de seleção de temas.

Há três formas de criar um:

- **Com um agente.** Escolha _Fazer algo fixe > Tema_ no painel de agentes, abra o Theme Studio a partir do lançador de aplicações ou execute `omarchy studio theme` e descreva um visual, um ambiente ou um lugar. O Theme Studio desenha o tema como um ambiente de trabalho enquanto o seu agente está a trabalhar nele. Clique no ambiente de trabalho para ver o papel de parede sem janelas, altere qualquer cor ou papel de parede por si próprio e prima _Aplicar tema_ quando gostar dele.
- **À mão.** Copie um dos temas existentes como base (veja em `/usr/share/omarchy/themes`) e depois ajuste-o a seu gosto.
- **Com o Aether.** A aplicação Aether incluída permite-lhe criar um novo tema com uma interface gráfica adorável para brincar com as cores e procurar fundos. Inicie-a a partir da grelha de aplicações com `Super + Alt + Space`.

### A que é que o colors.toml aplica um tema

O principal ficheiro que tem de ajustar é o `colors.toml`. Ele define o conjunto de cores que é utilizado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e ecrã de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- O Neovim, o Helix, o VSCode e o Obsidian
- As aplicações Qt, os ícones das aplicações, o método de entrada e o seletor de partilha de ecrã
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se está a criar um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois, ele será automaticamente associado ao modo claro em todas as aplicações. (Deixar um ficheiro vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Ecrãs de arranque e de início de sessão

O ecrã que pede a palavra-passe do disco no arranque e o ecrã de início de sessão desenham o logótipo do Omarchy na cor `accent` do seu tema sobre o respetivo `background`, com o campo da palavra-passe em `foreground` e `red` para uma palavra-passe errada. Não é preciso incluir nada de extra para eles e um `unlock.png` ou `preview-unlock.png` de um tema não é utilizado. Nos Macs com Apple Silicon, o ecrã da palavra-passe do disco mantém o aspeto predefinido do Omarchy, seja qual for o tema.

### Aplicar um tema a aplicações que o Omarchy não abrange

Se utiliza uma aplicação que não está na lista acima, pode ensinar o Omarchy a aplicar-lhe um tema por si próprio com um modelo. Coloque um ficheiro em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl` e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}` e o resto da paleta como marcadores. Sempre que muda de tema, o ficheiro é regenerado com as cores desse tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta que pode copiar. Ele lista todas as variáveis que pode utilizar, além dos modificadores `_strip` e `_rgb` para aplicações que querem as suas cores sem o `#` ou como RGB decimal. Os seus modelos têm prioridade sobre os do próprio Omarchy, por isso também pode utilizar isto para substituir a forma como um tema é aplicado a uma aplicação integrada.

### Distribuir o seu tema

Para partilhar o seu tema, coloque-o num servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo com _Instalar > Estilo > Tema_ no menu do Omarchy (`Super + Space`) com esse URL.

Dê ao repositório o nome `omarchy-[themename]-theme` e o tema aparece corretamente apenas como `[themename]` no menu de seleção de temas depois da instalação. Esse `[themename]` passa a ser o nome do diretório do tema, por isso há regras para ele:

- Tem de começar por uma letra, um dígito ou um sublinhado.
- O resto pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são passadas a minúsculas automaticamente.
- Qualquer outra coisa, como um espaço, uma aspa ou um caráter não inglês, é recusada no momento da instalação.

Portanto, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam-se todos sem problemas.

Pode fazer com que o seu tema seja adicionado à [página de temas extra](https://omarchy.org/themes/) ao enviar um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar o aspeto do seu ambiente de trabalho, nunca o que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que escreve por si próprio** em `~/.config/omarchy/themes` pode conter o que quiser. É a sua máquina e o seu ficheiro e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que for cor e perde o pequeno conjunto de ficheiros que executariam código na sua máquina.

O que é removido de um tema instalado e porquê:

| Ficheiro | Por que é removido |
| --- | --- |
| Qualquer ficheiro `.lua` | O `hyprland.lua` de um tema é Lua que o seu compositor executa ao iniciar sessão |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração do terminal indica o programa que o seu terminal inicia |
| `vscode.json` | Indica uma extensão do VSCode para instalar |

Tudo o resto continua a funcionar exatamente como o autor do tema o escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos e as pré-visualizações — tudo é mantido. Apenas o que foi removido é regenerado a partir de `colors.toml` na sua máquina. Portanto, se está a distribuir um tema, não o construa em torno desses ficheiros.

O Omarchy distingue os dois tipos consoante o tema tenha ou não o seu próprio repositório git no seu interior, que é o que o `omarchy theme install` deixa para trás ao clonar.
