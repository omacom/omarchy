# Terminal

[Foot](https://codeberg.org/dnkl/foot) é o terminal predefinido do Omarchy. É rápido, leve e compatível até com computadores antigos. Não suporta, no entanto, separadores nem divisões nativos.

Se usas o Tmux, talvez não te importes, mas se não usares, também suportamos totalmente o _Alacritty_, o _Ghostty_ e o _Kitty_ como opções. Escolhe a tua preferência em _Install > Terminal_ no menu do Omarchy.

Abres um novo terminal com `Super + Return`. (Esta combinação aponta automaticamente para o Terminal que tiveres instalado através de _Install > Terminal_, e podes alternar entre os terminais instalados em _Setup > Defaults > Terminal_.)

## Tmux

O Tmux oferece uma interface consistente e programável para painéis, janelas (também conhecidas como separadores) e sessões que podes retomar, independentemente do teu terminal. Funciona até em máquinas remotas, por isso, quando estás a aceder a um servidor por SSH, podes usar a mesma abordagem.

`Super + Alt + Return` abre o Tmux num terminal novo. Na primeira vez, inicia uma sessão chamada Work; como o Tmux é um processo persistente, fechar esse terminal não a termina, e a mesma tecla de atalho leva-te diretamente de volta para lá. Carrega em `Ctrl + Space` (a chamada tecla de prefixo) e depois em `s` para veres todas as tuas sessões ativas.

O Omarchy inclui uma configuração do Tmux otimizada em termos de ergonomia, com muitas combinações de teclas para aprender, por isso mantém [a folha de consulta à mão](07-hotkeys.md#tmux).

## Funções de disposição do Tmux

Como o Tmux é programável, podemos usar funções para criar disposições. O Omarchy inclui quatro funções diferentes para disposições comuns de desenvolvimento.

`tdl [agent]` inicia uma interface dividida em três, ao estilo de um IDE, com o teu editor à esquerda, o agente de IA que escolheres à direita (como `c` para o opencode ou `cx` para o Claude ou `codex` para o OpenAI) e depois um terminal em baixo. O editor é aquele para que `$EDITOR` aponta, por isso escolhe primeiro o Neovim (ou outro editor de terminal) em _Setup > Defaults > Editor_; o Plain, a predefinição nas instalações novas, abre na sua própria janela em vez de no painel.

Portanto, `tdl c` iniciaria isto (ou apenas `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Também podes iniciar um segundo agente com `tdl c cx` (opencode + claude) (ou apenas `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Também existe o `tds`, que inicia uma grelha de quatro painéis com o Neovim no canto superior esquerdo, um observador de diff em direto no canto superior direito, um terminal no canto inferior esquerdo e o opencode no canto inferior direito. Precisa do Hunk de _Install > CLI_ e do OpenCode de _Install > AI > CLI_.

Também podes iniciar esta configuração de disposição para cada subdiretório no diretório atual com `tdlm [agent]` e depois navegar com `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Por fim, podes iniciar um enxame de agentes com `tsl [panes] [command]`. Assim, `tsl 4 c` dá-te uma grelha de quatro painéis de agentes opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
