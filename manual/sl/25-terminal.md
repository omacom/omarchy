# Terminal

Terminal je kraj, kjer vnašate ukaze, in v Omarchy ga boste uporabljali veliko. Novega zaženete z `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) je privzeti terminal za Omarchy. Je hiter, lahek in združljiv celo s starimi računalniki. Vendar ne podpira izvornih zavihkov ali razdelitev.

Če uporabljate [Tmux](#tmux), vas to morda ne moti, če pa ga ne, Omarchy v celoti podpira tudi _Alacritty_, _Ghostty_ in _Kitty_ kot možnosti. Svojo izbiro izberite pod _Install > Terminal_ v meniju Omarchy. `Super + Return` bo samodejno kazal na tisti terminal, ki ste ga namestili na ta način, med nameščenimi terminali pa lahko preklapljate pod _Setup > Defaults > Terminal_.

## Tmux

Tmux razdeli en terminal na podokna in okna (tj. zavihke) in jih ohranja zagnane v seji, tudi ko zaprete terminal. Deluje enako ne glede na vaš terminal in celo na oddaljenih gostiteljih, tako da lahko, ko se prek SSH povezujete na strežnik, uporabite enak pristop.

`Super + Alt + Return` odpre Tmux v novem terminalu. Prvič zažene sejo z imenom Work. Zapiranje tega terminala seje ne konča, ista bližnjica pa vas vrne naravnost nazaj vanjo.

Večina bližnjic v Tmuxu se začne s predponsko tipko: pritisnite `Ctrl + Space`, spustite, nato pritisnite naslednjo tipko. Tako `Ctrl + Space` in nato `s` prikaže vse vaše aktivne seje.

Omarchy dobavlja ergonomsko optimizirano konfiguracijo za Tmux, ki ima veliko bližnjic za učenje, zato imejte [pregled bližnjic pri roki](10-hotkeys.md#tmux) (`Super + Alt + K` ga prikaže na zaslonu).

## Funkcije postavitve Tmux

Ker je Tmux programljiv, lahko en sam ukaz zgradi celotno postavitev. Omarchy dobavlja štiri funkcije za običajne postavitve za razvijalce. Zaženite jih znotraj seje Tmux. Kratek seznam je v [funkcijah lupine](28-shell-functions.md#dev-layouts).

`tdl [agent]` zažene trodelni vmesnik, podoben IDE, z vašim urejevalnikom na levi, vašim izbranim [agentom AI](32-ai.md) na desni (na primer `c` za opencode ali `cx` za Claude ali `codex` za OpenAI) in nato terminalom na dnu.

Urejevalnik je tisto, na kar kaže `$EDITOR`, zato najprej pod _Setup > Defaults > Editor_ izberite Neovim (ali drug terminalski urejevalnik). Plain, privzeti na novih namestitvah, se odpre v svojem oknu namesto v podoknu.

Tako bi `tdl c` zagnal to (ali preprosto `ic`):

![Postavitev tdl: urejevalnik na levi, agent na desni in terminal vzdolž dna](images/tmux-tdl.webp)

Drugi agent lahko zaženete tudi z `tdl c cx` (opencode + claude) (ali preprosto `icx`):

![Postavitev tdl z dvema agentoma, zloženima na desni](images/tmux-tdl2.webp)

Na voljo je tudi `tds`, ki zažene štiridelni kvadrat z Neovimom zgoraj levo, opazovalnikom razlik v živo zgoraj desno, terminalom spodaj levo in opencode spodaj desno. Potrebuje Hunk iz _Install > CLI_ in OpenCode iz _Install > AI > CLI_.

To konfiguracijo postavitve lahko zaženete tudi za vsak podimenik v trenutnem imeniku z `tdlm [agent]`, nato pa se pomikate z `Alt + 1/2/3/4/5/...`:

![Postavitev tdlm z enim oknom tmux na mapo projekta](images/tmux-tdlm.webp)

Nazadnje lahko zaženete roj agentov z `tsl [panes] [command]`. Tako vam bo `tsl 4 c` dal štiridelno mrežo agentov opencode:

![Postavitev tsl s štirimi agenti v mreži](images/tmux-tsl.webp)
