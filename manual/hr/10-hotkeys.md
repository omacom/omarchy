# Tipkovnički prečaci

Ovo je referenca za svaki tipkovnički prečac koji Omarchy postavlja. Ne morate je učiti napamet: `Super + K` prikazuje sve glavne tipkovničke prečace na zaslonu (`Super + Alt + K` za one za Tmux i `Super + Ctrl + K` za one za Herdr). Ako tek počinjete, prvo pročitajte [prozori i radni prostori](08-navigation.md).

Super je tipka Windows na PC tipkovnici i Command na Mac tipkovnici.

## Kako su tipkovnički prečaci raspoređeni

Svaki tipkovnički prečac nalazi se na jednoj razini koju određuju njegovi modifikatori, a svaka razina ima jedan zadatak. Zbog toga se tipkovnički prečaci ne stapaju jedni s drugima i obično možete pogoditi gdje se nešto nalazi.

| Razina | Što se na njoj nalazi | Primjeri |
| --- | --- | --- |
| `Super + key` | Sustav: prozori, radni prostori, rasporedi i glavni izbornici | `Super + Space` izbornik Omarchy, `Super + W` zatvori prozor, `Super + F` cijeli zaslon |
| `Super + Shift + key` | Aplikacije | `Super + Shift + B` preglednik, `Super + Shift + E` e-pošta, `Super + Shift + N` uređivač |
| `Super + Ctrl + key` | Ploče i izbornici sustava | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` mreža, `Super + Ctrl + C` izbornik za snimanje |
| `Super + Ctrl + Alt + key` | Brze radnje i obavijesti | `Super + Ctrl + Alt + T` prikaži vrijeme, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` snimka zaslona |

Dodavanje tipke `Alt` tipkovničkom prečacu daje vam varijantu iste stvari, nikad nešto nepovezano:

- `Super + Shift + B` otvara preglednik; `Super + Shift + Alt + B` otvara privatni prozor
- `Super + Shift + E` otvara e-poštu; `Super + Shift + Alt + E` započinje novu
- `Super + F` prelazi na cijeli zaslon; `Super + Alt + F` prelazi na punu širinu
- `Super + Ctrl + C` otvara izbornik za snimanje; `Super + Ctrl + Alt + C` preskače izbornik i snima snimku zaslona

Kada dodajete tipkovnički prečac:

1. Odaberite razinu prema tome što radi, zatim odaberite tipku.
2. Nemojte premještati postojeći tipkovnički prečac da biste napravili mjesta. Pronađite slobodnu tipku na pravoj razini.
3. Tipku `Alt` koristite samo za varijantu tipkovničkog prečaca bez nje.

Nekoliko tipkovničkih prečaca krši ova pravila jer su praktični. `Shift` sa strelicom ili tipkom `Tab` premješta ili obrće umjesto da otvara aplikaciju, a `Print`, medijske tipke, `Alt + Tab` i `Ctrl + Alt + Del` rade onako kako rade posvuda drugdje. To su iznimke, a ne obrasci za kopiranje.

Ako vam zadana postavka ne odgovara (recimo da želite `Super + Shift + S` za snimke zaslona kao u sustavu Windows), ponovno je povežite pod _Setup > Keyboard > Keybindings_ u izborniku Omarchy.

## Navigacija

Pogledajte [prozori i radni prostori](08-navigation.md) za obilazak ovih prečaca.

