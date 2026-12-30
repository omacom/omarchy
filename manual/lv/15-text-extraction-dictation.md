# Teksta izgūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvelc to no jebkā, kas redzams ekrānā, vai pasaki to skaļi.

### Teksta izgūšana

Nospied `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta izgūšanai. Tesseract, atvērtā pirmkoda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārveidos šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam tev tikai jānospiež `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnes sadaļā _Palaist > Uztveršana_ kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai izgūtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka atlasītās daļas teksts ir nokopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turi nospiestu `Right Alt` un runā, un diktētais teksts parādīsies fokusētajā ievades laukā. Vai nospied `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai pārtrauktu.

Tiek atbalstīti četri diktēšanas dzinēji (programmas, kas veic transkripciju), un ar katru no tiem darbojas tie paši īsinājumtaustiņi. Izvēlies vienu Omarchy izvēlnes sadaļā _Iestatījumi > Diktēšana > Dzinējs_. Dzinēja atlasīšana to instalē, ja tas ir nepieciešams, un padara to par diktēšanas noklusējumu.

| Dzinējs | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās, izmantojot mākoņapstrādi bez bezsaistes modeļu lejupielādēm | Tā paša iestatījumu logā, kur tu izvēlies mākoņa vai lokālo apstrādi. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodā, un tas pats saklausa, kurā no tām tu runā. Pilnībā darbojas tavā datorā, bez konta vai fona pakalpojuma. 430MB lejupielāde, plus aptuveni 440MB Intel Panther Lake, kur tas darbojas NPU. Izņem arī "ehm" un nepareizos iesākumus | Nekas nav jāiestata. Tas raksta visu uzreiz, kad tu beidz, vai kamēr tu runā, ar _Iestatījumi > Diktēšana > Reāllaiks_. Uzskaiti vārdus un terminus, ko tas sadzird nepareizi, sadaļā _Iestatījumi > Diktēšana > Vārdi_, pa vienam rindā. Kamēr tas klausās, mūzika un video tiek pauzēti, augšējā joslā parādās mikrofona ikona un mirdzums seko tavai balsij gar loga apakšu |
| [Voxtype](https://voxtype.io/) | Darbojas tavā datorā. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Maini modeli ar `voxtype setup model` un citus iestatījumus `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas tavā datorā. Lejupielādē savu runas modeli iestatīšanas laikā un darbojas kā `hex.service` lietotāja pakalpojums | Atver tā logu no paplātes ikonas augšējā joslā vai, palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaid `omarchy default dictation`, lai redzētu, kurš ir atlasīts.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` arī sāk diktēšanu, kad to lieto kopā ar citu modifikatoru, tāpēc īsinājumtaustiņiem, kam nepieciešams Alt, izmanto `Left Alt`.
- Tastatūras izkārtojumos, kur `Right Alt` ir AltGr, tostarp tad, kad šāds izkārtojums ir viens no tiem, uz kuriem tu pārslēdzies, turi to vienu pašu kādu brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām raksta tā rakstzīmi.
- Superwhisper atlasīšana atspējo tā paša turēšanas īsinājumtaustiņu un iestata tā paša pārslēdzēju uz `Ctrl + Alt + Space`, turot to atsevišķi no Omarchy ierakstīšanas taustiņiem. Superwhisper ir nepieciešams vismaz viens savs ierakstīšanas īsinājumtaustiņš, un tā atcelšanas īsinājumtaustiņš paliek pieejams. `~/.config/hypr/` nav nepieciešama nekāda Superwhisper konfigurācija.
- Ja tu iestatīji diktēšanu, pirms `Alt + Space` kļuva par noklusējumu, tev joprojām var būt `F9` runāšanai, turot taustiņu, vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņem visus mantotos diktēšanas piesaistījumus sadaļā _Iestatījumi > Tastatūra > Īsinājumtaustiņi_.

Saviem īsinājumtaustiņiem un skriptiem izmanto `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītais dzinējs apstrādā ierakstīšanu un transkripciju.

### Vēl viena dzinēja pievienošana

Papildu dzinēji var integrēties, nemainot Omarchy:

- Nodrošini izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>`, kas atrodas `PATH`, pieņem `start`, `stop` un `toggle` un ātri atgriežas, kļūmes gadījumā ar statusu, kas nav nulle. `stop` ir jāizdodas, kad pakalpojumu sniedzējs ir dīkstāvē vai nav pieejams.
- Nodrošini `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē pakalpojumu sniedzēju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo dzinēju un saglabā atlasi.
- Dzinēju nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievieno izvēlnes ierakstu zem `setup.dictation.engine`, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Izvēles darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
