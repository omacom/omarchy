# Prečice

Sve glavne dodjele tipkovnice možete vidjeti sa `Super + K` (dodjele za Tmux sa `Super + Alt + K`, a dodjele za Herdr sa `Super + Ctrl + K`).

## Kako su prečice raspoređene

Svaka prečica nalazi se na jednoj ravnini, određenoj svojim modifikatorima, a svaka ravnina ima jedan posao. To sprječava da se prečice međusobno pomiješaju i znači da obično možete pogoditi gdje se nešto nalazi.

| Ravnina | Što se tamo nalazi | Primjeri |
| --- | --- | --- |
| `Super + key` | Sustav: prozori, radni prostori, rasporedi i glavni izbornici | `Super + Space` izbornik Omarchy, `Super + W` zatvaranje prozora, `Super + F` cijeli zaslon |
| `Super + Shift + key` | Aplikacije | `Super + Shift + B` preglednik, `Super + Shift + E` e-pošta, `Super + Shift + N` uređivač |
| `Super + Ctrl + key` | Ploče i izbornici sustava | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` mreža, `Super + Ctrl + C` izbornik za hvatanje |
| `Super + Ctrl + Alt + key` | Brze radnje i napomene | `Super + Ctrl + Alt + T` prikaz vremena, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` snimka zaslona |

Dodavanje `Alt` prečici daje vam inačicu iste stvari, nikad nešto nepovezano:

- `Super + Shift + B` otvara preglednik; `Super + Shift + Alt + B` otvara privatni prozor
- `Super + Shift + E` otvara e-poštu; `Super + Shift + Alt + E` započinje novu
- `Super + F` prikazuje preko cijelog zaslona; `Super + Alt + F` prikazuje preko cijele širine
- `Super + Ctrl + C` otvara izbornik za hvatanje; `Super + Ctrl + Alt + C` preskače izbornik i snima snimku zaslona

Prilikom dodavanja prečice:

1. Odaberite ravninu prema tome što radi, pa odaberite tipku.
2. Nemojte pomicati postojeću prečicu da biste napravili mjesta. Pronađite slobodnu tipku na pravoj ravnini.
3. `Alt` koristite samo za inačicu prečice bez njega.

Nekoliko prečica krši ova pravila jer je tako praktično. `Shift` sa strelicom ili `Tab` pomiče ili obrće, umjesto da otvara aplikaciju, a `Print`, medijske tipke, `Alt + Tab` i `Ctrl + Alt + Del` rade kao i svugdje drugdje. To su iznimke, a ne obrasci za kopiranje.

Ako vam zadana postavka ne odgovara (recimo da želite `Super + Shift + S` za snimke zaslona kao u sustavu Windows), ponovno je dodijelite u `~/.config/hypr/bindings.lua`.