### Izbornici i pomoć

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Space` | Izbornik Omarchy (aplikacije i sve ostalo) |
| `Super + Alt + Space` | Mreža aplikacija |
| `Super + Escape` | Izbornik sustava (obustavi, ponovno pokreni itd.) |
| `Super + Ctrl + L` | Zaključaj računalo |
| `Super + K` | Prikaži sve tipkovničke prečace |
| `Super + Alt + K` | Prikaži tipkovničke prečace za Tmux |
| `Super + Ctrl + K` | Prikaži tipkovničke prečace za Herdr |
| `Super + I` | Prebaci jezik unosa (s više od jednog rasporeda ili načina unosa) |
| `Super + Shift + I` | Prebaci jezik unosa natrag |

### Prozori i fokus

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + W` or `Super + Q` | Zatvori prozor |
| `Ctrl + Alt + Del` | Zatvori sve prozore |
| `Super + M` | Minimiziraj prozor na dock |
| `Super + T` | Prebaci prozor između popločanog/plutajućeg načina |
| `Super + J` | Prebaci položaj prozora (vodoravno/okomito) |
| `Super + O` | Prebaci prozor u način sticky'n'floating |
| `Super + F` | Pređi na cijeli zaslon |
| `Super + Alt + F` | Pređi na punu širinu |
| `Super + Ctrl + F` | Pređi na cijeli zaslon unutar prozora |
| `Super + Arrow` | Pomakni fokus na prozor u smjeru strelice, prelazeći na monitor s te strane na rubu zaslona |
| `Super + Shift + Arrow` | Zamijeni prozor s drugim u smjeru strelice, uključujući onaj na monitoru s te strane |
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
| `Super + 1…9/0` | Skoči na određeni radni prostor (0 je 10) na fokusiranom monitoru |
| `Super + Tab` | Skoči na sljedeći radni prostor na fokusiranom monitoru |
| `Super + Shift + Tab` | Skoči na prethodni radni prostor na fokusiranom monitoru |
| `Super + Ctrl + Tab` | Skoči na prijašnji radni prostor na fokusiranom monitoru |
| `Super + Shift + 1…9/0` | Premjesti prozor na radni prostor na fokusiranom monitoru |
| `Super + Shift + Alt + 1…9/0` | Premjesti prozor na radni prostor na fokusiranom monitoru bez praćenja |
| `Super + Scroll Wheel` | Listaj kroz radne prostore na fokusiranom monitoru |
| `Super + S` | Prebaci puni scratchpad |
| `Super + Alt + S` | Premjesti prozor na puni scratchpad |
| `Super + the key above Tab` (tipka grave na američkim rasporedima) | Prebaci konzolu Quake |
| `Super + Shift + the key above Tab` (tipka grave na američkim rasporedima) | Premjesti prozor na konzolu Quake |

Na dodirnoj plohi povlačenja s tri i četiri prsta prebacuju radne prostore, premještaju prozore i otvaraju izbornik i konzolu Quake; pogledajte [tipkovnica, miš i dodirna ploha](35-keyboard-mouse-trackpad.md) za geste.

### Monitori i zumiranje

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Premjesti prozor na monitor u tom smjeru |
| `Super + Shift + Alt + Arrows` | Premjesti radni prostor na monitor u tom smjeru |
| `Ctrl + Alt + Tab` | Kreći fokus naprijed kroz monitore |
| `Ctrl + Alt + Shift + Tab` | Kreći fokus unatrag kroz monitore |
| `Super + /` | Kreći se naprijed kroz mogućnosti skaliranja monitora |
| `Super + Alt + /` | Kreći se unatrag kroz mogućnosti skaliranja monitora |
| `Super + Ctrl + Z` | Povećaj zum na zaslonu (ponovite za veći zum) |
| `Super + Ctrl + Alt + Z` | Potpuno smanji zum zaslona |

