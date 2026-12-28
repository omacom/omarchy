# Teksta iegūšana un diktēšana

Divi veidi, kā iegūt tekstu bez rakstīšanas: izvilkt to no jebkā, kas ir uz ekrāna, vai ierunāt to.

### Teksta iegūšana

Nospiediet `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta iegūšanai. Tesseract, atvērtā pirmkoda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārvērtīs šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospiediet `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnes sadaļā _Aktivizēšana > Tveršana_ kopā ar pārējiem [tveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai paņemtu adreses no attēlu kājenēm vai tālruņu numurus, kas iestrādāti tīmekļa vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases tika kopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turiet nospiestu `Right Alt` un runājiet, un diktētais teksts parādīsies fokusētajā ievades laukā, kad atlaižat taustiņu. Vai arī nospiediet `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai pārtrauktu.

Tiek atbalstītas četras diktēšanas aizmugursistēmas (programmas, kas veic transkripciju), un tie paši karstie taustiņi darbojas ar katru no tām. Izvēlieties vienu Omarchy izvēlnes sadaļā _Iestatīšana > Noklusējumi > Diktēšana_. Aizmugursistēmas atlasīšana to instalē, ja nepieciešams, un padara to par diktēšanas noklusējumu.

| Aizmugursistēma | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās, izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādēm | Tā paša iestatījumu logs, kurā izvēlaties mākoņa vai lokālo apstrādi. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Darbojas pilnībā jūsu datorā, bez konta vai fona pakalpojuma. 430MB lejupielāde, kā arī vēl aptuveni 440MB Intel Panther Lake, kur tas darbojas uz NPU. Tāpat tā noņem „um” un neizdevušos iesākumus | Nekas nav jāiestata. Kamēr tā klausās, augšējā joslā parādās mikrofona ikona un jūsu balsij gar loga apakšu seko mirdzums |
| [Voxtype](https://voxtype.io/) | Darbojas jūsu datorā. Ielādē angļu valodas pamata modeli, kas aizņem 150MB | Mainiet modeli ar `voxtype setup model`, bet citus iestatījumus — failā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas jūsu datorā. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā lietotāja pakalpojums `hex.service` | Atveriet tā logu no augšējās joslas paplātes ikonas vai palaidiet `hex`, lai mainītu modeli un citus iestatījumus |

Palaidiet `omarchy default dictation`, lai redzētu, kura ir atlasīta.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` arī sāk diktēšanu, kad to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem nepieciešams Alt, izmantojiet `Left Alt`.
- Tastatūras izkārtojumos, kur `Right Alt` ir AltGr, arī tad, kad šāds izkārtojums ir tas, uz kuru pārslēdzaties, turiet to vienu pašu nospiestu uz brīdi, lai diktētu. AltGr, nospiežot kopā ar citu taustiņu, joprojām raksta savu rakstzīmi.
- Atlasot Superwhisper, tiek atspējots tā paša turēšanas karstais taustiņš un tā paša pārslēgšana tiek iestatīta uz `Ctrl + Alt + Space`, tādējādi to nošķirot no Omarchy ierakstīšanas taustiņiem. Superwhisper ir nepieciešams vismaz viens savs ierakstīšanas karstais taustiņš, un tā atcelšanas karstais taustiņš paliek pieejams. Nekāda Superwhisper konfigurācija nav nepieciešama sadaļā `~/.config/hypr/`.
- Ja diktēšanu iestatījāt, pirms `Alt + Space` kļuva par noklusējumu, jums joprojām var būt `F9`, lai runātu turēšanas režīmā, vai `Super + Ctrl + X`, lai pārslēgtu diktēšanu. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņemiet visas mantotās diktēšanas saistības sadaļā _Iestatīšana > Tastatūra > Taustiņu saistības_.

Saviem karstajiem taustiņiem un skriptiem izmantojiet `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītā aizmugursistēma veic ierakstīšanu un transkripciju.

### Vēl vienas aizmugursistēmas pievienošana

Papildu aizmugursistēmas var integrēties, nemainot Omarchy:

- Nodrošiniet izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>` vietā `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, kļūmes gadījumā ar statusu, kas nav nulle. `stop` jāveic veiksmīgi, kad nodrošinātājs ir dīkstāvē vai nav pieejams.
- Nodrošiniet `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē nodrošinātāju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo aizmugursistēmu un saglabā atlasi.
- Aizmugursistēmu nosaukumos tiek izmantoti mazie burti, cipari un defises.
- Pievienojiet Noklusējumu izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligātā darbvirsmas integrācija var atrasties failā `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
