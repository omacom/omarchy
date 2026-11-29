# Karstie taustiņi

Visus galvenos tastatūras saīsinājumus varat redzēt ar `Super + K` (Tmux saīsinājumus ar `Super + Alt + K` un Herdr saīsinājumus ar `Super + Ctrl + K`).

## Kā karstie taustiņi ir izkārtoti

Katrs karstais taustiņš atrodas plaknē, ko nosaka tā modifikatori, un katrai plaknei ir viens uzdevums. Tas neļauj karstajiem taustiņiem saplūst kopā, un tas nozīmē, ka parasti varat uzminēt, kur kas atrodas.

| Plakne | Kas tur atrodas | Piemēri |
| --- | --- | --- |
| `Super + key` | Sistēma: logi, darbvietas, izkārtojumi un galvenās izvēlnes | `Super + Space` Omarchy izvēlne, `Super + W` aizvērt logu, `Super + F` pilnekrāna režīms |
| `Super + Shift + key` | Lietotnes | `Super + Shift + B` pārlūks, `Super + Shift + E` e-pasts, `Super + Shift + N` redaktors |
| `Super + Ctrl + key` | Paneļi un sistēmas izvēlnes | `Super + Ctrl + A` audio, `Super + Ctrl + N` tīkls, `Super + Ctrl + C` uztveršanas izvēlne |
| `Super + Ctrl + Alt + key` | Ātrās darbības un īspaziņojumi | `Super + Ctrl + Alt + T` rādīt laiku, `Super + Ctrl + Alt + B` akumulators, `Super + Ctrl + Alt + C` ekrānuzņēmums |

Pievienojot karstajam taustiņam `Alt`, iegūstat tās pašas lietas variantu, nekad neko nesaistītu:

- `Super + Shift + B` atver pārlūku; `Super + Shift + Alt + B` atver privātu logu
- `Super + Shift + E` atver e-pastu; `Super + Shift + Alt + E` sāk jaunu e-pastu
- `Super + F` pāriet pilnekrāna režīmā; `Super + Alt + F` pāriet pilnā platumā
- `Super + Ctrl + C` atver uztveršanas izvēlni; `Super + Ctrl + Alt + C` izlaiž izvēlni un uzņem ekrānuzņēmumu

Pievienojot karsto taustiņu:

1. Izvēlieties plakni pēc tā, ko tas dara, pēc tam izvēlieties taustiņu.
2. Nepārvietojiet esošu karsto taustiņu, lai atbrīvotu vietu. Atrodiet brīvu taustiņu pareizajā plaknē.
3. Izmantojiet `Alt` tikai karstā taustiņa bez tā variantam.

Daži karstie taustiņi pārkāpj šos noteikumus, jo tā ir ērti. `Shift` ar bultiņu vai `Tab` pārvieto vai apgriež virzienu, nevis atver lietotni, un `Print`, multivides taustiņi, `Alt + Tab` un `Ctrl + Alt + Del` darbojas tāpat kā visur citur. Tie ir izņēmumi, nevis atdarināmi paraugi.

Ja noklusējums jums neder (teiksim, vēlaties `Super + Shift + S` ekrānuzņēmumiem kā Windows), pārdefinējiet to `~/.config/hypr/bindings.lua`.