### Promjena veličine prozora

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Minus` | Proširi prozor ulijevo |
| `Super + Equal` | Suzi prozor ulijevo |
| `Super + Shift + Minus` | Suzi prozor prema gore |
| `Super + Shift + Equal` | Proširi prozor prema dolje |
| `Super + Alt + Minus/Equal` | Ista promjena veličine u manjim koracima |
| `Super + Ctrl + Minus/Equal` | Ista promjena veličine u većim koracima |
| `Super + Alt + Home` | Spremi širinu prozora |
| `Super + Home` | Vrati spremljenu širinu prozora |

Promjena veličine koristi dvije tipke desno od tipke 0, bez obzira na to što vaša tipkovnica na njima ispisuje: `-` i `=` na američkim tipkovnicama, `+` i `´` na danskim i švedskim, `+` i `\` na norveškim, `ß` i `´` na njemačkim, `'` i `¡` na španjolskim i `-` i `^` na japanskim (JIS). `Super + K` navodi ih onako kako ih vaša tipkovnica ispisuje. Na rasporedu JIS, `Super + ^` je `Super + Equal`, dok je `Super + Shift + -` (koji upisuje `=`) `Super + Shift + Minus`. Skaliranje monitora i upravitelj lozinki koriste `/`; na rasporedima koji `/` upisuju samo uz Shift, kao što to čini većina europskih, umjesto toga koriste tipku lijevo od desne tipke Shift (`-` na danskom i njemačkom).

### Grupe prozora

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + G` | Prebaci grupiranje prozora |
| `Super + Alt + G` | Izmakni prozor iz grupe |
| `Super + Alt + Tab` | Kreći se između prozora u grupi |
| `Super + Alt + Shift + Tab` | Kreći se unatrag između prozora u grupi |
| `Super + Alt + Scroll Wheel` | Kreći se između prozora u grupi |
| `Super + Alt + 1/2/3/4/5` | Skoči na određeni prozor u grupi |
| `Super + Alt + Arrow` | Premjesti prozor u grupu u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Ctrl + Left/Right` | Kreći se između prozora unutar popločane grupe |

## Kontrole sustava

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + A` | Ploča za zvuk |
| `Super + Ctrl + B` | Ploča za Bluetooth |
| `Super + Ctrl + N` | Ploča za Wi-Fi/mrežu |
| `Super + Ctrl + D` | Ploča za zaslon |
| `Super + Ctrl + P` | Ploča za napajanje |
| `Super + Ctrl + X` | Ploča za agente |
| `Super + Ctrl + Alt + D` | Ploča za kalendar |
| `Super + Ctrl + Alt + E` | Ploča za svjetski sat |
| `Super + Ctrl + 1-9` | Prebaci ploču trake prema položaju |
| `Super + Ctrl + S` | Izbornik za dijeljenje (putem aplikacije LocalSend) |
| `Super + Ctrl + C` | Izbornik za snimanje (snimka zaslona, snimanje, odabir boje) |
| `Super + Ctrl + O` | Izbornik za prebacivanje |
| `Super + Ctrl + H` | Izbornik za hardver |
| `Super + Ctrl + E` | Odabir emojija |
| `Super + Ctrl + .` | Transkodiraj medije |
| `Super + Shift + Ctrl + A` | Pokreni zadanog agenta |
| `Power` tipka | Izbornik sustava |
| `Super + Shift + Copilot` tipka | Izbornik Omarchy |

## Prilagodbe

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Shift + Brightness Up` | Maksimalna svjetlina zaslona |
| `Shift + Brightness Down` | Minimalna svjetlina zaslona |
| `Alt + Brightness Up/Down` | Precizne promjene svjetline od 1% |
| `Alt + Volume Up/Down` | Precizne promjene glasnoće od 1% |
| `Keyboard Brightness Up/Down` | Pozadinsko osvjetljenje tipkovnice jače/slabije |
| `Keyboard Backlight` | Kreći se kroz razine pozadinskog osvjetljenja tipkovnice |
| `Ctrl + Brightness Up/Down` | Pozadinsko osvjetljenje tipkovnice jače/slabije, na tipkovnicama bez vlastitih tipki |
| `Mic Mute` | Utišaj mikrofon |
| `Shift + Mute` | Prebaci izlaz zvuka |
| `Touchpad Toggle` | Uključi ili isključi dodirnu plohu |
| `Display` tipka | Kreći se kroz rasporede radnog prostora |
| `Alt + Play` | Sljedeća pjesma |
| `Alt + Shift + Play` | Prethodna pjesma |

