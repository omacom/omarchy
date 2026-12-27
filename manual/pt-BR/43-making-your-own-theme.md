# Criando seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. Seu coração é um arquivo de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para cada aplicativo que ele tematiza. Enquanto seu tema estiver dentro dessa pasta, ele é incluído no menu de seleção de temas.

Há três maneiras de criar um:

- **Com um agente.** Escolha _Vibe Studios > Theme_ no painel de agentes, abra o Theme Studio a partir do lançador de aplicativos ou execute `omarchy studio theme` e descreva um visual, um clima ou um lugar. O Theme Studio desenha o tema como uma área de trabalho enquanto seu agente trabalha nele. Clique na área de trabalho para ver o menu e os painéis, e de novo para ver apenas o papel de parede, altere qualquer cor ou papel de parede você mesmo e pressione _Apply theme_ quando gostar do resultado. Marque _A full theme_ para obter um com tudo o que um tema pode conter: claro e escuro, cantos de janela, espaçamentos e bordas, animações, terminais translúcidos, menus, cursores e logotipos. _In this theme_ mostra o que um tema tem e adiciona o que falta, então um tema simples pode crescer depois.
- **À mão.** Copie um dos temas existentes como base (veja em `/usr/share/omarchy/themes`) e depois ajuste até ficar do seu agrado.
- **Com o Aether.** O aplicativo Aether incluído permite criar um novo tema usando uma GUI encantadora para brincar com cores e procurar fundos. Inicie-o a partir da grade de aplicativos com `Super + Alt + Space`.

### O que o colors.toml tematiza

O arquivo principal que você precisa ajustar é `colors.toml`. Ele define o conjunto de cores usado para gerar configurações para:

- Todo o shell do Omarchy (barra superior, menu, notificações, OSD e tela de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- Aplicativos Qt, os ícones de aplicativos, o método de entrada e o seletor de compartilhamento de tela
- A luz de fundo do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se você estiver criando um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois ele será combinado automaticamente com o modo claro de todos os aplicativos. (Colocar um arquivo vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Telas de inicialização e de login

A tela que pede a senha do disco na inicialização e a tela de login desenham o logotipo do Omarchy na cor `accent` do seu tema sobre seu `background`, com o campo de senha em seu `foreground` e `red` para uma senha incorreta. Não há nada extra para incluir para elas, e o `unlock.png` ou `preview-unlock.png` de um tema não é usado. Em Macs com Apple Silicon, a tela de senha do disco mantém o visual padrão do Omarchy, seja qual for o tema.

### Som de inicialização

Um tema pode receber você com um som quando você faz login. Adicione um `startup.mp3`, `startup.ogg` ou `startup.wav` de cerca de dois segundos à raiz do seu tema; qualquer coisa além de dois segundos e meio é cortada. Os sons de inicialização ficam desativados até você ativá-los em _Appearance > Sounds > Startup_, que também reproduz o som do tema atual para você ouvir. Para ouvi-lo de novo, execute `omarchy theme startup sound play`.

### Ícones, cursores, protetor de tela e fontes

Um tema pode ir além das cores e trazer seus próprios itens de cada um. Eles aparecem enquanto seu tema estiver ativo, e o que as pessoas haviam escolhido por conta própria volta com o próximo:

- `icons/` guarda ícones de aplicativos, organizados como [um conjunto de ícones](39-themes.md).
- `cursors/` guarda cursores de mouse, organizados como um conjunto de cursores.
- `screensaver/` guarda um `screensaver.mp4` que se repete em loop, ou um shader `screensaver.frag` para a placa de vídeo desenhar.
- `fonts/` guarda fontes para a barra, os menus e as notificações. `family`, o nome da fonte, e `file`, seu arquivo na pasta, escolhem uma: em `[font]` no `shell.toml` para um tema com um `colors.toml`, ou em `[shell.font]` para um com um `theme.toml`, que contém todo o tema e ocupa o lugar do `colors.toml`. O terminal mantém a fonte que as pessoas escolheram.

### Tematizando aplicativos que o Omarchy não cobre

Se você usa um aplicativo que não está na lista acima, pode ensinar o Omarchy a tematizá-lo você mesmo com um modelo. Coloque um arquivo em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}` e o restante da paleta como placeholders. Toda vez que você troca de tema, o arquivo é regenerado com as cores daquele tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para você copiar. Ele lista todas as variáveis que você pode usar, além dos modificadores `_strip` e `_rgb` para aplicativos que querem suas cores sem o `#` ou como RGB decimal. Seus modelos têm prioridade sobre os do próprio Omarchy, então você também pode usar isso para sobrescrever como um aplicativo integrado é tematizado.

### Distribuindo seu tema

Para compartilhar seu tema, coloque-o em um servidor git público, como o GitHub. Depois as pessoas podem instalá-lo usando _Appearance > Theme > Install_ no menu do Omarchy (`Super + Space`) com essa URL.

Nomeie o repositório `omarchy-[themename]-theme`, e o tema aparece corretamente apenas como `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` se torna o nome do diretório do tema, então há regras para ele:

- Ele deve começar com uma letra, um dígito ou um sublinhado.
- O restante pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- Letras maiúsculas são convertidas para minúsculas para você.
- Qualquer outra coisa, como um espaço, uma aspa ou um caractere não inglês, é recusada no momento da instalação.

Assim, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam sem problema.

Você pode incluir seu tema na [página de temas extras](https://omarchy.org/themes/) enviando um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de alguém deve mudar a aparência da sua área de trabalho, nunca o que ela executa. Por isso o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que você mesmo escreve** em `~/.config/omarchy/themes` pode conter o que você quiser. É sua máquina e seu arquivo, e o Omarchy aplica tudo.
- **Um tema instalado a partir do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor e perde o punhado de arquivos que executariam código na sua máquina.

O que é descartado de um tema instalado, e por quê:

| Arquivo | Por que é descartado |
| --- | --- |
| Qualquer arquivo `.lua` | O `hyprland.lua` de um tema é Lua que seu compositor executa no login |
| As configurações de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração de terminal nomeia o programa que seu terminal inicia |
| `vscode.json` | Ele nomeia uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, todo o resto continua funcionando exatamente como o autor do tema escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os fundos, as pré-visualizações e quaisquer ícones, cursores, protetor de tela e fontes são todos mantidos. Somente o que foi descartado é regenerado a partir de `colors.toml` na sua máquina. Então, se você estiver distribuindo um tema, não o construa em torno desses arquivos. Coloque o mesmo visual em um `theme.toml`, e ele funcionará para todos que o instalarem.

O Omarchy diferencia os dois tipos por verificar se o tema tem ou não seu próprio repositório git dentro dele, que é o que `omarchy theme install` deixa para trás quando clona.

## Um arquivo para todo o tema

Um `theme.toml` pode conter tudo: as cores, o quanto os terminais são translúcidos, o layout, os espaçamentos, os cantos, as sombras e as animações das janelas, a barra, o menu e os painéis, os cursores de mouse e o logotipo no Sobre. Depois somente as imagens ficam ao lado dele, e os arquivos mais antigos são ignorados. Ele também pode conter uma versão clara e uma escura do tema:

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

Alterne entre eles com `omarchy theme mode light` e `omarchy theme mode dark`. [Todas as configurações estão listadas aqui](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
