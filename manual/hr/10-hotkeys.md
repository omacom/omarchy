# Tipkovni prečaci

Ovo je referenca za svaki tipkovni prečac koji Omarchy postavlja. Ne morate je učiti napamet: `Super + K` prikazuje sve glavne tipkovne prečace na zaslonu (`Super + Alt + K` za Tmux i `Super + Ctrl + K` za Herdr). Ako tek počinjete, prvo pročitajte [prozori i radni prostori](08-navigation.md).

Super je tipka Windows na PC tipkovnici, a Command na Mac tipkovnici.

## Kako su tipkovni prečaci raspoređeni

Svaki tipkovni prečac nalazi se na jednoj ravni, određenoj svojim modifikatorima, i svaka ravan ima jedan zadatak. To sprječava da se tipkovni prečaci međusobno pomiješaju i znači da obično možete pogoditi gdje se nešto nalazi.

| Ravan | Što se tamo nalazi | Primjeri |
| --- | --- | --- |
| `Super + tipka` | Sustav: prozori, radni prostori, rasporedi i glavni izbornici | `Super + Space` izbornik Omarchy, `Super + W` zatvori prozor, `Super + F` cijeli zaslon |
| `Super + Shift + tipka` | Aplikacije | `Super + Shift + B` preglednik, `Super + Shift + E` e-pošta, `Super + Shift + N` uređivač |
| `Super + Ctrl + tipka` | Ploče i izbornici sustava | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` mreža, `Super + Ctrl + C` izbornik za snimanje |
| `Super + Ctrl + Alt + tipka` | Brze radnje i obavijesti | `Super + Ctrl + Alt + T` prikaži vrijeme, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` snimka zaslona |

Dodavanje tipke `Alt` tipkovnom prečacu daje vam varijantu iste stvari, nikad nešto nepovezano:

- `Super + Shift + B` otvara preglednik; `Super + Shift + Alt + B` otvara privatni prozor
- `Super + Shift + E` otvara e-poštu; `Super + Shift + Alt + E` započinje novu e-poštu
- `Super + F` prelazi na cijeli zaslon; `Super + Alt + F` prelazi na cijelu širinu
- `Super + Ctrl + C` otvara izbornik za snimanje; `Super + Ctrl + Alt + C` preskače izbornik i snima snimku zaslona

Kada dodajete tipkovni prečac:

1. Odaberite ravan prema onome što radi, zatim odaberite tipku.
2. Nemojte premještati postojeći tipkovni prečac da biste napravili mjesta. Pronađite slobodnu tipku na pravoj ravni.
3. Tipku `Alt` koristite samo za varijantu tipkovnog prečaca bez nje.

Nekoliko tipkovnih prečaca krši ova pravila jer su praktični. `Shift` sa strelicom ili `Tab` pomiče ili obrće umjesto da otvara aplikaciju, a `Print`, medijske tipke, `Alt + Tab` i `Ctrl + Alt + Del` rade onako kako rade posvuda drugdje. To su iznimke, a ne obrasci za kopiranje.

Ako vam zadana postavka ne odgovara (recimo da želite `Super + Shift + S` za snimke zaslona kao u sustavu Windows), ponovno je dodijelite pod _Setup > Keyboard > Keybindings_ u izborniku Omarchy.

## Navigacija

Pogledajte [prozori i radni prostori](08-navigation.md) za obilazak ovih prečaca.

### Izbornici i pomoć

| Prečac | Funkcija |
| --- | --- |
| `Super + Space` | Izbornik Omarchy (aplikacije i sve ostalo) |
| `Super + Alt + Space` | Mreža aplikacija |
| `Super + D` | Započni ili prestani razgovarati s Omavoice (reci "stop" za kraj) |
| `Super + Escape` | Izbornik sustava (obustavi, ponovno pokreni itd.) |
| `Super + Ctrl + L` | Zaključaj računalo |
| `Super + K` | Prikaži sve tipkovne prečace |
| `Super + Alt + K` | Prikaži tipkovne prečace za tmux |
| `Super + Ctrl + K` | Prikaži tipkovne prečace za herdr |
| `Super + I` | Prebaci jezik unosa (s više od jednog rasporeda ili načina unosa) |
| `Super + Shift + I` | Vrati prethodni jezik unosa |

