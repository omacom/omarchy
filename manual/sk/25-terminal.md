# Terminál

Terminál je miesto, kde píšete príkazy, a v Omarchy ho budete používať veľa. Nový spustíte pomocou `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) je predvolený terminál pre Omarchy. Je rýchly, nenáročný a kompatibilný aj so starými počítačmi. Nepodporuje však natívne karty ani rozdelenia.

Ak používate [Tmux](#tmux), možno vám to nebude prekážať, ale ak nie, Omarchy plne podporuje aj _Alacritty_, _Ghostty_ a _Kitty_ ako možnosti. Svoju voľbu si vyberte v ponuke Omarchy v časti _Install > Terminal_. `Super + Return` bude automaticky ukazovať na ktorýkoľvek terminál, ktorý ste si takto nainštalovali, a medzi nainštalovanými terminálmi môžete prepínať v časti _Setup > Defaults > Terminal_.

## Tmux

Tmux rozdelí jeden terminál na panely a okná (tzv. karty) a po zatvorení terminálu ich nechá naďalej bežať v relácii. Funguje rovnako bez ohľadu na váš terminál, a dokonca aj na vzdialených hostiteľoch, takže keď sa cez SSH pripájate na server, môžete použiť rovnaký postup.

`Super + Alt + Return` otvorí Tmux v čerstvom termináli. Prvýkrát spustí reláciu s názvom Work. Zatvorenie toho terminálu reláciu neukončí a tá istá klávesová skratka vás do nej hneď vráti naspäť.

Väčšina klávesových skratiek Tmux sa začína prefixovým klávesom: stlačte `Ctrl + Space`, pustite ho a potom stlačte ďalší kláves. Takže `Ctrl + Space` a potom `s` zobrazí všetky vaše aktívne relácie.

Omarchy sa dodáva s ergonomicky optimalizovanou konfiguráciou Tmux, ktorá má veľa klávesových skratiek na naučenie, takže majte [prehľad skratiek poruke](10-hotkeys.md#tmux) (`Super + Alt + K` ho zobrazí na obrazovke).

## Funkcie rozloženia Tmux

Keďže Tmux je programovateľný, jeden príkaz dokáže vytvoriť celé rozloženie. Omarchy sa dodáva so štyrmi funkciami pre bežné vývojárske rozloženia. Spúšťajte ich vnútri relácie Tmux. Krátky zoznam je vo [funkciách shellu](28-shell-functions.md#dev-layouts).

`tdl [agent]` spustí rozhranie podobné IDE rozdelené na tri časti, s vaším editorom vľavo, vami zvoleným [AI agentom](32-ai.md) vpravo (napríklad `c` pre opencode alebo `cx` pre Claude alebo `codex` pre OpenAI) a potom s terminálom dole.

Editor je to, na čo ukazuje `$EDITOR`, takže si najprv v časti _Setup > Defaults > Editor_ vyberte Neovim (alebo iný terminálový editor). Plain, predvolený pri nových inštaláciách, sa otvára vo vlastnom okne namiesto panela.

Takže `tdl c` by spustilo toto (alebo jednoducho `ic`):

![Rozloženie tdl: editor vľavo, agent vpravo a terminál pozdĺž dolnej časti](images/tmux-tdl.webp)

Druhého agenta môžete spustiť aj pomocou `tdl c cx` (opencode + claude) (alebo jednoducho `icx`):

![Rozloženie tdl s dvoma agentmi naskladanými vpravo](images/tmux-tdl2.webp)

Existuje aj `tds`, ktoré spustí štvorcové rozloženie rozdelené na štyri časti s Neovim vľavo hore, živým sledovačom rozdielov vpravo hore, terminálom vľavo dole a opencode vpravo dole. Potrebuje Hunk z _Install > CLI_ a OpenCode z _Install > AI > CLI_.

Túto konfiguráciu rozloženia môžete pomocou `tdlm [agent]` spustiť aj pre každý podadresár v aktuálnom adresári a potom sa pohybovať pomocou `Alt + 1/2/3/4/5/...`:

![Rozloženie tdlm s jedným oknom tmux pre každý priečinok projektu](images/tmux-tdlm.webp)

Nakoniec môžete pomocou `tsl [panes] [command]` spustiť roj agentov. Takže `tsl 4 c` vám dá mriežku rozdelenú na štyri časti s agentmi opencode:

![Rozloženie tsl so štyrmi agentmi v mriežke](images/tmux-tsl.webp)
