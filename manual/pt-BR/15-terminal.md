# Terminal

[Foot](https://codeberg.org/dnkl/foot) é o terminal padrão do Omarchy. Ele é rápido, leve e compatível até com computadores antigos. Ele não oferece, no entanto, suporte nativo a abas ou divisões.

Se você usa Tmux, talvez não se importe, mas, se não usa, também oferecemos suporte completo a _Alacritty_, _Ghostty_ e _Kitty_ como opções. Escolha o seu preferido em _Install > Terminal_ no menu do Omarchy.

Você abre um novo terminal com `Super + Return`. (Esse atalho apontará automaticamente para qualquer Terminal que você tenha instalado via _Install > Terminal_, e você pode alternar entre os terminais instalados em _Setup > Defaults > Terminal_.)

## Tmux

O Tmux oferece uma interface consistente e programável para painéis, janelas (também conhecidas como abas) e sessões retomáveis, independentemente do seu terminal. Ele funciona até em hosts remotos, então, quando você está acessando um servidor via SSH, pode usar a mesma abordagem.

`Super + Alt + Return` abre o Tmux em um novo terminal. Na primeira vez, ele inicia uma sessão chamada Work; como o Tmux é um processo persistente, fechar esse terminal não a encerra, e o mesmo atalho leva você direto de volta para ela. Pressione `Ctrl + Space` (a chamada tecla de prefixo) e depois `s` para ver todas as suas sessões ativas.

O Omarchy vem com uma configuração do Tmux otimizada ergonomicamente, que tem muitos atalhos de teclado para aprender, então mantenha [a folha de consulta à mão](07-hotkeys.md#tmux).

## Funções de layout do Tmux

Como o Tmux é programável, podemos usar funções para criar layouts. O Omarchy vem com quatro funções diferentes para layouts comuns de desenvolvedor.

`tdl [agent]` inicia uma interface dividida em três partes, parecida com uma IDE, com seu editor à esquerda, o agente de IA escolhido à direita (como `c` para opencode ou `cx` para Claude ou `codex` para OpenAI) e, depois, um terminal na parte inferior. O editor é aquele para o qual `$EDITOR` aponta, então escolha primeiro o Neovim (ou outro editor de terminal) em _Setup > Defaults > Editor_; o Plain, que é o padrão em instalações novas, abre em sua própria janela em vez do painel.

Então `tdl c` iniciaria isto (ou apenas `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Você também pode iniciar um segundo agente com `tdl c cx` (opencode + claude) (ou apenas `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Também existe o `tds`, que inicia uma divisão em quatro quadrantes com o Neovim no canto superior esquerdo, um observador de diff ao vivo no canto superior direito, um terminal no canto inferior esquerdo e o opencode no canto inferior direito. Ele precisa do Hunk, em _Install > CLI_, e do OpenCode, em _Install > AI > CLI_.

Você também pode iniciar essa configuração de layout para cada subdiretório do diretório atual usando `tdlm [agent]` e, depois, navegar usando `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Por fim, você pode iniciar um enxame de agentes usando `tsl [panes] [command]`. Então `tsl 4 c` dará a você uma grade dividida em quatro com agentes opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
