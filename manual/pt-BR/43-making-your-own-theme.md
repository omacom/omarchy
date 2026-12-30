# Criando seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. Seu coração é um arquivo de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para todos os apps aos quais ele aplica temas. Enquanto seu tema estiver dentro dessa pasta, ele aparece no menu de seleção de temas.

Há três maneiras de criar um:

- **Com um agente.** Escolha _Vibe Studios > Tema_ no painel de agentes, abra o Theme Studio pelo lançador de apps ou rode `omarchy studio theme` e descreva um visual, um clima ou um lugar. O Theme Studio desenha o tema como uma área de trabalho enquanto seu agente trabalha nele. Clique na área de trabalho para ver o menu e os painéis, e de novo para ver só o papel de parede, mude você mesmo qualquer cor ou papel de parede e pressione _Aplicar tema_ quando gostar do resultado. Marque _Um tema completo_ para obter um tema com tudo o que um tema pode conter: claro e escuro, cantos de janela, espaçamentos e bordas, animações, terminais translúcidos, menus, cursores e logotipos. _Neste tema_ mostra o que um tema tem e adiciona o que falta a ele, então um tema simples pode crescer depois.
- **À mão.** Copie um dos temas existentes como base (veja em `/usr/share/omarchy/themes`) e depois ajuste até ficar do seu gosto.
- **Com o Aether.** O aplicativo Aether incluído permite criar um tema novo usando uma GUI muito agradável para brincar com as cores e buscar planos de fundo. Inicie-o pela grade de apps com `Super + Alt + Space`.

### Ao que o colors.toml aplica temas

O arquivo principal que você precisa ajustar é `colors.toml`. Ele define o conjunto de cores usado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e tela de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- Apps Qt, os ícones de apps, o método de entrada e o seletor de compartilhamento de tela
- A luz de fundo do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se você estiver criando um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Assim, ele será automaticamente combinado com o modo claro em todos os apps. (Colocar um arquivo vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Telas de inicialização e de login

A tela que pede a senha da unidade na inicialização e a tela de login desenham o logotipo do Omarchy na cor `accent` do seu tema sobre seu `background`, com o campo de senha em seu `foreground` e `red` para uma senha incorreta. Não há nada extra para incluir para elas, mas um tema pode: um `splash/unlock.png` assume o lugar do logotipo, e um `splash/shutdown.png`, o ícone da tela de desligamento. Imagens pequenas de até 320 por 200 pixels são tratadas como pixel art e ampliadas em etapas inteiras; imagens maiores são renderizadas de forma suave em resolução total (até 1920 por 1200 para desbloqueio e 960 por 540 para desligamento). Para fazer uma delas se mover, adicione seus próximos quadros ao lado dela como `unlock-2.png`, `unlock-3.png` e assim por diante (ou `shutdown-2.png`), até 16 do mesmo tamanho: a imagem de desbloqueio é exibida enquanto a unidade é desbloqueada, e a imagem de desligamento, até a máquina desligar. Um `unlock.png` ou `preview-unlock.png` ao lado de `colors.toml` não é usado. Em Macs com Apple Silicon, a tela da senha da unidade mantém o visual padrão do Omarchy, seja qual for o tema.

### Som de inicialização

Um tema pode receber você com um som quando você faz login. Adicione um `startup.mp3`, `startup.ogg` ou `startup.wav` de cerca de dois segundos à raiz do seu tema; qualquer coisa além de dois segundos e meio é cortada. Os sons de inicialização ficam desligados até você ativá-los em _Aparência > Sons > Inicialização_, que também toca o som do tema atual para você poder ouvi-lo. Para ouvi-lo de novo, rode `omarchy theme startup sound play`.

### Ícones, cursores, um protetor de tela e fontes

Um tema pode ir além das cores e trazer os seus próprios de cada um deles. Eles aparecem enquanto seu tema estiver ativo, e o que as pessoas tinham escolhido volta com o tema seguinte:

- `icons/` guarda ícones de apps, organizados como [um conjunto de ícones](39-themes.md).
- `cursors/` guarda cursores do mouse, organizados como um conjunto de cursores.
- `screensaver/` guarda um `screensaver.mp4` em loop, ou um shader `screensaver.frag` para a placa de vídeo desenhar.
- `fonts/` guarda fontes para a barra, os menus e as notificações. `family`, o nome da fonte, e `file`, seu arquivo na pasta, escolhem uma: em `[font]` no `shell.toml` para um tema com um `colors.toml`, ou em `[shell.font]` para um tema com um `theme.toml`, que contém o tema inteiro e assume o lugar do `colors.toml`. O terminal mantém a fonte que as pessoas escolheram, a menos que um `theme.toml` tenha um `font` em `[terminal]`.

### Aplicando temas a apps que o Omarchy não cobre

Se você usa um app que não está na lista acima, pode ensinar o Omarchy a aplicar um tema a ele por conta própria com um modelo. Coloque um arquivo em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}` e o restante da paleta como espaços reservados. Toda vez que você trocar de tema, o arquivo será regenerado com as cores desse tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para você copiar. Ele lista todas as variáveis que você pode usar, além dos modificadores `_strip` e `_rgb` para apps que querem suas cores sem o `#` ou como RGB decimal. Seus modelos têm prioridade sobre os do próprio Omarchy, então você também pode usar isso para substituir a forma como um app integrado recebe o tema.

