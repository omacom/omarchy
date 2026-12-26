# Criando seu próprio tema

Um tema é uma pasta em `~/.config/omarchy/themes`. Seu coração é um arquivo de cores, `colors.toml`, que o Omarchy transforma em configurações correspondentes para todos os apps que ele tematiza. Enquanto seu tema estiver dentro dessa pasta, ele será incluído no menu de seleção de temas.

Há três maneiras de criar um:

- **Com um agente.** Escolha _Vibe Studios > Theme_ no painel de agentes, abra o Theme Studio pelo launcher de apps ou execute `omarchy studio theme` e descreva um visual, um clima ou um lugar. O Theme Studio desenha o tema como um desktop enquanto seu agente trabalha nele. Clique no desktop para ver o papel de parede sem janelas, altere você mesmo qualquer cor ou papel de parede e pressione _Apply theme_ quando gostar do resultado.
- **À mão.** Copie um dos temas existentes como base (procure em `/usr/share/omarchy/themes`) e depois ajuste até ficar do seu agrado.
- **Com o Aether.** O aplicativo Aether incluído permite criar um novo tema usando uma GUI adorável para brincar com as cores e procurar planos de fundo. Inicie-o pela grade de apps em `Super + Alt + Space`.

### O que o colors.toml tematiza

O principal arquivo que você precisa ajustar é o `colors.toml`. Ele define o conjunto de cores usado para gerar configurações para:

- Todo o shell do Omarchy (barra superior, menu, notificações, OSD e tela de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- Apps Qt, os ícones de apps, o método de entrada e o seletor de compartilhamento de tela
- A luz de fundo do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se você estiver criando um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Assim ele será combinado automaticamente com o modo claro em todos os apps. (Colocar um arquivo vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Telas de inicialização e de login

A tela que pede a senha do disco na inicialização e a tela de login desenham o logo do Omarchy na cor `accent` do seu tema sobre seu `background`, com o campo de senha em seu `foreground` e `red` para uma senha errada. Não há nada extra para enviar para elas, e o `unlock.png` ou o `preview-unlock.png` de um tema não é usado. Em Macs com Apple Silicon, a tela de senha do disco mantém o visual padrão do Omarchy, qualquer que seja o tema.

### Tematizando apps que o Omarchy não cobre

Se você usa um app que não está na lista acima, pode ensinar o Omarchy a tematizá-lo você mesmo com um template. Coloque um arquivo em `~/.config/omarchy/themed/` com o nome da configuração que ele gera mais a extensão `.tpl` e escreva a configuração usando `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}` e o restante da paleta como placeholders. Sempre que você trocar de tema, o arquivo será regenerado com as cores desse tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para você copiar. Ele lista todas as variáveis que você pode usar, além dos modificadores `_strip` e `_rgb` para apps que querem suas cores sem o `#` ou como RGB decimal. Seus templates têm prioridade sobre os do próprio Omarchy, então você também pode usar isso para substituir a forma como um app integrado é tematizado.

### Distribuindo seu tema

Para compartilhar seu tema, coloque-o em um servidor git público, como o GitHub. Depois, as pessoas poderão instalá-lo usando _Appearance > Theme > Install_ no menu do Omarchy (`Super + Space`) com essa URL.

Dê ao repositório o nome `omarchy-[themename]-theme`, e o tema aparecerá corretamente apenas como `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` se torna o nome do diretório do tema, então há regras para ele:

- Ele deve começar com uma letra, um dígito ou um sublinhado.
- O restante pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas em minúsculas para você.
- Qualquer outra coisa, como um espaço, uma aspa ou um caractere não inglês, é recusada no momento da instalação.

Portanto, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` e `omarchy-c++-theme` são todos instalados sem problemas.

Você pode incluir seu tema na [página de temas extras](https://omarchy.org/themes/) enviando um pull request para [o repositório omarchy-site](https://github.com/omacom-io/omarchy-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar a aparência do seu desktop, nunca o que ele executa. Por isso, o Omarchy trata os dois tipos de tema de forma diferente:

- **Um tema que você mesmo escreve** em `~/.config/omarchy/themes` pode conter o que você quiser. A máquina é sua e o arquivo é seu, e o Omarchy aplica tudo.
- **Um tema instalado do repositório de outra pessoa** com `omarchy theme install` mantém tudo o que é cor e perde o punhado de arquivos que executariam código na sua máquina.

O que é descartado de um tema instalado, e por quê:

| Arquivo | Por que ele é descartado |
| --- | --- |
| Qualquer arquivo `.lua` | O `hyprland.lua` de um tema é Lua que seu compositor executa no login |
| As configurações do terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração de terminal indica o programa que seu terminal inicia |
| `vscode.json` | Ele indica uma extensão do VSCode para instalar |

Todo o resto continua funcionando exatamente como o autor do tema escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os planos de fundo e as pré-visualizações são todos mantidos. Somente o que foi descartado é regenerado a partir de `colors.toml` na sua máquina. Portanto, se você for distribuir um tema, não o construa em torno desses arquivos.

O Omarchy distingue os dois tipos verificando se o tema tem seu próprio repositório git dentro dele, que é o que o `omarchy theme install` deixa para trás quando faz o clone.
