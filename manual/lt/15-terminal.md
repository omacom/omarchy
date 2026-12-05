# Terminalas

[Foot](https://codeberg.org/dnkl/foot) yra numatytasis Omarchy terminalas. Jis greitas, lengvas ir suderinamas net su senais kompiuteriais. Tačiau jis nepalaiko natyvių kortelių ar padalijimų.

Jei naudojate Tmux, jums tai gali būti nesvarbu, bet jei ne, kaip parinktis taip pat visiškai palaikome _Alacritty_, _Ghostty_ ir _Kitty_. Pasirinkite pageidaujamą Omarchy meniu skiltyje _Install > Terminal_.

Naują terminalą paleidžiate naudodami `Super + Return`. (Šis susiejimas automatiškai nukreips į bet kurį terminalą, kurį įdiegėte per _Install > Terminal_, o tarp įdiegtų terminalų galite perjungti skiltyje _Setup > Defaults > Terminal_.)

## Tmux

Tmux suteikia nuoseklią, programuojamą sąsają sritims, langams (dar vadinamiems kortelėmis) ir atnaujinamoms sesijoms, nepriklausomai nuo jūsų terminalo. Jis netgi veikia nuotoliniuose kompiuteriuose, todėl kai per SSH jungiatės į serverį, galite naudoti tą patį metodą.

`Super + Alt + Return` atidaro Tmux šviežiame terminale. Pirmą kartą jis paleidžia sesiją pavadinimu Work; kadangi Tmux yra nuolatinis procesas, to terminalo uždarymas jos neužbaigia, o tas pats spartusis klavišas jus iš karto grąžina atgal į ją. Paspauskite `Ctrl + Space` (vadinamą prefix klavišu), tada `s`, kad pamatytumėte visas savo aktyvias sesijas.

Omarchy tiekiama su ergonomiškai optimizuota Tmux konfigūracija, kurioje yra daug klavišų susiejimų, kuriuos reikia išmokti, todėl laikykite [klavišų žinyną po ranka](07-hotkeys.md#tmux).

## Tmux išdėstymo funkcijos

Kadangi Tmux yra programuojamas, išdėstymams kurti galime naudoti funkcijas. Omarchy tiekiama su keturiomis skirtingomis funkcijomis įprastiems kūrėjų išdėstymams.

`tdl [agent]` paleidžia trijų dalių padalijimą turinčią, į IDE panašią sąsają su jūsų redaktoriumi kairėje, jūsų pasirinktu AI agentu dešinėje (pavyzdžiui, `c`, skirtą opencode, arba `cx`, skirtą Claude, arba `codex`, skirtą OpenAI), o tada terminalu apačioje. Redaktorius yra tas, į kurį nurodo `$EDITOR`, todėl pirmiausia skiltyje _Setup > Defaults > Editor_ pasirinkite Neovim (arba kitą terminalo redaktorių); Plain, numatytasis naujuose diegimuose, atsidaro savo lange, o ne srityje.

Taigi `tdl c` paleistų tai (arba tiesiog `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Taip pat galite paleisti antrą agentą su `tdl c cx` (opencode + claude) (arba tiesiog `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Taip pat yra `tds`, kuris paleidžia keturių dalių kvadratą su Neovim viršuje kairėje, tiesioginiu diff stebėtoju viršuje dešinėje, terminalu apačioje kairėje ir opencode apačioje dešinėje. Jam reikia Hunk iš _Install > CLI_ ir OpenCode iš _Install > AI > CLI_.

Šią išdėstymo konfigūraciją kiekvienam dabartinio katalogo pakatalogiui taip pat galite paleisti naudodami `tdlm [agent]`, tada naršyti naudodami `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Galiausiai agentų spiečių galite paleisti naudodami `tsl [panes] [command]`. Taigi `tsl 4 c` suteiks jums keturių dalių opencode agentų tinklelį:

 ![tmux-tsl](images/tmux-tsl.webp)