## Navigacija

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Space`           | Izbornik Omarchy (aplikacije i sve ostalo)    |
| `Super + Alt + Space` | Mreža aplikacija |
| `Super + Escape` | Izbornik sustava (obustava, ponovno pokretanje itd.)  |
| `Super + Ctrl + L` | Zaključavanje računala |
| `Super + W` or `Super + Q` | Zatvaranje prozora             |
| `Ctrl + Alt + Del` | Zatvaranje svih prozora |
| `Super + K` | Prikaz svih prečica |
| `Super + Alt + K` | Prikaz prečica za tmux |
| `Super + Ctrl + K` | Prikaz prečica za herdr |
| `Super + M` | Minimiziranje prozora na dock |
| `Super + T`               | Prebacivanje prozora između popločanog/plutajućeg načina             |
| `Super + J` | Prebacivanje položaja prozora (vodoravno/okomito) |
| `Super + O`               | Prebacivanje prozora u način sticky'n'floating |
| `Super + L`               | Kruženje kroz rasporede dwindle, floating i scrolling |
| `Super + Alt + L`         | Kruženje kroz rasporede obrnutim redoslijedom |
| `Super + P`               | Prebacivanje stila pseudo prozora (prirodni naspram rastegnutog) |
| `Super + F`                 | Prikaz preko cijelog zaslona              |
| `Super + Alt + F`                 | Prikaz preko cijele širine              |
| `Super + Ctrl + F`                 | Prikaz preko cijelog zaslona unutar prozora              |
| `Super + 1…9/0`         | Skok na određeni radni prostor (0 je 10) na monitoru u fokusu |
| `Super + Tab` | Skok na sljedeći radni prostor na monitoru u fokusu |
| `Super + Shift + Tab` | Skok na prethodni radni prostor na monitoru u fokusu |
| `Super + Ctrl + Tab` | Skok na prijašnji radni prostor na monitoru u fokusu |
| `Super + Shift + 1…9/0` | Premještanje prozora na radni prostor na monitoru u fokusu |
| `Super + Shift + Alt + 1…9/0` | Premještanje prozora na radni prostor na monitoru u fokusu bez praćenja |
| `Super + S` | Prebacivanje cijelog scratchpada |
| `Super + Alt + S` | Premještanje prozora na cijeli scratchpad |
| `Super + the key above Tab` (grave on US layouts) | Prebacivanje konzole Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Premještanje prozora na konzolu Quake |
| `Super + Shift + Ctrl + Arrows` | Premještanje prozora na monitor u tom smjeru |
| `Super + Shift + Alt + Arrows` | Premještanje radnog prostora na monitor u tom smjeru |
| `Super + Arrow`  | Premještanje fokusa na prozor u smjeru strelice, s prelaskom na monitor s te strane na rubu zaslona |
| `Super + Shift + Arrow`  | Zamjena prozora s drugim u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Minus` | Proširivanje prozora ulijevo |
| `Super + Equal` | Skupljanje prozora ulijevo |
| `Super + Shift + Minus` | Skupljanje prozora prema gore |
| `Super + Shift + Equal` | Proširivanje prozora prema dolje |
| `Super + Alt + Minus/Equal` | Isto mijenjanje veličine u manjim koracima |
| `Super + Ctrl + Minus/Equal` | Isto mijenjanje veličine u većim koracima |
| `Super + Alt + Home` | Spremanje širine prozora |
| `Super + Home` | Vraćanje spremljene širine prozora |
| `Super + Left Mouse` | Povlačenje prozora |
| `Super + Right Mouse` | Mijenjanje veličine prozora |
| `Super + Scroll Wheel` | Pomicanje kroz radne prostore na monitoru u fokusu |
| `Super + G`               | Prebacivanje grupiranja prozora      |
| `Super + Alt + G`               | Izbacivanje prozora iz grupe      |
| `Super + Alt + Tab`               | Kruženje između prozora u grupi      |
| `Super + Alt + Shift + Tab`               | Kruženje unatrag između prozora u grupi      |
| `Super + Alt + Scroll Wheel` | Kruženje između prozora u grupi |
| `Super + Alt + 1/2/3/4/5`               | Skok na određeni prozor u grupi      |
| `Super + Alt + Arrow`  | Premještanje prozora u grupu u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Ctrl + Left/Right`  | Kretanje između prozora unutar grupe za popločavanje |
| `Super + Ctrl + Z` | Povećavanje prikaza zaslona (ponovite za veće povećanje) |
| `Super + Ctrl + Alt + Z` | Potpuno smanjivanje prikaza zaslona |
| `Super + /` | Kretanje naprijed kroz mogućnosti skaliranja monitora |
| `Super + Alt + /` | Kretanje unatrag kroz mogućnosti skaliranja monitora |
| `Alt + Tab` | Kruženje naprijed kroz prozore na aktivnom radnom prostoru |
| `Alt + Shift + Tab` | Kruženje unatrag kroz prozore na aktivnom radnom prostoru |
| `Ctrl + Alt + Tab`| Kruženje fokusa naprijed kroz monitore |
| `Ctrl + Alt + Shift + Tab`| Kruženje fokusa unatrag kroz monitore |
| `Super + I` | Promjena jezika unosa (s više od jednog rasporeda ili načina unosa) |
| `Super + Shift + I` | Vraćanje prethodnog jezika unosa |

Na dodirnoj plohi povlačenja s tri i četiri prsta prebacuju radne prostore, pomiču prozore te otvaraju izbornik i konzolu Quake; geste pogledajte u [tipkovnica, miš i dodirna ploha](34-keyboard-mouse-trackpad.md).

Mijenjanje veličine koristi dvije tipke desno od 0, što god vaša tipkovnica na njima ispisuje: `-` i `=` na američkim tipkovnicama, `+` i `´` na danskim i švedskim, `+` i `\` na norveškim, `ß` i `´` na njemačkim, `'` i `¡` na španjolskim te `-` i `^` na japanskim (JIS). `Super + K` ih navodi onako kako ih vaša tipkovnica ispisuje. Na JIS-u je `Super + ^` jednak `Super + Equal`, dok je `Super + Shift + -` (čime se upisuje `=`) jednak `Super + Shift + Minus`. Skaliranje monitora i upravitelj lozinki koriste `/`; na rasporedima na kojima se `/` upisuje samo uz Shift, kao na većini europskih, umjesto toga koriste tipku lijevo od desnog Shifta (`-` na danskom i njemačkom).

