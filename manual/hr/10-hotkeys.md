# Tipkovničke prečice

Ovo je referenca za svaku tipkovničku prečicu koju Omarchy postavlja. Ne morate je učiti napamet: `Super + K` prikazuje sve glavne prečice na zaslonu (`Super + Alt + K` za Tmux, a `Super + Ctrl + K` za Herdr). Ako tek počinjete, prvo pročitajte [prozore i radne prostore](08-navigation.md).

Super je tipka Windows na PC tipkovnici i Command na Mac tipkovnici.

## Kako su prečice raspoređene

Svaka prečica nalazi se na jednoj razini koju određuju njezini modifikatori, a svaka razina ima jedan posao. Zahvaljujući tomu prečice se ne stapaju jedna s drugom i obično možete pogoditi gdje se nešto nalazi.

| Razina | Što se tamo nalazi | Primjeri |
| --- | --- | --- |
| `Super + key` | Sustav: prozori, radni prostori, rasporedi i glavni izbornici | `Super + Space` izbornik Omarchy, `Super + W` zatvori prozor, `Super + F` cijeli zaslon |
| `Super + Shift + key` | Aplikacije | `Super + Shift + B` preglednik, `Super + Shift + E` e-pošta, `Super + Shift + N` uređivač |
| `Super + Ctrl + key` | Ploče i izbornici sustava | `Super + Ctrl + A` zvuk, `Super + Ctrl + N` mreža, `Super + Ctrl + C` izbornik za snimanje |
| `Super + Ctrl + Alt + key` | Brze radnje i kratke obavijesti | `Super + Ctrl + Alt + T` prikaži vrijeme, `Super + Ctrl + Alt + B` baterija, `Super + Ctrl + Alt + C` snimka zaslona |

Dodavanje tipke `Alt` prečici daje vam varijantu iste stvari, nikad nešto nepovezano:

- `Super + Shift + B` otvara preglednik; `Super + Shift + Alt + B` otvara privatni prozor
- `Super + Shift + E` otvara e-poštu; `Super + Shift + Alt + E` započinje novu
- `Super + F` prelazi na cijeli zaslon; `Super + Alt + F` prelazi na punu širinu
- `Super + Ctrl + C` otvara izbornik za snimanje; `Super + Ctrl + Alt + C` preskače izbornik i snima snimku zaslona

Kad dodajete prečicu:

1. Odaberite razinu prema tomu što radi, a zatim odaberite tipku.
2. Nemojte pomicati postojeću prečicu da biste napravili mjesta. Pronađite slobodnu tipku na pravoj razini.
3. Tipku `Alt` upotrebljavajte samo za varijantu prečice bez nje.

Nekoliko prečica krši ta pravila jer su praktične. `Shift` sa strelicom ili `Tab` pomiče ili obrće umjesto da otvara aplikaciju, a `Print`, medijske tipke, `Alt + Tab` i `Ctrl + Alt + Del` rade onako kako rade posvuda drugdje. To su iznimke, a ne obrasci za kopiranje.

Ako vam zadana postavka ne odgovara (recimo da želite `Super + Shift + S` za snimke zaslona kao u sustavu Windows), ponovno je povežite pod _Postavljanje > Tipkovnica > Prečice_ u izborniku Omarchy.

## Navigacija

Pogledajte [prozore i radne prostore](08-navigation.md) za vodič kroz sve ovo.

### Izbornici i pomoć

| Prečica | Funkcija |
| --- | --- |
| `Super + Space` | Izbornik Omarchy (aplikacije i sve ostalo) |
| `Super + Alt + Space` | Mreža aplikacija |
| `Super + D` | Započnite ili prestanite razgovarati s Omijem (recite "stop" za kraj) |
| `Super + Escape` | Izbornik sustava (obustava, ponovno pokretanje itd.) |
| `Super + Ctrl + L` | Zaključaj računalo |
| `Super + K` | Prikaži sve prečice |
| `Super + Alt + K` | Prikaži tmux prečice |
| `Super + Ctrl + K` | Prikaži herdr prečice |
| `Super + I` | Prebaci jezik unosa (s više od jednog rasporeda ili načina unosa) |
| `Super + Shift + I` | Prebaci jezik unosa natrag |

