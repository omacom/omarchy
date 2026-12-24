# Tastatūras saīsnes

Šī ir uzziņa par visām tastatūras saīsnēm, ko iestata Omarchy. Tev tās nav jāmācās no galvas: `Super + K` parāda visas galvenās saīsnes ekrānā (`Super + Alt + K` Tmux saīsnēm un `Super + Ctrl + K` Herdr saīsnēm). Ja tu tikai sāc, vispirms izlasi [logi un darbvietas](08-navigation.md).

Super ir Windows taustiņš PC tastatūrā un Command taustiņš Mac tastatūrā.

## Kā tastatūras saīsnes ir sakārtotas

Katra saīsne atrodas plaknē, ko nosaka tās modifikatori, un katrai plaknei ir viens uzdevums. Tieši tāpēc saīsnes nesajaucas, un tu parasti vari uzminēt, kur kas atrodas.

| Plakne | Kas tur atrodas | Piemēri |
| --- | --- | --- |
| `Super + key` | Sistēma: logi, darbvietas, izkārtojumi un galvenās izvēlnes | `Super + Space` Omarchy izvēlne, `Super + W` aizvērt logu, `Super + F` pilnekrāns |
| `Super + Shift + key` | Lietotnes | `Super + Shift + B` pārlūks, `Super + Shift + E` e-pasts, `Super + Shift + N` redaktors |
| `Super + Ctrl + key` | Paneļi un sistēmas izvēlnes | `Super + Ctrl + A` audio, `Super + Ctrl + N` tīkls, `Super + Ctrl + C` tveršanas izvēlne |
| `Super + Ctrl + Alt + key` | Ātrās darbības un paziņojumi | `Super + Ctrl + Alt + T` rādīt laiku, `Super + Ctrl + Alt + B` akumulators, `Super + Ctrl + Alt + C` ekrānuzņēmums |

Pievienojot saīsnei `Alt`, tu iegūsti tā paša varianta versiju, nekad kaut ko nesaistītu:

- `Super + Shift + B` atver pārlūku; `Super + Shift + Alt + B` atver privātu logu
- `Super + Shift + E` atver e-pastu; `Super + Shift + Alt + E` sāk jaunu e-pastu
- `Super + F` pāriet pilnekrānā; `Super + Alt + F` pāriet pilnā platumā
- `Super + Ctrl + C` atver tveršanas izvēlni; `Super + Ctrl + Alt + C` izlaiž izvēlni un uzņem ekrānuzņēmumu

Kad pievieno saīsni:

1. Izvēlies plakni pēc tā, ko tā dara, pēc tam izvēlies taustiņu.
2. Nepārvieto esošu saīsni, lai atbrīvotu vietu. Atrodi brīvu taustiņu pareizajā plaknē.
3. Lieto `Alt` tikai tādas saīsnes variantam, kurai tā nav.

Dažas saīsnes pārkāpj šos noteikumus, jo tā ir ērtāk. `Shift` ar bultiņu vai `Tab` pārvieto vai maina virzienu, nevis atver lietotni, un `Print`, multivides taustiņi, `Alt + Tab` un `Ctrl + Alt + Del` darbojas tāpat kā visur citur. Tie ir izņēmumi, nevis paraugi, ko kopēt.

Ja noklusējums tev neder (piemēram, tu gribi `Super + Shift + S` ekrānuzņēmumiem kā Windows), pārpiešķir to Omarchy izvēlnē sadaļā _Setup > Keyboard > Keybindings_.

## Navigācija

Skati [logi un darbvietas](08-navigation.md), kur šīs iespējas izskaidrotas soli pa solim.

