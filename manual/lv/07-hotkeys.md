# Karstie taustiņi

Visas galvenās tastatūras saīsnes vari apskatīt ar `Super + K` (Tmux saīsnes ar `Super + Alt + K` un Herdr saīsnes ar `Super + Ctrl + K`).

## Kā karstie taustiņi ir sakārtoti

Katrs karstais taustiņš atrodas plaknē, ko nosaka tā modifikatori, un katrai plaknei ir viens uzdevums. Tas neļauj karstajiem taustiņiem saplūst kopā, un tas nozīmē, ka parasti vari uzminēt, kur kaut kas atrodas.

| Plakne | Kas tur atrodas | Piemēri |
| --- | --- | --- |
| `Super + key` | Sistēma: logi, darbvietas, izkārtojumi un galvenās izvēlnes | `Super + Space` Omarchy izvēlne, `Super + W` aizvērt logu, `Super + F` pilnekrāns |
| `Super + Shift + key` | Lietotnes | `Super + Shift + B` pārlūks, `Super + Shift + E` e-pasts, `Super + Shift + N` redaktors |
| `Super + Ctrl + key` | Paneļi un sistēmas izvēlnes | `Super + Ctrl + A` audio, `Super + Ctrl + N` tīkls, `Super + Ctrl + C` uzņemšanas izvēlne |
| `Super + Ctrl + Alt + key` | Ātrās darbības un paziņojumi | `Super + Ctrl + Alt + T` rādīt laiku, `Super + Ctrl + Alt + B` akumulators, `Super + Ctrl + Alt + C` ekrānuzņēmums |

`Alt` pievienošana karstajam taustiņam dod tā paša varianta versiju, nekad neko nesaistītu:

- `Super + Shift + B` atver pārlūku; `Super + Shift + Alt + B` atver privātu logu
- `Super + Shift + E` atver e-pastu; `Super + Shift + Alt + E` sāk jaunu
- `Super + F` iet pilnekrānā; `Super + Alt + F` iet pilnā platumā
- `Super + Ctrl + C` atver uzņemšanas izvēlni; `Super + Ctrl + Alt + C` izlaiž izvēlni un uzņem ekrānuzņēmumu

Pievienojot karsto taustiņu:

1. Vispirms pēc tā, ko tas dara, izvēlies plakni, pēc tam izvēlies taustiņu.
2. Nepārvieto esošu karsto taustiņu, lai atbrīvotu vietu. Atrodi brīvu taustiņu pareizajā plaknē.
3. `Alt` izmanto tikai karstā taustiņa bez tā variantam.

Daži karstie taustiņi pārkāpj šos noteikumus, jo tā ir ērti. `Shift` ar bultiņu vai `Tab` pārvieto vai apvērš, nevis atver lietotni, un `Print`, multivides taustiņi, `Alt + Tab` un `Ctrl + Alt + Del` darbojas tā, kā tie darbojas visur citur. Tie ir izņēmumi, nevis paraugi, ko kopēt.

Ja noklusējums tev neder (teiksim, vēlies `Super + Shift + S` ekrānuzņēmumiem kā Windows), pārsaisti to `~/.config/hypr/bindings.lua`.

