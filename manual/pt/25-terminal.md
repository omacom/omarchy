# Terminal

O terminal é onde escreve comandos, e no Omarchy vai usá-lo muito. Inicia um novo com `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) é o terminal predefinido do Omarchy. É rápido, leve e compatível até com computadores antigos. No entanto, não suporta separadores nem divisões de forma nativa.

Se usa [Tmux](#tmux), talvez não se importe, mas se não usa, o Omarchy também suporta totalmente o _Alacritty_, o _Ghostty_ e o _Kitty_ como opções. Escolha a sua preferência em _Install > Terminal_ no menu do Omarchy. `Super + Return` apontará automaticamente para o terminal que tiver instalado dessa forma, e pode alternar entre os terminais instalados em _Setup > Defaults > Terminal_.

## Tmux

O Tmux divide um terminal em painéis e janelas (também conhecidas como separadores) e mantém-nos em execução numa sessão depois de fechar o terminal. Funciona da mesma forma independentemente do seu terminal, e até em máquinas remotas, por isso, quando está a aceder por SSH a um servidor, pode usar a mesma abordagem.

`Super + Alt + Return` abre o Tmux num terminal novo. Na primeira vez, inicia uma sessão chamada Work. Fechar esse terminal não termina a sessão, e a mesma tecla de atalho leva-o diretamente de volta a ela.

A maioria das teclas de atalho do Tmux começa com a tecla de prefixo: prima `Ctrl + Space`, solte e depois prima a tecla seguinte. Portanto, `Ctrl + Space` e depois `s` mostra todas as suas sessões ativas.

O Omarchy inclui uma configuração do Tmux otimizada ergonomicamente, que tem muitas teclas de atalho para aprender, por isso tenha [a folha de consulta à mão](10-hotkeys.md#tmux) (`Super + Alt + K` mostra-a no ecrã).

## Funções de disposição do Tmux

Como o Tmux é programável, um único comando pode construir uma disposição completa. O Omarchy inclui quatro funções para disposições comuns de desenvolvimento. Execute-as dentro de uma sessão do Tmux. A lista resumida está em [funções da shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` inicia uma interface dividida em três partes, semelhante a um IDE, com o seu editor à esquerda, o [agente de IA](32-ai.md) que escolher à direita (como `c` para o opencode ou `cx` para o Claude ou `codex` para o OpenAI) e depois um terminal na parte inferior.

O editor é aquele para o qual `$EDITOR` aponta, por isso escolha primeiro o Neovim (ou outro editor de terminal) em _Setup > Defaults > Editor_. O Plain, a predefinição nas instalações novas, abre na sua própria janela em vez de no painel.

Então, `tdl c` iniciaria isto (ou apenas `ic`):

![O esquema tdl: editor à esquerda, um agente à direita e um terminal ao longo da parte inferior](images/tmux-tdl.webp)

Também pode iniciar um segundo agente com `tdl c cx` (opencode + claude) (ou apenas `icx`):

![O esquema tdl com dois agentes empilhados à direita](images/tmux-tdl2.webp)

Também existe o `tds`, que inicia uma grelha de quatro partes com o Neovim no canto superior esquerdo, um observador de diferenças em tempo real no canto superior direito, um terminal no canto inferior esquerdo e o opencode no canto inferior direito. Precisa do Hunk, disponível em _Install > CLI_, e do OpenCode, disponível em _Install > AI > CLI_.

Também pode iniciar esta configuração de disposição para cada subdiretório no diretório atual com `tdlm [agent]` e depois navegar com `Alt + 1/2/3/4/5/...`:

![O esquema tdlm com uma janela do Tmux por pasta de projeto](images/tmux-tdlm.webp)

Por fim, pode iniciar um enxame de agentes com `tsl [panes] [command]`. Assim, `tsl 4 c` dá-lhe uma grelha de quatro partes com agentes opencode:

![O esquema tsl com quatro agentes numa grelha](images/tmux-tsl.webp)
