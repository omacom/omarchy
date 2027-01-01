# Terminal

Terminal je mjesto na kojem upisujete naredbe, a u Omarchyju ćete ga koristiti jako puno. Novi pokrećete pomoću `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) je zadani terminal za Omarchy. Brz je, lagan i kompatibilan čak i sa starim računalima. Međutim, ne podržava izvorne kartice ni podjele.

Ako koristite [Tmux](#tmux), to vam možda neće smetati, ali ako ga ne koristite, Omarchy kao opcije u potpunosti podržava i _Alacritty_, _Ghostty_ i _Kitty_. Odaberite onaj koji vam najviše odgovara pod _Install > Terminal_ u izborniku Omarchyja. `Super + Return` automatski će upućivati na bilo koji terminal koji ste instalirali na taj način, a između instaliranih terminala možete se prebacivati pod _Setup > Defaults > Terminal_.

## Tmux

Tmux dijeli jedan terminal na okna i prozore (odnosno kartice) i održava ih pokrenutima u sesiji i nakon što zatvorite terminal. Radi jednako bez obzira na vaš terminal, pa čak i na udaljenim računalima, pa kada se SSH-om spajate na poslužitelj, možete koristiti isti pristup.

`Super + Alt + Return` otvara Tmux u novom terminalu. Prvi put pokreće sesiju pod nazivom Work. Zatvaranje tog terminala ne završava sesiju, a isti vas prečac vraća ravno natrag u nju.

Većina prečaca za Tmux započinje tipkom prefiksa: pritisnite `Ctrl + Space`, pustite je, a zatim pritisnite sljedeću tipku. Dakle `Ctrl + Space`, pa `s`, prikazuje sve vaše aktivne sesije.

Omarchy dolazi s ergonomski optimiziranom konfiguracijom za Tmux, koja ima puno prečaca za naučiti, pa držite [šalabahter pri ruci](10-hotkeys.md#tmux) (`Super + Alt + K` prikazuje ga na zaslonu).

## Funkcije rasporeda za Tmux

Budući da se Tmux može programirati, jedna jedina naredba može izgraditi cijeli raspored. Omarchy dolazi s četiri funkcije za uobičajene razvojne rasporede. Pokrećite ih unutar sesije Tmuxa. Kratki popis nalazi se u [funkcijama ljuske](28-shell-functions.md#dev-layouts).

`tdl [agent]` pokreće sučelje podijeljeno na tri dijela, nalik IDE-u, s vašim uređivačem na lijevoj strani, vašim odabranim [AI agentom](32-ai.md) na desnoj strani (poput `c` za opencode ili `cx` za Claude ili `codex` za OpenAI), a zatim terminalom na dnu.

Uređivač je ono na što upućuje `$EDITOR`, pa najprije pod _Setup > Defaults > Editor_ odaberite Neovim (ili neki drugi terminalski uređivač). Plain, zadani na novim instalacijama, otvara se u vlastitom prozoru umjesto u oknu.

Dakle `tdl c` pokrenuo bi ovo (ili samo `ic`):

![Raspored tdl: uređivač na lijevoj strani, agent na desnoj strani i terminal duž dna](images/tmux-tdl.webp)

Možete pokrenuti i drugog agenta pomoću `tdl c cx` (opencode + claude) (ili samo `icx`):

![Raspored tdl s dva agenta naslagana jedan na drugi na desnoj strani](images/tmux-tdl2.webp)

Postoji i `tds`, koji pokreće četverostruki kvadrat s Neovimom gore lijevo, živim promatračem razlika gore desno, terminalom dolje lijevo i opencodeom dolje desno. Potrebni su mu Hunk iz _Install > CLI_ i OpenCode iz _Install > AI > CLI_.

Tu konfiguraciju rasporeda možete pokrenuti i za svaki poddirektorij u trenutnom direktoriju pomoću `tdlm [agent]`, a zatim se kretati pomoću `Alt + 1/2/3/4/5/...`:

![Raspored tdlm s jednim prozorom tmuxa po mapi projekta](images/tmux-tdlm.webp)

Na kraju, roj agenata možete pokrenuti pomoću `tsl [panes] [command]`. Dakle `tsl 4 c` dat će vam četverostruku mrežu agenata opencode:

![Raspored tsl s četiri agenta u mreži](images/tmux-tsl.webp)
