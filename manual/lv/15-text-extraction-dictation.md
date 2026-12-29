# Teksta iegūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvelc to no jebkā, kas redzams uz ekrāna, vai pasaki to skaļi.

### Teksta iegūšana

Nospied `Super + Ctrl + Print Screen`, lai izvēlētos ekrāna apgabalu teksta iegūšanai. Tesseract, atvērtā koda OCR (teksta atpazīšanas) programma, pēc tam ātri pārvērtīs šo izvēli tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospied `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnes sadaļā _Trigger > Capture_ kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai paņemtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no izvēlētā apgabala ir nokopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turi nospiestu `Right Alt` un runā, un nodiktētais teksts parādīsies fokusētajā ievades laukā, kad atlaidīsi taustiņu. Vai nospied `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai apstātos.

Tiek atbalstītas četras diktēšanas aizmugursistēmas (programmas, kas veic pārrakstīšanu), un tās pašas taustiņu kombinācijas darbojas ar katru no tām. Izvēlies vienu Omarchy izvēlnes sadaļā _Setup > Defaults > Dictation_. Aizmugursistēmas izvēlēšanās to instalē, ja nepieciešams, un padara to par diktēšanas noklusējumu.

| Aizmugursistēma | Kā tā darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās; izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādēm | Tai ir savs iestatījumu logs, kurā izvēlies mākoņa vai lokālo apstrādi. To atjaunina `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodās, un tā pati sadzird, kurā no tām tu runā. Darbojas pilnībā uz tavas ierīces, bez konta vai fona pakalpojuma. 430MB lejupielāde, plus aptuveni 440MB Intel Panther Lake ierīcēs, kur tā darbojas uz NPU. Tā arī izņem "um" un pārtrauktus iesākumus | Nekas nav jāiestata. Kamēr tā klausās, mūzika un videoklipi tiek pauzēti, augšējā joslā parādās mikrofona ikona un mirdzums loga apakšmalā seko tavai balsij |
| [Voxtype](https://voxtype.io/) | Darbojas uz tavas ierīces. Ielādē angļu valodas pamatmodeli, kas aizņem 150MB | Maini modeli ar `voxtype setup model`, bet pārējos iestatījumus — `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas uz tavas ierīces. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā lietotāja pakalpojums `hex.service` | Atver tās logu no sistēmas teknes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palādi `omarchy default dictation`, lai redzētu, kura ir izvēlēta.

Daži fakti, kas jāzina par taustiņiem:

- `Right Alt` arī sāk diktēšanu, ja to lieto kopā ar citu modifikatoru, tāpēc taustiņu kombinācijām, kurām nepieciešams Alt, izmanto `Left Alt`.
- Tastatūras izkārtojumos, kuros `Right Alt` ir AltGr, tostarp tad, ja šāds izkārtojums ir viens no tiem, uz kuriem pārslēdzies, turi to vienu pašu uz brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ieraksta savu rakstzīmi.
- Superwhisper izvēlēšanās atspējo tā paša turēšanas ātro taustiņu un iestata tā paša pārslēgu uz `Ctrl + Alt + Space`, turot to atsevišķi no Omarchy ierakstīšanas taustiņiem. Superwhisper ir nepieciešams vismaz viens pašam savs ierakstīšanas ātrais taustiņš, un tā atcelšanas ātrais taustiņš paliek pieejams. Nekāda Superwhisper konfigurācija nav vajadzīga `~/.config/hypr/`.
- Ja iestatīji diktēšanu pirms `Alt + Space` kļuva par noklusējumu, tev joprojām var būt `F9` runāšanai turot taustiņu vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņem visus mantotos diktēšanas piesaistītos taustiņus sadaļā _Setup > Keyboard > Keybindings_.

Savām taustiņu kombinācijām un skriptiem izmanto `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Izvēlētā aizmugursistēma nodarbojas ar ierakstīšanu un pārrakstīšanu.

### Vēl vienas aizmugursistēmas pievienošana

Papildu aizmugursistēmas var integrēties, nemainot Omarchy:

- Nodrošini izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>` vietā `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, ar statusu, kas nav nulle, ja notiek kļūme. `stop` ir jāizdodas, kad nodrošinātājs ir dīkstāvē vai nav pieejams.
- Nodrošini `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tā konfigurē nodrošinātāju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo aizmugursistēmu un saglabā izvēli.
- Aizmugursistēmu nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievieno Defaults izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu to atlasītāju.
- Izvēles darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
