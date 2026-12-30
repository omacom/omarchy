# Teksta iegūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvilkt to no jebkā, kas redzams ekrānā, vai izrunāt to.

### Teksta iegūšana

Nospiediet `Super + Ctrl + Print Screen`, lai atlasītu ekrānā apgabalu teksta iegūšanai. Pēc tam Tesseract, atvērtā koda OCR (teksta atpazīšanas) dzinējs, ātri pārvērtīs šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam jums tikai jānospiež `Super + V`, lai ielīmētu. Tas ir pieejams arī sadaļā _Trigger > Capture_ Omarchy izvēlnē kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai paņemtu adreses no attēlu kājenēm vai tālruņa numurus, kas iestrādāti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlasītā apgabala ir kopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turiet nospiestu `Right Alt` un runājiet, un nodiktētais teksts parādīsies fokusētajā ievades laukā. Vai arī nospiediet `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai apstātos.

Tiek atbalstītas četras diktēšanas aizmugursistēmas (programmas, kas veic transkribēšanu), un ar katru no tām darbojas vieni un tie paši īsinājumtaustiņi. Izvēlieties kādu no tām sadaļā _Setup > Dictation > Engine_ Omarchy izvēlnē. Aizmugursistēmas izvēle to instalē, ja tas ir nepieciešams, un padara to par diktēšanas noklusējumu.

| Aizmugursistēma | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās; pirmo reizi nospiežot `Alt + Space`, tas tiek instalēts (65MB lejupielāde). Izmanto apstrādi mākonī bez bezsaistes modeļu lejupielādes | Tam ir savs iestatījumu logs, kurā izvēlaties apstrādi mākonī vai lokāli. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodā, un tas pats sadzird, kurā no tām jūs runājat. Darbojas pilnībā jūsu datorā, bez konta un bez fona pakalpojuma. 430MB lejupielāde, plus vēl aptuveni 440MB datoros ar Intel Panther Lake, kur tas darbojas uz NPU. Noņem arī „um“ un neizdevušos sākumus | Nekas nav jāiestata. Tas raksta visu uzreiz, kad jūs apstājaties, vai arī raksta, kamēr jūs runājat, izmantojot _Setup > Dictation > Live_. Vārdi logā, kurā diktējat, iznāk pareizi, jo tas lasa logu, kamēr jūs runājat, neko nesaglabājot un nekur nesūtot. Citus vārdus un terminus, ko tas atpazīst nepareizi, norādiet sadaļā _Setup > Dictation > Words_, pa vienam katrā rindā. Kamēr tas klausās, mūzika un video apstājas, augšējā joslā parādās mikrofona ikona un gar loga apakšu jūsu balsij seko mirdzums |
| [Voxtype](https://voxtype.io/) | Darbojas jūsu datorā. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Mainiet modeli ar `voxtype setup model`, bet pārējos iestatījumus — failā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas jūsu datorā. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā `hex.service` lietotāja pakalpojums | Atveriet tā logu no sistēmas teknes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaidiet `omarchy default dictation`, lai redzētu, kura ir izvēlēta.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` arī sāk diktēšanu, ja to lieto kopā ar citu modifikācijas taustiņu, tāpēc īsinājumtaustiņiem, kam vajadzīgs Alt, lietojiet `Left Alt`.
- Tastatūras izkārtojumos, kuros `Right Alt` ir AltGr, tostarp tad, ja uz šādu izkārtojumu jūs pārslēdzaties, turiet to vienu pašu nospiestu brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ievada savu rakstzīmi.
- Izvēloties Superwhisper, tiek atspējots tā turēšanas īsinājumtaustiņš un tā pārslēgšanas taustiņš tiek iestatīts uz `Ctrl + Alt + Space`, lai tas paliktu nodalīts no Omarchy ierakstīšanas taustiņiem. Superwhisper ir vajadzīgs vismaz viens savs ierakstīšanas īsinājumtaustiņš, un tā atcelšanas īsinājumtaustiņš paliek pieejams. Nekāda Superwhisper konfigurācija mapē `~/.config/hypr/` nav vajadzīga.
- Ja diktēšanu iestatījāt pirms `Alt + Space` kļuva par noklusējumu, jums joprojām var būt `F9` diktēšanai, turot nospiestu, vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī lieto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņemiet visus mantotos diktēšanas piesaistījumus sadaļā _Setup > Keyboard > Keybindings_.

Saviem īsinājumtaustiņiem un skriptiem lietojiet `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Izvēlētā aizmugursistēma nodrošina ierakstīšanu un transkribēšanu.

### Citas aizmugursistēmas pievienošana

Papildu aizmugursistēmas var integrēties, nemainot Omarchy:

- Nodrošiniet izpildāmo failu ar nosaukumu `omarchy-dictation-<backend>` ceļā `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, kļūmes gadījumā ar statusu, kas nav nulle. `stop` ir jāizpildās veiksmīgi, kad nodrošinātājs ir dīkstāvē vai nav pieejams.
- Nodrošiniet `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē nodrošinātāju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo aizmugursistēmu un saglabā izvēli.
- Aizmugursistēmu nosaukumos lieto mazos burtus, ciparus un defises.
- Pievienojiet izvēlnes ierakstu zem `setup.dictation.engine`, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligāta darbvirsmas integrācija var atrasties failā `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