### Prozori i fokus

| Prečica | Funkcija |
| --- | --- |
| `Super + W` or `Super + Q` | Zatvori prozor |
| `Ctrl + Alt + Del` | Zatvori sve prozore |
| `Super + M` | Minimiziraj prozor na dock |
| `Super + T` | Prebaci prozor između popločanog i plutajućeg načina |
| `Super + J` | Prebaci položaj prozora (vodoravno/okomito) |
| `Super + O` | Prebaci prozor u stanje sticky'n'floating |
| `Super + F` | Prijeđi na cijeli zaslon |
| `Super + Alt + F` | Prijeđi na punu širinu |
| `Super + Ctrl + F` | Prijeđi na cijeli zaslon unutar prozora |
| `Super + Arrow` | Pomakni fokus na prozor u smjeru strelice, prelazeći na monitor s te strane na rubu zaslona |
| `Super + Shift + Arrow` | Zamijeni prozor s drugim u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Left Mouse` | Vuči prozor naokolo |
| `Super + Right Mouse` | Promijeni veličinu prozora |
| `Alt + Tab` | Kreći se unaprijed kroz prozore na aktivnom radnom prostoru |
| `Alt + Shift + Tab` | Kreći se unatrag kroz prozore na aktivnom radnom prostoru |

### Rasporedi

| Prečica | Funkcija |
| --- | --- |
| `Super + L` | Kreći se kroz rasporede dwindle, floating i scrolling |
| `Super + Alt + L` | Kreći se kroz rasporede obrnutim redoslijedom |

### Radni prostori

| Prečica | Funkcija |
| --- | --- |
| `Super + 1…9/0` | Skoči na određeni radni prostor (0 je 10) na monitoru u fokusu |
| `Super + Tab` | Skoči na sljedeći radni prostor na monitoru u fokusu |
| `Super + Shift + Tab` | Skoči na prethodni radni prostor na monitoru u fokusu |
| `Super + Ctrl + Tab` | Skoči na prijašnji radni prostor na monitoru u fokusu |
| `Super + Shift + 1…9/0` | Premjesti prozor na radni prostor na monitoru u fokusu |
| `Super + Shift + Alt + 1…9/0` | Premjesti prozor na radni prostor na monitoru u fokusu bez praćenja |
| `Super + Scroll Wheel` | Listaj kroz radne prostore na monitoru u fokusu |
| `Super + S` | Uključi/isključi puni scratchpad |
| `Super + Alt + S` | Premjesti prozor na puni scratchpad |
| `Super + U` | Prikaži ili sakrij radni prostor za agente, gdje agenti rade izvan tvog puta |
| `Super + the key above Tab` (grave na američkim rasporedima) | Uključi/isključi Quake konzolu |
| `Super + Shift + the key above Tab` (grave na američkim rasporedima) | Premjesti prozor na Quake konzolu |

Na dodirnoj podlozi potezi s tri i četiri prsta prebacuju radne prostore, pomiču prozore te otvaraju izbornik i Quake konzolu; pogledajte [tipkovnicu, miša i dodirnu podlogu](35-keyboard-mouse-trackpad.md) za geste.

### Monitori i zumiranje

| Prečica | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Premjesti prozor na monitor u tom smjeru |
| `Super + Shift + Alt + Arrows` | Premjesti radni prostor na monitor u tom smjeru |
| `Ctrl + Alt + Tab`| Kreći fokus unaprijed kroz monitore |
| `Ctrl + Alt + Shift + Tab`| Kreći fokus unatrag kroz monitore |
| `Super + /` | Kreći se unaprijed kroz mogućnosti skaliranja monitora |
| `Super + Alt + /` | Kreći se unatrag kroz mogućnosti skaliranja monitora |
| `Super + Ctrl + Z` | Povećaj prikaz na zaslonu (ponovite za još veće povećanje) |
| `Super + Ctrl + Alt + Z` | Potpuno smanji prikaz zaslona |

### Promjena veličine prozora

| Prečica | Funkcija |
| --- | --- |
| `Super + Minus` | Proširi prozor ulijevo |
| `Super + Equal` | Smanji prozor ulijevo |
| `Super + Shift + Minus` | Smanji prozor prema gore |
| `Super + Shift + Equal` | Proširi prozor prema dolje |
| `Super + Alt + Minus/Equal` | Ista promjena veličine u manjim koracima |
| `Super + Ctrl + Minus/Equal` | Ista promjena veličine u većim koracima |
| `Super + Alt + Home` | Spremi širinu prozora |
| `Super + Home` | Vrati spremljenu širinu prozora |

Promjena veličine upotrebljava dvije tipke desno od tipke 0, što god vaša tipkovnica na njima ispisuje: `-` i `=` na američkim tipkovnicama, `+` i `´` na danskim i švedskim, `+` i `\` na norveškim, `ß` i `´` na njemačkim, `'` i `¡` na španjolskim i `-` i `^` na japanskim (JIS). `Super + K` navodi ih onako kako ih vaša tipkovnica ispisuje. Na JIS-u, `Super + ^` je `Super + Equal`, dok je `Super + Shift + -` (koji upisuje `=`) `Super + Shift + Minus`. Skaliranje monitora i upravitelj zaporki upotrebljavaju `/`; na rasporedima koji `/` upisuju samo uz Shift, kao što to čini većina europskih, umjesto toga upotrebljavaju tipku lijevo od desnog Shifta (`-` na danskim i njemačkim).

