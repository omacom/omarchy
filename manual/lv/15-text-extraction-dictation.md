# Teksta iegūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvelc to no jebkā ekrānā vai izrunā to.

### Teksta iegūšana

Spied `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta iegūšanai. Tesseract, atvērtā pirmkoda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārveidos šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši spied `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnes sadaļā _Trigger > Capture_ kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai paņemtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases ir kopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turi nospiestu `Right Alt` un runā, un nodiktētais teksts parādīsies fokusētajā ievades laukā. Vai spied `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai apturētu.

Tiek atbalstīti četri diktēšanas dzinēji (programmas, kas veic transkribēšanu), un ar katru no tiem darbojas tie paši karstie taustiņi. Izvēlies vienu Omarchy izvēlnē sadaļā _Setup > Defaults > Dictation_. Dzinēja atlasīšana to instalē, ja nepieciešams, un padara to par diktēšanas noklusējumu.

| Dzinējs | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās; izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādēm | Savs iestatījumu logs, kurā izvēlies mākoņa vai lokālo apstrādi. To atjaunina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodā, un tas pats saklausa, kurā no tām tu runā. Darbojas pilnībā tavā datorā, bez konta vai fona pakalpojuma. 430MB lejupielāde, plus aptuveni 440MB uz Intel Panther Lake, kur tas darbojas uz NPU. Izņem arī „um” un viltus sākumus | Nekas nav jāiestata. Tas raksta, kamēr tu runā, vai visu uzreiz, kad apstājies ar `omarchy dictation live off`. Kamēr tas klausās, mūzika un video tiek pauzēti, augšējā joslā parādās mikrofona ikona un loga apakšā tavai balsij seko mirdzums |
| [Voxtype](https://voxtype.io/) | Darbojas tavā datorā. Ielādē angļu valodas pamata modeli, kas aizņem 150MB | Maini modeli ar `voxtype setup model`, bet pārējos iestatījumus — failā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas tavā datorā. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā lietotāja pakalpojums `hex.service` | Atver tā logu no paplātes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaid `omarchy default dictation`, lai redzētu, kurš ir atlasīts.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` sāk diktēšanu arī tad, kad to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem vajadzīgs Alt, izmanto `Left Alt`.
- Tastatūras izkārtojumos, kur `Right Alt` ir AltGr, tostarp tad, kad šāds izkārtojums ir viens no tiem, uz kuru tu pārslēdzies, turi to vienu pašu brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām raksta savu rakstzīmi.
- Superwhisper atlasīšana atspējo tā paša turēšanas karsto taustiņu un iestata tā paša pārslēgu uz `Ctrl + Alt + Space`, tādējādi turot to atsevišķi no Omarchy ierakstīšanas taustiņiem. Superwhisper prasa vismaz vienu savu ierakstīšanas karsto taustiņu, un tā atcelšanas karstais taustiņš paliek pieejams. Mapē `~/.config/hypr/` nekāda Superwhisper konfigurācija nav vajadzīga.
- Ja diktēšanu iestatīji, pirms `Alt + Space` kļuva par noklusējumu, tev joprojām var būt `F9` funkcijai „spied, lai runātu” vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņem visas mantotās diktēšanas saistības sadaļā _Setup > Keyboard > Keybindings_.

Saviem karstajiem taustiņiem un skriptiem izmanto `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītais dzinējs tiek galā ar ierakstīšanu un transkribēšanu.

### Cita dzinēja pievienošana

Papildu dzinēji var integrēties, nemainot Omarchy:

- Nodrošini izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>` vietā `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, kļūmes gadījumā ar statusu, kas nav nulle. `stop` jāizdodas, kad nodrošinātājs ir dīkstāvē vai nav pieejams.
- Nodrošini `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē nodrošinātāju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo dzinēju un saglabā atlasi.
- Dzinēju nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievieno Defaults izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligātā darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