## Kontrole sustava

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ploča za zvuk    |
| `Super + Ctrl + B`           | Ploča za Bluetooth    |
| `Super + Ctrl + N`           | Ploča za Wifi/mrežu    |
| `Super + Ctrl + D`           | Ploča za zaslon    |
| `Super + Ctrl + P`           | Ploča za napajanje    |
| `Super + Ctrl + X`           | Ploča za agente    |
| `Super + Ctrl + Alt + D`           | Ploča za kalendar    |
| `Super + Ctrl + Alt + E`           | Ploča za svjetski sat    |
| `Super + Ctrl + 1-9`           | Prebacivanje ploče trake prema položaju    |
| `Super + Ctrl + S` | Izbornik za dijeljenje (putem LocalSend) |
| `Super + Ctrl + C` | Kontrole za hvatanje (snimka zaslona/snImanje/birač) |
| `Super + Ctrl + O` | Prebacivanje izbornika |
| `Super + Ctrl + H` | Izbornik hardvera |
| `Super + Ctrl + E` | Birač emojija |
| `Super + Ctrl + .` | Transkodiranje medija |
| `Super + Shift + Ctrl + A` | Pokretanje vašeg zadanog agenta |
| `Power` key | Izbornik sustava |
| `Super + Shift + Copilot` key | Izbornik Omarchy |

## Prilagodbe

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimalna svjetlina zaslona |
| `Shift + Brightness Down` | Minimalna svjetlina zaslona |
| `Alt + Brightness Up/Down` | Precizne promjene svjetline od 1 % |
| `Alt + Volume Up/Down` | Precizne promjene glasnoće od 1 % |
| `Keyboard Brightness Up/Down` | Jače/slabije pozadinsko osvjetljenje tipkovnice |
| `Keyboard Backlight` | Kruženje kroz razine pozadinskog osvjetljenja tipkovnice |
| `Ctrl + Brightness Up/Down` | Jače/slabije pozadinsko osvjetljenje tipkovnice, na tipkovnicama bez vlastitih tipki |
| `Mic Mute` | Utišavanje mikrofona |
| `Shift + Mute` | Promjena izlaza zvuka |
| `Touchpad Toggle` | Uključivanje ili isključivanje dodirne plohe |
| `Display` key | Kruženje kroz raspored radnog prostora |
| `Alt + Play` | Sljedeća skladba |
| `Alt + Shift + Play` | Prethodna skladba |