### Grupe prozora

| Prečica | Funkcija |
| --- | --- |
| `Super + G` | Uključi/isključi grupiranje prozora |
| `Super + Alt + G` | Izvuci prozor iz grupiranja |
| `Super + Alt + Tab` | Kreći se među prozorima u grupiranju |
| `Super + Alt + Shift + Tab` | Kreći se unatrag među prozorima u grupiranju |
| `Super + Alt + Scroll Wheel` | Kreći se među prozorima u grupiranju |
| `Super + Alt + 1/2/3/4/5` | Skoči na određeni prozor u grupiranju |
| `Super + Alt + Arrow` | Premjesti prozor u grupiranje u smjeru strelice, uključujući onaj na monitoru s te strane |
| `Super + Ctrl + Left/Right` | Kreći se među prozorima unutar grupe popločanih prozora |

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
| `Super + Ctrl + 1-9`           | Uključi/isključi ploču trake prema položaju    |
| `Super + Ctrl + S` | Izbornik za dijeljenje (putem LocalSend) |
| `Super + Ctrl + C` | Izbornik za snimanje (snimka zaslona, snimanje, odabir boje) |
| `Super + Ctrl + O` | Izbornik za uključivanje/isključivanje |
| `Super + Ctrl + H` | Izbornik za hardver |
| `Super + Ctrl + E` | Odabir emojija |
| `Super + Ctrl + .` | Transkodiraj medije |
| `Super + Shift + Ctrl + A` | Pokreni svog zadanog agenta |
| `Power` key | Izbornik sustava |
| `Super + Shift + Copilot` key | Izbornik Omarchy |

## Prilagodbe

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimalna svjetlina zaslona |
| `Shift + Brightness Down` | Minimalna svjetlina zaslona |
| `Alt + Brightness Up/Down` | Precizne promjene svjetline od 1% |
| `Alt + Volume Up/Down` | Precizne promjene glasnoće od 1% |
| `Keyboard Brightness Up/Down` | Jače/slabije pozadinsko osvjetljenje tipkovnice |
| `Keyboard Backlight` | Kreći se kroz razine pozadinskog osvjetljenja tipkovnice |
| `Ctrl + Brightness Up/Down` | Jače/slabije pozadinsko osvjetljenje tipkovnice, na tipkovnicama bez vlastitih tipki |
| `Mic Mute` | Utišaj mikrofon |
| `Shift + Mute` | Prebaci izlaz zvuka |
| `Touchpad Toggle` | Uključi ili isključi dodirnu podlogu |
| `Display` key | Kreći se kroz raspored radnog prostora |
| `Alt + Play` | Sljedeća skladba |
| `Alt + Shift + Play` | Prethodna skladba |

