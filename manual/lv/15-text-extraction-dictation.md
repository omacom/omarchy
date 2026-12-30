# Teksta izgūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvelciet to no jebkā ekrānā vai ierunājiet to.

### Teksta izgūšana

Nospiediet `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta izgūšanai. Tesseract, atvērtā koda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārvērtīs šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospiediet `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnes sadaļā _Trigger > Capture_ kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai iegūtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases tika kopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turiet nospiestu `Right Alt` un runājiet, un diktētais teksts parādīsies fokusētajā ievades laukā. Vai arī nospiediet `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai pārtrauktu.

Tiek atbalstīti četri diktēšanas dzinēji (programmas, kas veic transkripciju), un ar katru no tiem darbojas tie paši karstie taustiņi. Izvēlieties vienu Omarchy izvēlnes sadaļā _Setup > Defaults > Dictation_. Atlasot dzinēju, tas nepieciešamības gadījumā tiek instalēts un kļūst par diktēšanas noklusējumu.

| Dzinējs | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās, izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādēm | Savs iestatījumu logs, kurā izvēlaties mākoņa vai lokālo apstrādi. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodā, un tas pats atpazīst, kurā no tām jūs runājat. Darbojas pilnībā jūsu datorā, bez konta vai fona pakalpojuma. 430MB lejupielāde, plus aptuveni 440MB Intel Panther Lake datoros, kuros tas darbojas NPU. Arī noņem „um” un iesāktas, nepabeigtas frāzes | Nekas nav jāiestata. Tas ievada visu uzreiz, kad pārtraucat, vai arī, kamēr runājat, ar `omarchy dictation live on`. Kamēr tas klausās, mūzika un video tiek pauzēti, augšējā joslā parādās mikrofona ikona, un loga apakšmalā jūsu balsij seko mirdzums |
| [Voxtype](https://voxtype.io/) | Darbojas jūsu datorā. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Mainiet modeli ar `voxtype setup model`, bet citus iestatījumus — vietā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas jūsu datorā. Lejupielādē runas modeli iestatīšanas laikā un darbojas kā `hex.service` lietotāja pakalpojums | Atveriet tā logu no sistēmas teknes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaidiet `omarchy default dictation`, lai redzētu, kurš ir atlasīts.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` sāk diktēšanu arī tad, kad to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem nepieciešams Alt, izmantojiet `Left Alt`.
- Tastatūras izkārtojumos, kuros `Right Alt` ir AltGr, tostarp tad, kad šāds izkārtojums ir viens no tiem, uz kuriem pārslēdzaties, turiet to atsevišķi nospiestu brīdi, lai diktētu. AltGr, kas nospiests kopā ar citu taustiņu, joprojām ievada tā rakstzīmi.
- Atlasot Superwhisper, tiek atspējots tā turēšanas karstais taustiņš un tā pārslēgšana tiek iestatīta uz `Ctrl + Alt + Space`, tādējādi to nošķirot no Omarchy ierakstīšanas taustiņiem. Superwhisper ir nepieciešams vismaz viens savs ierakstīšanas karstais taustiņš, un tā atcelšanas karstais taustiņš paliek pieejams. Vietā `~/.config/hypr/` nav nepieciešama nekāda Superwhisper konfigurācija.
- Ja diktēšanu iestatījāt pirms `Alt + Space` kļuva par noklusējumu, jums joprojām var būt `F9` funkcijai „spied, lai runātu” vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Arī aģentu panelis izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņemiet visas mantotās diktēšanas taustiņu piesaistes sadaļā _Setup > Keyboard > Keybindings_.

Saviem karstajiem taustiņiem un skriptiem izmantojiet `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītais dzinējs veic ierakstīšanu un transkripciju.

### Vēl viena dzinēja pievienošana

Papildu dzinēji var integrēties, nemainot Omarchy:

- Nodrošiniet izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>` vietā `PATH`, kas pieņem `start`, `stop` un `toggle`, ātri atgriežas un kļūmes gadījumā atgriež no nulles atšķirīgu statusu. `stop` ir jāizpildās veiksmīgi, kad nodrošinātājs ir dīkstāvē vai nav pieejams.
- Nodrošiniet `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē nodrošinātāju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo dzinēju un saglabā izvēli.
- Dzinēju nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievienojiet Defaults izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligātā darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
