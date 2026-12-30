# Terminal

Terminal on koht, kus sa käske sisestad, ja Omarchys kasutad sa seda palju. Uue avad klahvikombinatsiooniga `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) on Omarchy vaiketerminal. See on kiire, kergekaaluline ja ühildub isegi vanade arvutitega. See ei toeta aga loomulikke vahekaarte ega jaotusi.

Kui kasutad [Tmuxi](#tmux), ei pruugi see sind häirida, aga kui mitte, toetab Omarchy täielikult valikutena ka _Alacritty_, _Ghostty_ ja _Kitty_. Vali oma eelistus Omarchy menüüs _Paigalda > Terminal_ alt. `Super + Return` osutab automaatselt sellele terminalile, mille oled sel viisil paigaldanud, ja paigaldatud terminalide vahel saad vahetada _Seadistus > Vaikesätted > Terminal_ alt.

## Tmux

Tmux jagab ühe terminali paneelideks ja akendeks (ehk vahekaartideks) ning hoiab need pärast terminali sulgemist seansis edasi töötamas. See töötab samamoodi sõltumata sinu terminalist ja isegi kaughostides, nii et kui ühendud serveriga SSH kaudu, saad kasutada sama lähenemist.

`Super + Alt + Return` avab Tmuxi uues terminalis. Esimesel korral käivitab see seansi nimega Work. Selle terminali sulgemine seanssi ei lõpeta ja sama kiirklahv viib su otse sinna tagasi.

Enamik Tmuxi kiirklahve algab eesliiteklahviga: vajuta `Ctrl + Space`, lase lahti ja vajuta siis järgmist klahvi. Nii et `Ctrl + Space` ja seejärel `s` näitab kõiki sinu aktiivseid seansse.

Omarchyga on kaasas ergonoomiliselt optimeeritud Tmuxi konfiguratsioon, millel on palju kiirklahve õppida, nii et hoia [spikker käepärast](10-hotkeys.md#tmux) (`Super + Alt + K` näitab seda ekraanil).

## Tmuxi paigutusfunktsioonid

Kuna Tmux on programmeeritav, saab üks käsk ehitada terve paigutuse. Omarchyga on kaasas neli funktsiooni levinud arendajapaigutuste jaoks. Käivita need Tmuxi seansi sees. Lühike loend on [kestafunktsioonides](28-shell-functions.md#dev-layouts).

`tdl [agent]` käivitab kolmeks jaotatud IDE-laadse liidese, kus sinu redaktor on vasakul, sinu valitud [AI-agent](32-ai.md) on paremal (nagu `c` opencode jaoks või `cx` Claude jaoks või `codex` OpenAI jaoks) ja seejärel terminal all.

Redaktor on see, millele `$EDITOR` osutab, nii et vali esmalt _Seadistus > Vaikesätted > Editor_ alt Neovim (või mõni muu terminaliredaktor). Plain, uute paigalduste vaikesäte, avaneb paneeli asemel oma aknas.

Nii et `tdl c` käivitaks selle (või lihtsalt `ic`):

![Paigutus tdl: redaktor vasakul, agent paremal ja terminal allosas](images/tmux-tdl.webp)

Teise agendi saad käivitada ka käsuga `tdl c cx` (opencode + claude) (või lihtsalt `icx`):

![Paigutus tdl kahe paremal üksteise peale virnastatud agendiga](images/tmux-tdl2.webp)

On ka `tds`, mis käivitab neljaks jaotatud ruudu, kus Neovim on vasakul üleval, reaalajas diffi jälgija paremal üleval, terminal vasakul all ja opencode paremal all. See vajab Hunk rakendust _Paigalda > CLI_ alt ja OpenCode rakendust _Paigalda > AI > CLI_ alt.

Seda paigutuskonfiguratsiooni saad käivitada ka iga praeguse kataloogi alamkataloogi jaoks käsuga `tdlm [agent]` ja seejärel navigeerida klahvidega `Alt + 1/2/3/4/5/...`:

![Paigutus tdlm ühe tmuxi aknaga iga projektikataloogi jaoks](images/tmux-tdlm.webp)

Lõpuks saad käivitada agentide parve käsuga `tsl [panes] [command]`. Nii et `tsl 4 c` annab sulle neljaks jaotatud opencode-agentide ruudustiku:

![Paigutus tsl nelja agendiga ruudustikus](images/tmux-tsl.webp)