### Izvēlnes un palīdzība

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Space` | Omarchy izvēlne (lietotnes un viss pārējais) |
| `Super + Alt + Space` | Lietotņu režģis |
| `Super + D` | Sākt vai pārtraukt sarunu ar Omavoice (saki "stop", lai beigtu) |
| `Super + Escape` | Sistēmas izvēlne (apturēt, restartēt u. c.) |
| `Super + Ctrl + L` | Bloķēt datoru |
| `Super + K` | Rādīt visas tastatūras saīsnes |
| `Super + Alt + K` | Rādīt tmux tastatūras saīsnes |
| `Super + Ctrl + K` | Rādīt herdr tastatūras saīsnes |
| `Super + I` | Pārslēgt ievades valodu (ja ir vairāk nekā viens izkārtojums vai ievades metode) |
| `Super + Shift + I` | Pārslēgt ievades valodu atpakaļ |

### Logi un fokuss

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + W` or `Super + Q` | Aizvērt logu |
| `Ctrl + Alt + Del` | Aizvērt visus logus |
| `Super + M` | Minimizēt logu uz doku |
| `Super + T` | Pārslēgt logu starp režģoto un peldošo režīmu |
| `Super + J` | Pārslēgt loga novietojumu (horizontāli/vertikāli) |
| `Super + O` | Pārslēgt loga izcelšanu lipīgajā un peldošajā režīmā |
| `Super + F` | Pāriet pilnekrānā |
| `Super + Alt + F` | Pāriet pilnā platumā |
| `Super + Ctrl + F` | Pāriet pilnekrānā loga iekšpusē |
| `Super + Arrow` | Pārvietot fokusu uz logu bultiņas virzienā, ekrāna malā šķērsojot uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Apmainīt logu ar citu bultiņas virzienā, tostarp ar logu monitorā tajā pusē |
| `Super + Left Mouse` | Vilkt logu |
| `Super + Right Mouse` | Mainīt loga izmēru |
| `Alt + Tab` | Cikliski pāriet uz priekšu pa logiem aktīvajā darbvietā |
| `Alt + Shift + Tab` | Cikliski pāriet atpakaļ pa logiem aktīvajā darbvietā |

### Izkārtojumi

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + L` | Cikliski pārslēgties starp dwindle, floating un scrolling izkārtojumiem |
| `Super + Alt + L` | Cikliski pārslēgties starp izkārtojumiem pretējā virzienā |

### Darbvietas

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + 1…9/0` | Pārlēkt uz konkrētu darbvietu (0 ir 10) fokusētajā monitorā |
| `Super + Tab` | Pārlēkt uz nākamo darbvietu fokusētajā monitorā |
| `Super + Shift + Tab` | Pārlēkt uz iepriekšējo darbvietu fokusētajā monitorā |
| `Super + Ctrl + Tab` | Pārlēkt uz bijušo darbvietu fokusētajā monitorā |
| `Super + Shift + 1…9/0` | Pārvietot logu uz darbvietu fokusētajā monitorā |
| `Super + Shift + Alt + 1…9/0` | Pārvietot logu uz darbvietu fokusētajā monitorā, nesekojot līdzi |
| `Super + Scroll Wheel` | Ritināt cauri darbvietām fokusētajā monitorā |
| `Super + S` | Pārslēgt pilno scratchpad |
| `Super + Alt + S` | Pārvietot logu uz pilno scratchpad |
| `Super + U` | Rādīt vai paslēpt aģentu darbvietu, kur aģenti strādā tev netraucējot |
| `Super + the key above Tab` (grave on US layouts) | Pārslēgt Quake konsoli |
| `Super + Shift + the key above Tab` (grave on US layouts) | Pārvietot logu uz Quake konsoli |

Skārienpaliktnī vilkšana ar trim un četriem pirkstiem pārslēdz darbvietas, pārvieto logus un atver izvēlni un Quake konsoli; žestus skati sadaļā [tastatūra, pele un skārienpaliktnis](35-keyboard-mouse-trackpad.md).

### Monitori un tālummaiņa

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Pārvietot logu uz monitoru tajā virzienā |
| `Super + Shift + Alt + Arrows` | Pārvietot darbvietu uz monitoru tajā virzienā |
| `Ctrl + Alt + Tab`| Cikliski pārvietot fokusu uz priekšu pa monitoriem |
| `Ctrl + Alt + Shift + Tab`| Cikliski pārvietot fokusu atpakaļ pa monitoriem |
| `Super + /` | Soli pa solim pāriet uz priekšu pa monitora mērogošanas iespējām |
| `Super + Alt + /` | Soli pa solim pāriet atpakaļ pa monitora mērogošanas iespējām |
| `Super + Ctrl + Z` | Pietuvināt ekrānu (atkārto, lai pietuvinātu vairāk) |
| `Super + Ctrl + Alt + Z` | Pilnībā attālināt ekrānu |