## Pokretanje aplikacija

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminal |
| `Super + Ctrl + Return` | Herdr (upravitelj agenata) |
| `Super + Shift + Return` or `Super + Shift + B`  | Preglednik    |
| `Super + Shift + Alt + B`           | Preglednik (privatno/anonimno)    |
| `Super + Shift + F`           | Upravitelj datoteka    |
| `Super + Shift + Alt + F`           | Upravitelj datoteka u cwd-u terminala    |
| `Super + Shift + M`           | Glazba (Spotify)    |
| `Super + Shift + Alt + M`           | Glazba (cliamp)    |
| `Super + Shift + /`           | Upravitelj zaporki (1password)    |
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

Promijenite ili dodajte prečice pod _Postavljanje > Tipkovnica > Prečice_.

Na kineskom izdanju prečice za usluge koje ne rade u kontinentalnoj Kini vode na njihove lokalne zamjene: `Super + Shift + A` otvara DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap i `Super + Shift + X` Weibo. Prečice za Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos tamo nisu povezane.

## Univerzalni međuspremnik

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + A`           | Odaberi sve u aplikacijama koje podržavaju `Ctrl + A`    |
| `Super + C`           | Kopiraj    |
| `Super + X`           | Izreži (ne u terminalu)    |
| `Super + V`           | Zalijepi    |
| `Super + Ctrl + V`           | Upravitelj međuspremnika    |

Ovo radi posvuda, uključujući terminal. Pogledajte [međuspremnik](11-unified-clipboard-history.md).

## Snimanje

| Prečica              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Snimka zaslona                      |
| `Super + Ctrl + Alt + C`            | Snimka zaslona (ista snimka, za tipkovnice bez tipke Print Screen) |
| `Super + Ctrl + C` | Izbornik za snimanje |
| `Alt + Print Screen`            | Snimanje zaslona                     |
| `Super + Shift + Ctrl + Alt + C` | Snimanje zaslona bez zvuka, uz preskakanje izbornika (pritisnite ponovno za zaustavljanje) |
| `Super + Print Screen` | Odabir boje |
| `Super + Ctrl + Print Screen` | Izdvajanje teksta u međuspremnik |
| `Super + Alt + [` | Smanji preklapanje web-kamere tijekom snimanja |
| `Super + Alt + ]` | Povećaj preklapanje web-kamere tijekom snimanja |
| `Alt + Shift + L` | Kopiraj trenutni URL iz web-aplikacije ili preglednika |
| `Alt + Shift + D` | Preuzmi videozapis s trenutne stranice u `~/Videos` |
| `Alt + Space` | Pokreni/zaustavi diktiranje (zahtijeva _Postavljanje > Diktiranje > Sustav_) |
| `Right Alt` | Drži za diktiranje (zahtijeva _Postavljanje > Diktiranje > Sustav_) |

Kod snimanja zaslona prečica prvo pita koji zvuk želite, a zatim započinje snimanje. Pritisnite je ponovno za zaustavljanje. Pogledajte [snimke zaslona i snimanje](14-screenshots-recording.md) za detalje.

Sve mogućnosti snimanja dostupne su i pod _Okidač > Snimanje_ u izborniku Omarchy (`Super + Space`).

## Obavijesti

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + ,` | Djeluj na najnoviju obavijest: otvori je ili pritisni njezinu jedinu tipku, odaberi među njezinim mogućnostima ili je odbaci kad ih nema  |
| `Super + Shift + ,` | Odbaci sve obavijesti |
| `Super + Ctrl + ,` | Upravljaj obavijestima tipkovnicom  |
| `Super + Alt + ,` | Odbaci najnoviju obavijest  |
| `Super + Shift + Alt + ,` | Otvori povijest obavijesti  |
| `Super + Ctrl + Alt + ,` | Uključi/isključi utišavanje obavijesti  |

