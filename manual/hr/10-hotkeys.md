# Tipkovničke prečace

Ovo je referenca za svaku tipkovničku prečicu koju Omarchy postavlja. Ne morate je učiti napamet: `Super + K` prikazuje sve glavne prečice na zaslonu (`Super + Alt + K` za Tmux prečice i `Super + Ctrl + K` za Herdr prečice). Ako tek počinjete, prvo pročitajte [prozori i radni prostori](08-navigation.md).

Super je tipka Windows na PC tipkovnici i Command na Mac tipkovnici.

## Kako su tipkovničke prečice raspoređene

Svaka tipkovnička prečica sjedi na jednoj ravnini, određenoj svojim modifikatorima, a svaka ravnina ima jedan posao. To sprječava da se prečice međusobno zamute i znači da obično možete pogoditi gdje nešto živi.

| Ravnina | Što tamo živi | Primjeri |
| --- | --- | --- |
| `Super + key` | Sustav: prozori, radni prostori, rasporedi i osnovni izbornici | `Super + Space` izbornik Omarchy, `Super + W` zatvori prozor, `Super + F` cijeli zaslon |
| `Super + Shift + key` | Aplikacije | `Super + Shift + B` preglednik, `Super + Shift + E` e-pošta, `Super + Shift + N` uređivač |
| `Super + Ctrl + key` | Ploče i izbornici sustava | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` mreža, `Super + Ctrl + C` izbornik snimanja |
| `Super + Ctrl + Alt + key` | Brze radnje i obavijesti | `Super + Ctrl + Alt + T` prikaži vrijeme, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` snimka zaslona |

Dodavanje `Alt` tipkovničkoj prečici daje vam varijantu iste stvari, nikad nešto nepovezano:

- `Super + Shift + B` otvara preglednik; `Super + Shift + Alt + B` otvara privatni prozor
- `Super + Shift + E` otvara e-poštu; `Super + Shift + Alt + E` započinje novu
- `Super + F` prelazi na cijeli zaslon; `Super + Alt + F` prelazi na punu širinu
- `Super + Ctrl + C` otvara izbornik snimanja; `Super + Ctrl + Alt + C` preskače izbornik i snima snimku zaslona

Kada dodajete tipkovničku prečicu:

1. Odaberite ravninu prema tome što radi, zatim odaberite tipku.
2. Nemojte pomicati postojeću tipkovničku prečicu da biste napravili mjesta. Pronađite slobodnu tipku na pravoj ravnini.
3. Koristite `Alt` samo za varijantu tipkovničke prečice bez njega.

Nekoliko tipkovničkih prečica krši ova pravila jer su praktične. `Shift` sa strelicom ili `Tab` pomiče ili obrće umjesto da otvara aplikaciju, a `Print`, medijske tipke, `Alt + Tab` i `Ctrl + Alt + Del` rade onako kako rade posvuda drugdje. To su iznimke, a ne obrasci za kopiranje.

Ako vam zadana postavka ne odgovara (recimo da želite `Super + Shift + S` za snimke zaslona kao na Windowsima), ponovno je povežite pod _Setup > Keyboard > Keybindings_ u izborniku Omarchy.

## Navigacija

Pogledajte [prozori i radni prostori](08-navigation.md) za obilazak ovih mogućnosti.

### Izbornici i pomoć

| Tipkovnička prečica | Funkcija |
| --- | --- |
| `Super + Space` | Izbornik Omarchy (aplikacije i sve ostalo) |
| `Super + Alt + Space` | Mreža aplikacija |
| `Super + D` | Započni ili zaustavi dijalog s agentom (recite "stop" za kraj) |
| `Super + Escape` | Izbornik sustava (obustava, ponovno pokretanje itd.) |
| `Super + Ctrl + L` | Zaključaj računalo |
| `Super + K` | Prikaži sve tipkovničke prečice |
| `Super + Alt + K` | Prikaži tmux tipkovničke prečice |
| `Super + Ctrl + K` | Prikaži herdr tipkovničke prečice |
| `Super + I` | Promijeni jezik unosa (s više od jednog rasporeda ili metode unosa) |
| `Super + Shift + I` | Vrati jezik unosa natrag |

