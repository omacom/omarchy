# Terminalas

Terminalas yra vieta, kurioje vedate komandas, o naudodami Omarchy jį naudosite išties daug. Naują terminalą paleidžiate paspausdami `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) yra numatytasis Omarchy terminalas. Jis greitas, lengvas ir suderinamas net su senais kompiuteriais. Tačiau jis neturi savųjų skirtukų ar padalijimų.

Jei naudojate [Tmux](#tmux), jums galbūt tai nesvarbu, tačiau jei ne, Omarchy taip pat visiškai palaiko _Alacritty_, _Ghostty_ ir _Kitty_ kaip pasirenkamas alternatyvas. Norimą terminalą pasirinkite Omarchy meniu punkte _Install > Terminal_. `Super + Return` automatiškai paleis tą terminalą, kurį taip įdiegėte, o tarp įdiegtų terminalų galite perjungti punkte _Setup > Defaults > Terminal_.

## Tmux

Tmux padalija vieną terminalą į sritis ir langus (t. y. skirtukus) ir palieka juos veikiančius sesijoje, net kai uždarote terminalą. Jis veikia vienodai nepriklausomai nuo jūsų terminalo ir net nuotoliniuose kompiuteriuose, todėl prisijungę prie serverio per SSH galite naudoti tą patį būdą.

`Super + Alt + Return` atidaro Tmux naujame terminale. Pirmą kartą jis paleidžia sesiją pavadinimu Work. Uždarius tą terminalą, sesija nenutrūksta, o tas pats spartusis klavišas jus iš karto į ją grąžina.

Dauguma Tmux sparčiųjų klavišų prasideda priešdėlio klavišu: paspauskite `Ctrl + Space`, atleiskite, tada paspauskite kitą klavišą. Pavyzdžiui, `Ctrl + Space`, o paskui `s` rodo visas aktyvias sesijas.

Omarchy pateikiama su ergonomiškai optimizuota Tmux konfigūracija, kurioje yra daug sparčiųjų klavišų, kuriuos reikia išmokti, todėl turėkite po ranka [atmintinę](10-hotkeys.md#tmux) (`Super + Alt + K` parodo ją ekrane).

## Tmux išdėstymo funkcijos

Kadangi Tmux galima programuoti, viena komanda gali sukurti visą išdėstymą. Omarchy pateikia keturias funkcijas įprastiems kūrėjų išdėstymams. Paleiskite jas Tmux sesijoje. Trumpas sąrašas pateikiamas [apvalkalo funkcijose](28-shell-functions.md#dev-layouts).

`tdl [agent]` paleidžia į IDE panašią sąsają, padalytą į tris dalis: jūsų redaktorių kairėje, pasirinktą [AI agentą](32-ai.md) dešinėje (pavyzdžiui, `c` reiškia opencode, `cx` – Claude, o `codex` – OpenAI), ir terminalą apačioje.

Redaktorius yra tas, į kurį nurodo `$EDITOR`, todėl pirmiausia punkte _Setup > Defaults > Editor_ pasirinkite Neovim (arba kitą terminalo redaktorių). Plain, numatytasis naujose instaliacijose, atsidaro atskirame lange, o ne srityje.

Taigi `tdl c` paleistų šį išdėstymą (arba tiesiog `ic`):

![tdl išdėstymas: redaktorius kairėje, agentas dešinėje ir terminalas apačioje](images/tmux-tdl.webp)

Taip pat galite paleisti antrą agentą naudodami `tdl c cx` (opencode + claude) (arba tiesiog `icx`):

![tdl išdėstymas su dviem agentais, išdėstytais vienas virš kito dešinėje](images/tmux-tdl2.webp)

Taip pat yra `tds`, kuri paleidžia kvadratinį keturių dalių išdėstymą: Neovim viršuje kairėje, tiesioginę skirtumų stebėjimo priemonę viršuje dešinėje, terminalą apačioje kairėje ir opencode apačioje dešinėje. Jai reikia Hunk iš _Install > CLI_ ir OpenCode iš _Install > AI > CLI_.

Taip pat galite paleisti šią išdėstymo konfigūraciją kiekvienam dabartinio katalogo pakatalogiui naudodami `tdlm [agent]`, o paskui naršyti paspausdami `Alt + 1/2/3/4/5/...`:

![tdlm išdėstymas su vienu tmux langu kiekvienam projekto aplankui](images/tmux-tdlm.webp)

Galiausiai, naudodami `tsl [panes] [command]` galite paleisti visą agentų spiečių. Pavyzdžiui, `tsl 4 c` sukurs keturių dalių tinklelį su opencode agentais:

![tsl išdėstymas su keturiais agentais tinklelyje](images/tmux-tsl.webp)