## Stil

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Odaberi novu temu (također `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Odaberi pozadinu teme (također `Super + Ctrl + Space`) |
| `Super + Backspace` | Uključi/isključi prozirnost prozora |
| `Super + Ctrl + Backspace` | Uključi/isključi kvadratni omjer za jedan prozor |

Dodajte vlastite pozadinske slike pomoću _Izgled > Pozadina > Instaliraj_ u izborniku Omarchy.

Sve mogućnosti stila dostupne su i pod _Izgled_ u izborniku Omarchy (`Super + Space`).

## Uključivanje/isključivanje

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Uključi/isključi zaključavanje u mirovanju |
| `Super + Ctrl + Delete` | Uključi/isključi zaslon prijenosnog računala |
| `Super + Ctrl + Alt + Delete` | Uključi/isključi zrcaljenje zaslona prijenosnog računala |
| `Super + Shift + Space` | Uključi/isključi gornju traku  |
| `Shift + Play` | Prebaci na sljedeći izvor medija |
| `Super + Shift + Backspace` | Uključi/isključi razmake među prozorima |
| `Super + Ctrl + Alt + F` | Uključi/isključi radnu površinu preko cijelog zaslona (gornja traka + razmaci među prozorima) |

## Podsjetnici

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Postavi podsjetnik  |
| `Super + Ctrl + Alt + R` | Pogledaj sve podsjetnike  |
| `Super + Ctrl + Shift + R` | Obriši sve podsjetnike  |

## Kratke obavijesti

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Prikaži vrijeme kao obavijest  |
| `Super + Ctrl + Alt + B` | Prikaži bateriju kao obavijest  |
| `Super + Ctrl + Alt + W` | Prebaci prikaz vremenske prognoze kao obavijesti  |

## Tmux

Većina Tmux prečica počinje tipkom prefiksa: pritisnite je, pustite je, a zatim pritisnite sljedeću tipku. Prefiks je `Ctrl + Space` (`Ctrl + B` također radi). Te prečice možete promijeniti u `~/.config/tmux/tmux.conf`. Pogledajte [terminal](25-terminal.md#tmux) za objašnjenje što je Tmux.

### Okna

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + v` | Podijeli okno bočno (okomito) |
| `Prefix + h` | Podijeli okno ispod (vodoravno) |
| `Prefix + x` | Ubij okno |
| `Prefix + z` | Uključi/isključi zumiranje okna (cijeli zaslon) |
| `Alt + Return` | Podijeli okno ispod (bez prefiksa) |
| `Alt + Shift + Return` | Podijeli okno bočno (bez prefiksa) |
| `Alt + Escape` | Ubij okno (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Kreći se među oknima |
| `Ctrl + Alt + Shift + Arrows` | Mijenjaj veličinu okana |

### Prozori

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + c` | Novi prozor |
| `Prefix + k` | Ubij prozor |
| `Prefix + r` | Preimenuj prozor |
| `Alt + 1-9` | Idi na određeni prozor |
| `Alt + Arrow Left/Right` | Kreći se među prozorima |
| `Alt + Shift + Arrow Left/Right` | Premjesti prozor lijevo/desno |

### Sesije

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nova sesija |
| `Prefix + K` | Ubij sesiju |
| `Prefix + R` | Preimenuj sesiju |
| `Prefix + N` | Sljedeća sesija |
| `Prefix + P` | Prethodna sesija |
| `Alt + Arrow Up/Down` | Kreći se među sesijama |
| `Prefix + s` | Prikaži popis sesija |
| `Prefix + d` | Odvoji se od sesije |

### Način kopiranja (u stilu vi)

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + [` | Uđi u način kopiranja |
| `v` | Započni odabir (u načinu kopiranja) |
| `y` | Kopiraj odabir (u načinu kopiranja) |

### Općenito

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ponovno učitaj konfiguraciju |
| `Prefix + ?` | Prikaži Tmux prečice |
| `Prefix + :` | Naredbeni redak |

### Funkcije rasporeda u Tmuxu

Te funkcije morate pokrenuti unutar Tmux sesije. Pogledajte [funkcije rasporeda u Tmuxu](25-terminal.md#tmux-layout-functions) da vidite kako svaka od njih izgleda.

| Naredba | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Stvori razvojni raspored s uređivačem, AI-jem i terminalom |
| `tdlm <ai> [<second_ai>]` | Stvori razvojni raspored za svaki poddirektorij |
| `tds` | Stvori razvojni kvadrat s uređivačem, promatračem razlika, terminalom i opencodeom |
| `tsl <count> <command>` | Stvori raspored roja s više okana |

## Ghostty Terminal

Ghostty je jedan od [terminala](25-terminal.md) koje možete instalirati pomoću _Instaliraj > Terminal_ u izborniku Omarchy.

| Prečica                  | Funkcija              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nova podjela ispod |
| `Ctrl + Shift + O` | Nova podjela bočno |
| `Ctrl + Alt + Arrows` | Kreći se među podjelama |
| `Super + Ctrl + Shift + Arrows` | Promijeni veličinu podjele za 10 redaka |
| `Super + Ctrl + Shift + Alt + Arrows` | Promijeni veličinu podjele za 100 redaka |
| `Ctrl + Shift + T` | Nova kartica  |
| `Ctrl + Shift + Arrows` | Kreći se među karticama |
| `Alt + Numbers` | Idi na određenu karticu |
| `Shift + Pg Up/Down` | Listaj povijest |
| `Ctrl + Left mouse` | Otvori poveznicu u pregledniku |

## Upravitelj datoteka

| Prečica              | Funkcija                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Idi na putanju                     |
| `Space`               | Pregledaj datoteku (strelice služe za navigaciju) |
| `Alt + Up`       | Idi gore u nadređenu mapu        |

## Neovim (s lazyvimom)

### Navigacija

| Prečica                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Prikaži mogućnosti naredbi            |
| `Space Space`              | Otvori datoteku putem neizrazitog pretraživanja      |
| `Space E`                  | Uključi/isključi bočnu traku                  |
| `Space G G`                | Prikaži git kontrole               |
| `Space S G`                | Pretraži sadržaj datoteke             |
| `Ctrl + W W`               | Skači između bočne trake i uređivača |
| `Ctrl + Left/right arrow`  | Promijeni veličinu bočne trake          |
| `Shift + H`                      | Idi na lijevu karticu datoteke             |
| `Shift + L`                      | Idi na desnu karticu datoteke            |
| `Space B D`                | Zatvori karticu datoteke                  |

### Dok ste u bočnoj traci

| Prečica                   | Funkcija                        |
| ------------------------ | ------------------------------- |
| `A`                        | Dodaj novu datoteku u nadređeni direktorij      |
| `Shift + A`                | Dodaj novi poddirektorij u nadređeni direktorij    |
| `D`                        | Izbriši istaknutu datoteku/direktorij     |
| `M`                        | Premjesti istaknutu datoteku/direktorij       |
| `R`                        | Preimenuj istaknutu datoteku/direktorij     |
| `?`                        | Prikaži pomoć za sve naredbe      |

[Pogledajte sve Neovim prečice koje je konfigurirao LazyVim](https://www.lazyvim.org/keymaps).

## Brzi emojiji

Pomoću `Super + Ctrl + E` možete prikazati potpuni odabir emojija koji vaš odabir upisuje izravno u aplikaciju u kojoj se nalazite, ili možete upotrijebiti ove mogućnosti za brzi pristup. Pritisnite `Shift + CapsLock`, pustite, a zatim upišite dvije tipke koje slijede.

| Prečica       | EM | Trag       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | osmijeh      |
| `Shift + CapsLock M C` | 😂 | plač        |
| `Shift + CapsLock M L` | 😍 | ljubav       |
| `Shift + CapsLock M V` | ✌️ | pobjeda    |
| `Shift + CapsLock M H` | ❤️ | srce      |
| `Shift + CapsLock M Y` | 👍 | da        |
| `Shift + CapsLock M N` | 👎 | ne         |
| `Shift + CapsLock M F` | 🖕 | jebote       |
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
| `Shift + CapsLock M B` |🤯 | puhanje |

## Brza dovršavanja

| Prečica       | Dovršavanje       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (duga crtica)   |
| `Shift + CapsLock Space N` | Vaše ime (kako je uneseno pri postavljanju)  |
| `Shift + CapsLock Space E` | Vaša e-pošta (kako je unesena pri postavljanju)  |

Možete dodati još svojih uređivanjem `~/.XCompose`, a zatim pokretanjem `omarchy restart xcompose` u terminalu kako bi se promjene preuzele.
