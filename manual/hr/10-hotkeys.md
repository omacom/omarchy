# Tipkovnički prečaci

Ovo je referenca za svaki tipkovnički prečac koji Omarchy postavlja. Ne moraš je naučiti napamet: `Super + K` prikazuje sve glavne tipkovničke prečace na zaslonu (`Super + Alt + K` za one za Tmux i `Super + Ctrl + K` za one za Herdr). Ako tek počinješ, najprije pročitaj [prozori i radni prostori](08-navigation.md).

Super je tipka Windows na tipkovnici PC-ja i Command na tipkovnici Maca.

## Kako su tipkovnički prečaci raspoređeni

Svaki tipkovnički prečac nalazi se na jednoj razini, koju određuju njegove modifikatorske tipke, i svaka razina ima jedan zadatak. To sprječava da se tipkovnički prečaci međusobno pomiješaju i znači da obično možeš pogoditi gdje se nešto nalazi.

| Razina | Što se tamo nalazi | Primjeri |
| --- | --- | --- |
| `Super + key` | Sustav: prozori, radni prostori, rasporedi i osnovni izbornici | `Super + Space` izbornik Omarchy, `Super + W` zatvori prozor, `Super + F` cijeli zaslon |
| `Super + Shift + key` | Aplikacije | `Super + Shift + B` preglednik, `Super + Shift + E` e-pošta, `Super + Shift + N` uređivač |
| `Super + Ctrl + key` | Ploče i izbornici sustava | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` mreža, `Super + Ctrl + C` izbornik za snimanje |
| `Super + Ctrl + Alt + key` | Brze radnje i obavijesti | `Super + Ctrl + Alt + T` prikaži vrijeme, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` snimka zaslona |

Dodavanje tipke `Alt` tipkovničkom prečacu daje ti varijantu iste stvari, nikad nešto nepovezano:

- `Super + Shift + B` otvara preglednik; `Super + Shift + Alt + B` otvara privatni prozor
- `Super + Shift + E` otvara e-poštu; `Super + Shift + Alt + E` započinje novu
- `Super + F` prelazi na cijeli zaslon; `Super + Alt + F` prelazi na punu širinu
- `Super + Ctrl + C` otvara izbornik za snimanje; `Super + Ctrl + Alt + C` preskače izbornik i snima snimku zaslona

Pri dodavanju tipkovničkog prečaca:

1. Odaberi razinu prema tome što radi, a zatim odaberi tipku.
2. Nemoj premještati postojeći tipkovnički prečac da bi napravio mjesta. Pronađi slobodnu tipku na pravoj razini.
3. Tipku `Alt` koristi samo za varijantu tipkovničkog prečaca bez nje.

Nekoliko tipkovničkih prečaca krši ova pravila jer su praktični. `Shift` s tipkom sa strelicom ili `Tab` pomiče ili ide unatrag umjesto da otvori aplikaciju, a `Print`, medijske tipke, `Alt + Tab` i `Ctrl + Alt + Del` rade kao i svugdje drugdje. To su iznimke, a ne obrasci koje treba kopirati.

Ako ti zadana postavka ne odgovara (na primjer, želiš `Super + Shift + S` za snimke zaslona kao u sustavu Windows), ponovno je dodijeli pod _Postavke > Tipkovnica > Tipkovničke prečice_ u izborniku Omarchy.

## Navigacija

Pogledaj [prozori i radni prostori](08-navigation.md) za objašnjenje ovih prečaca.

