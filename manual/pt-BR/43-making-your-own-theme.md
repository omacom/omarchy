# Criando Seu Próprio Tema

Um tema é uma pasta em `~/.config/omarchy/themes`. Seu coração é um único arquivo de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para todos os aplicativos aos quais ele aplica tema. Desde que seu tema esteja dentro dessa pasta, ele entra no menu de seleção de temas.

Existem três maneiras de criar um:

- **Com um agent.** Escolha _Crie algo legal > Tema_ no painel de agents, abra o Theme Studio pelo inicializador de aplicativos ou execute `omarchy studio theme`, e descreva um visual, um clima ou um lugar. O Theme Studio desenha o tema como uma área de trabalho enquanto seu agent trabalha nele. Clique na área de trabalho para ver o papel de parede sem as janelas, altere qualquer cor ou papel de parede você mesmo e pressione _Aplicar tema_ quando gostar do resultado.
- **À mão.** Copie um dos temas existentes como base (procure em `/usr/share/omarchy/themes`) e depois ajuste até ficar do seu agrado.
- **Com o Aether.** O aplicativo Aether incluído permite criar um novo tema usando uma GUI adorável para brincar com as cores e procurar planos de fundo. Inicie-o pela grade de aplicativos com `Super + Alt + Space`.

### O que o colors.toml tematiza

O principal arquivo que você precisa ajustar é o `colors.toml`. Ele define o conjunto de cores usado para gerar configurações para:

- Toda a shell do Omarchy (barra superior, menu, notificações, OSD e tela de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- Aplicativos Qt, os ícones dos aplicativos, o método de entrada e o seletor de compartilhamento de tela
- A luz de fundo do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se você estiver criando um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Assim, ele será combinado automaticamente com o modo claro em todos os aplicativos. (Colocar um arquivo vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Telas de inicialização e de login

A tela que pede a senha da unidade na inicialização e a tela de login desenham o logotipo do Omarchy na cor `accent` do seu tema sobre o seu `background`, com o campo de senha em seu `foreground` e `red` para uma senha incorreta. Não há nada a mais para incluir para elas, e o `unlock.png` ou o `preview-unlock.png` de um tema não é usado. Em Macs com Apple Silicon, a tela de senha da unidade mantém a aparência padrão do Omarchy, seja qual for o tema.

### Aplicando tema a aplicativos que o Omarchy não cobre

Se você usa um aplicativo que não está na lista acima, pode ensinar o Omarchy a aplicar tema a ele você mesmo com um modelo. Coloque um arquivo em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}`, e o restante da paleta como placeholders. Toda vez que você trocar de tema, o arquivo será gerado novamente com as cores daquele tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para você copiar. Ele lista todas as variáveis que você pode usar, além dos modificadores `_strip` e `_rgb` para aplicativos que querem suas cores sem o `#` ou como RGB decimal. Seus modelos têm prioridade sobre os do próprio Omarchy, então você também pode usar isso para substituir a forma como um aplicativo integrado recebe o tema.

### Distribuindo seu tema

Para compartilhar seu tema, coloque-o em um servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo usando _Aparência > Tema > Instalar_ no menu do Omarchy (`Super + Space`) com essa URL.

Nomeie o repositório `omarchy-[themename]-theme`, e o tema aparecerá corretamente como apenas `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` se torna o nome do diretório do tema, então existem regras para ele:

- Ele deve começar com uma letra, um dígito ou um sublinhado.
- O restante pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas para minúsculas para você.
- Qualquer outra coisa, como um espaço, uma aspa ou um caractere não inglês, é recusada na hora da instalação.

Então `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` são todos instalados sem problema.

Você pode incluir seu tema na [página de temas extras](https://omarchy.org/themes/) enviando um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deveria mudar a aparência da sua área de trabalho, nunca o que ela executa. Então o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que você escreve você mesmo** em `~/.config/omarchy/themes` pode conter o que você quiser. A máquina é sua e o arquivo é seu, e o Omarchy aplica tudo.
- **Um tema instalado do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor e perde o punhado de arquivos que executaria código na sua máquina.

O que é descartado de um tema instalado, e por quê:

| Arquivo | Por que ele é descartado |
| --- | --- |
| Qualquer arquivo `.lua` | O `hyprland.lua` de um tema é Lua que seu compositor executa ao fazer login |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração de terminal nomeia o programa que seu terminal inicia |
| `vscode.json` | Ele nomeia uma extensão do VSCode para instalar |

Todo o resto continua funcionando exatamente como o autor do tema escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os planos de fundo e as pré-visualizações são todos mantidos. Somente o que foi descartado é gerado novamente a partir do `colors.toml` na sua máquina. Então, se você for distribuir um tema, não o construa em torno desses arquivos.

O Omarchy distingue os dois tipos pelo fato de o tema ter ou não seu próprio repositório git dentro dele, que é o que o `omarchy theme install` deixa para trás quando clona.
