# Terminal

[Foot](https://codeberg.org/dnkl/foot) je zadani terminal za Omarchy. Brz je, lagan i kompatibilan čak i sa starim računalima. Međutim, ne podržava izvorne kartice ni dijeljenja.

Ako koristite Tmux, možda vam to ne smeta, ali ako ne, u potpunosti podržavamo i _Alacritty_, _Ghostty_ i _Kitty_ kao opcije. Odaberite što vam odgovara pod _Install > Terminal_ u izborniku Omarchyja.

Novi terminal pokrećete pomoću `Super + Return`. (Ova će prečica automatski upućivati na bilo koji Terminal koji ste instalirali putem _Install > Terminal_, a između instaliranih terminala možete se prebacivati pod _Setup > Defaults > Terminal_.)

## Tmux

Tmux pruža dosljedno, programabilno sučelje za okna, prozore (odnosno kartice) i sesije koje se mogu nastaviti, bez obzira na vaš terminal. Radi čak i na udaljenim hostovima, pa kada se SSH-om povezujete na poslužitelj, možete koristiti isti pristup.

`Super + Alt + Return` otvara Tmux u novom terminalu. Prvi put pokreće sesiju pod nazivom Work; budući da je Tmux trajni proces, zatvaranje tog terminala ne prekida je, a ista tipkovna prečica vraća vas ravno natrag u nju. Pritisnite `Ctrl + Space` (tzv. prefix tipka), a zatim `s` da biste vidjeli sve svoje aktivne sesije.

Omarchy dolazi s ergonomski optimiziranom konfiguracijom za Tmux, koja ima mnogo tipkovnih prečaca koje treba naučiti, pa držite [podsjetnik pri ruci](07-hotkeys.md#tmux).

## Funkcije rasporeda u Tmuxu

Budući da je Tmux programabilan, možemo koristiti funkcije za stvaranje rasporeda. Omarchy dolazi s četiri različite funkcije za uobičajene razvojne rasporede.

`tdl [agent]` pokreće trostruko podijeljeno sučelje nalik IDE-u s vašim uređivačem na lijevoj strani, odabranim AI agentom na desnoj strani (poput `c` za opencode ili `cx` za Claude ili `codex` za OpenAI) te terminalom na dnu. Uređivač je ono na što upućuje `$EDITOR`, pa prvo odaberite Neovim (ili drugi terminalski uređivač) pod _Setup > Defaults > Editor_; Plain, zadani na novim instalacijama, otvara se u vlastitom prozoru umjesto u oknu.

Tako bi `tdl c` pokrenuo ovo (ili samo `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Možete pokrenuti i drugog agenta pomoću `tdl c cx` (opencode + claude) (ili samo `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Tu je i `tds`, koji pokreće četverostruki kvadratni raspored s Neovimom gore lijevo, živim preglednikom razlika gore desno, terminalom dolje lijevo i opencodeom dolje desno. Za njega su potrebni Hunk iz _Install > CLI_ i OpenCode iz _Install > AI > CLI_.

Ovu konfiguraciju rasporeda možete pokrenuti i za svaki poddirektorij u trenutačnom direktoriju pomoću `tdlm [agent]`, a zatim se kretati pomoću `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Na kraju, možete pokrenuti i roj agenata pomoću `tsl [panes] [command]`. Tako će vam `tsl 4 c` dati četverostruku mrežu opencode agenata:

 ![tmux-tsl](images/tmux-tsl.webp)