### Izbornici i pomoć

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Space` | Izbornik Omarchy (aplikacije i sve ostalo) |
| `Super + Alt + Space` | Mreža aplikacija |
| `Super + D` | Pokreni ili zaustavi dijalog s agentom (reci "stop" za završetak) |
| `Super + Escape` | Izbornik sustava (mirovanje, ponovno pokretanje itd.) |
| `Super + Ctrl + L` | Zaključaj računalo |
| `Super + K` | Prikaži sve tipkovničke prečace |
| `Super + Alt + K` | Prikaži tipkovničke prečace za tmux |
| `Super + Ctrl + K` | Prikaži tipkovničke prečace za herdr |
| `Super + I` | Promijeni jezik unosa (s više od jednog rasporeda ili načina unosa) |
| `Super + Shift + I` | Promijeni jezik unosa unatrag |

### Prozori i fokus

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + W` or `Super + Q` | Zatvori prozor |
| `Ctrl + Alt + Del` | Zatvori sve prozore |
| `Super + M` | Minimiziraj prozor na dock |
| `Super + T` | Prebaci prozor između načina s pločicama i plutajućeg načina |
| `Super + J` | Prebaci položaj prozora (vodoravno/okomito) |
| `Super + O` | Uključi ili isključi pretvaranje prozora u ljepljivi plutajući prozor |
| `Super + F` | Prijeđi na cijeli zaslon |
| `Super + Alt + F` | Prijeđi na punu širinu |
| `Super + Ctrl + F` | Prijeđi na cijeli zaslon unutar prozora |
| `Super + Arrow` | Premjesti fokus na prozor u smjeru strelice, uz prelazak na monitor na toj strani na rubu zaslona |
| `Super + Shift + Arrow` | Zamijeni prozor s drugim u smjeru strelice, uključujući onaj na monitoru na toj strani |
| `Super + Left Mouse` | Povuci prozor |
| `Super + Right Mouse` | Promijeni veličinu prozora |
| `Alt + Tab` | Kreći se naprijed kroz prozore na aktivnom radnom prostoru |
| `Alt + Shift + Tab` | Kreći se unatrag kroz prozore na aktivnom radnom prostoru |

### Rasporedi

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + L` | Kreći se kroz rasporede dwindle, floating i scrolling |
| `Super + Alt + L` | Kreći se kroz rasporede obrnutim redoslijedom |

### Radni prostori

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + 1…9/0` | Skoči na određeni radni prostor (0 je 10) na monitoru u fokusu |
| `Super + Tab` | Skoči na sljedeći radni prostor na monitoru u fokusu |
| `Super + Shift + Tab` | Skoči na prethodni radni prostor na monitoru u fokusu |
| `Super + Ctrl + Tab` | Skoči na prijašnji radni prostor na monitoru u fokusu |
| `Super + Shift + 1…9/0` | Premjesti prozor na radni prostor na monitoru u fokusu |
| `Super + Shift + Alt + 1…9/0` | Premjesti prozor na radni prostor na monitoru u fokusu bez praćenja |
| `Super + Scroll Wheel` | Pomiči se kroz radne prostore na monitoru u fokusu |
| `Super + S` | Uključi ili isključi puni scratchpad |
| `Super + Alt + S` | Premjesti prozor na puni scratchpad |
| `Super + the key above Tab` (naglasak grave na američkim rasporedima) | Uključi ili isključi konzolu Quake |
| `Super + Shift + the key above Tab` (naglasak grave na američkim rasporedima) | Premjesti prozor na konzolu Quake |

Na dodirnoj podlozi potezi s tri i četiri prsta mijenjaju radne prostore, premještaju prozore i otvaraju izbornik i konzolu Quake; geste pogledaj u [tipkovnica, miš i dodirna podloga](35-keyboard-mouse-trackpad.md).

### Monitori i zumiranje

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Premjesti prozor na monitor u tom smjeru |
| `Super + Shift + Alt + Arrows` | Premjesti radni prostor na monitor u tom smjeru |
| `Ctrl + Alt + Tab`| Kreći fokus naprijed kroz monitore |
| `Ctrl + Alt + Shift + Tab`| Kreći fokus unatrag kroz monitore |
| `Super + /` | Korak naprijed kroz mogućnosti skaliranja monitora |
| `Super + Alt + /` | Korak unatrag kroz mogućnosti skaliranja monitora |
| `Super + Ctrl + Z` | Povećaj prikaz na zaslonu (ponovi za veće povećanje) |
| `Super + Ctrl + Alt + Z` | Potpuno smanji prikaz zaslona |

