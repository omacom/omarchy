# Teksta izgūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izgūt to no jebkā, kas redzams ekrānā, vai to izrunāt.

### Teksta izgūšana

Nospiediet `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta izgūšanai. Tesseract, atvērtā koda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārvērtīs šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospiediet `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnē sadaļā _Trigger > Capture_ kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai izgūtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases tika nokopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turiet nospiestu `Right Alt` un runājiet, un nodiktētais teksts parādīsies fokusētajā ievades laukā, kad atlaidīsiet taustiņu. Vai arī nospiediet `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai apturētu.

Tiek atbalstīti četri diktēšanas dzinēji (programmas, kas veic transkribēšanu), un tie paši karstie taustiņi darbojas ar katru no tiem. Izvēlieties vienu Omarchy izvēlnē sadaļā _Setup > Defaults > Dictation_. Dzinēja atlasīšana to instalē, ja nepieciešams, un padara to par diktēšanas noklusējumu.

| Dzinējs | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās, izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādes | Tam ir savs iestatījumu logs, kurā izvēlaties mākoņa vai lokālo apstrādi. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Darbojas pilnībā jūsu datorā, bez konta vai fona pakalpojuma. 420MB lejupielāde. Arī izņem „um” un viltus sākumus, tikai angļu valodā | Nekas nav jāiestata. Kamēr tas klausās, augšējā joslā parādās mikrofona ikona un gar loga apakšu jūsu balsij seko mirdzums |
| [Voxtype](https://voxtype.io/) | Darbojas jūsu datorā. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Mainiet modeli ar `voxtype setup model` un citus iestatījumus failā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas jūsu datorā. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā `hex.service` lietotāja pakalpojums | Atveriet tā logu no paplātes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaidiet `omarchy default dictation`, lai redzētu, kurš ir atlasīts.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` sāk diktēšanu arī tad, ja to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem nepieciešams Alt, izmantojiet `Left Alt`.
- Tastatūras izkārtojumos, kuros `Right Alt` ir AltGr, tostarp tad, ja šāds izkārtojums ir viens no tiem, uz kuriem pārslēdzaties, turiet to vienu pašu nospiestu uz brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ieraksta tā rakstzīmi.
- Atlasot Superwhisper, tiek atspējots tā turēšanas karstais taustiņš un tā pārslēgšana tiek iestatīta uz `Ctrl + Alt + Space`, tādējādi to nodalot no Omarchy ierakstīšanas taustiņiem. Superwhisper pieprasa vismaz vienu savu ierakstīšanas karsto taustiņu, un tā atcelšanas karstais taustiņš paliek pieejams. Neviena Superwhisper konfigurācija mapē `~/.config/hypr/` nav nepieciešama.
- Ja diktēšanu iestatījāt, pirms `Alt + Space` kļuva par noklusējumu, jums joprojām var būt `F9` funkcijai „nospied, lai runātu” vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņemiet visas mantotās diktēšanas taustiņu piesaistes sadaļā _Setup > Keyboard > Keybindings_.

Saviem karstajiem taustiņiem un skriptiem izmantojiet `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītais dzinējs veic ierakstīšanu un transkribēšanu.

### Cita dzinēja pievienošana

Papildu dzinēji var integrēties, nemainot Omarchy:

- Nodrošiniet izpildāmo failu ar nosaukumu `omarchy-dictation-<backend>` vietā `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, kļūmes gadījumā ar statusu, kas nav nulle. `stop` ir jāizpildās veiksmīgi, kad pakalpojuma sniedzējs ir dīkstāvē vai nav pieejams.
- Nodrošiniet `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē pakalpojuma sniedzēju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo dzinēju un saglabā atlasi.
- Dzinēju nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievienojiet Defaults izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligātā darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
