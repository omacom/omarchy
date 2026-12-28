# Teksta izgūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot ar klaviatūru: izvelc to no jebkā ekrānā vai izrunā to.

### Teksta izgūšana

Nospied `Super + Ctrl + Print Screen`, lai ekrānā atlasītu apgabalu teksta izgūšanai. Tesseract, atvērtā koda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārvērtīs šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospied `Super + V`, lai ielīmētu. Tas atrodas arī Omarchy izvēlnē sadaļā _Trigger > Capture_, kopā ar pārējiem [tveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai izgūtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases ir nokopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turi nospiestu `Right Alt` un runā, un, kad atlaiž, diktētais teksts parādās fokusētajā ievades laukā. Vai nospied `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai apstātos.

Tiek atbalstīti četri diktēšanas backend (programmas, kas veic transkripciju), un ar katru no tiem darbojas tie paši īsinājumtaustiņi. Izvēlies vienu Omarchy izvēlnē sadaļā _Setup > Defaults > Dictation_. Backend izvēlēšanās to instalē, ja nepieciešams, un padara to par diktēšanas noklusējumu.

| Backend | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Pēc noklusējuma jaunās instalācijās, izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādēm | Tam ir savs iestatījumu logs, kurā izvēlies mākoņa vai lokālo apstrādi. To atjaunina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Darbojas pilnībā tavā datorā, bez konta vai fona pakalpojuma. 430MB lejupielāde, plus aptuveni 440MB uz Intel Panther Lake, kur tas darbojas uz NPU. Izņem arī „um“ un viltus sākumus | Nav nekā jāiestata. Kamēr tas klausās, mūzika un video pauzējas, augšējā joslā parādās mikrofona ikona un gar loga apakšu tavai balsij seko mirdzums |
| [Voxtype](https://voxtype.io/) | Darbojas tavā datorā. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Maini modeli ar `voxtype setup model` un citus iestatījumus `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas tavā datorā. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā `hex.service` lietotāja pakalpojums | Atver tā logu no paplātes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaid `omarchy default dictation`, lai redzētu, kurš ir izvēlēts.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` sāk diktēšanu arī tad, ja to lieto kopā ar citu modifikatoru, tāpēc īsinājumtaustiņiem, kuriem vajadzīgs Alt, izmanto `Left Alt`.
- Tastatūras izkārtojumos, kur `Right Alt` ir AltGr, tostarp tad, ja šāds izkārtojums ir viens no tiem, uz kuriem pārslēdzies, turi to vienu pašu brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ievada tā rakstzīmi.
- Superwhisper izvēlēšanās atspējo tā paša turēšanas īsinājumtaustiņu un iestata tā paša pārslēgu uz `Ctrl + Alt + Space`, turot to atsevišķi no Omarchy ierakstīšanas taustiņiem. Superwhisper pieprasa vismaz vienu savu ierakstīšanas īsinājumtaustiņu, un tā atcelšanas īsinājumtaustiņš paliek pieejams. `~/.config/hypr/` nav vajadzīga nekāda Superwhisper konfigurācija.
- Ja diktēšanu iestatīji, pirms `Alt + Space` kļuva par noklusējumu, tev joprojām var būt `F9` funkcijai „nospied, lai runātu“ vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņem visas mantotās diktēšanas saistības sadaļā _Setup > Keyboard > Keybindings_.

Saviem īsinājumtaustiņiem un skriptiem izmanto `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Izvēlētais backend apstrādā ierakstīšanu un transkripciju.

### Cita backend pievienošana

Papildu backend var integrēties, nemainot Omarchy:

- Nodrošini izpildāmo failu ar nosaukumu `omarchy-dictation-<backend>` vietā `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, kļūmes gadījumā ar statusu, kas nav nulle. `stop` jāizdodas, kad pakalpojuma sniedzējs ir dīkstāvē vai nav pieejams.
- Nodrošini `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē pakalpojuma sniedzēju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo backend un saglabā izvēli.
- Backend nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievieno Defaults izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligātā darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