### Promjena veličine prozora

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Minus` | Proširi prozor ulijevo |
| `Super + Equal` | Smanji prozor ulijevo |
| `Super + Shift + Minus` | Smanji prozor prema gore |
| `Super + Shift + Equal` | Proširi prozor prema dolje |
| `Super + Alt + Minus/Equal` | Ista promjena veličine u manjim koracima |
| `Super + Ctrl + Minus/Equal` | Ista promjena veličine u većim koracima |
| `Super + Alt + Home` | Spremi širinu prozora |
| `Super + Home` | Vrati spremljenu širinu prozora |

Promjena veličine koristi dvije tipke desno od tipke 0, bez obzira na to što je na njima otisnuto na tvojoj tipkovnici: `-` i `=` na američkim tipkovnicama, `+` i `´` na danskim i švedskim, `+` i `\\` na norveškim, `ß` i `´` na njemačkim, `'` i `¡` na španjolskim i `-` i `^` na japanskim (JIS). `Super + K` navodi ih onako kako su otisnute na tvojoj tipkovnici. Na rasporedu JIS, `Super + ^` je `Super + Equal`, dok je `Super + Shift + -` (čime se upisuje `=`) `Super + Shift + Minus`. Skaliranje monitora i upravitelj lozinki koriste `/`; na rasporedima na kojima se `/` upisuje samo uz Shift, kao na većini europskih, umjesto toga koriste tipku lijevo od desne tipke Shift (`-` na danskim i njemačkim).

### Grupe prozora

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + G` | Uključi ili isključi grupiranje prozora |
| `Super + Alt + G` | Premjesti prozor izvan grupiranja |
| `Super + Alt + Tab` | Kreći se između prozora u grupi |
| `Super + Alt + Shift + Tab` | Kreći se unatrag između prozora u grupi |
| `Super + Alt + Scroll Wheel` | Kreći se između prozora u grupi |
| `Super + Alt + 1/2/3/4/5` | Skoči na određeni prozor u grupi |
| `Super + Alt + Arrow` | Premjesti prozor u grupu u smjeru strelice, uključujući onaj na monitoru na toj strani |
| `Super + Ctrl + Left/Right` | Kreći se između prozora unutar grupe s pločicama |

## Kontrole sustava

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + A` | Ploča za zvuk |
| `Super + Ctrl + B` | Ploča za Bluetooth |
| `Super + Ctrl + N` | Ploča za Wi-Fi i mrežu |
| `Super + Ctrl + D` | Ploča za zaslon |
| `Super + Ctrl + P` | Ploča za napajanje |
| `Super + Ctrl + X` | Ploča za agente |
| `Super + Ctrl + Alt + D` | Ploča za kalendar |
| `Super + Ctrl + Alt + E` | Ploča za svjetski sat |
| `Super + Ctrl + 1-9` | Uključi ili isključi ploču trake prema položaju |
| `Super + Ctrl + S` | Izbornik za dijeljenje (putem LocalSend) |
| `Super + Ctrl + C` | Izbornik za snimanje (snimka zaslona, snimanje zaslona, odabir boje) |
| `Super + Ctrl + O` | Izbornik za uključivanje i isključivanje |
| `Super + Ctrl + H` | Izbornik za hardver |
| `Super + Ctrl + E` | Odabir emojija |
| `Super + Ctrl + .` | Transkodiraj medije |
| `Super + Shift + Ctrl + A` | Pokreni zadanog agenta |
| `Power` key | Izbornik sustava |
| `Super + Shift + Copilot` key | Izbornik Omarchy |