### Prozori i fokus

| Prečac | Funkcija |
| --- | --- |
| `Super + W` ili `Super + Q` | Zatvori prozor |
| `Ctrl + Alt + Del` | Zatvori sve prozore |
| `Super + M` | Minimiziraj prozor na dock |
| `Super + T` | Prebaci prozor između popločanog i plutajućeg načina |
| `Super + J` | Prebaci položaj prozora (vodoravno/okomito) |
| `Super + O` | Prebaci iskačući prozor u sticky'n'floating |
| `Super + F` | Prikaži na cijelom zaslonu |
| `Super + Alt + F` | Raširi na cijelu širinu |
| `Super + Ctrl + F` | Cijeli zaslon unutar prozora |
| `Super + Arrow` | Pomakni fokus na prozor u smjeru strelice, prelazeći na monitor s te strane na rubu zaslona |
| `Super + Shift + Arrow` | Zamijeni prozor s drugim u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Left Mouse` | Povuci prozor uokolo |
| `Super + Right Mouse` | Promijeni veličinu prozora |
| `Alt + Tab` | Kreći se naprijed kroz prozore na aktivnom radnom prostoru |
| `Alt + Shift + Tab` | Kreći se nazad kroz prozore na aktivnom radnom prostoru |

### Rasporedi

| Prečac | Funkcija |
| --- | --- |
| `Super + L` | Kreći se kroz rasporede dwindle, floating i scrolling |
| `Super + Alt + L` | Kreći se kroz rasporede obrnutim redoslijedom |

### Radni prostori

| Prečac | Funkcija |
| --- | --- |
| `Super + 1…9/0` | Skoči na određeni radni prostor (0 je 10) na monitoru u fokusu |
| `Super + Tab` | Skoči na sljedeći radni prostor na monitoru u fokusu |
| `Super + Shift + Tab` | Skoči na prethodni radni prostor na monitoru u fokusu |
| `Super + Ctrl + Tab` | Skoči na prijašnji radni prostor na monitoru u fokusu |
| `Super + Shift + 1…9/0` | Premjesti prozor na radni prostor na monitoru u fokusu |
| `Super + Shift + Alt + 1…9/0` | Premjesti prozor na radni prostor na monitoru u fokusu bez praćenja |
| `Super + Scroll Wheel` | Listaj kroz radne prostore na monitoru u fokusu |
| `Super + S` | Prebaci puni scratchpad |
| `Super + Alt + S` | Premjesti prozor na puni scratchpad |
| `Super + U` | Prikaži ili sakrij radni prostor agenata, gdje agenti rade izvan tvog puta |
| `Super + tipka iznad Tab` (grave na američkim rasporedima) | Prebaci Quake konzolu |
| `Super + Shift + tipka iznad Tab` (grave na američkim rasporedima) | Premjesti prozor na Quake konzolu |

Na dodirnoj podlozi, povlačenja s tri i četiri prsta prebacuju radne prostore, pomiču prozore i otvaraju izbornik i Quake konzolu; pogledajte [tipkovnica, miš i dodirna podloga](35-keyboard-mouse-trackpad.md) za geste.

### Monitori i zumiranje

| Prečac | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Premjesti prozor na monitor u tom smjeru |
| `Super + Shift + Alt + Arrows` | Premjesti radni prostor na monitor u tom smjeru |
| `Ctrl + Alt + Tab`| Kreći fokus naprijed kroz monitore |
| `Ctrl + Alt + Shift + Tab`| Kreći fokus nazad kroz monitore |
| `Super + /` | Korak naprijed kroz opcije skaliranja monitora |
| `Super + Alt + /` | Korak nazad kroz opcije skaliranja monitora |
| `Super + Ctrl + Z` | Povećaj prikaz na zaslonu (ponovi za veće povećanje) |
| `Super + Ctrl + Alt + Z` | Potpuno smanji prikaz zaslona |

### Promjena veličine prozora

| Prečac | Funkcija |
| --- | --- |
| `Super + Minus` | Proširi prozor ulijevo |
| `Super + Equal` | Smanji prozor ulijevo |
| `Super + Shift + Minus` | Smanji prozor prema gore |
| `Super + Shift + Equal` | Proširi prozor prema dolje |
| `Super + Alt + Minus/Equal` | Ista promjena veličine u manjim koracima |
| `Super + Ctrl + Minus/Equal` | Ista promjena veličine u većim koracima |
| `Super + Alt + Home` | Spremi širinu prozora |
| `Super + Home` | Vrati spremljenu širinu prozora |

Promjena veličine koristi dvije tipke desno od 0, bez obzira na to što vaša tipkovnica na njima otiskuje: `-` i `=` na američkim tipkovnicama, `+` i `´` na danskim i švedskim, `+` i `\` na norveškim, `ß` i `´` na njemačkim, `'` i `¡` na španjolskim te `-` i `^` na japanskim (JIS). `Super + K` ih navodi onako kako ih vaša tipkovnica otiskuje. Na JIS-u je `Super + ^` isto što i `Super + Equal`, dok je `Super + Shift + -` (koji upisuje `=`) isto što i `Super + Shift + Minus`. Skaliranje monitora i upravitelj lozinki koriste `/`; na rasporedima koji `/` upisuju samo uz Shift, kao što to čini većina europskih, umjesto toga koriste tipku lijevo od desnog Shifta (`-` na danskim i njemačkim).

