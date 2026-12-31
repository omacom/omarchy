# Teksta iegūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvilkt to no jebkā, kas ir uz ekrāna, vai izrunāt to.

### Teksta iegūšana

Spiediet `Super + Ctrl + Print Screen`, lai ekrānā atlasītu apgabalu teksta iegūšanai. Tesseract, atvērtā pirmkoda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārvērtīs šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši spiediet `Super + V`, lai ielīmētu. Tas ir arī Omarchy izvēlnē sadaļā _Trigger > Capture_, kopā ar pārējiem [tveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai izvilktu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases tika kopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turiet nospiestu `Right Alt` un runājiet, un diktētais teksts parādīsies fokusētajā ievades laukā. Vai arī spiediet `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai pārtrauktu.

Tiek atbalstīti trīs diktēšanas dzinēji (programmas, kas veic transkripciju), un tie paši karstie taustiņi darbojas ar katru no tiem. Izvēlieties vienu Omarchy izvēlnē sadaļā _Setup > Dictation > Engine_. Atlasot dzinēju, tas nepieciešamības gadījumā tiek instalēts un kļūst par diktēšanas noklusējumu.

| Dzinējs | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās, kur `Alt + Space` pirmā nospiešana to instalē (65MB lejupielāde). Izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādēm | Savs iestatījumu logs, kurā izvēlaties mākoņa vai lokālo apstrādi. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodā, un tas pats sadzird, kurā no tām jūs runājat. Darbojas pilnībā jūsu ierīcē, bez konta vai fona pakalpojuma. 430MB lejupielāde, plus aptuveni 440MB Intel Panther Lake, kur tas darbojas uz NPU. Arī izņem "um" un neveiklos sākumus | Nekas nav jāiestata. Tas visu ieraksta uzreiz, kad pārtraucat, vai arī jau runāšanas laikā ar _Setup > Dictation > Live_. Nosaukumi logā, kurā diktējat, iznāk pareizi, jo tas lasa logu, kamēr runājat, neko nesaglabājot un nenosūtot. Citus nosaukumus un terminus, ko tas uztver nepareizi, norādiet sadaļā _Setup > Dictation > Words_, pa vienam katrā rindā. Kamēr tas klausās, mūzika un video tiek pauzēti, augšējā joslā parādās mikrofona ikona, un loga apakšmalā jūsu balsij seko mirdzums |
| [Hex](https://anoma.ly/hex/) | Darbojas jūsu ierīcē. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā lietotāja pakalpojums `hex.service` | Atveriet tā logu no paplātes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaidiet `omarchy default dictation`, lai redzētu, kurš ir atlasīts.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` arī sāk diktēšanu, ja to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem nepieciešams Alt, izmantojiet `Left Alt`.
- Tastatūras izkārtojumos, kur `Right Alt` ir AltGr, tostarp tad, ja šāds izkārtojums ir viens no tiem, uz kuriem pārslēdzaties, turiet to vienu pašu nospiestu brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ieraksta savu rakstzīmi.
- Atlasot Superwhisper, tiek atspējots tā paša turēšanas karstais taustiņš un tā paša pārslēgs tiek iestatīts uz `Ctrl + Alt + Space`, tādējādi to nodalot no Omarchy ierakstīšanas taustiņiem. Superwhisper prasa vismaz vienu savu ierakstīšanas karsto taustiņu, un tā atcelšanas karstais taustiņš paliek pieejams. Nekāda Superwhisper konfigurācija nav nepieciešama mapē `~/.config/hypr/`.
- Ja diktēšanu iestatījāt, pirms `Alt + Space` kļuva par noklusējumu, jums joprojām var būt `F9` funkcijai "nospied, lai runātu" vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņemiet visus mantotos diktēšanas piesaistījumus sadaļā _Setup > Keyboard > Keybindings_.

Saviem karstajiem taustiņiem un skriptiem izmantojiet `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītais dzinējs nodarbojas ar ierakstīšanu un transkripciju.

### Cita dzinēja pievienošana

Papildu dzinēji var integrēties, nemainot Omarchy:

- Nodrošiniet izpildāmo failu ar nosaukumu `omarchy-dictation-<backend>` `PATH` ceļā, kas pieņem `start`, `stop` un `toggle`, ātri pabeidz darbu un kļūmes gadījumā atgriež statusu, kas nav nulle. `stop` jāveic veiksmīgi, kad pakalpojuma sniedzējs ir dīkstāvē vai nav pieejams.
- Iestatīšanai nodrošiniet `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` to palaiž. Tas konfigurē pakalpojuma sniedzēju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo dzinēju un saglabā atlasi.
- Dzinēju nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievienojiet izvēlnes ierakstu sadaļā `setup.dictation.engine`, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Izvēles darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