## Prilagodbe

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Shift + Brightness Up` | Najveća svjetlina zaslona |
| `Shift + Brightness Down` | Najmanja svjetlina zaslona |
| `Alt + Brightness Up/Down` | Precizne promjene svjetline od 1 % |
| `Alt + Volume Up/Down` | Precizne promjene glasnoće od 1 % |
| `Keyboard Brightness Up/Down` | Svjetlija/tamnija pozadinska rasvjeta tipkovnice |
| `Keyboard Backlight` | Kreći se kroz razine pozadinske rasvjete tipkovnice |
| `Ctrl + Brightness Up/Down` | Svjetlija/tamnija pozadinska rasvjeta tipkovnice, na tipkovnicama bez vlastitih tipki |
| `Mic Mute` | Utišaj mikrofon |
| `Shift + Mute` | Promijeni izlaz zvuka |
| `Touchpad Toggle` | Uključi ili isključi dodirnu podlogu |
| `Display` key | Kreći se kroz rasporede radnog prostora |
| `Alt + Play` | Sljedeća skladba |
| `Alt + Shift + Play` | Prethodna skladba |

## Pokretanje aplikacija

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (upravitelj agenata) |
| `Super + Shift + Return` or `Super + Shift + B` | Preglednik |
| `Super + Shift + Alt + B` | Preglednik (privatni/anonimni način) |
| `Super + Shift + F` | Upravitelj datoteka |
| `Super + Shift + Alt + F` | Upravitelj datoteka u cwd-u terminala |
| `Super + Shift + M` | Glazba (Spotify) |
| `Super + Shift + Alt + M` | Glazba (cliamp) |
| `Super + Shift + /` | Upravitelj lozinki (1password) |
| `Super + Shift + Q` or `Calculator` key | Kalkulator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, nakon instalacije) |
| `Super + Shift + T` | Aktivnost (btop) |
| `Super + Shift + N` | Uređivač (Plain ili tvoj odabrani zadani) |
| `Super + Shift + C` | Kalendar ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-pošta ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Nova e-pošta ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Aplikacija za poruke (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Aplikacija za poruke (WhatsApp) |
| `Super + Shift + Ctrl + G` | Aplikacija za poruke (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Pisanje (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nova objava) |
| `Super + Shift + Y` | YouTube |

Promijeni ili dodaj tipkovničke prečace pod _Postavke > Tipkovnica > Tipkovničke prečice_.

Na izdanju za Kinu tipkovnički prečaci za usluge koje ne rade u kontinentalnoj Kini vode na njihove lokalne zamjene: `Super + Shift + A` otvara DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap i `Super + Shift + X` Weibo. Tipkovnički prečaci za Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos tamo su ostavljeni nevezani.

## Univerzalni međuspremnik

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + A` | Odaberi sve u aplikacijama koje podržavaju `Ctrl + A` |
| `Super + C` | Kopiraj |
| `Super + X` | Izreži (ne u terminalu) |
| `Super + V` | Zalijepi |
| `Super + Ctrl + V` | Upravitelj međuspremnika |

Oni rade svugdje, uključujući terminal. Pogledaj [međuspremnik](11-unified-clipboard-history.md).

## Snimanje

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Print Screen` | Snimka zaslona |
| `Super + Ctrl + Alt + C` | Snimka zaslona (ista snimka, za tipkovnice bez tipke Print Screen) |
| `Super + Ctrl + C` | Izbornik za snimanje |
| `Alt + Print Screen` | Snimanje zaslona |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (pritisni ponovno za zaustavljanje) |
| `Super + Print Screen` | Odabir boje |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta u međuspremnik |
| `Super + Alt + [` | Smanji preklapanje web-kamere tijekom snimanja |
| `Super + Alt + ]` | Povećaj preklapanje web-kamere tijekom snimanja |
| `Alt + Shift + L` | Kopiraj trenutačni URL iz web-aplikacije ili preglednika |
| `Alt + Shift + D` | Preuzmi videozapis s trenutačne stranice u `~/Videos` |
| `Alt + Space` | Pokreni/zaustavi diktiranje (zahtijeva _Postavke > Zadane postavke > Diktiranje_) |
| `Right Alt` | Drži za diktiranje (zahtijeva _Postavke > Zadane postavke > Diktiranje_) |

Kod snimanja zaslona tipkovnički prečac prvo pita koji zvuk želiš, a zatim počinje snimati. Pritisni ga ponovno za zaustavljanje. Pojedinosti pogledaj u [snimke zaslona i snimanje](14-screenshots-recording.md).

Svim mogućnostima snimanja može se pristupiti i pod _Okidač > Snimanje_ u izborniku Omarchy (`Super + Space`).

## Obavijesti

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + ,` | Djeluj na najnoviju obavijest: otvori je ili pritisni njezinu jedinu tipku, odaberi među njezinim mogućnostima ili je odbaci kad ih nema |
| `Super + Shift + ,` | Odbaci sve obavijesti |
| `Super + Ctrl + ,` | Upravljaj obavijestima tipkovnicom |
| `Super + Alt + ,` | Odbaci najnoviju obavijest |
| `Super + Shift + Alt + ,` | Otvori povijest obavijesti |
| `Super + Ctrl + Alt + ,` | Uključi ili isključi utišavanje obavijesti |

## Stil

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + T` | Odaberi novu temu (također `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Odaberi pozadinu teme (također `Super + Ctrl + Space`) |
| `Super + Backspace` | Uključi ili isključi prozirnost prozora |
| `Super + Ctrl + Backspace` | Uključi ili isključi kvadratni omjer za jedan prozor |

Dodaj svoje pozadinske slike putem _Instalacija > Stil > Pozadina_ u izborniku Omarchy.

Svim mogućnostima stila može se pristupiti i pod _Izgled_ u izborniku Omarchy (`Super + Space`).