### Logu izmēra maiņa

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Minus` | Paplašināt logu pa kreisi |
| `Super + Equal` | Sašaurināt logu pa kreisi |
| `Super + Shift + Minus` | Sašaurināt logu uz augšu |
| `Super + Shift + Equal` | Paplašināt logu uz leju |
| `Super + Alt + Minus/Equal` | Tā pati izmēra maiņa ar mazākiem soļiem |
| `Super + Ctrl + Minus/Equal` | Tā pati izmēra maiņa ar lielākiem soļiem |
| `Super + Alt + Home` | Saglabāt loga platumu |
| `Super + Home` | Atjaunot saglabāto loga platumu |

Izmēra maiņa lieto divus taustiņus pa labi no 0 neatkarīgi no tā, kas uz tiem nodrukāts uz tavas tastatūras: `-` un `=` uz ASV tastatūrām, `+` un `´` uz dāņu un zviedru, `+` un `\` uz norvēģu, `ß` un `´` uz vācu, `'` un `¡` uz spāņu un `-` un `^` uz japāņu (JIS). `Super + K` tos parāda tā, kā tie nodrukāti uz tavas tastatūras. JIS izkārtojumā `Super + ^` ir `Super + Equal`, bet `Super + Shift + -` (kas ievada `=`) ir `Super + Shift + Minus`. Monitora mērogošana un paroļu pārvaldnieks lieto `/`; izkārtojumos, kuros `/` ievada tikai ar Shift, kā vairumā Eiropas izkārtojumu, tie tā vietā lieto taustiņu pa kreisi no labā Shift (`-` dāņu un vācu izkārtojumā).

### Logu grupas

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + G` | Pārslēgt logu grupēšanu |
| `Super + Alt + G` | Izņemt logu no grupas |
| `Super + Alt + Tab` | Cikliski pārslēgties starp logiem grupā |
| `Super + Alt + Shift + Tab` | Cikliski pārslēgties atpakaļ starp logiem grupā |
| `Super + Alt + Scroll Wheel` | Cikliski pārslēgties starp logiem grupā |
| `Super + Alt + 1/2/3/4/5` | Pārlēkt uz konkrētu logu grupā |
| `Super + Alt + Arrow` | Pārvietot logu grupā bultiņas virzienā, tostarp logu monitorā tajā pusē |
| `Super + Ctrl + Left/Right` | Pārvietoties starp logiem režģotajā grupā |

## Sistēmas vadīklas

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Ctrl + A` | Audio panelis |
| `Super + Ctrl + B` | Bluetooth panelis |
| `Super + Ctrl + N` | Wifi/tīkla panelis |
| `Super + Ctrl + D` | Displeja panelis |
| `Super + Ctrl + P` | Barošanas panelis |
| `Super + Ctrl + X` | Aģentu panelis |
| `Super + Ctrl + Alt + D` | Kalendāra panelis |
| `Super + Ctrl + Alt + E` | Pasaules pulksteņa panelis |
| `Super + Ctrl + 1-9` | Pārslēgt joslas paneli pēc pozīcijas |
| `Super + Ctrl + S` | Kopīgošanas izvēlne (izmantojot LocalSend) |
| `Super + Ctrl + C` | Tveršanas izvēlne (ekrānuzņēmums, ieraksts, krāsu izvēle) |
| `Super + Ctrl + O` | Pārslēgšanas izvēlne |
| `Super + Ctrl + H` | Aparatūras izvēlne |
| `Super + Ctrl + E` | Emocijzīmju izvēle |
| `Super + Ctrl + .` | Pārkodēt multividi |
| `Super + Shift + Ctrl + A` | Palaist noklusējuma aģentu |
| `Power` key | Sistēmas izvēlne |
| `Super + Shift + Copilot` key | Omarchy izvēlne |

