# Terminál

[Foot](https://codeberg.org/dnkl/foot) je predvolený terminál pre Omarchy. Je rýchly, nenáročný a kompatibilný aj so starými počítačmi. Nepodporuje však natívne karty ani rozdelenia.

Ak používate Tmux, možno vám to nevadí, ale ak nie, plne podporujeme ako možnosti aj _Alacritty_, _Ghostty_ a _Kitty_. Vyberte si, čo vám vyhovuje, v časti _Install > Terminal_ v menu Omarchy.

Nový terminál spustíte pomocou `Super + Return`. (Táto skratka automaticky ukazuje na ktorýkoľvek terminál, ktorý ste si nainštalovali cez _Install > Terminal_, a medzi nainštalovanými terminálmi môžete prepínať v časti _Setup > Defaults > Terminal_.)

## Tmux

Tmux poskytuje konzistentné, programovateľné rozhranie pre panely, okná (teda karty) a obnoviteľné relácie bez ohľadu na váš terminál. Funguje dokonca aj na vzdialených hostiteľoch, takže keď sa cez SSH pripájate na server, môžete použiť rovnaký prístup.

`Super + Alt + Return` otvorí Tmux v novom termináli. Prvýkrát spustí reláciu s názvom Work; keďže Tmux je perzistentný proces, zatvorenie toho terminálu ju neukončí a tá istá skratka vás do nej hneď vráti. Stlačte `Ctrl + Space` (nazýva sa prefixový kláves) a potom `s`, aby ste videli všetky svoje aktívne relácie.

Omarchy sa dodáva s ergonomicky optimalizovanou konfiguráciou Tmuxu, ktorá má veľa klávesových skratiek, ktoré sa treba naučiť, takže majte [prehľad skratiek poruke](07-hotkeys.md#tmux).

## Funkcie rozloženia Tmuxu

Keďže Tmux je programovateľný, môžeme pomocou funkcií vytvárať rozloženia. Omarchy sa dodáva so štyrmi rôznymi funkciami pre bežné vývojárske rozloženia.

`tdl [agent]` spustí trojdielne rozdelené rozhranie podobné IDE s vaším editorom vľavo, vami zvoleným AI agentom vpravo (napríklad `c` pre opencode alebo `cx` pre Claude alebo `codex` pre OpenAI) a potom terminálom dole. Editor je to, na čo ukazuje `$EDITOR`, takže si najprv v časti _Setup > Defaults > Editor_ vyberte Neovim (alebo iný terminálový editor); Plain, predvolený pri nových inštaláciách, sa otvára vo vlastnom okne namiesto panela.

Takže `tdl c` by spustilo toto (alebo jednoducho `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Môžete spustiť aj druhého agenta pomocou `tdl c cx` (opencode + claude) (alebo jednoducho `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

K dispozícii je aj `tds`, ktoré spustí štvorité štvorcové rozloženie s Neovimom vľavo hore, živým sledovačom diffov vpravo hore, terminálom vľavo dole a opencode vpravo dole. Vyžaduje Hunk z _Install > CLI_ a OpenCode z _Install > AI > CLI_.

Túto konfiguráciu rozloženia môžete spustiť aj pre každý podadresár v aktuálnom adresári pomocou `tdlm [agent]` a potom sa pohybovať pomocou `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Nakoniec môžete spustiť roj agentov pomocou `tsl [panes] [command]`. Takže `tsl 4 c` vám dá štvoritú mriežku agentov opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
