# Terminaal

[Foot](https://codeberg.org/dnkl/foot) on Omarchy vaiketerminal. See on kiire, kerge ja töötab isegi vanadel arvutitel. See ei toeta aga algupäraseid vahekaarte ega jaotusi.

Kui kasutad Tmuxi, ei pruugi see sind häirida, aga kui mitte, siis on valikutena täielikult toetatud ka _Alacritty_, _Ghostty_ ja _Kitty_. Vali oma eelistus Omarchy menüüs _Install > Terminal_ alt.

Uue terminali avad klahvikombinatsiooniga `Super + Return`. (See sidumine viitab automaatselt sellele terminalile, mille oled paigaldanud _Install > Terminal_ kaudu, ning paigaldatud terminalide vahel saad vahetada _Setup > Defaults > Terminal_ alt.)

## Tmux

Tmux pakub ühtset, programmeeritavat liidest paanide, akende (ehk vahekaartide) ja taastatavate seansside jaoks, sõltumata sinu terminalist. See töötab isegi kaughostides, nii et kui SSH-d serverisse, saad kasutada sama lähenemist.

`Super + Alt + Return` avab Tmuxi uues terminalis. Esimesel korral käivitab see seansi nimega Work; kuna Tmux on püsiv protsess, ei lõpeta selle terminali sulgemine seanssi ja sama kiirklahv viib su otse sinna tagasi. Kõigi aktiivsete seansside nägemiseks vajuta `Ctrl + Space` (seda nimetatakse eesliiteklahviks) ja seejärel `s`.

Omarchyga on kaasas ergonoomiliselt optimeeritud Tmuxi konfiguratsioon, milles on palju klahvikombinatsioone õppida, nii et hoia [spikker käepärast](07-hotkeys.md#tmux).

## Tmuxi paigutusfunktsioonid

Kuna Tmux on programmeeritav, saame paigutuste loomiseks kasutada funktsioone. Omarchyga on kaasas neli erinevat funktsiooni levinud arendajapaigutuste jaoks.

`tdl [agent]` käivitab kolmeks jaotatud IDE-laadse liidese, kus sinu redaktor on vasakul, sinu valitud AI-agent paremal (näiteks `c` opencode'i, `cx` Claude'i või `codex` OpenAI jaoks) ja seejärel terminal all. Redaktor on see, millele `$EDITOR` viitab, nii et vali esmalt _Setup > Defaults > Editor_ alt Neovim (või mõni muu terminaliredaktor); Plain, uute paigalduste vaikeseade, avaneb paani asemel oma aknas.

Nii käivitab `tdl c` selle (või lihtsalt `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Teise agendi saad käivitada ka käsuga `tdl c cx` (opencode + claude) (või lihtsalt `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

On olemas ka `tds`, mis käivitab neljaks jaotatud ruudu, kus Neovim on üleval vasakul, reaalajas diff-jälgija üleval paremal, terminal all vasakul ja opencode all paremal. See vajab Hunki _Install > CLI_ alt ja OpenCode'i _Install > AI > CLI_ alt.

Selle paigutuskonfiguratsiooni saad käivitada ka iga praeguses kataloogis oleva alamkataloogi jaoks käsuga `tdlm [agent]`, seejärel navigeeri klahvikombinatsiooniga `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Lõpuks saad käivitada agentide parve käsuga `tsl [panes] [command]`. Nii annab `tsl 4 c` sulle neljaks jaotatud ruudustiku opencode'i agentidest:

 ![tmux-tsl](images/tmux-tsl.webp)