## Prekidači

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + I` | Uključi ili isključi zaključavanje u mirovanju |
| `Super + Ctrl + Delete` | Uključi ili isključi zaslon prijenosnog računala |
| `Super + Ctrl + Alt + Delete` | Uključi ili isključi zrcaljenje zaslona prijenosnog računala |
| `Super + Shift + Space` | Uključi ili isključi gornju traku |
| `Shift + Play` | Prebaci na sljedeći izvor medija |
| `Super + Shift + Backspace` | Uključi ili isključi razmake među prozorima |
| `Super + Ctrl + Alt + F` | Uključi ili isključi radnu površinu na cijelom zaslonu (gornja traka + razmaci među prozorima) |

## Podsjetnici

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + R` | Postavi podsjetnik |
| `Super + Ctrl + Alt + R` | Pogledaj sve podsjetnike |
| `Super + Ctrl + Shift + R` | Obriši sve podsjetnike |

## Info obavijesti

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + Alt + T` | Prikaži vrijeme kao obavijest |
| `Super + Ctrl + Alt + B` | Prikaži bateriju kao obavijest |
| `Super + Ctrl + Alt + W` | Uključi ili isključi prikaz vremenskih prilika kao obavijesti |

## Tmux

Većina tipkovničkih prečaca za Tmux počinje tipkom prefiksa: pritisni je, pusti je, a zatim pritisni sljedeću tipku. Prefiks je `Ctrl + Space` (`Ctrl + B` također radi). Te tipkovničke prečace možeš promijeniti u `~/.config/tmux/tmux.conf`. Što je Tmux, pogledaj u [terminal](25-terminal.md#tmux).

### Okna

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Prefix + v` | Podijeli okno bočno (okomito) |
| `Prefix + h` | Podijeli okno ispod (vodoravno) |
| `Prefix + x` | Uništi okno |
| `Prefix + z` | Uključi ili isključi zumiranje okna (cijeli zaslon) |
| `Alt + Return` | Podijeli okno ispod (bez prefiksa) |
| `Alt + Shift + Return` | Podijeli okno bočno (bez prefiksa) |
| `Alt + Escape` | Uništi okno (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Kreći se između okana |
| `Ctrl + Alt + Shift + Arrows` | Promijeni veličinu okana |

### Prozori

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Prefix + c` | Novi prozor |
| `Prefix + k` | Uništi prozor |
| `Prefix + r` | Preimenuj prozor |
| `Alt + 1-9` | Idi na određeni prozor |
| `Alt + Arrow Left/Right` | Kreći se između prozora |
| `Alt + Shift + Arrow Left/Right` | Premjesti prozor ulijevo/udesno |

### Sesije

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Prefix + C` | Nova sesija |
| `Prefix + K` | Uništi sesiju |
| `Prefix + R` | Preimenuj sesiju |
| `Prefix + N` | Sljedeća sesija |
| `Prefix + P` | Prethodna sesija |
| `Alt + Arrow Up/Down` | Kreći se između sesija |
| `Prefix + s` | Prikaži popis sesija |
| `Prefix + d` | Odvoji se od sesije |

### Način kopiranja (u stilu vi)

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Prefix + [` | Uđi u način kopiranja |
| `v` | Započni odabir (u načinu kopiranja) |
| `y` | Kopiraj odabir (u načinu kopiranja) |

### Općenito

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Prefix + q` | Ponovno učitaj konfiguraciju |
| `Prefix + ?` | Prikaži tipkovničke prečace za Tmux |
| `Prefix + :` | Naredbeni upit |

### Funkcije rasporeda za Tmux

Te se funkcije moraju pokrenuti unutar sesije Tmuxa. Kako svaka od njih izgleda, pogledaj u [funkcije rasporeda za Tmux](25-terminal.md#tmux-layout-functions).

| Naredba | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Stvori razvojni raspored s uređivačem, AI-jem i terminalom |
| `tdlm <ai> [<second_ai>]` | Stvori razvojni raspored za svaki poddirektorij |
| `tds` | Stvori razvojni kvadrat s uređivačem, alatom za praćenje razlika, terminalom i opencodeom |
| `tsl <count> <command>` | Stvori raspored roja s više okana |

## Terminal Ghostty

Ghostty je jedan od [terminala](25-terminal.md) koje možeš instalirati putem _Instalacija > Terminal_ u izborniku Omarchy.

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Ctrl + Shift + E` | Nova podjela ispod |
| `Ctrl + Shift + O` | Nova podjela bočno |
| `Ctrl + Alt + Arrows` | Kreći se između podjela |
| `Super + Ctrl + Shift + Arrows` | Promijeni veličinu podjele za 10 redaka |
| `Super + Ctrl + Shift + Alt + Arrows` | Promijeni veličinu podjele za 100 redaka |
| `Ctrl + Shift + T` | Nova kartica |
| `Ctrl + Shift + Arrows` | Kreći se između kartica |
| `Alt + Numbers` | Idi na određenu karticu |
| `Shift + Pg Up/Down` | Pomiči se kroz povijest |
| `Ctrl + Left mouse` | Otvori poveznicu u pregledniku |

## Upravitelj datoteka

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Ctrl + L` | Idi na putanju |
| `Space` | Pregledaj datoteku (strelice služe za navigaciju) |
| `Alt + Up` | Idi gore u nadređenu mapu |

## Neovim (s lazyvim)

### Navigacija

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Space` | Prikaži mogućnosti naredbi |
| `Space Space` | Otvori datoteku neizrazitim pretraživanjem |
| `Space E` | Uključi ili isključi bočnu traku |
| `Space G G` | Prikaži kontrole za git |
| `Space S G` | Pretraži sadržaj datoteke |
| `Ctrl + W W` | Skači između bočne trake i uređivača |
| `Ctrl + Left/right arrow` | Promijeni veličinu bočne trake |
| `Shift + H` | Idi na lijevu karticu datoteke |
| `Shift + L` | Idi na desnu karticu datoteke |
| `Space B D` | Zatvori karticu datoteke |

### Dok si u bočnoj traci

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `A` | Dodaj novu datoteku u nadređeni direktorij |
| `Shift + A` | Dodaj novi poddirektorij u nadređeni direktorij |
| `D` | Izbriši označenu datoteku/direktorij |
| `M` | Premjesti označenu datoteku/direktorij |
| `R` | Preimenuj označenu datoteku/direktorij |
| `?` | Prikaži pomoć za sve naredbe |

[Pogledaj sve tipkovničke prečace za Neovim koje je konfigurirao LazyVim](https://www.lazyvim.org/keymaps).

## Brzi emojiji

Možeš upotrijebiti `Super + Ctrl + E` za prikaz potpunog birača emojija koji tvoj odabir upisuje izravno u aplikaciju u kojoj se nalaziš ili možeš upotrijebiti ove mogućnosti za brzi pristup. Pritisni `Shift + CapsLock`, pusti, a zatim upiši dvije tipke koje slijede.

| Tipkovnički prečac | EM | Trag |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | osmijeh |
| `Shift + CapsLock M C` | 😂 | plač |
| `Shift + CapsLock M L` | 😍 | ljubav |
| `Shift + CapsLock M V` | ✌️ | pobjeda |
| `Shift + CapsLock M H` | ❤️ | srce |
| `Shift + CapsLock M Y` | 👍 | da |
| `Shift + CapsLock M N` | 👎 | ne |
| `Shift + CapsLock M F` | 🖕 | jebi se |
| `Shift + CapsLock M W` | 🤞 | želja |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | poljubac |
| `Shift + CapsLock M E` | 🙄 | kolutanje očima |
| `Shift + CapsLock M I` | 😉 | namigivanje |
| `Shift + CapsLock M P` | 🙏 | moli |
| `Shift + CapsLock M D` | 🤤 | slinjenje |
| `Shift + CapsLock M M` | 💰 | novac |
| `Shift + CapsLock M X` | 🎉 | proslava |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | zdravica |
| `Shift + CapsLock M O` |👌 | u redu |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | ruka |
| `Shift + CapsLock M B` |🤯 | eksplozija uma |

## Brza dovršavanja

| Tipkovnički prečac | Dovršavanje |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (duga crtica) |
| `Shift + CapsLock Space N` | Tvoje ime (kako je uneseno pri postavljanju) |
| `Shift + CapsLock Space E` | Tvoja e-pošta (kako je unesena pri postavljanju) |

Možeš dodati još svojih uređivanjem `~/.XCompose`, a zatim pokretanjem `omarchy restart xcompose` u terminalu kako bi promjene bile preuzete.