## Pokretanje aplikacija

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (upravitelj agenata) |
| `Super + Shift + Return` or `Super + Shift + B` | Preglednik |
| `Super + Shift + Alt + B` | Preglednik (privatno/anonimno) |
| `Super + Shift + F` | Upravitelj datoteka |
| `Super + Shift + Alt + F` | Upravitelj datoteka u cwd-u terminala |
| `Super + Shift + M` | Glazba (Spotify) |
| `Super + Shift + Alt + M` | Glazba (cliamp) |
| `Super + Shift + /` | Upravitelj lozinki (1password) |
| `Super + Shift + Q` or `Calculator` tipka | Kalkulator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, nakon instalacije) |
| `Super + Shift + T` | Aktivnost (btop) |
| `Super + Shift + N` | Uređivač (Plain ili vaš odabrani zadani) |
| `Super + Shift + C` | Kalendar ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-pošta ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Nova e-pošta ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Poruke (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Poruke (WhatsApp) |
| `Super + Shift + Ctrl + G` | Poruke (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Pisanje (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nova objava) |
| `Super + Shift + Y` | YouTube |

Promijenite ili dodajte tipkovničke prečace pod _Setup > Keyboard > Keybindings_.

U izdanju za Kinu tipkovnički prečaci za usluge koje ne rade u kontinentalnoj Kini vode na njihove lokalne zamjene: `Super + Shift + A` otvara DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap i `Super + Shift + X` Weibo. Tipkovnički prečaci za Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos tamo su ostavljeni nepovezani.

## Univerzalni međuspremnik

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + A` | Odaberi sve u aplikacijama koje podržavaju `Ctrl + A` |
| `Super + C` | Kopiraj |
| `Super + X` | Izreži (ne u terminalu) |
| `Super + V` | Zalijepi |
| `Super + Ctrl + V` | Upravitelj međuspremnika |

Oni rade posvuda, uključujući terminal. Pogledajte [međuspremnik](11-unified-clipboard-history.md).

## Snimanje

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Print Screen` | Snimka zaslona |
| `Super + Ctrl + Alt + C` | Snimka zaslona (ista snimka, za tipkovnice bez tipke Print Screen) |
| `Super + Ctrl + C` | Izbornik za snimanje |
| `Alt + Print Screen` | Snimanje zaslona |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (pritisnite ponovno za zaustavljanje) |
| `Super + Print Screen` | Odabir boje |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta u međuspremnik |
| `Super + Alt + [` | Smanji preklapanje web-kamere tijekom snimanja |
| `Super + Alt + ]` | Povećaj preklapanje web-kamere tijekom snimanja |
| `Alt + Shift + L` | Kopiraj trenutni URL iz web-aplikacije ili preglednika |
| `Alt + Shift + D` | Preuzmi videozapis s trenutne stranice u `~/Videos` |
| `Alt + Space` | Pokreni/zaustavi diktiranje (zahtijeva _Setup > Defaults > Dictation_) |
| `Right Alt` | Drži za diktiranje (zahtijeva _Setup > Defaults > Dictation_) |

Kod snimanja zaslona tipkovnički prečac prvo pita koji zvuk želite, zatim započinje snimanje. Pritisnite ga ponovno za zaustavljanje. Pogledajte [snimke zaslona i snimanje](14-screenshots-recording.md) za pojedinosti.

Sve mogućnosti snimanja dostupne su i pod _Trigger > Capture_ u izborniku Omarchy (`Super + Space`).

## Obavijesti

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + ,` | Djeluj na najnoviju obavijest: otvori je ili pritisni njezinu jedinu tipku, odaberi među njezinim izborima ili je odbaci kada ih nema |
| `Super + Shift + ,` | Odbaci sve obavijesti |
| `Super + Ctrl + ,` | Upravljaj obavijestima tipkovnicom |
| `Super + Alt + ,` | Odbaci najnoviju obavijest |
| `Super + Shift + Alt + ,` | Otvori povijest obavijesti |
| `Super + Ctrl + Alt + ,` | Prebaci utišavanje obavijesti |

## Stil

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + T` | Odaberi novu temu (također `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Odaberi pozadinu teme (također `Super + Ctrl + Space`) |
| `Super + Backspace` | Prebaci prozirnost na prozoru |
| `Super + Ctrl + Backspace` | Prebaci kvadratni omjer za jedan prozor |

Dodajte vlastite pozadinske slike pomoću _Install > Style > Background_ u izborniku Omarchy.

Sve mogućnosti stila dostupne su i pod _Appearance_ u izborniku Omarchy (`Super + Space`).

## Prebacivanja

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + I` | Prebaci zaključavanje pri neaktivnosti |
| `Super + Ctrl + Delete` | Uključi/isključi zaslon prijenosnog računala |
| `Super + Ctrl + Alt + Delete` | Prebaci zrcaljenje zaslona prijenosnog računala |
| `Super + Shift + Space` | Prebaci gornju traku |
| `Shift + Play` | Prebaci na sljedeći izvor medija |
| `Super + Shift + Backspace` | Prebaci razmake između prozora |
| `Super + Ctrl + Alt + F` | Prebaci radnu površinu preko cijelog zaslona (gornja traka + razmaci između prozora) |

## Podsjetnici

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + R` | Postavi podsjetnik |
| `Super + Ctrl + Alt + R` | Pogledaj sve podsjetnike |
| `Super + Ctrl + Shift + R` | Izbriši sve podsjetnike |

## Kratke obavijesti

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Super + Ctrl + Alt + T` | Prikaži vrijeme kao obavijest |
| `Super + Ctrl + Alt + B` | Prikaži bateriju kao obavijest |
| `Super + Ctrl + Alt + W` | Prebaci vremensku prognozu kao obavijest |

## Tmux

Većina tipkovničkih prečaca za Tmux počinje tipkom prefiksa: pritisnite je, pustite je, zatim pritisnite sljedeću tipku. Prefiks je `Ctrl + Space` (`Ctrl + B` također radi). Ove tipkovničke prečace možete promijeniti u `~/.config/tmux/tmux.conf`. Pogledajte [terminal](25-terminal.md#tmux) za objašnjenje što je Tmux.

### Okna

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Prefix + v` | Podijeli okno pokraj (okomito) |
| `Prefix + h` | Podijeli okno ispod (vodoravno) |
| `Prefix + x` | Ukloni okno |
| `Prefix + z` | Prebaci zum okna (cijeli zaslon) |
| `Alt + Return` | Podijeli okno ispod (bez prefiksa) |
| `Alt + Shift + Return` | Podijeli okno pokraj (bez prefiksa) |
| `Alt + Escape` | Ukloni okno (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Kreći se između okna |
| `Ctrl + Alt + Shift + Arrows` | Promijeni veličinu okna |

### Prozori

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Prefix + c` | Novi prozor |
| `Prefix + k` | Ukloni prozor |
| `Prefix + r` | Preimenuj prozor |
| `Alt + 1-9` | Idi na određeni prozor |
| `Alt + Arrow Left/Right` | Kreći se između prozora |
| `Alt + Shift + Arrow Left/Right` | Premjesti prozor ulijevo/udesno |

### Sesije

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Prefix + C` | Nova sesija |
| `Prefix + K` | Ukloni sesiju |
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
| `Prefix + :` | Naredbeni redak |

### Funkcije rasporeda za Tmux

Te se funkcije moraju pokrenuti unutar sesije Tmux. Pogledajte [funkcije rasporeda za Tmux](25-terminal.md#tmux-layout-functions) da vidite kako svaka od njih izgleda.

| Naredba | Funkcija |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Stvori razvojni raspored s uređivačem, AI-jem i terminalom |
| `tdlm <ai> [<second_ai>]` | Stvori razvojni raspored po poddirektoriju |
| `tds` | Stvori razvojni kvadrat s uređivačem, promatračem razlika, terminalom i aplikacijom opencode |
| `tsl <count> <command>` | Stvori raspored roja s više okna |

## Terminal Ghostty

Ghostty je jedan od [terminala](25-terminal.md) koje možete instalirati pomoću _Install > Terminal_ u izborniku Omarchy.

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `Ctrl + Shift + E` | Nova podjela ispod |
| `Ctrl + Shift + O` | Nova podjela pokraj |
| `Ctrl + Alt + Arrows` | Kreći se između podjela |
| `Super + Ctrl + Shift + Arrows` | Promijeni veličinu podjele za 10 redaka |
| `Super + Ctrl + Shift + Alt + Arrows` | Promijeni veličinu podjele za 100 redaka |
| `Ctrl + Shift + T` | Nova kartica |
| `Ctrl + Shift + Arrows` | Kreći se između kartica |
| `Alt + Numbers` | Idi na određenu karticu |
| `Shift + Pg Up/Down` | Listaj kroz povijest |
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
| `Space Space` | Otvori datoteku putem neizrazitog pretraživanja |
| `Space E` | Prebaci bočnu traku |
| `Space G G` | Prikaži kontrole za git |
| `Space S G` | Pretraži sadržaj datoteke |
| `Ctrl + W W` | Skači između bočne trake i uređivača |
| `Ctrl + Left/right arrow` | Promijeni veličinu bočne trake |
| `Shift + H` | Idi na lijevu karticu datoteke |
| `Shift + L` | Idi na desnu karticu datoteke |
| `Space B D` | Zatvori karticu datoteke |

### Dok ste u bočnoj traci

| Tipkovnički prečac | Funkcija |
| --- | --- |
| `A` | Dodaj novu datoteku u nadređeni direktorij |
| `Shift + A` | Dodaj novi poddirektorij u nadređeni direktorij |
| `D` | Izbriši označenu datoteku/direktorij |
| `M` | Premjesti označenu datoteku/direktorij |
| `R` | Preimenuj označenu datoteku/direktorij |
| `?` | Prikaži pomoć za sve naredbe |

[Pogledajte sve tipkovničke prečace za Neovim koje konfigurira LazyVim](https://www.lazyvim.org/keymaps).

## Brzi emojiji

Možete upotrijebiti `Super + Ctrl + E` za prikaz potpunog odabira emojija koji vaš odabir upisuje izravno u aplikaciju u kojoj se nalazite ili možete upotrijebiti ove mogućnosti brzog pristupa. Pritisnite `Shift + CapsLock`, pustite, zatim upišite dvije tipke koje slijede.

| Tipkovnički prečac | EM | Trag |
| --- | -- | --- |
| `Shift + CapsLock M S` | 😄 | osmijeh |
| `Shift + CapsLock M C` | 😂 | plač |
| `Shift + CapsLock M L` | 😍 | ljubav |
| `Shift + CapsLock M V` | ✌️ | pobjeda |
| `Shift + CapsLock M H` | ❤️ | srce |
| `Shift + CapsLock M Y` | 👍 | da |
| `Shift + CapsLock M N` | 👎 | ne |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | želja |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | poljubac |
| `Shift + CapsLock M E` | 🙄 | kolutanje očima |
| `Shift + CapsLock M I` | 😉 | namigivanje |
| `Shift + CapsLock M P` | 🙏 | molitva |
| `Shift + CapsLock M D` | 🤤 | slinjenje |
| `Shift + CapsLock M M` | 💰 | novac |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | zdravica |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | ruka |
| `Shift + CapsLock M B` |🤯 | raznesena glava |

## Brza dovršavanja

| Tipkovnički prečac | Dovršavanje |
| --- | --- |
| `Shift + CapsLock Space Space` | — (duga crtica) |
| `Shift + CapsLock Space N` | Vaše ime (kako je uneseno pri postavljanju) |
| `Shift + CapsLock Space E` | Vaša e-pošta (kako je unesena pri postavljanju) |

Možete dodati još vlastitih uređivanjem `~/.XCompose`, zatim pokretanjem `omarchy restart xcompose` u terminalu kako bi se promjene primijenile.
