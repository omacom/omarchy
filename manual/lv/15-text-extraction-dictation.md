# Teksta iegūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvelciet to no jebkā ekrānā vai vienkārši izrunājiet.

### Teksta iegūšana

Nospiediet `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta iegūšanai. Tesseract, atvērtā koda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārveidos šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospiediet `Super + V`, lai ielīmētu. Tas atrodas arī Omarchy izvēlnes sadaļā _Trigger > Capture_, kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai izvilktu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases tika kopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turiet nospiestu `Right Alt` un runājiet, un diktētais teksts parādīsies fokusētajā ievades laukā. Vai arī nospiediet `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai pārtrauktu.

Tiek atbalstītas četras diktēšanas aizmugursistēmas (programmas, kas veic transkribēšanu), un ar katru no tām darbojas tie paši karstie taustiņi. Izvēlieties vienu Omarchy izvēlnē sadaļā _Setup > Defaults > Dictation_. Aizmugursistēmas atlasīšana to instalē, ja nepieciešams, un padara to par diktēšanas noklusējumu.

| Aizmugursistēma | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās; izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādēm | Tās pašas iestatījumu logs, kurā izvēlaties mākoņa vai lokālo apstrādi. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodā, un tā pati saklausa, kuru no tām jūs runājat. Darbojas pilnībā uz jūsu datora, bez konta vai fona pakalpojuma. 430MB lejupielāde, kā arī aptuveni 440MB Intel Panther Lake sistēmās, kur tā darbojas uz NPU. Izņem arī "um" un viltus sākumus | Nekas nav jāiestata. Tā raksta katrā pauzē, kamēr jūs runājat. Kamēr tā klausās, mūzika un video apstājas, augšējā joslā parādās mikrofona ikona un loga apakšā jūsu balsij seko mirdzums |
| [Voxtype](https://voxtype.io/) | Darbojas uz jūsu datora. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Mainiet modeli ar `voxtype setup model`, bet citus iestatījumus — failā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas uz jūsu datora. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā `hex.service` lietotāja pakalpojums | Atveriet tās logu no paplātes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaidiet `omarchy default dictation`, lai redzētu, kura ir atlasīta.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` sāk diktēšanu arī tad, kad to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem nepieciešams Alt, izmantojiet `Left Alt`.
- Tastatūras izkārtojumos, kuros `Right Alt` ir AltGr, tostarp tad, kad šāds izkārtojums ir viens no tiem, uz kuriem pārslēdzaties, turiet to vienu pašu nospiestu uz brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ievada tā rakstzīmi.
- Superwhisper atlasīšana atspējo tās pašas turēšanas karsto taustiņu un iestata tās pašas pārslēgšanu uz `Ctrl + Alt + Space`, tādējādi to nodalot no Omarchy ierakstīšanas taustiņiem. Superwhisper ir nepieciešams vismaz viens pašas ierakstīšanas karstais taustiņš, un tās atcelšanas karstais taustiņš paliek pieejams. Superwhisper konfigurācija mapē `~/.config/hypr/` nav nepieciešama.
- Ja diktēšanu iestatījāt pirms `Alt + Space` kļuva par noklusējumu, jums joprojām var būt `F9` funkcijai "nospied, lai runātu" vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis izmanto arī `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņemiet visas mantotās diktēšanas piesaistes sadaļā _Setup > Keyboard > Keybindings_.

Saviem karstajiem taustiņiem un skriptiem izmantojiet `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītā aizmugursistēma paveic ierakstīšanu un transkribēšanu.

### Citas aizmugursistēmas pievienošana

Papildu aizmugursistēmas var integrēties, nemainot Omarchy:

- Nodrošiniet izpildfailu ar nosaukumu `omarchy-dictation-<backend>` ceļā `PATH`, kas pieņem `start`, `stop` un `toggle` un nekavējoties atgriež vadību, kļūmes gadījumā ar statusu, kas nav nulle. `stop` ir jāizpildās veiksmīgi, kad pakalpojuma sniedzējs ir dīkstāvē vai nav pieejams.
- Iestatīšanai nodrošiniet `omarchy-install-dictation-<backend>`; `omarchy default dictation <backend>` to palaiž. Tas konfigurē pakalpojuma sniedzēju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo aizmugursistēmu un saglabā atlasi.
- Aizmugursistēmu nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievienojiet Defaults izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligātā darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
