# Terminál

[Foot](https://codeberg.org/dnkl/foot) je výchozí terminál pro Omarchy. Je rychlý, lehký a kompatibilní i se starými počítači. Nepodporuje však nativní karty ani rozdělení.

Pokud používáte Tmux, možná vám to vadit nebude, ale pokud ne, jako možnosti plně podporujeme také _Alacritty_, _Ghostty_ a _Kitty_. Tu, kterou preferujete, si vyberte v nabídce Omarchy pod _Install > Terminal_.

Nový terminál spustíte pomocí `Super + Return`. (Tato zkratka bude automaticky odkazovat na terminál, který jste nainstalovali přes _Install > Terminal_, a mezi nainstalovanými terminály můžete přepínat pod _Setup > Defaults > Terminal_.)

## Tmux

Tmux poskytuje konzistentní, programovatelné rozhraní pro panely, okna (tedy karty) a obnovitelné relace bez ohledu na váš terminál. Funguje dokonce i na vzdálených hostitelích, takže když se přes SSH připojujete na server, můžete používat stejný přístup.

`Super + Alt + Return` otevře Tmux v novém terminálu. Poprvé spustí relaci nazvanou Work; protože Tmux je trvalý proces, zavření tohoto terminálu ji neukončí a stejná klávesová zkratka vás do ní hned vrátí zpět. Stiskněte `Ctrl + Space` (nazývané prefix key) a poté `s`, abyste viděli všechny své aktivní relace.

Omarchy se dodává s ergonomicky optimalizovanou konfigurací Tmuxu, která má spoustu klávesových zkratek k naučení, takže mějte [tahák po ruce](07-hotkeys.md#tmux).

## Funkce pro rozložení v Tmuxu

Protože je Tmux programovatelný, můžeme pomocí funkcí vytvářet rozložení. Omarchy dodává čtyři různé funkce pro běžná vývojářská rozložení.

`tdl [agent]` spustí trojdílné rozdělené rozhraní podobné IDE s editorem vlevo, vybraným AI agentem vpravo (například `c` pro opencode nebo `cx` pro Claude nebo `codex` pro OpenAI) a poté terminálem dole. Editor je to, na co ukazuje `$EDITOR`, takže si nejprve pod _Setup > Defaults > Editor_ vyberte Neovim (nebo jiný terminálový editor); Plain, výchozí na nových instalacích, se otevírá ve vlastním okně místo v panelu.

Takže `tdl c` spustí toto (nebo stačí `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Druhého agenta můžete spustit také pomocí `tdl c cx` (opencode + claude) (nebo stačí `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

K dispozici je také `tds`, které spustí čtvercové rozložení na čtyři části s Neovimem vlevo nahoře, živým sledováním diffu vpravo nahoře, terminálem vlevo dole a opencode vpravo dole. Vyžaduje Hunk z _Install > CLI_ a OpenCode z _Install > AI > CLI_.

Tuto konfiguraci rozložení můžete spustit také pro každý podadresář v aktuálním adresáři pomocí `tdlm [agent]` a poté se pohybovat pomocí `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Nakonec můžete pomocí `tsl [panes] [command]` spustit roj agentů. Takže `tsl 4 c` vám dá mřížku čtyř agentů opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