## Navigācija

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy izvēlne (lietotnes un viss pārējais) |
| `Super + Alt + Space` | Lietotņu režģis |
| `Super + Escape` | Sistēmas izvēlne (miega režīms, restartēšana u. c.) |
| `Super + Ctrl + L` | Bloķēt datoru |
| `Super + W` vai `Super + Q` | Aizvērt logu |
| `Ctrl + Alt + Del` | Aizvērt visus logus |
| `Super + K` | Rādīt visus karstos taustiņus |
| `Super + Alt + K` | Rādīt tmux karstos taustiņus |
| `Super + Ctrl + K` | Rādīt herdr karstos taustiņus |
| `Super + M` | Minimizēt logu uz doku |
| `Super + T` | Pārslēgt logu starp mozaīkas un peldošo režīmu |
| `Super + J` | Pārslēgt loga pozīciju (horizontāla/vertikāla) |
| `Super + O` | Pārslēgt loga pārvēršanu par lipīgu un peldošu |
| `Super + L` | Cikliski pārslēgties starp dwindle, floating un scrolling izkārtojumiem |
| `Super + Alt + L` | Cikliski pārslēgties starp izkārtojumiem pretējā virzienā |
| `Super + F` | Iet pilnekrānā |
| `Super + Alt + F` | Iet pilnā platumā |
| `Super + Ctrl + F` | Iet pilnekrānā loga iekšpusē |
| `Super + 1…9/0` | Pāriet uz konkrētu darbvietu (0 ir 10) fokusētajā monitorā |
| `Super + Tab` | Pāriet uz nākamo darbvietu fokusētajā monitorā |
| `Super + Shift + Tab` | Pāriet uz iepriekšējo darbvietu fokusētajā monitorā |
| `Super + Ctrl + Tab` | Pāriet uz agrāko darbvietu fokusētajā monitorā |
| `Super + Shift + 1…9/0` | Pārvietot logu uz darbvietu fokusētajā monitorā |
| `Super + Shift + Alt + 1…9/0` | Pārvietot logu uz darbvietu fokusētajā monitorā, nesekojot līdzi |
| `Super + S` | Pārslēgt pilno scratchpad |
| `Super + Alt + S` | Pārvietot logu uz pilno scratchpad |
| `Super + the key above Tab` (grave ASV izkārtojumos) | Pārslēgt Quake konsoli |
| `Super + Shift + the key above Tab` (grave ASV izkārtojumos) | Pārvietot logu uz Quake konsoli |
| `Super + Shift + Ctrl + Arrows` | Pārvietot logu uz monitoru tajā virzienā |
| `Super + Shift + Alt + Arrows` | Pārvietot darbvietu uz monitoru tajā virzienā |
| `Super + Arrow` | Pārvietot fokusu uz logu bultiņas virzienā, ekrāna malā pārejot uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Apmainīt logu ar citu bultiņas virzienā, ieskaitot logu monitorā tajā pusē |
| `Super + Minus` | Paplašināt logu pa kreisi |
| `Super + Equal` | Samazināt logu pa kreisi |
| `Super + Shift + Minus` | Samazināt logu uz augšu |
| `Super + Shift + Equal` | Paplašināt logu uz leju |
| `Super + Alt + Minus/Equal` | Tā pati izmēru maiņa mazākos soļos |
| `Super + Ctrl + Minus/Equal` | Tā pati izmēru maiņa lielākos soļos |
| `Super + Alt + Home` | Saglabāt loga platumu |
| `Super + Home` | Atjaunot saglabāto loga platumu |
| `Super + Left Mouse` | Vilkt logu apkārt |
| `Super + Right Mouse` | Mainīt loga izmēru |
| `Super + Scroll Wheel` | Ritināt cauri darbvietām fokusētajā monitorā |
| `Super + G` | Pārslēgt logu grupēšanu |
| `Super + Alt + G` | Izņemt logu no grupēšanas |
| `Super + Alt + Tab` | Cikliski pārslēgties starp logiem grupējumā |
| `Super + Alt + Shift + Tab` | Cikliski pārslēgties atpakaļ starp logiem grupējumā |
| `Super + Alt + Scroll Wheel` | Cikliski pārslēgties starp logiem grupējumā |
| `Super + Alt + 1/2/3/4/5` | Pāriet uz konkrētu logu grupējumā |
| `Super + Alt + Arrow` | Pārvietot logu grupējumā bultiņas virzienā, ieskaitot logu monitorā tajā pusē |
| `Super + Ctrl + Left/Right` | Pārvietoties starp logiem mozaīkas grupā |
| `Super + Ctrl + Z` | Tuvināt ekrānu (atkārtot lielākai tuvināšanai) |
| `Super + Ctrl + Alt + Z` | Pilnībā attālināties no ekrāna |
| `Super + /` | Virzīties uz priekšu cauri monitora mērogošanas iespējām |
| `Super + Alt + /` | Virzīties atpakaļ cauri monitora mērogošanas iespējām |
| `Alt + Tab` | Cikliski virzīties uz priekšu cauri logiem aktīvajā darbvietā |
| `Alt + Shift + Tab` | Cikliski virzīties atpakaļ cauri logiem aktīvajā darbvietā |
| `Ctrl + Alt + Tab` | Cikliski virzīt fokusu uz priekšu cauri monitoriem |
| `Ctrl + Alt + Shift + Tab` | Cikliski virzīt fokusu atpakaļ cauri monitoriem |
| `Super + I` | Pārslēgt ievades valodu (ja ir vairāk nekā viens izkārtojums vai ievades metode) |
| `Super + Shift + I` | Pārslēgt ievades valodu atpakaļ |

