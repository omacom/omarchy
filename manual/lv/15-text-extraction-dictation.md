# Teksta izvilkšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvelc to no jebkā ekrānā vai ierunā to.

### Teksta izvilkšana

Nospied `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta izvilkšanai. Tesseract, atvērtā koda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārvērtīs šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospied `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnē sadaļā _Trigger > Capture_ kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai iegūtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases tika kopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turi nospiestu `Right Alt` un runā, un diktētais teksts parādīsies fokusētajā ievades laukā, kad atlaidīsi taustiņu. Vai arī nospied `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai pārtrauktu.

Tiek atbalstītas trīs diktēšanas aizmugursistēmas (programmas, kas veic transkribēšanu), un tie paši karstie taustiņi darbojas ar katru no tām. Izvēlies vienu Omarchy izvēlnē sadaļā _Setup > Defaults > Dictation_. Aizmugursistēmas atlasīšana to instalē, ja nepieciešams, un padara to par noklusējumu diktēšanai.

| Aizmugursistēma | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās, izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādes | Tā paša iestatījumu logs, kurā izvēlies mākoņa vai lokālo apstrādi. To atjaunina `omarchy update` |
| [Voxtype](https://voxtype.io/) | Darbojas tavā datorā. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Maini modeli ar `voxtype setup model` un citus iestatījumus failā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas tavā datorā. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā `hex.service` lietotāja pakalpojums | Atver tā logu no paplātes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaid `omarchy default dictation`, lai redzētu, kura ir atlasīta.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` sāk diktēšanu arī tad, kad to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem nepieciešams Alt, izmanto `Left Alt`.
- Tastatūras izkārtojumos, kuros `Right Alt` ir AltGr, tostarp tad, kad šāds izkārtojums ir viens no tiem, uz kuriem pārslēdzies, turi to vienu pašu nospiestu brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ieraksta tā rakstzīmi.
- Superwhisper atlasīšana atspējo tā paša turēšanas karsto taustiņu un iestata tā paša pārslēgšanu uz `Ctrl + Alt + Space`, tādējādi to nodalot no Omarchy ierakstīšanas taustiņiem. Superwhisper ir nepieciešams vismaz viens savs ierakstīšanas karstais taustiņš, un tā atcelšanas karstais taustiņš paliek pieejams. Nekāda Superwhisper konfigurācija mapē `~/.config/hypr/` nav nepieciešama.
- Ja iestatīji diktēšanu, pirms `Alt + Space` kļuva par noklusējumu, tev joprojām var būt `F9` runāšanai, turot nospiestu, vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņem visas mantotās diktēšanas piesaistes sadaļā _Setup > Keyboard > Keybindings_.

Saviem karstajiem taustiņiem un skriptiem izmanto `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītā aizmugursistēma nodrošina ierakstīšanu un transkribēšanu.

### Vēl vienas aizmugursistēmas pievienošana

Papildu aizmugursistēmas var integrēties, nemainot Omarchy:

- Nodrošini izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>` `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, kļūmes gadījumā ar statusu, kas nav nulle. `stop` jāizdodas, kad nodrošinātājs ir dīkstāvē vai nav pieejams.
- Nodrošini `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē nodrošinātāju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo aizmugursistēmu un saglabā atlasi.
- Aizmugursistēmu nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievieno Defaults izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligātā darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