### Grupe prozora

| Prečac | Funkcija |
| --- | --- |
| `Super + G` | Prebaci grupiranje prozora |
| `Super + Alt + G` | Izvuci prozor iz grupe |
| `Super + Alt + Tab` | Kreći se između prozora u grupi |
| `Super + Alt + Shift + Tab` | Kreći se nazad između prozora u grupi |
| `Super + Alt + Scroll Wheel` | Kreći se između prozora u grupi |
| `Super + Alt + 1/2/3/4/5` | Skoči na određeni prozor u grupi |
| `Super + Alt + Arrow` | Premjesti prozor u grupu u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Ctrl + Left/Right` | Kreći se između prozora unutar popločane grupe |

## Kontrole sustava

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ploča za zvuk    |
| `Super + Ctrl + B`           | Ploča za Bluetooth    |
| `Super + Ctrl + N`           | Ploča za Wifi/mrežu    |
| `Super + Ctrl + D`           | Ploča za zaslon    |
| `Super + Ctrl + P`           | Ploča za napajanje    |
| `Super + Ctrl + X`           | Ploča za agente    |
| `Super + Ctrl + Alt + D`           | Ploča za kalendar    |
| `Super + Ctrl + Alt + E`           | Ploča za svjetski sat    |
| `Super + Ctrl + 1-9`           | Prebaci ploču trake prema položaju    |
| `Super + Ctrl + S` | Izbornik za dijeljenje (putem LocalSend) |
| `Super + Ctrl + C` | Izbornik za snimanje (snimka zaslona, snimanje, birač boja) |
| `Super + Ctrl + O` | Izbornik za prebacivanje |
| `Super + Ctrl + H` | Izbornik za hardver |
| `Super + Ctrl + E` | Birač emojija |
| `Super + Ctrl + .` | Transkodiraj medije |
| `Super + Shift + Ctrl + A` | Pokreni zadanog agenta |
| `Power` tipka | Izbornik sustava |
| `Super + Shift + Copilot` tipka | Izbornik Omarchy |

## Prilagodbe

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimalna svjetlina zaslona |
| `Shift + Brightness Down` | Minimalna svjetlina zaslona |
| `Alt + Brightness Up/Down` | Precizne promjene svjetline od 1% |
| `Alt + Volume Up/Down` | Precizne promjene glasnoće od 1% |
| `Keyboard Brightness Up/Down` | Pozadinsko osvjetljenje tipkovnice jače/slabije |
| `Keyboard Backlight` | Kreći se kroz razine pozadinskog osvjetljenja tipkovnice |
| `Ctrl + Brightness Up/Down` | Pozadinsko osvjetljenje tipkovnice jače/slabije, na tipkovnicama bez vlastitih tipki |
| `Mic Mute` | Utišaj mikrofon |
| `Shift + Mute` | Prebaci izlaz zvuka |
| `Touchpad Toggle` | Uključi ili isključi dodirnu podlogu |
| `Display` tipka | Kreći se kroz raspored radnog prostora |
| `Alt + Play` | Sljedeća skladba |
| `Alt + Shift + Play` | Prethodna skladba |

## Pokretanje aplikacija

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminal |
| `Super + Ctrl + Return` | Herdr (upravitelj agenata) |
| `Super + Shift + Return` ili `Super + Shift + B`  | Preglednik    |
| `Super + Shift + Alt + B`           | Preglednik (privatno/inkognito)    |
| `Super + Shift + F`           | Upravitelj datoteka    |
| `Super + Shift + Alt + F`           | Upravitelj datoteka u cwd-u terminala    |
| `Super + Shift + M`           | Glazba (Spotify)    |
| `Super + Shift + Alt + M`           | Glazba (cliamp)    |
| `Super + Shift + /`           | Upravitelj lozinki (1password)    |
| `Super + Shift + Q` ili tipka `Calculator`  | Kalkulator (Omacalc)    |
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

Promijenite ili dodajte tipkovne prečace pod _Setup > Keyboard > Keybindings_.

U izdanju za Kinu tipkovni prečaci za usluge koje ne rade u kontinentalnoj Kini vode do njihovih lokalnih zamjena: `Super + Shift + A` otvara DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap i `Super + Shift + X` Weibo. Tipkovni prečaci za Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos tamo ostaju nedodijeljeni.

## Univerzalni međuspremnik

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + A`           | Odaberi sve u aplikacijama koje podržavaju `Ctrl + A`    |
| `Super + C`           | Kopiraj    |
| `Super + X`           | Izreži (ne u terminalu)    |
| `Super + V`           | Zalijepi    |
| `Super + Ctrl + V`           | Upravitelj međuspremnika    |