## Pielāgojumi

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Shift + Brightness Up` | Maksimāls ekrāna spilgtums |
| `Shift + Brightness Down` | Minimāls ekrāna spilgtums |
| `Alt + Brightness Up/Down` | Precīzas spilgtuma izmaiņas par 1% |
| `Alt + Volume Up/Down` | Precīzas skaļuma izmaiņas par 1% |
| `Keyboard Brightness Up/Down` | Tastatūras apgaismojums spilgtāks/blāvāks |
| `Keyboard Backlight` | Cikliski pārslēgt tastatūras apgaismojuma līmeņus |
| `Ctrl + Brightness Up/Down` | Tastatūras apgaismojums spilgtāks/blāvāks tastatūrām bez saviem taustiņiem |
| `Mic Mute` | Apklusināt mikrofonu |
| `Shift + Mute` | Pārslēgt audio izvadi |
| `Touchpad Toggle` | Ieslēgt vai izslēgt skārienpaliktni |
| `Display` key | Cikliski pārslēgt darbvietas izkārtojumu |
| `Alt + Play` | Nākamais skaņdarbs |
| `Alt + Shift + Play` | Iepriekšējais skaņdarbs |

## Lietotņu palaišana

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Return` | Terminālis |
| `Super + Alt + Return` | Tmux terminālis |
| `Super + Ctrl + Return` | Herdr (aģentu pārvaldnieks) |
| `Super + Shift + Return` or `Super + Shift + B` | Pārlūks |
| `Super + Shift + Alt + B` | Pārlūks (privāts/inkognito) |
| `Super + Shift + F` | Failu pārvaldnieks |
| `Super + Shift + Alt + F` | Failu pārvaldnieks termināļa cwd |
| `Super + Shift + M` | Mūzika (Spotify) |
| `Super + Shift + Alt + M` | Mūzika (cliamp) |
| `Super + Shift + /` | Paroļu pārvaldnieks (1password) |
| `Super + Shift + Q` or `Calculator` key | Kalkulators (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, kad tas instalēts) |
| `Super + Shift + T` | Aktivitāte (btop) |
| `Super + Shift + N` | Redaktors (Plain vai tavs izvēlētais noklusējums) |
| `Super + Shift + C` | Kalendārs ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-pasts ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Jauns e-pasts ([HEY](https://hey.com/)) |
| `Super + Shift + A` | MI (ChatGPT) |
| `Super + Shift + Alt + A` | MI (Grok) |
| `Super + Shift + G` | Ziņapmaiņa (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Ziņapmaiņa (WhatsApp) |
| `Super + Shift + Ctrl + G` | Ziņapmaiņa (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Rakstīšana (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (jauns ieraksts) |
| `Super + Shift + Y` | YouTube |

Maini vai pievieno saīsnes sadaļā _Setup > Keyboard > Keybindings_.

Ķīnas izdevumā saīsnes pakalpojumiem, kas nedarbojas kontinentālajā Ķīnā, atver to vietējos aizstājējus: `Super + Shift + A` atver DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap un `Super + Shift + X` Weibo. Spotify, Signal, HEY, WhatsApp, Google Messages un Google Photos saīsnes tur atstātas nepiešķirtas.

## Universālā starpliktuve

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + A` | Atlasīt visu lietotnēs, kas atbalsta `Ctrl + A` |
| `Super + C` | Kopēt |
| `Super + X` | Izgriezt (ne terminālī) |
| `Super + V` | Ielīmēt |
| `Super + Ctrl + V` | Starpliktuves pārvaldnieks |

Tās darbojas visur, arī terminālī. Skati [starpliktuve](11-unified-clipboard-history.md).

## Tveršana

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Print Screen` | Ekrānuzņēmums |
| `Super + Ctrl + Alt + C` | Ekrānuzņēmums (tas pats uzņēmums tastatūrām bez Print Screen taustiņa) |
| `Super + Ctrl + C` | Tveršanas izvēlne |
| `Alt + Print Screen` | Ekrāna ieraksts |
| `Super + Shift + Ctrl + Alt + C` | Ekrāna ieraksts bez audio, izlaižot izvēlni (nospied vēlreiz, lai apturētu) |
| `Super + Print Screen` | Krāsu izvēle |
| `Super + Ctrl + Print Screen` | Teksta izgūšana uz starpliktuvi |
| `Super + Alt + [` | Ieraksta laikā padarīt tīmekļa kameras pārklājumu mazāku |
| `Super + Alt + ]` | Ieraksta laikā padarīt tīmekļa kameras pārklājumu lielāku |
| `Alt + Shift + L` | Kopēt pašreizējo URL no tīmekļa lietotnes vai pārlūka |
| `Alt + Shift + D` | Lejupielādēt pašreizējās lapas video uz `~/Videos` |
| `Alt + Space` | Sākt/apturēt diktēšanu (nepieciešams _Setup > Defaults > Dictation_) |
| `Right Alt` | Turi, lai diktētu (nepieciešams _Setup > Defaults > Dictation_) |

Veicot ekrāna ierakstus, saīsne vispirms jautā, kuru audio tu gribi, pēc tam sāk ierakstīt. Nospied to vēlreiz, lai apturētu. Sīkāk skati [ekrānuzņēmumi un ierakstīšana](14-screenshots-recording.md).

Visas tveršanas iespējas pieejamas arī Omarchy izvēlnē (`Super + Space`) sadaļā _Trigger > Capture_.

## Paziņojumi

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + ,` | Rīkoties ar jaunāko paziņojumu: atvērt to vai nospiest tā vienīgo pogu, izvēlēties no tā iespējām vai noraidīt to, ja iespēju nav |
| `Super + Shift + ,` | Noraidīt visus paziņojumus |
| `Super + Ctrl + ,` | Vadīt paziņojumus ar tastatūru |
| `Super + Alt + ,` | Noraidīt jaunāko paziņojumu |
| `Super + Shift + Alt + ,` | Atvērt paziņojumu vēsturi |
| `Super + Ctrl + Alt + ,` | Ieslēgt/izslēgt paziņojumu apklusināšanu |

## Stils

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Ctrl + T` | Izvēlēties jaunu motīvu (arī `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Izvēlēties motīva fonu (arī `Super + Ctrl + Space`) |
| `Super + Backspace` | Pārslēgt loga caurspīdīgumu |
| `Super + Ctrl + Backspace` | Pārslēgt viena loga kvadrātisku malu attiecību |

Pievieno savus fona attēlus Omarchy izvēlnē sadaļā _Install > Style > Background_.

Visas stila iespējas pieejamas arī Omarchy izvēlnē (`Super + Space`) sadaļā _Appearance_.

## Pārslēgi

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Ctrl + I` | Pārslēgt bloķēšanu dīkstāvē |
| `Super + Ctrl + Delete` | Ieslēgt/izslēgt portatīvā datora displeju |
| `Super + Ctrl + Alt + Delete` | Pārslēgt portatīvā datora displeja spoguļošanu |
| `Super + Shift + Space` | Pārslēgt augšējo joslu |
| `Shift + Play` | Pārslēgties uz nākamo multivides avotu |
| `Super + Shift + Backspace` | Pārslēgt logu atstarpes |
| `Super + Ctrl + Alt + F` | Pārslēgt pilnekrāna darbvirsmu (augšējā josla + logu atstarpes) |

## Atgādinājumi

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Ctrl + R` | Iestatīt atgādinājumu |
| `Super + Ctrl + Alt + R` | Skatīt visus atgādinājumus |
| `Super + Ctrl + Shift + R` | Notīrīt visus atgādinājumus |

## Informatīvie paziņojumi

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Super + Ctrl + Alt + T` | Rādīt laiku kā paziņojumu |
| `Super + Ctrl + Alt + B` | Rādīt akumulatoru kā paziņojumu |
| `Super + Ctrl + Alt + W` | Pārslēgt laikapstākļus kā paziņojumu |

## Tmux

Lielākā daļa Tmux saīsņu sākas ar prefiksa taustiņu: nospied to, atlaid, pēc tam nospied nākamo taustiņu. Prefikss ir `Ctrl + Space` (der arī `Ctrl + B`). Šīs saīsnes vari mainīt failā `~/.config/tmux/tmux.conf`. Kas ir Tmux, skati sadaļā [terminālis](25-terminal.md#tmux).

### Rūtis

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Prefix + v` | Sadalīt rūti blakus (vertikāli) |
| `Prefix + h` | Sadalīt rūti zemāk (horizontāli) |
| `Prefix + x` | Izbeigt rūti |
| `Prefix + z` | Pārslēgt rūts tālummaiņu (pilnekrāns) |
| `Alt + Return` | Sadalīt rūti zemāk (bez prefiksa) |
| `Alt + Shift + Return` | Sadalīt rūti blakus (bez prefiksa) |
| `Alt + Escape` | Izbeigt rūti (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Pārvietoties starp rūtīm |
| `Ctrl + Alt + Shift + Arrows` | Mainīt rūšu izmēru |

### Logi

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Prefix + c` | Jauns logs |
| `Prefix + k` | Izbeigt logu |
| `Prefix + r` | Pārdēvēt logu |
| `Alt + 1-9` | Doties uz konkrētu logu |
| `Alt + Arrow Left/Right` | Pārvietoties starp logiem |
| `Alt + Shift + Arrow Left/Right` | Pārvietot logu pa kreisi/pa labi |

### Sesijas

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Prefix + C` | Jauna sesija |
| `Prefix + K` | Izbeigt sesiju |
| `Prefix + R` | Pārdēvēt sesiju |
| `Prefix + N` | Nākamā sesija |
| `Prefix + P` | Iepriekšējā sesija |
| `Alt + Arrow Up/Down` | Pārvietoties starp sesijām |
| `Prefix + s` | Rādīt sesiju sarakstu |
| `Prefix + d` | Atvienoties no sesijas |

### Kopēšanas režīms (vi stilā)

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Prefix + [` | Ienākt kopēšanas režīmā |
| `v` | Sākt atlasi (kopēšanas režīmā) |
| `y` | Kopēt atlasi (kopēšanas režīmā) |

### Vispārīgi

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Prefix + q` | Pārlādēt konfigurāciju |
| `Prefix + ?` | Rādīt Tmux tastatūras saīsnes |
| `Prefix + :` | Komandu uzvedne |

### Tmux izkārtojuma funkcijas

Šīs funkcijas jāpalaiž Tmux sesijā. Kā katra no tām izskatās, skati sadaļā [Tmux izkārtojuma funkcijas](25-terminal.md#tmux-layout-functions).

| Komanda | Funkcija |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Izveidot izstrādes izkārtojumu ar redaktoru, MI un termināli |
| `tdlm <ai> [<second_ai>]` | Izveidot izstrādes izkārtojumu katrai apakšdirektorijai |
| `tds` | Izveidot izstrādes kvadrātu ar redaktoru, diff vērotāju, termināli un opencode |
| `tsl <count> <command>` | Izveidot vairāku rūšu spieta izkārtojumu |

## Ghostty terminālis

Ghostty ir viens no [termināļiem](25-terminal.md), ko vari instalēt Omarchy izvēlnē sadaļā _Install > Terminal_.

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Ctrl + Shift + E` | Jauns sadalījums zemāk |
| `Ctrl + Shift + O` | Jauns sadalījums blakus |
| `Ctrl + Alt + Arrows` | Pārvietoties starp sadalījumiem |
| `Super + Ctrl + Shift + Arrows` | Mainīt sadalījuma izmēru par 10 rindām |
| `Super + Ctrl + Shift + Alt + Arrows` | Mainīt sadalījuma izmēru par 100 rindām |
| `Ctrl + Shift + T` | Jauna cilne |
| `Ctrl + Shift + Arrows` | Pārvietoties starp cilnēm |
| `Alt + Numbers` | Doties uz konkrētu cilni |
| `Shift + Pg Up/Down` | Ritināt vēsturi |
| `Ctrl + Left mouse` | Atvērt saiti pārlūkā |

## Failu pārvaldnieks

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Ctrl + L` | Doties uz ceļu |
| `Space` | Priekšskatīt failu (navigācija ar bultiņām) |
| `Alt + Up` | Doties uz vecākmapi |

## Neovim (ar lazyvim)

### Navigācija

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `Space` | Rādīt komandu iespējas |
| `Space Space` | Atvērt failu, izmantojot aptuveno meklēšanu |
| `Space E` | Pārslēgt sānjoslu |
| `Space G G` | Rādīt git vadīklas |
| `Space S G` | Meklēt faila saturu |
| `Ctrl + W W` | Pārlēkt starp sānjoslu un redaktoru |
| `Ctrl + Left/right arrow` | Mainīt sānjoslas izmēru |
| `Shift + H` | Doties uz kreiso faila cilni |
| `Shift + L` | Doties uz labo faila cilni |
| `Space B D` | Aizvērt faila cilni |

### Kamēr esi sānjoslā

| Tastatūras saīsne | Funkcija |
| --- | --- |
| `A` | Pievienot jaunu failu vecākdirektorijā |
| `Shift + A` | Pievienot jaunu apakšdirektoriju vecākdirektorijā |
| `D` | Dzēst iezīmēto failu/direktoriju |
| `M` | Pārvietot iezīmēto failu/direktoriju |
| `R` | Pārdēvēt iezīmēto failu/direktoriju |
| `?` | Rādīt palīdzību visām komandām |

[Skatīt visas Neovim tastatūras saīsnes, ko konfigurē LazyVim](https://www.lazyvim.org/keymaps).

## Ātrās emocijzīmes

Tu vari lietot `Super + Ctrl + E`, lai parādītu pilnu emocijzīmju izvēli, kas tavu izvēli uzreiz ieraksta lietotnē, kurā esi, vai arī vari lietot šīs ātrās piekļuves iespējas. Nospied `Shift + CapsLock`, atlaid, pēc tam ieraksti divus nākamos taustiņus.

| Tastatūras saīsne | EM | Norāde |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | smaids |
| `Shift + CapsLock M C` | 😂 | raudas |
| `Shift + CapsLock M L` | 😍 | mīlestība |
| `Shift + CapsLock M V` | ✌️ | uzvara |
| `Shift + CapsLock M H` | ❤️ | sirds |
| `Shift + CapsLock M Y` | 👍 | jā |
| `Shift + CapsLock M N` | 👎 | nē |
| `Shift + CapsLock M F` | 🖕 | vidējais pirksts |
| `Shift + CapsLock M W` | 🤞 | vēlējums |
| `Shift + CapsLock M R` | 🤘 | roks |
| `Shift + CapsLock M K` | 😘 | skūpsts |
| `Shift + CapsLock M E` | 🙄 | acu griešana |
| `Shift + CapsLock M I` | 😉 | mirkšķināšana |
| `Shift + CapsLock M P` | 🙏 | lūgšana |
| `Shift + CapsLock M D` | 🤤 | slienošana |
| `Shift + CapsLock M M` | 💰 | nauda |
| `Shift + CapsLock M X` | 🎉 | svinības |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | tosts |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | sveiciens |
| `Shift + CapsLock M A` |💪 | muskuļota roka |
| `Shift + CapsLock M B` |🤯 | prāts sprāgst |

## Ātrās pabeigšanas

| Tastatūras saīsne | Pabeigšana |
| --- | --- |
| `Shift + CapsLock Space Space` | — (garā domuzīme) |
| `Shift + CapsLock Space N` | Tavs vārds (kā ievadīts iestatīšanas laikā) |
| `Shift + CapsLock Space E` | Tavs e-pasts (kā ievadīts iestatīšanas laikā) |

Tu vari pievienot vēl savas, rediģējot `~/.XCompose`, pēc tam terminālī palaižot `omarchy restart xcompose`, lai izmaiņas tiktu uztvertas.
