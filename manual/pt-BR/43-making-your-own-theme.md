# Criando seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. Seu coração é um arquivo de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para todos os apps que ele tematiza. Enquanto seu tema estiver dentro dessa pasta, ele é incluído no menu de seleção de temas.

Há três maneiras de criar um:

- **Com um agent.** Escolha _Vibe Studios > Theme_ no painel de agents, abra o Theme Studio pelo launcher de apps ou execute `omarchy studio theme` e descreva um visual, um clima ou um lugar. O Theme Studio desenha o tema como uma área de trabalho enquanto seu agent trabalha nele. Clique na área de trabalho para ver o menu e os painéis, e novamente para ver apenas o papel de parede, altere qualquer cor ou papel de parede você mesmo e pressione _Apply theme_ quando gostar do resultado. Marque _A full theme_ para obter um tema com tudo o que um tema pode conter: claro e escuro, cantos das janelas, espaçamentos e bordas, animações, terminais translúcidos, menus, cursores e logotipos. _In this theme_ mostra o que um tema tem e adiciona o que falta, então um tema simples pode crescer depois.
- **À mão.** Copie um dos temas existentes como base (procure em `/usr/share/omarchy/themes`) e depois ajuste até ficar do seu agrado.
- **Com o Aether.** O aplicativo Aether incluído permite criar um novo tema usando uma GUI adorável para brincar com as cores e procurar planos de fundo. Inicie-o pela grade de apps com `Super + Alt + Space`.

### O que o colors.toml tematiza

O arquivo principal que você precisa ajustar é o `colors.toml`. Ele define o conjunto de cores usado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e tela de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- Apps Qt, os ícones dos apps, o método de entrada e o seletor de compartilhamento de tela
- A luz de fundo do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se você está criando um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Então ele será automaticamente pareado com o modo claro para todos os apps. (Colocar um arquivo vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Telas de inicialização e de login

A tela que pede a senha da unidade na inicialização e a tela de login desenham o logotipo do Omarchy na cor `accent` do seu tema sobre seu `background`, com o campo de senha em seu `foreground` e `red` para uma senha incorreta. Não há nada extra para enviar para elas, mas um tema pode: um `splash/unlock.png` toma o lugar do logotipo, e um `splash/shutdown.png`, o ícone da tela de desligamento. Imagens pequenas de até 320 por 200 pixels são tratadas como pixel art e ampliadas em etapas inteiras; imagens maiores são renderizadas suavemente em resolução total (até 1920 por 1200 para desbloqueio e 960 por 540 para desligamento). Um `unlock.png` ou `preview-unlock.png` ao lado de `colors.toml` não é usado. Em Macs com Apple Silicon, a tela de senha da unidade mantém a aparência padrão do Omarchy, seja qual for o tema.

### Som de inicialização

Um tema pode cumprimentar você com um som quando você faz login. Adicione um `startup.mp3`, `startup.ogg` ou `startup.wav` de cerca de dois segundos à raiz do seu tema; qualquer coisa além de dois segundos e meio é cortada. Os sons de inicialização ficam desativados até você ativá-los em _Appearance > Sounds > Startup_, que também reproduz o som do tema atual para você poder ouvi-lo. Para ouvi-lo novamente, execute `omarchy theme startup sound play`.

### Ícones, cursores, um protetor de tela e fontes

Um tema pode ir além das cores e trazer os seus próprios de cada um deles. Eles aparecem enquanto seu tema está ativo, e o que as pessoas tinham escolhido volta com o próximo:

- `icons/` contém ícones de apps, organizados como [um conjunto de ícones](39-themes.md).
- `cursors/` contém cursores do mouse, organizados como um conjunto de cursores.
- `screensaver/` contém um `screensaver.mp4` que se repete em loop, ou um shader `screensaver.frag` para a placa de vídeo desenhar.
- `fonts/` contém fontes para a barra, os menus e as notificações. `family`, o nome da fonte, e `file`, seu arquivo na pasta, escolhem uma: em `[font]` em `shell.toml` para um tema com um `colors.toml`, ou em `[shell.font]` para um com um `theme.toml`, que contém todo o tema e toma o lugar de `colors.toml`. O terminal mantém a fonte que as pessoas escolheram, a menos que um `theme.toml` tenha um `font` em `[terminal]`.

### Tematizando apps que o Omarchy não cobre

Se você usa um app que não está na lista acima, pode ensinar o Omarchy a tematizá-lo você mesmo com um template. Coloque um arquivo em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais uma extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}` e o restante da paleta como placeholders. Toda vez que você troca de tema, o arquivo é regenerado com as cores daquele tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para você copiar. Ele lista todas as variáveis que você pode usar, além dos modificadores `_strip` e `_rgb` para apps que querem suas cores sem o `#` ou como RGB decimal. Seus templates têm prioridade sobre os do próprio Omarchy, então você também pode usar isso para substituir como um app integrado é tematizado.

### Distribuindo seu tema

Para compartilhar seu tema, coloque-o em um servidor git público, como o GitHub. Então as pessoas podem instalá-lo usando _Appearance > Theme > Install_ no menu do Omarchy (`Super + Space`) com essa URL.

Nomeie o repositório `omarchy-[themename]-theme`, e o tema aparece corretamente como apenas `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` se torna o nome do diretório do tema, então há regras para ele:

- Ele deve começar com uma letra, um dígito ou um underscore.
- O restante pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas para minúsculas para você.
- Qualquer outra coisa, como um espaço, uma aspa ou um caractere não inglês, é recusada no momento da instalação.

Então `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` instalam sem problemas.

Você pode ter seu tema adicionado à [página de temas extras](https://omarchy.org/themes/) enviando um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar a aparência da sua área de trabalho, nunca o que ela executa. Então o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que você escreve você mesmo** em `~/.config/omarchy/themes` pode conter o que você quiser. É a sua máquina e o seu arquivo, e o Omarchy aplica tudo.
- **Um tema instalado do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor, e perde o punhado de arquivos que executariam código na sua máquina.

O que é descartado de um tema instalado, e por quê:

| Arquivo | Por que é descartado |
| --- | --- |
| Qualquer arquivo `.lua` | Um `hyprland.lua` de um tema é Lua que seu compositor executa no login |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração de terminal nomeia o programa que seu terminal inicia |
| `vscode.json` | Ele nomeia uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, todo o resto continua funcionando exatamente como o autor do tema escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os planos de fundo, as pré-visualizações e quaisquer ícones, cursores, protetor de tela e fontes são todos mantidos. Apenas o que foi descartado é regenerado a partir de `colors.toml` na sua máquina. Então, se você está distribuindo um tema, não o construa em torno desses arquivos. Coloque a mesma aparência em um `theme.toml`, e eles funcionam para todos que o instalarem.

O Omarchy distingue os dois tipos pelo fato de o tema ter ou não seu próprio repositório git dentro dele, que é o que `omarchy theme install` deixa para trás quando clona.

## Um arquivo para todo o tema

Um `theme.toml` pode conter tudo: as cores, o grau de transparência dos terminais, o layout das janelas, espaçamentos, cantos, sombras, animações, barras de título e molduras de imagens, a barra, o menu e os painéis, os cursores do mouse e o logotipo em About. Ele também pode organizar a barra, o dock e os ícones na área de trabalho, e os seus voltam quando você troca para outro tema. Então apenas as imagens ficam ao lado dele, e os arquivos mais antigos são ignorados. Ele também pode conter uma versão clara e uma escura do tema:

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

Troque entre elas com `omarchy theme mode light` e `omarchy theme mode dark`. [Todas as configurações estão listadas aqui](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
