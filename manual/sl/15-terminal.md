# Terminal

[Foot](https://codeberg.org/dnkl/foot) je privzeti terminal za Omarchy. Je hiter, lahek in združljiv celo s starimi računalniki. Vendar ne podpira izvornih zavihkov ali razdelitev.

Če uporabljate Tmux, vas to morda ne bo motilo, če pa ga ne, kot možnosti povsem podpiramo tudi _Alacritty_, _Ghostty_ in _Kitty_. Svojo izbiro izberite pod _Install > Terminal_ v meniju Omarchy.

Nov terminal zaženete z `Super + Return`. (Ta bližnjica bo samodejno kazala na tisti Terminal, ki ste ga namestili prek _Install > Terminal_, med nameščenimi terminali pa lahko preklapljate pod _Setup > Defaults > Terminal_.)

## Tmux

Tmux ponuja dosleden, programirljiv vmesnik za podokna, okna (torej zavihke) in seje, ki jih lahko nadaljujete, ne glede na vaš terminal. Deluje celo na oddaljenih gostiteljih, tako da lahko ob povezavi prek SSH na strežnik uporabite enak pristop.

`Super + Alt + Return` odpre Tmux v novem terminalu. Prvič zažene sejo z imenom Work; ker je Tmux vztrajen proces, zapiranje tega terminala seje ne konča in ista bližnjica vas vrne naravnost nazaj vanjo. Pritisnite `Ctrl + Space` (imenovano predponska tipka) in nato `s`, da vidite vse svoje aktivne seje.

Omarchy je opremljen z ergonomsko optimizirano konfiguracijo za Tmux, ki ima veliko bližnjic na tipkovnici, ki se jih je treba naučiti, zato imejte [preglednico bližnjic pri roki](07-hotkeys.md#tmux).

## Funkcije za razporeditev v Tmuxu

Ker je Tmux programirljiv, lahko s funkcijami ustvarjamo razporeditve. Omarchy je opremljen s štirimi različnimi funkcijami za običajne razvijalske razporeditve.

`tdl [agent]` zažene trojno razdeljen vmesnik, podoben IDE, z urejevalnikom na levi, izbranim agentom AI na desni (kot je `c` za opencode ali `cx` za Claude ali `codex` za OpenAI) in nato terminalom na dnu. Urejevalnik je tisti, na katerega kaže `$EDITOR`, zato najprej pod _Setup > Defaults > Editor_ izberite Neovim (ali drug terminalski urejevalnik); Plain, ki je privzet pri novih namestitvah, se odpre v lastnem oknu namesto v podoknu.

Torej bi `tdl c` zagnal to (ali preprosto `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Z `tdl c cx` (opencode + claude) lahko zaženete tudi drugega agenta (ali preprosto `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Obstaja tudi `tds`, ki zažene štiridelni kvadrat z Neovimom zgoraj levo, sprotnim pregledovalnikom razlik zgoraj desno, terminalom spodaj levo in opencode spodaj desno. Potrebuje Hunk iz _Install > CLI_ in OpenCode iz _Install > AI > CLI_.

To konfiguracijo razporeditve lahko zaženete tudi za vsak podimenik v trenutnem imeniku z `tdlm [agent]`, nato pa se pomikate z `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Na koncu lahko z `tsl [panes] [command]` zaženete roj agentov. Torej vam bo `tsl 4 c` dal štiridelno mrežo agentov opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