## Navigācija

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy izvēlne (lietotnes un viss pārējais) |
| `Super + Alt + Space` | Lietotņu režģis |
| `Super + Escape` | Sistēmas izvēlne (miga, restartēšana u. c.) |
| `Super + Ctrl + L` | Bloķēt datoru |
| `Super + W` or `Super + Q` | Aizvērt logu |
| `Ctrl + Alt + Del` | Aizvērt visus logus |
| `Super + K` | Rādīt visus karstos taustiņus |
| `Super + Alt + K` | Rādīt tmux karstos taustiņus |
| `Super + Ctrl + K` | Rādīt herdr karstos taustiņus |
| `Super + M` | Minimizēt logu uz doku |
| `Super + T` | Pārslēgt logu starp mozaīkas/peldošo režīmu |
| `Super + J` | Pārslēgt loga pozīciju (horizontāli/vertikāli) |
| `Super + O` | Pārslēgt loga izlekšanu lipīgajā un peldošajā režīmā |
| `Super + L` | Cikliski pārslēgties starp dwindle, peldošo un ritināšanas izkārtojumu |
| `Super + Alt + L` | Cikliski pārslēgties starp izkārtojumiem pretējā virzienā |
| `Super + P` | Pārslēgt pseidologa stilu (dabiskais pret izstiepto) |
| `Super + F` | Pāriet pilnekrāna režīmā |
| `Super + Alt + F` | Pāriet pilnā platumā |
| `Super + Ctrl + F` | Pāriet pilnekrāna režīmā loga iekšienē |
| `Super + 1…9/0` | Pārlēkt uz konkrētu darbvietu (0 ir 10) fokusētajā monitorā |
| `Super + Tab` | Pārlēkt uz nākamo darbvietu fokusētajā monitorā |
| `Super + Shift + Tab` | Pārlēkt uz iepriekšējo darbvietu fokusētajā monitorā |
| `Super + Ctrl + Tab` | Pārlēkt uz agrāko darbvietu fokusētajā monitorā |
| `Super + Shift + 1…9/0` | Pārvietot logu uz darbvietu fokusētajā monitorā |
| `Super + Shift + Alt + 1…9/0` | Pārvietot logu uz darbvietu fokusētajā monitorā, nesekojot tam |
| `Super + S` | Pārslēgt pilno piezīmju bloku |
| `Super + Alt + S` | Pārvietot logu uz pilno piezīmju bloku |
| `Super + the key above Tab` (grave on US layouts) | Pārslēgt Quake konsoli |
| `Super + Shift + the key above Tab` (grave on US layouts) | Pārvietot logu uz Quake konsoli |
| `Super + Shift + Ctrl + Arrows` | Pārvietot logu uz monitoru tajā virzienā |
| `Super + Shift + Alt + Arrows` | Pārvietot darbvietu uz monitoru tajā virzienā |
| `Super + Arrow` | Pārvietot fokusu uz logu bultiņas virzienā, ekrāna malā šķērsojot uz monitoru tajā pusē |
| `Super + Shift + Arrow` | Apmainīt logu ar citu bultiņas virzienā, ieskaitot logu monitorā tajā pusē |
| `Super + Minus` | Paplašināt logu pa kreisi |
| `Super + Equal` | Samazināt logu pa kreisi |
| `Super + Shift + Minus` | Samazināt logu uz augšu |
| `Super + Shift + Equal` | Paplašināt logu uz leju |
| `Super + Alt + Minus/Equal` | Tā pati izmēra maiņa mazākos soļos |
| `Super + Ctrl + Minus/Equal` | Tā pati izmēra maiņa lielākos soļos |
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
| `Super + Alt + 1/2/3/4/5` | Pārlēkt uz konkrētu logu grupējumā |
| `Super + Alt + Arrow` | Pārvietot logu grupējumā bultiņas virzienā, ieskaitot logu monitorā tajā pusē |
| `Super + Ctrl + Left/Right` | Pārvietoties starp logiem mozaīkas grupas iekšienē |
| `Super + Ctrl + Z` | Pietuvināt ekrānu (atkārtojiet, lai pietuvinātu vairāk) |
| `Super + Ctrl + Alt + Z` | Pilnībā attālināt no ekrāna |
| `Super + /` | Virzīties uz priekšu cauri monitora mērogošanas opcijām |
| `Super + Alt + /` | Virzīties atpakaļ cauri monitora mērogošanas opcijām |
| `Alt + Tab` | Cikliski virzīties uz priekšu cauri logiem aktīvajā darbvietā |
| `Alt + Shift + Tab` | Cikliski virzīties atpakaļ cauri logiem aktīvajā darbvietā |
| `Ctrl + Alt + Tab` | Cikliski virzīt fokusu uz priekšu cauri monitoriem |
| `Ctrl + Alt + Shift + Tab` | Cikliski virzīt fokusu atpakaļ cauri monitoriem |
| `Super + I` | Pārslēgt ievades valodu (ar vairāk nekā vienu izkārtojumu vai ievades metodi) |
| `Super + Shift + I` | Pārslēgt ievades valodu atpakaļ |

Uz skārienpaliktņa vilcieni ar trim un četriem pirkstiem pārslēdz darbvietas, pārvieto logus un atver izvēlni un Quake konsoli; žestus skatiet [tastatūra, pele un skārienpaliktnis](34-keyboard-mouse-trackpad.md).