### Prozori i fokus

| Tipkovnička prečica | Funkcija |
| --- | --- |
| `Super + W` or `Super + Q` | Zatvori prozor |
| `Ctrl + Alt + Del` | Zatvori sve prozore |
| `Super + M` | Minimiziraj prozor na dock |
| `Super + T` | Prebaci prozor između popločavanja i plutajućeg načina |
| `Super + J` | Prebaci položaj prozora (vodoravno/okomito) |
| `Super + O` | Prebaci iskakanje prozora u sticky'n'floating |
| `Super + F` | Prijeđi na cijeli zaslon |
| `Super + Alt + F` | Prijeđi na punu širinu |
| `Super + Ctrl + F` | Prijeđi na cijeli zaslon unutar prozora |
| `Super + Arrow` | Pomakni fokus na prozor u smjeru strelice, prelazeći na monitor s te strane na rubu zaslona |
| `Super + Shift + Arrow` | Zamijeni prozor s drugim u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Left Mouse` | Povuci prozor okolo |
| `Super + Right Mouse` | Promijeni veličinu prozora |
| `Alt + Tab` | Kreći se prema naprijed kroz prozore na aktivnom radnom prostoru |
| `Alt + Shift + Tab` | Kreći se prema natrag kroz prozore na aktivnom radnom prostoru |

### Rasporedi

| Tipkovnička prečica | Funkcija |
| --- | --- |
| `Super + L` | Kreći se kroz dwindle, plutajući i pomični raspored |
| `Super + Alt + L` | Kreći se kroz rasporede obrnutim redoslijedom |

### Radni prostori

| Tipkovnička prečica | Funkcija |
| --- | --- |
| `Super + 1…9/0` | Skoči na određeni radni prostor (0 je 10) na fokusiranom monitoru |
| `Super + Tab` | Skoči na sljedeći radni prostor na fokusiranom monitoru |
| `Super + Shift + Tab` | Skoči na prethodni radni prostor na fokusiranom monitoru |
| `Super + Ctrl + Tab` | Skoči na prijašnji radni prostor na fokusiranom monitoru |
| `Super + Shift + 1…9/0` | Premjesti prozor na radni prostor na fokusiranom monitoru |
| `Super + Shift + Alt + 1…9/0` | Premjesti prozor na radni prostor na fokusiranom monitoru bez praćenja |
| `Super + Scroll Wheel` | Pomiči se kroz radne prostore na fokusiranom monitoru |
| `Super + S` | Prebaci puni scratchpad |
| `Super + Alt + S` | Premjesti prozor na puni scratchpad |
| `Super + U` | Prikaži ili sakrij radni prostor agenta, gdje agenti rade izvan vašeg puta |
| `Super + the key above Tab` (grave on US layouts) | Prebaci Quake konzolu |
| `Super + Shift + the key above Tab` (grave on US layouts) | Premjesti prozor na Quake konzolu |

Na dodirnoj ploči, povlačenja s tri i četiri prsta mijenjaju radne prostore, pomiču prozore i otvaraju izbornik i Quake konzolu; pogledajte [tipkovnica, miš i trackpad](35-keyboard-mouse-trackpad.md) za geste.

### Monitori i zumiranje

| Tipkovnička prečica | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Premjesti prozor na monitor u tom smjeru |
| `Super + Shift + Alt + Arrows` | Premjesti radni prostor na monitor u tom smjeru |
| `Ctrl + Alt + Tab`| Kreći fokus prema naprijed kroz monitore |
| `Ctrl + Alt + Shift + Tab`| Kreći fokus prema natrag kroz monitore |
| `Super + /` | Korak naprijed kroz opcije skaliranja monitora |
| `Super + Alt + /` | Korak natrag kroz opcije skaliranja monitora |
| `Super + Ctrl + Z` | Zumiraj zaslon (ponovite za veće zumiranje) |
| `Super + Ctrl + Alt + Z` | Potpuno odzumiraj sa zaslona |

### Promjena veličine prozora

| Tipkovnička prečica | Funkcija |
| --- | --- |
| `Super + Minus` | Proširi prozor ulijevo |
| `Super + Equal` | Smanji prozor ulijevo |
| `Super + Shift + Minus` | Smanji prozor prema gore |
| `Super + Shift + Equal` | Proširi prozor prema dolje |
| `Super + Alt + Minus/Equal` | Ista promjena veličine u manjim koracima |
| `Super + Ctrl + Minus/Equal` | Ista promjena veličine u većim koracima |
| `Super + Alt + Home` | Spremi širinu prozora |
| `Super + Home` | Vrati spremljenu širinu prozora |

Promjena veličine koristi dvije tipke desno od 0, što god vaša tipkovnica na njima ispisuje: `-` i `=` na američkim tipkovnicama, `+` i `´` na danskim i švedskim, `+` i `\` na norveškim, `ß` i `´` na njemačkim, `'` i `¡` na španjolskim i `-` i `^` na japanskim (JIS). `Super + K` ih navodi onako kako ih vaša tipkovnica ispisuje. Na JIS-u, `Super + ^` je `Super + Equal`, dok je `Super + Shift + -` (koje upisuje `=`) `Super + Shift + Minus`. Skaliranje monitora i upravitelj lozinki koriste `/`; na rasporedima koji upisuju `/` samo sa Shiftom, kao što to čini većina europskih, umjesto toga koriste tipku lijevo od desnog Shifta (`-` na danskim i njemačkim).

