# Terminál

Terminál je místo, kde píšete příkazy, a v Omarchy ho budete používat hodně. Nový otevřete pomocí `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) je výchozí terminál pro Omarchy. Je rychlý, lehký a kompatibilní i se starými počítači. Nepodporuje však nativní karty ani rozdělení.

Pokud používáte [Tmux](#tmux), možná vám to vadit nebude, ale pokud ne, Omarchy plně podporuje jako možnosti také _Alacritty_, _Ghostty_ a _Kitty_. Svou preferenci si vyberete pod _Install > Terminal_ v menu Omarchy. `Super + Return` bude automaticky ukazovat na terminál, který si tímto způsobem nainstalujete, a mezi nainstalovanými terminály můžete přepínat pod _Setup > Defaults > Terminal_.

## Tmux

Tmux rozdělí jeden terminál na panely a okna (tedy karty) a nechá je běžet v relaci i po zavření terminálu. Funguje stejně bez ohledu na váš terminál, a dokonce i na vzdálených hostitelích, takže když se přes SSH připojujete na server, můžete použít stejný přístup.

`Super + Alt + Return` otevře Tmux v novém terminálu. Poprvé spustí relaci s názvem Work. Zavření tohoto terminálu relaci neukončí a stejná klávesová zkratka vás do ní hned vrátí zpět.

Většina klávesových zkratek Tmuxu začíná prefixovou klávesou: stiskněte `Ctrl + Space`, pusťte ji a poté stiskněte další klávesu. Takže `Ctrl + Space` a poté `s` zobrazí všechny vaše aktivní relace.

Omarchy dodává ergonomicky optimalizovanou konfiguraci Tmuxu, která má spoustu klávesových zkratek k naučení, takže mějte [přehled zkratek po ruce](10-hotkeys.md#tmux) (`Super + Alt + K` ho zobrazí na obrazovce).

## Funkce pro rozložení v Tmuxu

Protože je Tmux programovatelný, jediný příkaz může vytvořit celé rozložení. Omarchy dodává čtyři funkce pro běžná vývojářská rozložení. Spouštějte je uvnitř relace Tmuxu. Krátký seznam je ve [funkcích shellu](28-shell-functions.md#dev-layouts).

`tdl [agent]` spustí rozdělení na tři části v podobě IDE s vaším editorem vlevo, vybraným [AI agentem](32-ai.md) vpravo (jako `c` pro opencode nebo `cx` pro Claude nebo `codex` pro OpenAI) a poté terminálem dole.

Editor je to, na co ukazuje `$EDITOR`, takže si nejprve pod _Setup > Defaults > Editor_ vyberte Neovim (nebo jiný terminálový editor). Plain, výchozí na nových instalacích, se otevírá ve vlastním okně místo v panelu.

Takže `tdl c` spustí toto (nebo prostě `ic`):

![Rozložení tdl: editor vlevo, agent vpravo a terminál podél spodní části](images/tmux-tdl.webp)

Můžete také spustit druhého agenta pomocí `tdl c cx` (opencode + claude) (nebo prostě `icx`):

![Rozložení tdl se dvěma agenty nad sebou vpravo](images/tmux-tdl2.webp)

Je tu také `tds`, které spustí čtvercové rozdělení na čtyři části s Neovimem nahoře vlevo, živým sledovačem diffu nahoře vpravo, terminálem dole vlevo a opencode dole vpravo. Potřebuje Hunk z _Install > CLI_ a OpenCode z _Install > AI > CLI_.

Tuto konfiguraci rozložení můžete také spustit pro každý podadresář v aktuálním adresáři pomocí `tdlm [agent]` a poté se pohybovat pomocí `Alt + 1/2/3/4/5/...`:

![Rozložení tdlm s jedním oknem tmux pro každou složku projektu](images/tmux-tdlm.webp)

Nakonec můžete spustit roj agentů pomocí `tsl [panes] [command]`. Takže `tsl 4 c` vám dá mřížku čtyř agentů opencode:

![Rozložení tsl se čtyřmi agenty v mřížce](images/tmux-tsl.webp)