Izmēra maiņai izmanto divus taustiņus pa labi no 0, lai ko jūsu tastatūra uz tiem drukā: `-` un `=` uz ASV tastatūrām, `+` un `´` uz dāņu un zviedru, `+` un `\` uz norvēģu, `ß` un `´` uz vācu, `'` un `¡` uz spāņu un `-` un `^` uz japāņu (JIS). `Super + K` tos uzskaita tā, kā jūsu tastatūra tos drukā. Uz JIS `Super + ^` ir `Super + Equal`, savukārt `Super + Shift + -` (kas raksta `=`) ir `Super + Shift + Minus`. Monitora mērogošana un paroļu pārvaldnieks izmanto `/`; izkārtojumos, kas `/` raksta tikai ar Shift, kā vairums Eiropas izkārtojumu, tie tā vietā izmanto taustiņu pa kreisi no labā Shift (`-` uz dāņu un vācu).

## Sistēmas vadība

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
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
| `Super + Ctrl + C` | Uztveršanas vadība (ekrānuzņēmums/-ieraksts/izvēlētājs) |
| `Super + Ctrl + O` | Pārslēgt izvēlni |
| `Super + Ctrl + H` | Aparatūras izvēlne |
| `Super + Ctrl + E` | Emocijzīmju izvēlētājs |
| `Super + Ctrl + .` | Pārkodēt multividi |
| `Super + Shift + Ctrl + A` | Startēt noklusējuma aģentu |
| `Power` key | Sistēmas izvēlne |
| `Super + Shift + Copilot` key | Omarchy izvēlne |

## Pielāgojumi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksimālais ekrāna spilgtums |
| `Shift + Brightness Down` | Minimālais ekrāna spilgtums |
| `Alt + Brightness Up/Down` | Precīzas 1% spilgtuma izmaiņas |
| `Alt + Volume Up/Down` | Precīzas 1% skaļuma izmaiņas |
| `Keyboard Brightness Up/Down` | Tastatūras aizmugurapgaismojums spilgtāks/blāvāks |
| `Keyboard Backlight` | Cikliski pārslēgt tastatūras aizmugurapgaismojuma līmeņus |
| `Ctrl + Brightness Up/Down` | Tastatūras aizmugurapgaismojums spilgtāks/blāvāks tastatūrām bez saviem taustiņiem |
| `Mic Mute` | Apklusināt mikrofonu |
| `Shift + Mute` | Pārslēgt audio izvadi |
| `Touchpad Toggle` | Ieslēgt vai izslēgt skārienpaliktni |
| `Display` key | Cikliski pārslēgt darbvietas izkārtojumu |
| `Alt + Play` | Nākamais skaņdarbs |
| `Alt + Shift + Play` | Iepriekšējais skaņdarbs |