### Grupe prozora

| Tipkovnička prečica | Funkcija |
| --- | --- |
| `Super + G` | Prebaci grupiranje prozora |
| `Super + Alt + G` | Izvuci prozor iz grupiranja |
| `Super + Alt + Tab` | Kreći se između prozora u grupiranju |
| `Super + Alt + Shift + Tab` | Kreći se unatrag između prozora u grupiranju |
| `Super + Alt + Scroll Wheel` | Kreći se između prozora u grupiranju |
| `Super + Alt + 1/2/3/4/5` | Skoči na određeni prozor u grupiranju |
| `Super + Alt + Arrow` | Premjesti prozor u grupiranje u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Ctrl + Left/Right` | Kreći se između prozora unutar popločane grupe |

## Kontrole sustava

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ploča zvuka    |
| `Super + Ctrl + B`           | Ploča Bluetootha    |
| `Super + Ctrl + N`           | Ploča Wi-Fi/mreže    |
| `Super + Ctrl + D`           | Ploča zaslona    |
| `Super + Ctrl + P`           | Ploča napajanja    |
| `Super + Ctrl + X`           | Ploča agenata    |
| `Super + Ctrl + Alt + D`           | Ploča kalendara    |
| `Super + Ctrl + Alt + E`           | Ploča svjetskog sata    |
| `Super + Ctrl + 1-9`           | Prebaci ploču trake prema položaju    |
| `Super + Ctrl + S` | Izbornik dijeljenja (putem LocalSend) |
| `Super + Ctrl + C` | Izbornik snimanja (snimka zaslona, snimanje, birač boja) |
| `Super + Ctrl + O` | Izbornik prebacivanja |
| `Super + Ctrl + H` | Izbornik hardvera |
| `Super + Ctrl + E` | Birač emojija |
| `Super + Ctrl + .` | Transkodiraj medije |
| `Super + Shift + Ctrl + A` | Pokreni svog zadanog agenta |
| `Power` key | Izbornik sustava |
| `Super + Shift + Copilot` key | Izbornik Omarchy |

## Prilagodbe

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimalna svjetlina zaslona |
| `Shift + Brightness Down` | Minimalna svjetlina zaslona |
| `Alt + Brightness Up/Down` | Precizne promjene svjetline od 1% |
| `Alt + Volume Up/Down` | Precizne promjene glasnoće od 1% |
| `Keyboard Brightness Up/Down` | Svjetlije/tamnije pozadinsko osvjetljenje tipkovnice |
| `Keyboard Backlight` | Kreći se kroz razine pozadinskog osvjetljenja tipkovnice |
| `Ctrl + Brightness Up/Down` | Svjetlije/tamnije pozadinsko osvjetljenje tipkovnice, na tipkovnicama bez vlastitih tipki |
| `Mic Mute` | Utišaj mikrofon |
| `Shift + Mute` | Promijeni izlaz zvuka |
| `Touchpad Toggle` | Uključi ili isključi dodirnu ploču |
| `Display` key | Kreći se kroz raspored radnog prostora |
| `Alt + Play` | Sljedeća pjesma |
| `Alt + Shift + Play` | Prethodna pjesma |

## Pokretanje aplikacija

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminal |
| `Super + Ctrl + Return` | Herdr (upravitelj agenata) |
| `Super + Shift + Return` or `Super + Shift + B`  | Preglednik    |
| `Super + Shift + Alt + B`           | Preglednik (privatni/incognito)    |
| `Super + Shift + F`           | Upravitelj datoteka    |
| `Super + Shift + Alt + F`           | Upravitelj datoteka u cwd terminala    |
| `Super + Shift + M`           | Glazba (Spotify)    |
| `Super + Shift + Alt + M`           | Glazba (cliamp)    |
| `Super + Shift + /`           | Upravitelj lozinki (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, nakon instalacije)    |
| `Super + Shift + T`           | Aktivnost (btop)    |
| `Super + Shift + N`           | Uređivač (Plain, ili vaš odabrani zadani)  |
| `Super + Shift + C`           | Kalendar ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-pošta ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nova e-pošta ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Glasnik (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Glasnik (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Glasnik (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Pisanje (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nova objava) |
| `Super + Shift + Y`           | YouTube |

Promijenite ili dodajte tipkovničke prečice pod _Setup > Keyboard > Keybindings_.

Na izdanju za Kinu, tipkovničke prečice za usluge koje ne rade u kontinentalnoj Kini vode na njihove lokalne zamjene: `Super + Shift + A` otvara DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap i `Super + Shift + X` Weibo. Tipkovničke prečice za Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos tamo su ostavljene nevezane.

## Univerzalni međuspremnik

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + A`           | Odaberi sve u aplikacijama koje podržavaju `Ctrl + A`    |
| `Super + C`           | Kopiraj    |
| `Super + X`           | Izreži (ne u terminalu)    |
| `Super + V`           | Zalijepi    |
| `Super + Ctrl + V`           | Upravitelj međuspremnika    |

