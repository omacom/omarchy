# Terminal

[Foot](https://codeberg.org/dnkl/foot) és el terminal per defecte d'Omarchy. És ràpid, lleuger i compatible fins i tot amb ordinadors antics. Tanmateix, no admet pestanyes ni divisions natives.

Si utilitzes Tmux, potser no t'importa, però si no, també admetem plenament _Alacritty_, _Ghostty_ i _Kitty_ com a opcions. Tria la teva preferència a _Install > Terminal_ al menú d'Omarchy.

Inicies un terminal nou amb `Super + Return`. (Aquesta drecera apuntarà automàticament a qualsevol terminal que hagis instal·lat mitjançant _Install > Terminal_, i pots canviar entre els terminals instal·lats a _Setup > Defaults > Terminal_.)

## Tmux

Tmux proporciona una interfície consistent i programable per a panells, finestres (és a dir, pestanyes) i sessions que es poden reprendre independentment del teu terminal. Fins i tot funciona en amfitrions remots, de manera que, quan et connectes per SSH a un servidor, pots utilitzar el mateix enfocament.

`Super + Alt + Return` obre Tmux en un terminal nou. La primera vegada, inicia una sessió anomenada Work; com que Tmux és un procés persistent, tancar aquell terminal no l'acaba, i la mateixa tecla d'accés ràpid et torna a deixar just a dins. Prem `Ctrl + Space` (anomenada la tecla de prefix) i després `s` per veure totes les teves sessions actives.

Omarchy inclou una configuració de Tmux optimitzada ergonòmicament, que té moltes dreceres de teclat per aprendre, així que tingues [la guia ràpida a mà](07-hotkeys.md#tmux).

## Funcions de disposició de Tmux

Com que Tmux és programable, podem utilitzar funcions per crear disposicions. Omarchy inclou quatre funcions diferents per a disposicions habituals de desenvolupador.

`tdl [agent]` inicia una interfície dividida en tres parts semblant a un IDE amb el teu editor a l'esquerra, l'agent d'AI que hagis triat a la dreta (com `c` per a opencode o `cx` per a Claude o `codex` per a OpenAI) i, després, un terminal a la part inferior. L'editor és allò a què apunta `$EDITOR`, així que primer tria Neovim (o un altre editor de terminal) a _Setup > Defaults > Editor_; Plain, el predeterminat en les instal·lacions noves, s'obre en la seva pròpia finestra en lloc del panell.

Així, `tdl c` iniciaria això (o simplement `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

També pots iniciar un segon agent amb `tdl c cx` (opencode + claude) (o simplement `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

També hi ha `tds`, que inicia un quadrat de quatre parts amb Neovim a dalt a l'esquerra, un observador de diferències en directe a dalt a la dreta, un terminal a baix a l'esquerra i opencode a baix a la dreta. Necessita Hunk des de _Install > CLI_ i OpenCode des de _Install > AI > CLI_.

També pots iniciar aquesta configuració de disposició per a cada subdirectori del directori actual amb `tdlm [agent]`, i després navegar amb `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Finalment, pots iniciar un eixam d'agents amb `tsl [panes] [command]`. Així, `tsl 4 c` et donarà una quadrícula de quatre parts d'agents d'opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