Oni rade posvuda, uključujući terminal. Pogledajte [međuspremnik](11-unified-clipboard-history.md).

## Snimanje

| Prečac              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Snimka zaslona                      |
| `Super + Ctrl + Alt + C`            | Snimka zaslona (ista snimka, za tipkovnice bez tipke Print Screen) |
| `Super + Ctrl + C` | Izbornik za snimanje |
| `Alt + Print Screen`            | Snimanje zaslona                     |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (pritisni ponovno za zaustavljanje) |
| `Super + Print Screen` | Birač boja |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta u međuspremnik |
| `Super + Alt + [` | Smanji preklapanje web-kamere tijekom snimanja |
| `Super + Alt + ]` | Povećaj preklapanje web-kamere tijekom snimanja |
| `Alt + Shift + L` | Kopiraj trenutni URL iz web-aplikacije ili preglednika |
| `Alt + Shift + D` | Preuzmi video na trenutnoj stranici u `~/Videos` |
| `Alt + Space` | Pokreni/zaustavi diktiranje (zahtijeva _Setup > Defaults > Dictation_) |
| `Right Alt` | Drži za diktiranje (zahtijeva _Setup > Defaults > Dictation_) |

Kod snimanja zaslona tipkovni prečac prvo pita koji zvuk želite, a zatim započinje snimanje. Pritisnite ga ponovno za zaustavljanje. Pogledajte [snimke zaslona i snimanje](14-screenshots-recording.md) za pojedinosti.

Sve opcije snimanja dostupne su i pod _Trigger > Capture_ u izborniku Omarchy (`Super + Space`).

## Obavijesti

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + ,` | Djeluj na najnoviju obavijest: otvori je ili pritisni njezinu jedinu tipku, odaberi među njezinim izborima ili je odbaci kada ih nema  |
| `Super + Shift + ,` | Odbaci sve obavijesti |
| `Super + Ctrl + ,` | Upravljaj obavijestima tipkovnicom  |
| `Super + Alt + ,` | Odbaci najnoviju obavijest  |
| `Super + Shift + Alt + ,` | Otvori povijest obavijesti  |
| `Super + Ctrl + Alt + ,` | Prebaci utišavanje obavijesti  |

## Stil

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Odaberi novu temu (također `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Odaberi pozadinu teme (također `Super + Ctrl + Space`) |
| `Super + Backspace` | Prebaci prozirnost prozora |
| `Super + Ctrl + Backspace` | Prebaci kvadratni omjer jednog prozora |

Dodajte vlastite pozadinske slike putem _Appearance > Background > Install_ u izborniku Omarchy.

Sve opcije stila dostupne su i pod _Appearance_ u izborniku Omarchy (`Super + Space`).