One rade posvuda, uključujući terminal. Pogledajte [međuspremnik](11-unified-clipboard-history.md).

## Snimanje

| Tipkovnička prečica              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Snimka zaslona                      |
| `Super + Ctrl + Alt + C`            | Snimka zaslona (isti snimak, za tipkovnice bez tipke Print Screen) |
| `Super + Ctrl + C` | Izbornik snimanja |
| `Alt + Print Screen`            | Snimanje zaslona                     |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (pritisnite ponovno za zaustavljanje) |
| `Super + Print Screen` | Birač boja |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta u međuspremnik |
| `Super + Alt + [` | Smanji preklapanje web-kamere tijekom snimanja |
| `Super + Alt + ]` | Povećaj preklapanje web-kamere tijekom snimanja |
| `Alt + Shift + L` | Kopiraj trenutni URL iz web-aplikacije ili preglednika |
| `Alt + Shift + D` | Preuzmi video na trenutnoj stranici u `~/Videos` |
| `Alt + Space` | Pokreni/zaustavi diktiranje (zahtijeva _Setup > Defaults > Dictation_) |
| `Right Alt` | Drži za diktiranje (zahtijeva _Setup > Defaults > Dictation_) |

Kod snimanja zaslona, tipkovnička prečica prvo pita koji zvuk želite, zatim započinje snimanje. Pritisnite je ponovno za zaustavljanje. Pogledajte [snimke zaslona i snimanje](14-screenshots-recording.md) za detalje.

Sve opcije snimanja također su dostupne pod _Trigger > Capture_ u izborniku Omarchy (`Super + Space`).

