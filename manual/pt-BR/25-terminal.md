# Terminal

O terminal é onde você digita comandos, e no Omarchy você vai usá-lo muito. Você abre um novo com `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) é o terminal padrão do Omarchy. Ele é rápido, leve e compatível até com computadores antigos. Ele não suporta, no entanto, abas ou divisões nativas.

Se você usa [Tmux](#tmux), talvez isso não incomode, mas, se não usa, o Omarchy também tem suporte completo a _Alacritty_, _Ghostty_ e _Kitty_ como opções. Escolha o seu preferido em _Install > Terminal_ no menu do Omarchy. `Super + Return` vai apontar automaticamente para qualquer terminal que você tenha instalado por ali, e você pode alternar entre os terminais instalados em _Setup > Defaults > Terminal_.

## Tmux

O Tmux divide um terminal em painéis e janelas (também conhecidas como abas) e os mantém em execução em uma sessão depois que você fecha o terminal. Ele funciona do mesmo jeito independentemente do seu terminal, e até em hosts remotos, então, quando você está fazendo SSH em um servidor, pode usar a mesma abordagem.

`Super + Alt + Return` abre o Tmux em um terminal novo. Na primeira vez, ele inicia uma sessão chamada Work. Fechar esse terminal não encerra a sessão, e o mesmo atalho coloca você de volta nela na hora.

A maioria dos atalhos do Tmux começa com a tecla de prefixo: pressione `Ctrl + Space`, solte e depois pressione a próxima tecla. Então, `Ctrl + Space` e depois `s` mostra todas as suas sessões ativas.

O Omarchy vem com uma configuração do Tmux otimizada ergonomicamente, que tem muitos atalhos para aprender, então deixe [a folha de referência à mão](10-hotkeys.md#tmux) (`Super + Alt + K` mostra ela na tela).

## Funções de layout do Tmux

Como o Tmux é programável, um único comando pode montar um layout inteiro. O Omarchy vem com quatro funções para layouts comuns de desenvolvimento. Execute-as dentro de uma sessão do Tmux. A lista resumida está em [funções do shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` inicia uma divisão em três partes, parecida com uma IDE, com seu editor à esquerda, seu [agente de IA](32-ai.md) escolhido à direita (como `c` para o opencode, `cx` para o Claude ou `codex` para a OpenAI) e um terminal na parte inferior.

O editor é aquele para o qual `$EDITOR` aponta, então escolha primeiro o Neovim (ou outro editor de terminal) em _Setup > Defaults > Editor_. O Plain, padrão nas instalações novas, abre em sua própria janela em vez do painel.

Então `tdl c` iniciaria isto (ou apenas `ic`):

![O layout tdl: editor à esquerda, um agente à direita e um terminal ao longo da parte inferior](images/tmux-tdl.webp)

Você também pode iniciar um segundo agente com `tdl c cx` (opencode + claude) (ou apenas `icx`):

![O layout tdl com dois agentes empilhados à direita](images/tmux-tdl2.webp)

Também há o `tds`, que inicia um quadrado dividido em quatro, com o Neovim no canto superior esquerdo, um observador de diff ao vivo no canto superior direito, um terminal no canto inferior esquerdo e o opencode no canto inferior direito. Ele precisa do Hunk, de _Install > CLI_, e do OpenCode, de _Install > AI > CLI_.

Você também pode iniciar essa configuração de layout para cada subdiretório do diretório atual usando `tdlm [agent]` e depois navegar usando `Alt + 1/2/3/4/5/...`:

![O layout tdlm com uma janela do tmux para cada pasta de projeto](images/tmux-tdlm.webp)

Por fim, você pode iniciar um enxame de agentes usando `tsl [panes] [command]`. Então `tsl 4 c` vai lhe dar uma grade dividida em quatro com agentes opencode:

![O layout tsl com quatro agentes em uma grade](images/tmux-tsl.webp)