Uz skārienpaliktņa trīs un četru pirkstu vilcieni pārslēdz darbvietas, pārvieto logus un atver izvēlni un Quake konsoli; žestus skatīt [tastatūra, pele un skārienpaliktnis](34-keyboard-mouse-trackpad.md).

Izmēru maiņai izmanto divus taustiņus pa labi no 0, lai ko tava tastatūra uz tiem drukā: `-` un `=` uz ASV tastatūrām, `+` un `´` uz dāņu un zviedru, `+` un `\` uz norvēģu, `ß` un `´` uz vācu, `'` un `¡` uz spāņu, un `-` un `^` uz japāņu (JIS). `Super + K` tos uzrāda tā, kā tos drukā tava tastatūra. JIS gadījumā `Super + ^` ir `Super + Equal`, bet `Super + Shift + -` (kas ievada `=`) ir `Super + Shift + Minus`. Monitora mērogošana un paroļu pārvaldnieks izmanto `/`; izkārtojumos, kuros `/` ievada tikai ar Shift, kā vairumā Eiropas izkārtojumu, tie tā vietā izmanto taustiņu pa kreisi no labā Shift (`-` dāņu un vācu valodā).

## Sistēmas vadība

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Audio panelis |
| `Super + Ctrl + B` | Bluetooth panelis |
| `Super + Ctrl + N` | Wi-Fi/tīkla panelis |
| `Super + Ctrl + D` | Displeja panelis |
| `Super + Ctrl + P` | Barošanas panelis |
| `Super + Ctrl + X` | Aģentu panelis |
| `Super + Ctrl + Alt + D` | Kalendāra panelis |
| `Super + Ctrl + Alt + E` | Pasaules pulksteņa panelis |
| `Super + Ctrl + 1-9` | Pārslēgt joslas paneli pēc pozīcijas |
| `Super + Ctrl + S` | Kopīgošanas izvēlne (ar LocalSend) |
| `Super + Ctrl + C` | Uzņemšanas vadība (ekrānuzņēmums/-ieraksts/atlasītājs) |
| `Super + Ctrl + O` | Pārslēgt izvēlni |
| `Super + Ctrl + H` | Aparatūras izvēlne |
| `Super + Ctrl + E` | Emocijzīmju izvēlētājs |
| `Super + Ctrl + .` | Pārkodēt multividi |
| `Super + Shift + Ctrl + A` | Startēt noklusējuma aģentu |
| `Power` taustiņš | Sistēmas izvēlne |
| `Super + Shift + Copilot` taustiņš | Omarchy izvēlne |

## Pielāgojumi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimālais ekrāna spilgtums |
| `Shift + Brightness Down` | Minimālais ekrāna spilgtums |
| `Alt + Brightness Up/Down` | Precīzas 1% spilgtuma izmaiņas |
| `Alt + Volume Up/Down` | Precīzas 1% skaļuma izmaiņas |
| `Keyboard Brightness Up/Down` | Tastatūras izgaismojums spilgtāks/blāvāks |
| `Keyboard Backlight` | Cikliski pārslēgt tastatūras izgaismojuma līmeņus |
| `Ctrl + Brightness Up/Down` | Tastatūras izgaismojums spilgtāks/blāvāks tastatūrām bez saviem taustiņiem |
| `Mic Mute` | Apklusināt mikrofonu |
| `Shift + Mute` | Pārslēgt audio izvadi |
| `Touchpad Toggle` | Ieslēgt vai izslēgt skārienpaliktni |
| `Display` taustiņš | Cikliski pārslēgt darbvietas izkārtojumu |
| `Alt + Play` | Nākamais skaņdarbs |
| `Alt + Shift + Play` | Iepriekšējais skaņdarbs |