## Obavijesti

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + ,` | Djeluj na najnoviju obavijest: otvori je ili pritisni njezin jedini gumb, odaberi iz njezinih izbora ili je odbaci kada ih nema  |
| `Super + Shift + ,` | Odbaci sve obavijesti |
| `Super + Ctrl + ,` | Upravljaj obavijestima tipkovnicom  |
| `Super + Alt + ,` | Odbaci najnoviju obavijest  |
| `Super + Shift + Alt + ,` | Otvori povijest obavijesti  |
| `Super + Ctrl + Alt + ,` | Prebaci utišavanje obavijesti  |

## Stil

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Odaberi novu temu (također `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Odaberi pozadinu teme (također `Super + Ctrl + Space`) |
| `Super + Backspace` | Prebaci prozirnost na prozoru |
| `Super + Ctrl + Backspace` | Prebaci kvadratni omjer za jedan prozor |

Dodajte vlastite pozadinske slike putem _Install > Style > Background_ u izborniku Omarchy.

Sve opcije stila također su dostupne pod _Appearance_ u izborniku Omarchy (`Super + Space`).

## Prebacivanja

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Prebaci zaključavanje pri mirovanju |
| `Super + Ctrl + Delete` | Prebaci zaslon prijenosnog računala uključen/isključen |
| `Super + Ctrl + Alt + Delete` | Prebaci zrcaljenje zaslona prijenosnog računala |
| `Super + Shift + Space` | Prebaci gornju traku  |
| `Shift + Play` | Prebaci na sljedeći izvor medija |
| `Super + Shift + Backspace` | Prebaci razmake među prozorima |
| `Super + Ctrl + Alt + F` | Prebaci radnu površinu na cijeli zaslon (gornja traka + razmaci među prozorima) |

## Podsjetnici

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Postavi podsjetnik  |
| `Super + Ctrl + Alt + R` | Pogledaj sve podsjetnike  |
| `Super + Ctrl + Shift + R` | Obriši sve podsjetnike  |

## Obavijesti

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Prikaži vrijeme kao obavijest  |
| `Super + Ctrl + Alt + B` | Prikaži bateriju kao obavijest  |
| `Super + Ctrl + Alt + W` | Prebaci vrijeme kao obavijest  |

## Tmux

