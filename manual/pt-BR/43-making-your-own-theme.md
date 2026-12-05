# Criando seu próprio tema

Você pode adicionar seus próprios temas a `~/.config/omarchy/themes`. Basta copiar um dos existentes como base (veja em `/usr/share/omarchy/themes`) e depois ajustar como quiser. Desde que seu tema esteja dentro dessa pasta, ele será incluído no menu de seleção de temas.

O principal arquivo que você precisa ajustar é `colors.toml`. Ele define o conjunto de cores que depois é usado para gerar as configurações do terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome e outros navegadores Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, apps Qt, da luz de fundo do teclado, do método de entrada, do seletor de compartilhamento de tela, dos ícones de apps, de várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr) e de todo o shell do Omarchy (barra superior, menu, notificações, OSD e tela de bloqueio).

Você também pode usar o aplicativo Aether incluído para criar um novo tema usando uma bela interface GUI para brincar com as cores e procurar planos de fundo. Basta iniciá-lo na grade de apps com `Super + Alt + Space`.

### O que um tema instalado pode conter

Um tema que você mesmo escreve em `~/.config/omarchy/themes` pode conter o que você quiser — é a sua máquina e o seu arquivo, e o Omarchy aplica tudo isso.

Um tema que você instala do repositório de outra pessoa com `omarchy theme install` mantém tudo o que é cor e perde o punhado de arquivos que executariam código na sua máquina: qualquer arquivo `.lua`, as configurações de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) e `vscode.json`. O `hyprland.lua` de um tema é Lua que seu compositor executa no login, uma configuração de terminal nomeia o programa que seu terminal inicia, e `vscode.json` nomeia uma extensão do VSCode a ser instalada. Instalar o tema de alguém deve mudar a aparência do seu desktop, nunca o que ele executa.

Todo o resto continua funcionando exatamente como o autor do tema escreveu — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os planos de fundo e as pré-visualizações são todos mantidos. Só o que foi descartado é regenerado a partir de `colors.toml` na sua máquina.

O Omarchy distingue os dois pela presença de um repositório git próprio dentro do tema, que é o que `omarchy theme install` deixa para trás quando clona. Assim, um tema que você escreveu continua sendo seu, e um que você baixou da internet continua sendo só cores.

### Modo claro

Se você estiver criando um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Então ele será combinado automaticamente com o modo claro em todos os apps. (A maneira antiga de colocar um arquivo vazio chamado `light.mode` na raiz do seu tema também ainda funciona.)

### Telas de inicialização e de login

A tela que pede a senha da unidade na inicialização e a tela de login desenham o logotipo do Omarchy na cor `accent` do seu tema sobre seu `background`, com o campo de senha em seu `foreground` e `red` para uma senha errada. Não há nada extra para enviar para elas: o Omarchy não usa mais o `unlock.png` ou o `preview-unlock.png` de um tema. Em Macs com Apple Silicon, a tela de senha da unidade mantém a aparência padrão do Omarchy, seja qual for o tema.

### Aplicando temas a apps que o Omarchy não cobre

Se você usa um app que não está nessa lista, pode ensinar o Omarchy a aplicar um tema a ele você mesmo com um modelo. Coloque um arquivo em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}` e o resto da paleta como espaços reservados. Toda vez que você trocar de tema, o arquivo será regenerado com as cores desse tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para você copiar — ele lista todas as variáveis que você pode usar, além dos modificadores `_strip` e `_rgb` para apps que querem suas cores sem o `#` ou como RGB decimal. Seus modelos têm prioridade sobre os do próprio Omarchy, então você também pode usar isso para substituir a forma como um app integrado recebe o tema.

### Distribuindo seu tema

Se você quiser distribuir seu tema para que outras pessoas possam usá-lo, precisa colocá-lo em um servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo usando _Install > Style > Theme_ no menu do Omarchy usando essa URL. É recomendável seguir a convenção de nomenclatura de `omarchy-[themename]-theme`, pois o tema será exibido corretamente como apenas `[themename]` no menu de seleção de temas após a instalação.

Esse `[themename]` restante se torna o nome do diretório do tema, então precisa ser um que o Omarchy possa passar adiante com segurança: ele deve começar com uma letra, um dígito ou um sublinhado, e o restante pode conter letras, dígitos, `.`, `_`, `+` e `-`. As maiúsculas são convertidas em minúsculas para você, mas qualquer outra coisa — um espaço, uma aspa, um caractere não inglês — é recusada no momento da instalação, em vez de ser transformada em um nome de diretório. Assim, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` são todos instalados sem problemas.

Lembre-se de que, uma vez instalado de um repositório, qualquer `.lua`, configuração de terminal ou `vscode.json` que ele enviar será descartado, então não construa o tema em torno deles.

Você pode ter seu tema adicionado à [página de temas extras](https://omarchy.org/themes/) enviando um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).