## Lietotņu palaišana

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Return` | Terminālis |
| `Super + Alt + Return` | Tmux terminālis |
| `Super + Ctrl + Return` | Herdr (aģentu pārvaldnieks) |
| `Super + Shift + Return` vai `Super + Shift + B` | Pārlūks |
| `Super + Shift + Alt + B` | Pārlūks (privāts/inkognito) |
| `Super + Shift + F` | Failu pārvaldnieks |
| `Super + Shift + Alt + F` | Failu pārvaldnieks termināļa cwd |
| `Super + Shift + M` | Mūzika (Spotify) |
| `Super + Shift + Alt + M` | Mūzika (cliamp) |
| `Super + Shift + /` | Paroļu pārvaldnieks (1password) |
| `Super + Shift + Q` vai `Calculator` taustiņš | Kalkulators (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, kad instalēts) |
| `Super + Shift + T` | Aktivitāte (btop) |
| `Super + Shift + N` | Redaktors (Plain vai tavs izvēlētais noklusējums) |
| `Super + Shift + C` | Kalendārs ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-pasts ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Jauns e-pasts ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Saziņa (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Saziņa (WhatsApp) |
| `Super + Shift + Ctrl + G` | Saziņa (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Rakstīšana (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (jauns ieraksts) |
| `Super + Shift + Y` | YouTube |

Saīsnes maini/pievieno `~/.config/hypr/bindings.lua`.

Ķīnas izdevumā karstie taustiņi pakalpojumiem, kas nedarbojas kontinentālajā Ķīnā, ved uz to vietējiem aizstājējiem: `Super + Shift + A` atver DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap un `Super + Shift + X` Weibo. Spotify, Signal, HEY, WhatsApp, Google Messages un Google Photos karstie taustiņi tur atstāti nesaistīti.

## Universālā starpliktuve

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + A` | Atlasīt visu lietotnēs, kas atbalsta `Ctrl + A` |
| `Super + C` | Kopēt |
| `Super + X` | Izgriezt (ne terminālī) |
| `Super + V` | Ielīmēt |
| `Super + Ctrl + V` | Starpliktuves pārvaldnieks |

Parasti Linux vidē terminālī tev vajag `Ctrl + Shift + C/V`, lai kopētu'n'ielīmētu, un `Ctrl + C/V`, lai to darītu visur citur. Šie Omarchy apvienotie starpliktuves karstie taustiņi darbojas visur.

## Uzņemšana

| Karstais taustiņš | Funkcija |
| ------------------- | ------------------------------ |
| `Print Screen` | Ekrānuzņēmums |
| `Super + Ctrl + Alt + C` | Ekrānuzņēmums (tas pats uzņēmums tastatūrām bez Print Screen taustiņa) |
| `Super + Ctrl + C` | Uzņemšanas izvēlne |
| `Alt + Print Screen` | Ekrāna ieraksts |
| `Super + Shift + Ctrl + Alt + C` | Ekrāna ieraksts bez audio, izlaižot izvēlni (nospied vēlreiz, lai apturētu) |
| `Super + Print Screen` | Krāsu izvēlētājs |
| `Super + Ctrl + Print Screen` | Teksta izvilkšana uz starpliktuvi |
| `Super + Alt + [` | Ieraksta laikā padarīt tīmekļa kameras pārklājumu mazāku |
| `Super + Alt + ]` | Ieraksta laikā padarīt tīmekļa kameras pārklājumu lielāku |
| `Alt + Shift + L` | Kopēt pašreizējo URL no tīmekļa lietotnes vai pārlūka |
| `Alt + Shift + D` | Lejupielādēt pašreizējās lapas video uz `~/Videos` |
| `Alt + Space` | Sākt/apturēt diktēšanu (nepieciešams _Setup > Defaults > Dictation_) |
| `Right Alt` | Turi, lai diktētu (nepieciešams _Setup > Defaults > Dictation_) |

Ekrāna ierakstu gadījumā karstais taustiņš vispirms jautā, kuru audio vēlies, tad sāk ierakstu. Nospied to vēlreiz, lai apturētu. Sīkāku informāciju skatīt [ekrānuzņēmumi un ieraksts](12-screenshots-recording.md).

Visas uzņemšanas iespējas ir pieejamas arī zem _Trigger > Capture_ Omarchy izvēlnē (`Super + Space`).

## Paziņojumi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + ,` | Darboties ar jaunāko paziņojumu: atvērt to vai nospiest tā vienīgo pogu, izvēlēties no tā izvēlēm vai noraidīt to, ja izvēļu nav |
| `Super + Shift + ,` | Noraidīt visus paziņojumus |
| `Super + Ctrl + ,` | Vadīt paziņojumus ar tastatūru |
| `Super + Alt + ,` | Noraidīt jaunāko paziņojumu |
| `Super + Shift + Alt + ,` | Atvērt paziņojumu vēsturi |
| `Super + Ctrl + Alt + ,` | Pārslēgt paziņojumu apklusināšanu |

