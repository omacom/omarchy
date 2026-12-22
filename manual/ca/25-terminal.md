# Terminal

El terminal és on escriviu les ordres, i a Omarchy l'utilitzareu molt. En obriu un de nou amb `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) és el terminal per defecte d'Omarchy. És ràpid, lleuger i compatible fins i tot amb ordinadors antics. Tanmateix, no admet pestanyes ni divisions de manera nativa.

Si feu servir [Tmux](#tmux), potser no us importarà, però si no, Omarchy també admet completament _Alacritty_, _Ghostty_ i _Kitty_ com a opcions. Trieu la vostra preferència a _Install > Terminal_ al menú d'Omarchy. `Super + Return` apuntarà automàticament al terminal que hàgiu instal·lat d'aquesta manera, i podeu canviar entre els terminals instal·lats a _Setup > Defaults > Terminal_.

## Tmux

Tmux divideix un terminal en panells i finestres (és a dir, pestanyes), i els manté en funcionament en una sessió després que tanqueu el terminal. Funciona igual independentment del vostre terminal, i fins i tot en amfitrions remots, de manera que quan us connecteu per SSH a un servidor, podeu fer servir el mateix enfocament.

`Super + Alt + Return` obre Tmux en un terminal nou. La primera vegada, inicia una sessió anomenada Work. Tancar aquest terminal no acaba la sessió, i la mateixa drecera us hi torna a deixar a dins.

La majoria de dreceres de Tmux comencen amb la tecla de prefix: premeu `Ctrl + Space`, deixeu-la anar i després premeu la tecla següent. Així, `Ctrl + Space` i després `s` mostra totes les vostres sessions actives.

Omarchy inclou una configuració de Tmux optimitzada ergonòmicament, que té moltes dreceres per aprendre, així que tingueu [el full de referència ràpida a mà](10-hotkeys.md#tmux) (`Super + Alt + K` el mostra a la pantalla).

## Funcions de disposició de Tmux

Com que Tmux és programable, una sola ordre pot construir tota una disposició. Omarchy inclou quatre funcions per a disposicions habituals de desenvolupador. Executeu-les dins d'una sessió de Tmux. La llista curta és a [funcions de l'intèrpret d'ordres](28-shell-functions.md#dev-layouts).

`tdl [agent]` inicia una interfície dividida en tres parts, semblant a un IDE, amb el vostre editor a l'esquerra, l'[agent d'IA](32-ai.md) que trieu a la dreta (com `c` per a opencode o `cx` per a Claude o `codex` per a OpenAI), i després un terminal a la part inferior.

L'editor és allò a què apunta `$EDITOR`, així que primer trieu Neovim (o un altre editor de terminal) a _Setup > Defaults > Editor_. Plain, el valor per defecte en les instal·lacions noves, s'obre en la seva pròpia finestra en lloc del panell.

Així, `tdl c` iniciaria això (o simplement `ic`):

![La disposició tdl: l'editor a l'esquerra, un agent a la dreta i un terminal a tota la part inferior](images/tmux-tdl.webp)

També podeu iniciar un segon agent amb `tdl c cx` (opencode + claude) (o simplement `icx`):

![La disposició tdl amb dos agents apilats a la dreta](images/tmux-tdl2.webp)

També hi ha `tds`, que inicia un quadrat de quatre parts amb Neovim a dalt a l'esquerra, un observador de diferències en directe a dalt a la dreta, un terminal a baix a l'esquerra i opencode a baix a la dreta. Necessita Hunk de _Install > CLI_ i OpenCode de _Install > AI > CLI_.

També podeu iniciar aquesta configuració de disposició per a cada subdirectori del directori actual amb `tdlm [agent]`, i després navegar-hi amb `Alt + 1/2/3/4/5/...`:

![La disposició tdlm amb una finestra de tmux per carpeta de projecte](images/tmux-tdlm.webp)

Finalment, podeu iniciar un eixam d'agents amb `tsl [panes] [command]`. Així, `tsl 4 c` us donarà una quadrícula de quatre agents d'opencode:

![La disposició tsl amb quatre agents en una quadrícula](images/tmux-tsl.webp)