### Distribuindo seu tema

Para compartilhar seu tema, coloque-o em um servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo usando _Aparência > Tema > Instalar_ no menu do Omarchy (`Super + Space`) com essa URL.

Dê ao repositório o nome `omarchy-[themename]-theme`, e o tema aparecerá corretamente apenas como `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` passa a ser o nome do diretório do tema, então há regras para ele:

- Ele deve começar com uma letra, um dígito ou um sublinhado.
- O restante pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- Letras maiúsculas são convertidas para minúsculas para você.
- Qualquer outra coisa, como um espaço, uma aspa ou um caractere que não seja do inglês, é recusada no momento da instalação.

Portanto, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` são todos instalados sem problemas.

Você pode ter seu tema adicionado à [página de temas extras](https://omarchy.org/themes/) enviando um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar a aparência da sua área de trabalho, nunca o que ela executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que você mesmo escreve** em `~/.config/omarchy/themes` pode conter o que você quiser. É a sua máquina e o seu arquivo, e o Omarchy aplica tudo.
- **Um tema instalado do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor e perde o punhado de arquivos que executariam código na sua máquina.

O que é descartado de um tema instalado, e por quê:

| Arquivo | Por que ele é descartado |
| --- | --- |
| Qualquer arquivo `.lua` | O `hyprland.lua` de um tema é Lua que seu compositor executa no login |
| As configurações de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração de terminal indica o programa que seu terminal inicia |
| `vscode.json` | Ele indica uma extensão do VSCode para instalar |

A menos que o tema tenha um `theme.toml`, todo o resto continua funcionando exatamente como o autor do tema escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os planos de fundo, as pré-visualizações e quaisquer ícones, cursores, protetor de tela e fontes são todos mantidos. Só o que foi descartado é regenerado a partir do `colors.toml` na sua máquina. Portanto, se você estiver distribuindo um tema, não o construa em torno desses arquivos. Coloque os mesmos visuais em um `theme.toml`, e eles funcionarão para todos que o instalarem.

O Omarchy distingue os dois tipos pela existência ou não de um repositório git próprio dentro do tema, que é o que o `omarchy theme install` deixa para trás quando clona.

## Um arquivo para o tema inteiro

Um `theme.toml` pode conter tudo: as cores, o quanto os terminais são translúcidos, o layout das janelas, espaçamentos, cantos, sombras, animações, barras de título e molduras de imagens, a barra, o menu e os painéis, os cursores do mouse e o logotipo no Sobre. Ele também pode organizar a barra, o dock e os ícones na área de trabalho, e os seus voltam quando você troca para outro tema. Depois, só as imagens ficam ao lado dele, e os arquivos mais antigos são ignorados. Ele também pode conter uma versão clara e uma versão escura do tema:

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
