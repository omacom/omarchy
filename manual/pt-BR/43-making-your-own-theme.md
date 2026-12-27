# Criando seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. Seu coração é um único arquivo de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para todos os apps que ele tematiza. Enquanto seu tema estiver dentro dessa pasta, ele entra no menu de seleção de temas.

Há três maneiras de criar um:

- **Com um agent.** Escolha _Vibe Studios > Theme_ no painel de agents, abra o Theme Studio pelo launcher de apps ou execute `omarchy studio theme` e descreva um visual, um clima ou um lugar. O Theme Studio desenha o tema como um desktop enquanto seu agent trabalha nele. Clique no desktop para ver o wallpaper sem janelas, altere qualquer cor ou wallpaper por conta própria e pressione _Apply theme_ quando gostar.
- **À mão.** Copie um dos temas existentes como base (veja em `/usr/share/omarchy/themes`), depois ajuste até ficar do seu agrado.
- **Com o Aether.** O aplicativo Aether incluído permite criar um novo tema usando uma GUI adorável para brincar com as cores e buscar planos de fundo. Abra-o pela grade de apps com `Super + Alt + Space`.

### O que o colors.toml tematiza

O arquivo principal que você precisa ajustar é o `colors.toml`. Ele define o conjunto de cores usado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e tela de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- Apps Qt, os ícones de apps, o método de entrada e o seletor de compartilhamento de tela
- A retroiluminação do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se você estiver criando um tema em modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois ele será combinado automaticamente com o modo claro em todos os apps. (Soltar um arquivo vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Telas de boot e de login

A tela que pede a senha do disco na inicialização e a tela de login desenham o logo do Omarchy na cor `accent` do seu tema sobre seu `background`, com o campo de senha em seu `foreground` e `red` para uma senha errada. Não há nada extra para incluir para elas, e o `unlock.png` ou o `preview-unlock.png` de um tema não é usado. Em Macs com Apple Silicon, a tela de senha do disco mantém o visual padrão do Omarchy, seja qual for o tema.

### Tematizando apps que o Omarchy não cobre

Se você usa um app que não está na lista acima, pode ensinar o Omarchy a tematizá-lo você mesmo com um template. Solte um arquivo em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl` e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}` e o restante da paleta como placeholders. Toda vez que você trocar de tema, o arquivo é regenerado com as cores daquele tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para você copiar. Ele lista todas as variáveis que você pode usar, além dos modificadores `_strip` e `_rgb` para apps que querem suas cores sem o `#` ou como RGB decimal. Seus templates têm prioridade sobre os do próprio Omarchy, então você também pode usar isso para sobrescrever como um app integrado é tematizado.

### Distribuindo seu tema

Para compartilhar seu tema, coloque-o em um servidor git público, como o GitHub. Depois as pessoas podem instalá-lo usando _Appearance > Theme > Install_ no menu do Omarchy (`Super + Space`) com essa URL.

Nomeie o repo `omarchy-[themename]-theme`, e o tema aparece corretamente como apenas `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` se torna o nome do diretório do tema, então há regras para ele:

- Ele deve começar com uma letra, um dígito ou um underscore.
- O restante pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- Letras maiúsculas são convertidas para minúsculas para você.
- Qualquer outra coisa, como um espaço, uma aspa ou um caractere não inglês, é recusada na hora da instalação.

Então `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam sem problema.

Você pode ter seu tema adicionado à [página de temas extras](https://omarchy.org/themes/) enviando um pull request para [o repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de alguém deve mudar a aparência do seu desktop, nunca o que ele executa. Então o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que você mesmo escreve** em `~/.config/omarchy/themes` pode conter o que você quiser. É a sua máquina e o seu arquivo, e o Omarchy aplica tudo.
- **Um tema instalado do repo de outra pessoa** com `omarchy theme install` mantém tudo o que é cor e perde o punhado de arquivos que executariam código na sua máquina.

O que é descartado de um tema instalado, e por quê:

| Arquivo | Por que é descartado |
| --- | --- |
| Qualquer arquivo `.lua` | O `hyprland.lua` de um tema é Lua que seu compositor executa no login |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração de terminal nomeia o programa que seu terminal inicia |
| `vscode.json` | Ele nomeia uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, todo o resto continua funcionando exatamente como o autor do tema escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os planos de fundo e as pré-visualizações são todos mantidos. Só o que foi descartado é regenerado a partir do `colors.toml` na sua máquina. Então, se você estiver distribuindo um tema, não o construa em torno desses arquivos. Coloque os mesmos visuais em um `theme.toml` no lugar, e eles funcionam para todo mundo que o instalar.

O Omarchy diferencia os dois tipos pelo fato de o tema ter ou não seu próprio repo git dentro dele, que é o que o `omarchy theme install` deixa para trás quando clona.

## Um único arquivo para o tema inteiro

Um `theme.toml` pode conter tudo: as cores, o quão transparentes os terminais são, o layout das janelas, gaps, cantos, sombras e animações, a barra, o menu e os painéis, os cursores do mouse e o logo no Sobre. Depois só as imagens ficam ao lado dele, e os arquivos mais antigos são ignorados. Ele também pode conter uma versão clara e uma versão escura do tema:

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

Alterne entre elas com `omarchy theme mode light` e `omarchy theme mode dark`. [Todas as configurações estão listadas aqui](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