Većina Tmux tipkovničkih prečica započinje tipkom prefiksa: pritisnite je, pustite, zatim pritisnite sljedeću tipku. Prefiks je `Ctrl + Space` (`Ctrl + B` također radi). Ove tipkovničke prečice možete promijeniti u `~/.config/tmux/tmux.conf`. Pogledajte [terminal](25-terminal.md#tmux) za objašnjenje što je Tmux.

### Okna

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + v` | Podijeli okno pored (okomito) |
| `Prefix + h` | Podijeli okno ispod (vodoravno) |
| `Prefix + x` | Ukloni okno |
| `Prefix + z` | Prebaci zumiranje okna (cijeli zaslon) |
| `Alt + Return` | Podijeli okno ispod (bez prefiksa) |
| `Alt + Shift + Return` | Podijeli okno pored (bez prefiksa) |
| `Alt + Escape` | Ukloni okno (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Kreći se između okana |
| `Ctrl + Alt + Shift + Arrows` | Promijeni veličinu okana |

### Prozori

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + c` | Novi prozor |
| `Prefix + k` | Ukloni prozor |
| `Prefix + r` | Preimenuj prozor |
| `Alt + 1-9` | Idi na određeni prozor |
| `Alt + Arrow Left/Right` | Kreći se između prozora |
| `Alt + Shift + Arrow Left/Right` | Premjesti prozor lijevo/desno |

### Sesije

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nova sesija |
| `Prefix + K` | Ukloni sesiju |
| `Prefix + R` | Preimenuj sesiju |
| `Prefix + N` | Sljedeća sesija |
| `Prefix + P` | Prethodna sesija |
| `Alt + Arrow Up/Down` | Kreći se između sesija |
| `Prefix + s` | Popiši sesije |
| `Prefix + d` | Odvoji se od sesije |

### Način kopiranja (vi-stil)

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + [` | Uđi u način kopiranja |
| `v` | Započni odabir (u načinu kopiranja) |
| `y` | Kopiraj odabir (u načinu kopiranja) |

### Općenito

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ponovno učitaj konfiguraciju |
| `Prefix + ?` | Prikaži Tmux tipkovničke prečice |
| `Prefix + :` | Naredbeni redak |

### Funkcije rasporeda Tmuxa

Ove funkcije moraju se pokrenuti unutar Tmux sesije. Pogledajte [Funkcije rasporeda Tmuxa](25-terminal.md#tmux-layout-functions) kako svaka izgleda.

| Naredba | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Stvori razvojni raspored s uređivačem, AI-jem i terminalom |
| `tdlm <ai> [<second_ai>]` | Stvori razvojni raspored po poddirektoriju |
| `tds` | Stvori razvojni kvadrat s uređivačem, promatračem razlika, terminalom i opencode |
| `tsl <count> <command>` | Stvori raspored roja s više okana |

## Ghostty Terminal

Ghostty je jedan od [terminala](25-terminal.md) koje možete instalirati putem _Install > Terminal_ u izborniku Omarchy.

| Tipkovnička prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova podjela ispod |
| `Ctrl + Shift + O` | Nova podjela pored |
| `Ctrl + Alt + Arrows` | Kreći se između podjela |
| `Super + Ctrl + Shift + Arrows` | Promijeni veličinu podjele za 10 redaka |
| `Super + Ctrl + Shift + Alt + Arrows` | Promijeni veličinu podjele za 100 redaka |
| `Ctrl + Shift + T` | Nova kartica  |
| `Ctrl + Shift + Arrows` | Kreći se između kartica |
| `Alt + Numbers` | Idi na određenu karticu |
| `Shift + Pg Up/Down` | Pomiči se kroz povijest |
| `Ctrl + Left mouse` | Otvori poveznicu u pregledniku |

## Upravitelj datoteka

| Tipkovnička prečica              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Idi na putanju                     |
| `Space`               | Pretpregled datoteke (strelice navigiraju) |
| `Alt + Up`       | Idi gore u nadređenu mapu        |

## Neovim (w/ lazyvim)

### Navigacija

| Tipkovnička prečica                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Prikaži opcije naredbi            |
| `Space Space`              | Otvori datoteku putem nejasnog pretraživanja      |
| `Space E`                  | Prebaci bočnu traku                  |
| `Space G G`                | Prikaži git kontrole               |
| `Space S G`                | Pretraži sadržaj datoteke             |
| `Ctrl + W W`               | Skači između bočne trake i uređivača |
| `Ctrl + Left/right arrow`  | Promijeni veličinu bočne trake          |
| `Shift + H`                      | Idi na lijevu karticu datoteke             |
| `Shift + L`                      | Idi na desnu karticu datoteke            |
| `Space B D`                | Zatvori karticu datoteke                  |

### Dok ste u bočnoj traci

| Tipkovnička prečica                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `A`                        | Dodaj novu datoteku u nadređeni direktorij      |
| `Shift + A`                | Dodaj novi poddirektorij u nadređeni direktorij    |
| `D`                        | Izbriši istaknutu datoteku/direktorij     |
| `M`                        | Premjesti istaknutu datoteku/direktorij       |
| `R`                        | Preimenuj istaknutu datoteku/direktorij     |
| `?`                        | Prikaži pomoć za sve naredbe      |

[Pogledajte sve Neovim tipkovničke prečice koje konfigurira LazyVim](https://www.lazyvim.org/keymaps).

## Brzi emojiji

Možete koristiti `Super + Ctrl + E` za prikaz potpunog birača emojija koji vaš odabir upisuje izravno u aplikaciju u kojoj se nalazite ili možete koristiti ove opcije brzog pristupa. Pritisnite `Shift + CapsLock`, pustite, zatim upišite dvije tipke koje slijede.

| Tipkovnička prečica       | EM | Trag       |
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
| `Shift + CapsLock M T` | 🥂 | nazdravljanje      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pozdrav |
| `Shift + CapsLock M A` |💪 | ruka |
| `Shift + CapsLock M B` |🤯 | oduševljenje |

## Brza dovršavanja

| Tipkovnička prečica       | Dovršavanje       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Vaše ime (kako je uneseno pri postavljanju)  |
| `Shift + CapsLock Space E` | Vaša e-pošta (kako je unesena pri postavljanju)  |

Možete dodati još svojih uređivanjem `~/.XCompose`, zatim pokretanjem `omarchy restart xcompose` u terminalu kako bi se promjene preuzele.