## Pokretanje aplikacija

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (upravitelj agenata) |
| `Super + Shift + Return` or `Super + Shift + B`  | Preglednik    |
| `Super + Shift + Alt + B`           | Preglednik (privatni/anonimni)    |
| `Super + Shift + F`           | Upravitelj datoteka    |
| `Super + Shift + Alt + F`           | Upravitelj datoteka u cwd-u terminala    |
| `Super + Shift + M`           | Glazba (Spotify)    |
| `Super + Shift + Alt + M`           | Glazba (cliamp)    |
| `Super + Shift + /`           | Upravitelj lozinki (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, nakon instalacije)    |
| `Super + Shift + T`           | Aktivnost (btop)    |
| `Super + Shift + N`           | Uređivač (Plain ili vaš odabrani zadani)  |
| `Super + Shift + C`           | Kalendar ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-pošta ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nova e-pošta ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Poruke (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Poruke (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Poruke (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Pisanje (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nova objava) |
| `Super + Shift + Y`           | YouTube |

Promijenite/dodajte dodjele u `~/.config/hypr/bindings.lua`.

## Univerzalni međuspremnik

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + A`           | Odabir svega u aplikacijama koje podržavaju `Ctrl + A`    |
| `Super + C`           | Kopiranje    |
| `Super + X`           | Izrezivanje (ne u terminalu)    |
| `Super + V`           | Lijepljenje    |
| `Super + Ctrl + V`           | Upravitelj međuspremnika    |

Na Linuxu obično trebate `Ctrl + Shift + C/V` za kopiranje i lijepljenje u terminalu i `Ctrl + C/V` za to svugdje drugdje. Ove ujedinjene prečice međuspremnika Omarchy funkcioniraju svugdje.

## Hvatanje

| Prečica              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Snimka zaslona                      |
| `Super + Ctrl + Alt + C`            | Snimka zaslona (ista snimka, za tipkovnice bez tipke Print Screen) |
| `Super + Ctrl + C` | Izbornik za hvatanje |
| `Alt + Print Screen`            | Snimanje zaslona                     |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (pritisnite ponovno za zaustavljanje) |
| `Super + Print Screen` | Birač boja |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta u međuspremnik |
| `Super + Alt + [` | Smanjivanje preklapanja web-kamere tijekom snimanja |
| `Super + Alt + ]` | Povećavanje preklapanja web-kamere tijekom snimanja |
| `Alt + Shift + L` | Kopiranje trenutnog URL-a iz web-aplikacije ili preglednika |
| `Alt + Shift + D` | Preuzimanje videozapisa s trenutne stranice u `~/Videos` |
| `Alt + Space` | Pokretanje/zaustavljanje diktiranja (zahtijeva _Setup > Defaults > Dictation_) |
| `Right Alt` | Držite za diktiranje (zahtijeva _Setup > Defaults > Dictation_) |

Kod snimanja zaslona prečica prvo pita koji zvuk želite, pa započinje snimanje. Pritisnite je ponovno za zaustavljanje. Pojedinosti pogledajte u [snimke zaslona i snimanje](12-screenshots-recording.md).

Svim mogućnostima hvatanja može se pristupiti i pod _Trigger > Capture_ u izborniku Omarchy (`Super + Space`).

## Obavijesti

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + ,` | Djelovanje na najnoviju obavijest: otvaranje ili pritiskanje njezina jedinog gumba, odabir među njezinim mogućnostima ili odbacivanje kad nema nijednu  |
| `Super + Shift + ,` | Odbacivanje svih obavijesti |
| `Super + Ctrl + ,` | Upravljanje obavijestima tipkovnicom  |
| `Super + Alt + ,` | Odbacivanje najnovije obavijesti  |
| `Super + Shift + Alt + ,` | Otvaranje povijesti obavijesti  |
| `Super + Ctrl + Alt + ,` | Prebacivanje utišavanja obavijesti  |

## Stil

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Odabir nove teme (također `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Odabir pozadine teme (također `Super + Ctrl + Space`) |
| `Super + Backspace` | Prebacivanje prozirnosti prozora |
| `Super + Ctrl + Backspace` | Prebacivanje kvadratnog omjera pojedinačnog prozora |

Dodatne pozadinske slike nalaze se u `~/.config/omarchy/backgrounds/<theme name>`. Dostupno i putem _Install > Style > Background_ u izborniku Omarchy.

Svim mogućnostima stila može se pristupiti i pod _Appearance_ u izborniku Omarchy (`Super + Space`).

## Prebacivanja

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Prebacivanje zaključavanja pri mirovanju |
| `Super + Ctrl + Delete` | Uključivanje/isključivanje zaslona prijenosnog računala |
| `Super + Ctrl + Alt + Delete` | Prebacivanje zrcaljenja zaslona prijenosnog računala |
| `Super + Shift + Space` | Prebacivanje gornje trake  |
| `Shift + Mute` | Prebacivanje na sljedeći izlaz zvuka |
| `Shift + Play` | Prebacivanje na sljedeći izvor medija |
| `Super + Shift + Backspace` | Prebacivanje razmaka između prozora |
| `Super + Ctrl + Alt + F` | Prebacivanje radne površine preko cijelog zaslona (gornja traka + razmaci između prozora) |

## Podsjetnici

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Postavljanje podsjetnika  |
| `Super + Ctrl + Alt + R` | Prikaz svih podsjetnika  |
| `Super + Ctrl + Shift + R` | Brisanje svih podsjetnika  |

## Napomene

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Prikaz vremena kao obavijesti  |
| `Super + Ctrl + Alt + B` | Prikaz baterije kao obavijesti  |
| `Super + Ctrl + Alt + W` | Prebacivanje vremenske prognoze kao obavijesti  |

## Tmux

Tipka prefiksa je `Ctrl + Space` (`Ctrl + B` također radi). Ove dodjele možete promijeniti u `~/.config/tmux/tmux.conf`.

### Okna

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dijeljenje okna uz postojeće (okomito) |
| `Prefix + h` | Dijeljenje okna ispod (vodoravno) |
| `Prefix + x` | Uništavanje okna |
| `Prefix + z` | Prebacivanje zumiranja okna (cijeli zaslon) |
| `Alt + Enter` | Dijeljenje okna ispod (bez prefiksa) |
| `Alt + Shift + Enter` | Dijeljenje okna uz postojeće (bez prefiksa) |
| `Alt + Escape` | Uništavanje okna (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Kretanje između okana |
| `Ctrl + Alt + Shift + Arrows` | Mijenjanje veličine okana |

### Prozori

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + c` | Novi prozor |
| `Prefix + k` | Uništavanje prozora |
| `Prefix + r` | Preimenovanje prozora |
| `Alt + 1-9` | Odlazak na određeni prozor |
| `Alt + Arrow Left/Right` | Kretanje između prozora |
| `Alt + Shift + Arrow Left/Right` | Pomicanje prozora ulijevo/udesno |

### Sesije

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nova sesija |
| `Prefix + K` | Uništavanje sesije |
| `Prefix + R` | Preimenovanje sesije |
| `Prefix + N` | Sljedeća sesija |
| `Prefix + P` | Prethodna sesija |
| `Alt + Arrow Up/Down` | Kretanje između sesija |
| `Prefix + s` | Popis sesija |
| `Prefix + d` | Odvajanje od sesije |

### Način kopiranja (u stilu vi)

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + [` | Ulazak u način kopiranja |
| `v` | Početak odabira (u načinu kopiranja) |
| `y` | Kopiranje odabira (u načinu kopiranja) |

### Općenito

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ponovno učitavanje konfiguracije |
| `Prefix + ?` | Prikaz dodjela tipki za Tmux |
| `Prefix + :` | Naredbeni redak |

### Funkcije rasporeda za Tmux

Ove se funkcije moraju pokrenuti unutar sesije Tmux.

| Naredba | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Stvaranje razvojnog rasporeda s uređivačem, AI-jem i terminalom |
| `tdlm <ai> [<second_ai>]` | Stvaranje razvojnog rasporeda po poddirektoriju |
| `tsl <count> <command>` | Stvaranje rasporeda roja s više okana |

## Terminal Ghostty

Terminal Ghostty instalira se pomoću _Install > Terminal_ putem izbornika Omarchy.

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Novo dijeljenje ispod |
| `Ctrl + Shift + O` | Novo dijeljenje uz postojeće |
| `Ctrl + Alt + Arrows` | Kretanje između podjela |
| `Super + Ctrl + Shift + Arrows` | Mijenjanje veličine podjele za 10 redaka |
| `Super + Ctrl + Shift + Alt + Arrows` | Mijenjanje veličine podjele za 100 redaka |
| `Ctrl + Shift + T` | Nova kartica  |
| `Ctrl + Shift + Arrows` | Kretanje između kartica |
| `Alt + Numbers` | Odlazak na određenu karticu |
| `Shift + Pg Up/Down` | Pomicanje kroz povijest |
| `Ctrl + Left mouse` | Otvaranje poveznice u pregledniku |

## Upravitelj datoteka

| Prečica              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Odlazak na putanju                     |
| `Space`               | Pregled datoteke (strelice služe za navigaciju) |
| `Alt + Up`       | Odlazak gore u nadređenu mapu        |

## Neovim (s lazyvim)

### Navigacija

| Prečica                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Prikaz mogućnosti naredbi            |
| `Space Space`              | Otvaranje datoteke neizrazitim pretraživanjem      |
| `Space E`                  | Prebacivanje bočne trake                  |
| `Space G G`                | Prikaz kontrola za git               |
| `Space S G`                | Pretraživanje sadržaja datoteke             |
| `Ctrl + W W`               | Skakanje između bočne trake i uređivača |
| `Ctrl + Left/right arrow`  | Promjena veličine bočne trake          |
| `Shift + H`                      | Odlazak na lijevu karticu datoteke             |
| `Shift + L`                      | Odlazak na desnu karticu datoteke            |
| `Space B D`                | Zatvaranje kartice datoteke                  |

### Dok ste u bočnoj traci

| Prečica                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `A`                        | Dodavanje nove datoteke u nadređeni direktorij      |
| `Shift + A`                | Dodavanje novog poddirektorija u nadređeni direktorij    |
| `D`                        | Brisanje označene datoteke/direktorija     |
| `M`                        | Premještanje označene datoteke/direktorija       |
| `R`                        | Preimenovanje označene datoteke/direktorija     |
| `?`                        | Prikaz pomoći za sve naredbe      |

[Pogledajte sve prečice za Neovim koje konfigurira LazyVim](https://www.lazyvim.org/keymaps).

## Brzi emojiji

Možete upotrijebiti `Super + Ctrl + E` za prikaz potpunog birača emojija koji će odabir staviti u međuspremnik ili možete upotrijebiti ove mogućnosti brzog pristupa.

| Prečica       | EM | Trag       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | osmijeh      |
| `Shift + CapsLock M C` | 😂 | plač        |
| `Shift + CapsLock M L` | 😍 | ljubav       |
| `Shift + CapsLock M V` | ✌️ | pobjeda    |
| `Shift + CapsLock M H` | ❤️ | srce      |
| `Shift + CapsLock M Y` | 👍 | da        |
| `Shift + CapsLock M N` | 👎 | ne         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | želja       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | poljubac       |
| `Shift + CapsLock M E` | 🙄 | kolutanje očima    |
| `Shift + CapsLock M I` | 😉 | namigivanje       |
| `Shift + CapsLock M P` | 🙏 | molitva |
| `Shift + CapsLock M D` | 🤤 | slinjenje      |
| `Shift + CapsLock M M` | 💰 | novac      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | zdravica      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | ruka |
| `Shift + CapsLock M B` |🤯 | zapanjen |

## Brza dovršavanja

| Prečica       | Dovršavanje       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (duga crtica)   |
| `Shift + CapsLock Space N` | Vaše ime (kako je uneseno pri postavljanju)  |
| `Shift + CapsLock Space E` | Vaša e-pošta (kako je unesena pri postavljanju)  |

Možete dodati još vlastitih uređivanjem `~/.XCompose`, pa pokretanjem `omarchy restart xcompose` u terminalu kako bi se promjene preuzele.