## Lietotņu palaišana

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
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
| `Super + Shift + D` | Docker (lazydocker, kad instalēts) |
| `Super + Shift + T` | Aktivitāte (btop) |
| `Super + Shift + N` | Redaktors (Plain, vai jūsu izvēlētais noklusējuma) |
| `Super + Shift + C` | Kalendārs ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-pasts ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Jauns e-pasts ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Ziņapmaiņa (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Ziņapmaiņa (WhatsApp) |
| `Super + Shift + Ctrl + G` | Ziņapmaiņa (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Rakstīšana (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (jauna ziņa) |
| `Super + Shift + Y` | YouTube |

Mainiet/pievienojiet saīsinājumus `~/.config/hypr/bindings.lua`.

## Universālā starpliktuve

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + A` | Atlasīt visu lietotnēs, kas atbalsta `Ctrl + A` |
| `Super + C` | Kopēt |
| `Super + X` | Izgriezt (ne terminālī) |
| `Super + V` | Ielīmēt |
| `Super + Ctrl + V` | Starpliktuves pārvaldnieks |

Parasti Linux sistēmā kopēšanai un ielīmēšanai terminālī nepieciešams `Ctrl + Shift + C/V` un visur citur `Ctrl + C/V`. Šie Omarchy vienotie starpliktuves karstie taustiņi darbojas visur.

## Uztveršana

| Karstais taustiņš | Funkcija |
| ------------------- | ------------------------------ |
| `Print Screen` | Ekrānuzņēmums |
| `Super + Ctrl + Alt + C` | Ekrānuzņēmums (tas pats kadrs tastatūrām bez Print Screen taustiņa) |
| `Super + Ctrl + C` | Uztveršanas izvēlne |
| `Alt + Print Screen` | Ekrāna ieraksts |
| `Super + Shift + Ctrl + Alt + C` | Ekrāna ieraksts bez audio, izlaižot izvēlni (nospiediet vēlreiz, lai apturētu) |
| `Super + Print Screen` | Krāsu izvēlētājs |
| `Super + Ctrl + Print Screen` | Teksta izvilkšana uz starpliktuvi |
| `Super + Alt + [` | Ieraksta laikā samazināt tīmekļa kameras pārklājumu |
| `Super + Alt + ]` | Ieraksta laikā palielināt tīmekļa kameras pārklājumu |
| `Alt + Shift + L` | Kopēt pašreizējo URL no tīmekļa lietotnes vai pārlūka |
| `Alt + Shift + D` | Lejupielādēt pašreizējā lapā esošo video uz `~/Videos` |
| `Alt + Space` | Sākt/apturēt diktēšanu (nepieciešams _Setup > Defaults > Dictation_) |
| `Right Alt` | Turēt, lai diktētu (nepieciešams _Setup > Defaults > Dictation_) |

Ekrāna ierakstos karstais taustiņš vispirms jautā, kādu audio vēlaties, pēc tam sāk ierakstu. Nospiediet to vēlreiz, lai apturētu. Sīkāk skatiet [ekrānuzņēmumi un ieraksts](12-screenshots-recording.md).

Visas uztveršanas opcijas ir pieejamas arī zem _Trigger > Capture_ Omarchy izvēlnē (`Super + Space`).

## Paziņojumi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + ,` | Darboties ar jaunāko paziņojumu: atvērt to vai nospiest tā vienīgo pogu, izvēlēties no tā izvēlēm vai noraidīt to, ja tam nav nevienas |
| `Super + Shift + ,` | Noraidīt visus paziņojumus |
| `Super + Ctrl + ,` | Vadīt paziņojumus ar tastatūru |
| `Super + Alt + ,` | Noraidīt jaunāko paziņojumu |
| `Super + Shift + Alt + ,` | Atvērt paziņojumu vēsturi |
| `Super + Ctrl + Alt + ,` | Pārslēgt paziņojumu apklusināšanu |

## Stils

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Izvēlēties jaunu motīvu (arī `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Izvēlēties motīva fonu (arī `Super + Ctrl + Space`) |
| `Super + Backspace` | Pārslēgt loga caurspīdīgumu |
| `Super + Ctrl + Backspace` | Pārslēgt viena loga kvadrātveida malu attiecību |

Papildu fona attēli atrodas `~/.config/omarchy/backgrounds/<theme name>`. Pieejams arī caur _Install > Style > Background_ Omarchy izvēlnē.

Visas stila opcijas ir pieejamas arī zem _Appearance_ Omarchy izvēlnē (`Super + Space`).

## Pārslēgi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Pārslēgt bloķēšanu dīkstāvē |
| `Super + Ctrl + Delete` | Pārslēgt klēpjdatora displeju ieslēgtu/izslēgtu |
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

## Īspaziņojumi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Rādīt laiku kā paziņojumu |
| `Super + Ctrl + Alt + B` | Rādīt akumulatoru kā paziņojumu |
| `Super + Ctrl + Alt + W` | Pārslēgt laikapstākļus kā paziņojumu |

## Tmux

Prefiksa taustiņš ir `Ctrl + Space` (darbojas arī `Ctrl + B`). Šos saīsinājumus varat mainīt `~/.config/tmux/tmux.conf`.

### Rūtis

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + v` | Sadalīt rūti blakus (vertikāli) |
| `Prefix + h` | Sadalīt rūti zem (horizontāli) |
| `Prefix + x` | Izbeigt rūti |
| `Prefix + z` | Pārslēgt rūts tālummaiņu (pilnekrāna) |
| `Alt + Enter` | Sadalīt rūti zem (bez prefiksa) |
| `Alt + Shift + Enter` | Sadalīt rūti blakus (bez prefiksa) |
| `Alt + Escape` | Izbeigt rūti (bez prefiksa) |
| `Ctrl + Alt + Arrows` | Pārvietoties starp rūtīm |
| `Ctrl + Alt + Shift + Arrows` | Mainīt rūšu izmēru |

### Logi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + c` | Jauns logs |
| `Prefix + k` | Izbeigt logu |
| `Prefix + r` | Pārdēvēt logu |
| `Alt + 1-9` | Doties uz konkrētu logu |
| `Alt + Arrow Left/Right` | Pārvietoties starp logiem |
| `Alt + Shift + Arrow Left/Right` | Pārvietot logu pa kreisi/pa labi |

### Sesijas

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + C` | Jauna sesija |
| `Prefix + K` | Izbeigt sesiju |
| `Prefix + R` | Pārdēvēt sesiju |
| `Prefix + N` | Nākamā sesija |
| `Prefix + P` | Iepriekšējā sesija |
| `Alt + Arrow Up/Down` | Pārvietoties starp sesijām |
| `Prefix + s` | Uzskaitīt sesijas |
| `Prefix + d` | Atvienoties no sesijas |

### Kopēšanas režīms (vi stilā)

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + [` | Ieiet kopēšanas režīmā |
| `v` | Sākt atlasi (kopēšanas režīmā) |
| `y` | Kopēt atlasi (kopēšanas režīmā) |

### Vispārīgi

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Prefix + q` | Pārlādēt konfigurāciju |
| `Prefix + ?` | Rādīt Tmux taustiņu saīsinājumus |
| `Prefix + :` | Komandu uzvedne |

### Tmux izkārtojuma funkcijas

Šīs funkcijas jāpalaiž Tmux sesijas iekšienē.

| Command | Funkcija |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Izveidot izstrādes izkārtojumu ar redaktoru, AI un termināli |
| `tdlm <ai> [<second_ai>]` | Izveidot izstrādes izkārtojumu katrai apakšmapei |
| `tsl <count> <command>` | Izveidot vairāku rūšu spieta izkārtojumu |

## Ghostty terminālis

Ghostty terminālis tiek instalēts, izmantojot _Install > Terminal_ caur Omarchy izvēlni.

| Karstais taustiņš | Funkcija |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Jauns sadalījums zem |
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

| Karstais taustiņš | Funkcija |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Doties uz ceļu |
| `Space` | Priekšskatīt failu (bultiņas navigē) |
| `Alt + Up` | Doties uz vecākmapi |

## Neovim (ar lazyvim)

### Navigācija

| Karstais taustiņš | Funkcija |
| ------------------------ | ------------------------------- |
| `Space` | Rādīt komandu opcijas |
| `Space Space` | Atvērt failu ar neskaidro meklēšanu |
| `Space E` | Pārslēgt sānjoslu |
| `Space G G` | Rādīt git vadību |
| `Space S G` | Meklēt faila saturu |
| `Ctrl + W W` | Pārlēkt starp sānjoslu un redaktoru |
| `Ctrl + Left/right arrow` | Mainīt sānjoslas izmēru |
| `Shift + H` | Doties uz kreiso faila cilni |
| `Shift + L` | Doties uz labo faila cilni |
| `Space B D` | Aizvērt faila cilni |

### Esot sānjoslā

| Karstais taustiņš | Funkcija |
| ------------------------ | ------------------------------- |
| `A` | Pievienot jaunu failu vecākmapē |
| `Shift + A` | Pievienot jaunu apakšmapi vecākmapē |
| `D` | Dzēst iezīmēto failu/mapi |
| `M` | Pārvietot iezīmēto failu/mapi |
| `R` | Pārdēvēt iezīmēto failu/mapi |
| `?` | Rādīt palīdzību visām komandām |

[Skatīt visus Neovim karstos taustiņus, ko konfigurē LazyVim](https://www.lazyvim.org/keymaps).

## Ātrās emocijzīmes

Varat izmantot `Super + Ctrl + E`, lai parādītu pilnīgu emocijzīmju izvēlētāju, kas atlasi ievietos starpliktuvē, vai varat izmantot šīs ātrās piekļuves opcijas.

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
| `Shift + CapsLock M W` | 🤞 | vēlējums |
| `Shift + CapsLock M R` | 🤘 | roks |
| `Shift + CapsLock M K` | 😘 | skūpsts |
| `Shift + CapsLock M E` | 🙄 | acu grozīšana |
| `Shift + CapsLock M I` | 😉 | mirkšķināšana |
| `Shift + CapsLock M P` | 🙏 | lūgšana |
| `Shift + CapsLock M D` | 🤤 | siekalošanās |
| `Shift + CapsLock M M` | 💰 | nauda |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | tosts |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | sveiciens |
| `Shift + CapsLock M A` |💪 | roka |
| `Shift + CapsLock M B` |🤯 | sprādziens |

## Ātrās pabeigšanas

| Karstais taustiņš | Pabeigšana |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (garā domuzīme) |
| `Shift + CapsLock Space N` | Jūsu vārds (kā ievadīts iestatīšanas laikā) |
| `Shift + CapsLock Space E` | Jūsu e-pasts (kā ievadīts iestatīšanas laikā) |

Vairāk savu varat pievienot, rediģējot `~/.XCompose`, pēc tam terminālī palaižot `omarchy restart xcompose`, lai izmaiņas tiktu uztvertas.
