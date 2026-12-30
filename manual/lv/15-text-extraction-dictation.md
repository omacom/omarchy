# Teksta izvilkšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvelc to no jebkā, kas ir uz ekrāna, vai izrunā to.

### Teksta izvilkšana

Nospied `Super + Ctrl + Print Screen`, lai atlasītu apgabalu uz ekrāna teksta izvilkšanai. Tesseract, atvērtā koda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārveidos šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospied `Super + V`, lai ielīmētu. Tas ir pieejams arī sadaļā _Trigger > Capture_ Omarchy izvēlnē kopā ar pārējiem [tveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai paķertu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases tika kopēts uz starpliktuvi](images/text-extraction.webp)

### Diktēšana

Turi nospiestu `Right Alt` un runā, un nodiktētais teksts parādās fokusētajā ievades laukā. Vai nospied `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai pārtrauktu.

Tiek atbalstītas četras diktēšanas aizmugursistēmas (programmas, kas veic pārrakstīšanu), un ar katru no tām darbojas tie paši karstie taustiņi. Izvēlies vienu sadaļā _Setup > Dictation > Engine_ Omarchy izvēlnē. Aizmugursistēmas izvēle to instalē, ja tas ir nepieciešams, un padara to par noklusējumu diktēšanai.

| Aizmugursistēma | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās, izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādes | Tā paša iestatījumu logs, kurā tu izvēlies mākoņa vai lokālo apstrādi. To atjauninātu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodā, un tas pats sadzird, kurā no tām tu runā. Darbojas pilnībā uz tavas iekārtas, bez konta vai fona pakalpojuma. 430MB lejupielāde, plus aptuveni 440MB uz Intel Panther Lake, kur tas darbojas uz NPU. Izņem arī "um" un viltus sākumus | Nekas nav jāiestata. Tas raksta visu uzreiz, kad tu apstājies, vai arī runāšanas laikā ar _Setup > Dictation > Live_. Vārdi logā, kurā tu diktē, iznāk pareizi, jo tas lasa logu, kamēr tu runā, neko neglabājot un nenosūtot. Citus vārdus un terminus, ko tas uztver nepareizi, norādi sadaļā _Setup > Dictation > Words_, pa vienam katrā rindā. Kamēr tas klausās, mūzika un video tiek pauzēti, augšējā joslā parādās mikrofona ikona un gar loga apakšu tavai balsij seko mirdzums |
| [Voxtype](https://voxtype.io/) | Darbojas uz tavas iekārtas. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Maini modeli ar `voxtype setup model` un citus iestatījumus failā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas uz tavas iekārtas. Lejupielādē savu runas modeli iestatīšanas laikā un darbojas kā `hex.service` lietotāja pakalpojums | Atver tā logu no paplātes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaid `omarchy default dictation`, lai redzētu, kura ir izvēlēta.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` sāk diktēšanu arī tad, ja to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem nepieciešams Alt, izmanto `Left Alt`.
- Tastatūras izkārtojumos, kur `Right Alt` ir AltGr, tostarp tad, ja šāds izkārtojums ir viens no tiem, uz kuriem tu pārslēdzies, turi to atsevišķi nospiestu uz brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ieraksta tā rakstzīmi.
- Superwhisper izvēle atspējo tā paša turēšanas karsto taustiņu un iestata tā paša pārslēgšanu uz `Ctrl + Alt + Space`, turot to atsevišķi no Omarchy ierakstīšanas taustiņiem. Superwhisper ir nepieciešams vismaz viens pašam savs ierakstīšanas karstais taustiņš, un tā atcelšanas karstais taustiņš paliek pieejams. Nekāda Superwhisper konfigurācija nav nepieciešama mapē `~/.config/hypr/`.
- Ja tu iestatīji diktēšanu, pirms `Alt + Space` kļuva par noklusējumu, tev joprojām var būt `F9`, lai runātu, turot taustiņu nospiestu, vai `Super + Ctrl + X`, lai pārslēgtu diktēšanu. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņem visus mantotos diktēšanas piesaistījumus sadaļā _Setup > Keyboard > Keybindings_.

Saviem karstajiem taustiņiem un skriptiem izmanto `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Izvēlētā aizmugursistēma rūpējas par ierakstīšanu un pārrakstīšanu.

### Citas aizmugursistēmas pievienošana

Papildu aizmugursistēmas var integrēties, nemainot Omarchy:

- Nodrošini izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>` vietā `PATH`, kas pieņem `start`, `stop` un `toggle` un nekavējoties atgriežas, kļūmes gadījumā ar statusu, kas nav nulle. `stop` ir jāizdodas, kad nodrošinātājs ir dīkstāvē vai nav pieejams.
- Nodrošini `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē nodrošinātāju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo aizmugursistēmu un saglabā izvēli.
- Aizmugursistēmu nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievieno izvēlnes ierakstu zem `setup.dictation.engine`, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligāta darbvirsmas integrācija var atrasties failā `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