## Prebacivanja

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Prebaci zaključavanje u mirovanju |
| `Super + Ctrl + Delete` | Uključi/isključi zaslon prijenosnog računala |
| `Super + Ctrl + Alt + Delete` | Prebaci zrcaljenje zaslona prijenosnog računala |
| `Super + Shift + Space` | Prebaci gornju traku  |
| `Shift + Play` | Prebaci na sljedeći izvor medija |
| `Super + Shift + Backspace` | Prebaci razmake među prozorima |
| `Super + Ctrl + Alt + F` | Prebaci radnu površinu na cijelom zaslonu (gornja traka + razmaci među prozorima) |

## Podsjetnici

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Postavi podsjetnik  |
| `Super + Ctrl + Alt + R` | Pogledaj sve podsjetnike  |
| `Super + Ctrl + Shift + R` | Obriši sve podsjetnike  |

## Kratke obavijesti

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Prikaži vrijeme kao obavijest  |
| `Super + Ctrl + Alt + B` | Prikaži bateriju kao obavijest  |
| `Super + Ctrl + Alt + W` | Prebaci vremenske prilike kao obavijest  |

## Tmux

Većina tipkovnih prečaca za Tmux započinje tipkom prefiksa: pritisnite je, pustite, zatim pritisnite sljedeću tipku. Prefiks je `Ctrl + Space` (`Ctrl + B` također radi). Ove tipkovne prečace možete promijeniti u `~/.config/tmux/tmux.conf`. Pogledajte [terminal](25-terminal.md#tmux) da biste saznali što je Tmux.

### Okna

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + v` | Podijeli okno uz postojeće (okomito) |
| `Prefix + h` | Podijeli okno ispod (vodoravno) |
| `Prefix + x` | Zatvori okno |
| `Prefix + z` | Prebaci zumiranje okna (cijeli zaslon) |
| `Alt + Return` | Podijeli okno ispod (bez prefiksa) |
| `Alt + Shift + Return` | Podijeli okno uz postojeće (bez prefiksa) |
| `Alt + Escape` | Zatvori okno (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Kreći se između okna |
| `Ctrl + Alt + Shift + Arrows` | Mijenjaj veličinu okna |

### Prozori

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + c` | Novi prozor |
| `Prefix + k` | Zatvori prozor |
| `Prefix + r` | Preimenuj prozor |
| `Alt + 1-9` | Idi na određeni prozor |
| `Alt + Arrow Left/Right` | Kreći se između prozora |
| `Alt + Shift + Arrow Left/Right` | Premjesti prozor lijevo/desno |

### Sesije

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nova sesija |
| `Prefix + K` | Zatvori sesiju |
| `Prefix + R` | Preimenuj sesiju |
| `Prefix + N` | Sljedeća sesija |
| `Prefix + P` | Prethodna sesija |
| `Alt + Arrow Up/Down` | Kreći se između sesija |
| `Prefix + s` | Prikaži popis sesija |
| `Prefix + d` | Odspoji se od sesije |

### Način kopiranja (u stilu vi)

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + [` | Uđi u način kopiranja |
| `v` | Započni odabir (u načinu kopiranja) |
| `y` | Kopiraj odabir (u načinu kopiranja) |

### Općenito

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ponovno učitaj konfiguraciju |
| `Prefix + ?` | Prikaži tipkovne prečace za Tmux |
| `Prefix + :` | Naredbeni redak |

### Funkcije rasporeda za Tmux

Te se funkcije moraju pokrenuti unutar Tmux sesije. Pogledajte [funkcije rasporeda za Tmux](25-terminal.md#tmux-layout-functions) da biste vidjeli kako svaka od njih izgleda.

| Naredba | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Stvori razvojni raspored s uređivačem, AI-jem i terminalom |
| `tdlm <ai> [<second_ai>]` | Stvori razvojni raspored po poddirektoriju |
| `tds` | Stvori razvojni kvadrat s uređivačem, promatračem diff-a, terminalom i opencode |
| `tsl <count> <command>` | Stvori raspored roja s više okna |

## Terminal Ghostty

Ghostty je jedan od [terminala](25-terminal.md) koje možete instalirati putem _Install > Terminal_ u izborniku Omarchy.

| Prečac                  | Funkcija              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova podjela ispod |
| `Ctrl + Shift + O` | Nova podjela uz postojeće |
| `Ctrl + Alt + Arrows` | Kreći se između podjela |
| `Super + Ctrl + Shift + Arrows` | Promijeni veličinu podjele za 10 redaka |
| `Super + Ctrl + Shift + Alt + Arrows` | Promijeni veličinu podjele za 100 redaka |
| `Ctrl + Shift + T` | Nova kartica  |
| `Ctrl + Shift + Arrows` | Kreći se između kartica |
| `Alt + Numbers` | Idi na određenu karticu |
| `Shift + Pg Up/Down` | Listaj povijest |
| `Ctrl + Left mouse` | Otvori poveznicu u pregledniku |

## Upravitelj datoteka

| Prečac              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Idi na stazu                     |
| `Space`               | Pregledaj datoteku (strelice služe za navigaciju) |
| `Alt + Up`       | Idi gore u nadređenu mapu        |

## Neovim (s lazyvimom)

### Navigacija

| Prečac                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Prikaži opcije naredbi            |
| `Space Space`              | Otvori datoteku putem neizrazitog pretraživanja      |
| `Space E`                  | Prebaci bočnu traku                  |
| `Space G G`                | Prikaži git kontrole               |
| `Space S G`                | Pretraži sadržaj datoteke             |
| `Ctrl + W W`               | Skači između bočne trake i uređivača |
| `Ctrl + Left/right arrow`  | Promijeni veličinu bočne trake          |
| `Shift + H`                      | Idi na lijevu karticu datoteke             |
| `Shift + L`                      | Idi na desnu karticu datoteke            |
| `Space B D`                | Zatvori karticu datoteke                  |

### Dok ste u bočnoj traci

| Prečac                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `A`                        | Dodaj novu datoteku u nadređeni direktorij      |
| `Shift + A`                | Dodaj novi poddirektorij u nadređeni direktorij    |
| `D`                        | Izbriši istaknutu datoteku/direktorij     |
| `M`                        | Premjesti istaknutu datoteku/direktorij       |
| `R`                        | Preimenuj istaknutu datoteku/direktorij     |
| `?`                        | Prikaži pomoć za sve naredbe      |

[Pogledajte sve tipkovne prečace za Neovim koje konfigurira LazyVim](https://www.lazyvim.org/keymaps).

## Brzi emojiji

Možete koristiti `Super + Ctrl + E` da biste prikazali potpuni birač emojija koji vaš odabir upisuje izravno u aplikaciju u kojoj se nalazite, ili možete koristiti ove opcije za brzi pristup. Pritisnite `Shift + CapsLock`, pustite, zatim upišite dvije tipke koje slijede.

| Prečac       | EM | Nagovještaj       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | osmijeh      |
| `Shift + CapsLock M C` | 😂 | plač        |
| `Shift + CapsLock M L` | 😍 | ljubav       |
| `Shift + CapsLock M V` | ✌️ | pobjeda    |
| `Shift + CapsLock M H` | ❤️ | srce      |
| `Shift + CapsLock M Y` | 👍 | da        |
| `Shift + CapsLock M N` | 👎 | ne         |
| `Shift + CapsLock M F` | 🖕 | odjebi       |
| `Shift + CapsLock M W` | 🤞 | želja       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | poljubac       |
| `Shift + CapsLock M E` | 🙄 | kolutanje očima    |
| `Shift + CapsLock M I` | 😉 | namigivanje       |
| `Shift + CapsLock M P` | 🙏 | molitva |
| `Shift + CapsLock M D` | 🤤 | slinjenje      |
| `Shift + CapsLock M M` | 💰 | novac      |
| `Shift + CapsLock M X` | 🎉 | proslava |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | zdravica      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | ruka |
| `Shift + CapsLock M B` |🤯 | eksplodiranje |

## Brza dovršavanja

| Prečac       | Dovršavanje       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (duga crtica)   |
| `Shift + CapsLock Space N` | Vaše ime (kako je uneseno pri postavljanju)  |
| `Shift + CapsLock Space E` | Vaša e-pošta (kako je unesena pri postavljanju)  |

Možete dodati još vlastitih uređivanjem `~/.XCompose`, zatim pokretanjem `omarchy restart xcompose` u terminalu kako bi se promjene preuzele.