## Stils

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Izvēlēties jaunu tēmu (arī `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Izvēlēties tēmas fonu (arī `Super + Ctrl + Space`) |
| `Super + Backspace` | Pārslēgt loga caurspīdīgumu |
| `Super + Ctrl + Backspace` | Pārslēgt viena loga kvadrātisku malu attiecību |

Papildu fona attēli atrodas `~/.config/omarchy/backgrounds/<theme name>`. Pieejams arī caur _Install > Style > Background_ Omarchy izvēlnē.

Visas stila iespējas ir pieejamas arī zem _Appearance_ Omarchy izvēlnē (`Super + Space`).

## Pārslēgi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Pārslēgt bloķēšanu dīkstāvē |
| `Super + Ctrl + Delete` | Ieslēgt/izslēgt klēpjdatora displeju |
| `Super + Ctrl + Alt + Delete` | Pārslēgt klēpjdatora displeja spoguļošanu |
| `Super + Shift + Space` | Pārslēgt augšējo joslu |
| `Shift + Mute` | Pārslēgties uz nākamo audio izvadi |
| `Shift + Play` | Pārslēgties uz nākamo multivides avotu |
| `Super + Shift + Backspace` | Pārslēgt logu atstarpes |
| `Super + Ctrl + Alt + F` | Pārslēgt pilnekrāna darbvirsmu (augšējā josla + logu atstarpes) |

## Atgādinājumi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Iestatīt atgādinājumu |
| `Super + Ctrl + Alt + R` | Skatīt visus atgādinājumus |
| `Super + Ctrl + Shift + R` | Notīrīt visus atgādinājumus |

## Ziņojumi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Rādīt laiku kā paziņojumu |
| `Super + Ctrl + Alt + B` | Rādīt akumulatoru kā paziņojumu |
| `Super + Ctrl + Alt + W` | Pārslēgt laikapstākļus kā paziņojumu |

## Tmux

Prefiksa taustiņš ir `Ctrl + Space` (darbojas arī `Ctrl + B`). Šīs saīsnes vari mainīt `~/.config/tmux/tmux.conf`.

### Rūtis

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + v` | Sadalīt rūti blakus (vertikāli) |
| `Prefix + h` | Sadalīt rūti zemāk (horizontāli) |
| `Prefix + x` | Iznīcināt rūti |
| `Prefix + z` | Pārslēgt rūts tuvinājumu (pilnekrāns) |
| `Alt + Enter` | Sadalīt rūti zemāk (bez prefiksa) |
| `Alt + Shift + Enter` | Sadalīt rūti blakus (bez prefiksa) |
| `Alt + Escape` | Iznīcināt rūti (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Pārvietoties starp rūtīm |
| `Ctrl + Alt + Shift + Arrows` | Mainīt rūšu izmēru |

### Logi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + c` | Jauns logs |
| `Prefix + k` | Iznīcināt logu |
| `Prefix + r` | Pārdēvēt logu |
| `Alt + 1-9` | Iet uz konkrētu logu |
| `Alt + Arrow Left/Right` | Pārvietoties starp logiem |
| `Alt + Shift + Arrow Left/Right` | Pārvietot logu pa kreisi/pa labi |

### Sesijas

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + C` | Jauna sesija |
| `Prefix + K` | Iznīcināt sesiju |
| `Prefix + R` | Pārdēvēt sesiju |
| `Prefix + N` | Nākamā sesija |
| `Prefix + P` | Iepriekšējā sesija |
| `Alt + Arrow Up/Down` | Pārvietoties starp sesijām |
| `Prefix + s` | Uzskaitīt sesijas |
| `Prefix + d` | Atvienoties no sesijas |

### Kopēšanas režīms (vi stilā)

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + [` | Iet kopēšanas režīmā |
| `v` | Sākt atlasi (kopēšanas režīmā) |
| `y` | Kopēt atlasi (kopēšanas režīmā) |

### Vispārīgi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + q` | Pārlādēt konfigurāciju |
| `Prefix + ?` | Rādīt Tmux taustiņu saīsnes |
| `Prefix + :` | Komandu ievadne |

### Tmux izkārtojuma funkcijas

Šīs funkcijas jāpalaiž Tmux sesijas iekšpusē.

| Komanda | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Izveidot izstrādes izkārtojumu ar redaktoru, AI un termināli |
| `tdlm <ai> [<second_ai>]` | Izveidot izstrādes izkārtojumu katrai apakšdirektorijai |
| `tds` | Izveidot izstrādes kvadrātu ar redaktoru, diff vērotāju, termināli un opencode |
| `tsl <count> <command>` | Izveidot vairāku rūšu spieta izkārtojumu |

## Ghostty Terminal

Ghostty termināli instalē, izmantojot _Install > Terminal_ Omarchy izvēlnē.

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Jauns sadalījums zemāk |
| `Ctrl + Shift + O` | Jauns sadalījums blakus |
| `Ctrl + Alt + Arrows` | Pārvietoties starp sadalījumiem |
| `Super + Ctrl + Shift + Arrows` | Mainīt sadalījuma izmēru par 10 rindām |
| `Super + Ctrl + Shift + Alt + Arrows` | Mainīt sadalījuma izmēru par 100 rindām |
| `Ctrl + Shift + T` | Jauna cilne |
| `Ctrl + Shift + Arrows` | Pārvietoties starp cilnēm |
| `Alt + Numbers` | Iet uz konkrētu cilni |
| `Shift + Pg Up/Down` | Ritināt vēsturi |
| `Ctrl + Left mouse` | Atvērt saiti pārlūkā |

## File Manager

| Karstais taustiņš | Funkcija |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Iet uz ceļu |
| `Space` | Priekšskatīt failu (bultiņas navigē) |
| `Alt + Up` | Iet uz augšu uz vecākmapi |

## Neovim (ar lazyvim)

### Navigācija

| Karstais taustiņš | Funkcija |
| ------------------------ | ------------------------------- |
| `Space` | Rādīt komandu iespējas |
| `Space Space` | Atvērt failu, izmantojot fuzzy meklēšanu |
| `Space E` | Pārslēgt sānjoslu |
| `Space G G` | Rādīt git vadību |
| `Space S G` | Meklēt faila saturu |
| `Ctrl + W W` | Lēkt starp sānjoslu un redaktoru |
| `Ctrl + Left/right arrow` | Mainīt sānjoslas izmēru |
| `Shift + H` | Iet uz kreiso faila cilni |
| `Shift + L` | Iet uz labo faila cilni |
| `Space B D` | Aizvērt faila cilni |

### Esot sānjoslā

| Karstais taustiņš | Funkcija |
| ------------------------ | ------------------------------- |
| `A` | Pievienot jaunu failu vecākdirektorijā |
| `Shift + A` | Pievienot jaunu apakšdirektoriju vecākdirektorijā |
| `D` | Dzēst iezīmēto failu/direktoriju |
| `M` | Pārvietot iezīmēto failu/direktoriju |
| `R` | Pārdēvēt iezīmēto failu/direktoriju |
| `?` | Rādīt palīdzību visām komandām |

[Skatīt visus Neovim karstos taustiņus, ko konfigurē LazyVim](https://www.lazyvim.org/keymaps).

## Ātrās emocijzīmes

Vari izmantot `Super + Ctrl + E`, lai parādītu pilnu emocijzīmju izvēlētāju, kas tavu izvēli ieraksta tieši lietotnē, kurā esi, vai vari izmantot šīs ātrās piekļuves iespējas.

| Karstais taustiņš | EM | Norāde |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smaids |
| `Shift + CapsLock M C` | 😂 | raudāšana |
| `Shift + CapsLock M L` | 😍 | mīlestība |
| `Shift + CapsLock M V` | ✌️ | uzvara |
| `Shift + CapsLock M H` | ❤️ | sirds |
| `Shift + CapsLock M Y` | 👍 | jā |
| `Shift + CapsLock M N` | 👎 | nē |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | vēlēšanās |
| `Shift + CapsLock M R` | 🤘 | roks |
| `Shift + CapsLock M K` | 😘 | buča |
| `Shift + CapsLock M E` | 🙄 | acu vārtīšana |
| `Shift + CapsLock M I` | 😉 | piemiegšana |
| `Shift + CapsLock M P` | 🙏 | lūgšana |
| `Shift + CapsLock M D` | 🤤 | slienāšanās |
| `Shift + CapsLock M M` | 💰 | nauda |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | tosts |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | sveiciens |
| `Shift + CapsLock M A` |💪 | roka |
| `Shift + CapsLock M B` |🤯 | sprāgšana |

## Ātrie papildinājumi

| Karstais taustiņš | Papildinājums |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Tavs vārds (kā ievadīts iestatīšanas laikā) |
| `Shift + CapsLock Space E` | Tavs e-pasts (kā ievadīts iestatīšanas laikā) |

Vairāk savējo vari pievienot, rediģējot `~/.XCompose`, pēc tam terminālī palaižot `omarchy restart xcompose`, lai izmaiņas tiktu uztvertas.
