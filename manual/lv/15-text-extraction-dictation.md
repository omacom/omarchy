# Teksta iegūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvelc to no jebkā, kas ir uz ekrāna, vai izrunā to.

### Teksta iegūšana

Nospied `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta iegūšanai. Tesseract, atvērtā pirmkoda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārveidos šo atlasi tekstā un ievietos to starpliktuvē. Pēc tam vienkārši nospied `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnē sadaļā _Aktivizēšana > Uzņemšana_, kopā ar pārējiem [uzņemšanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai paņemtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka teksts no atlases tika nokopēts uz starpliktuvi](images/text-extraction.webp)

### Diktēšana

Turi nospiestu `Right Alt` un runā, un nodiktētais teksts parādīsies fokusētajā ievades laukā, kad atlaidīsi taustiņu. Vai arī nospied `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai pārtrauktu.

Tiek atbalstīti četri diktēšanas aizmugures pakalpojumi (programmas, kas veic transkribēšanu), un tie paši karstie taustiņi darbojas ar katru no tiem. Izvēlies vienu Omarchy izvēlnē sadaļā _Iestatīšana > Noklusējumi > Diktēšana_. Atlasot aizmugures pakalpojumu, tas tiks instalēts, ja nepieciešams, un kļūs par diktēšanas noklusējumu.

| Aizmugures pakalpojums | Kā tas darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās, izmanto mākoņapstrādi bez bezsaistes modeļu lejupielādes | Tā paša iestatījumu logs, kurā izvēlies mākoņa vai lokālo apstrādi. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Darbojas pilnībā tavā datorā, bez konta vai fona pakalpojuma. 420MB lejupielāde. Arī izņem „um” un neīstos sākumus, tikai angļu valodā | Nekas nav jāiestata. Kamēr tas klausās, augšējā joslā parādās mikrofona ikona |
| [Voxtype](https://voxtype.io/) | Darbojas tavā datorā. Ielādē pamata angļu valodas modeli, kas aizņem 150MB | Maini modeli ar `voxtype setup model` un citus iestatījumus failā `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Darbojas tavā datorā. Iestatīšanas laikā lejupielādē savu runas modeli un darbojas kā lietotāja pakalpojums `hex.service` | Atver tā logu no paplātes ikonas augšējā joslā vai palaižot `hex`, lai mainītu modeli un citus iestatījumus |

Palaid `omarchy default dictation`, lai redzētu, kurš ir atlasīts.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` arī sāk diktēšanu, ja to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem nepieciešams Alt, izmanto `Left Alt`.
- Tastatūras izkārtojumos, kuros `Right Alt` ir AltGr, tostarp tad, ja šāds izkārtojums ir viens no tiem, uz kuriem pārslēdzies, turi to atsevišķi nospiestu brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ieraksta savu rakstzīmi.
- Atlasot Superwhisper, tiek atspējots tā turēšanas karstais taustiņš un tā pārslēgšana tiek iestatīta uz `Ctrl + Alt + Space`, tādējādi to nodalot no Omarchy ierakstīšanas taustiņiem. Superwhisper ir nepieciešams vismaz viens savs ierakstīšanas karstais taustiņš, un tā atcelšanas karstais taustiņš paliek pieejams. Superwhisper konfigurācija mapē `~/.config/hypr/` nav nepieciešama.
- Ja diktēšanu iestatīji pirms `Alt + Space` kļuva par noklusējumu, tev joprojām var būt `F9` runāšanai turot nospiestu vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņem visus mantotos diktēšanas saistījumus sadaļā _Iestatīšana > Tastatūra > Taustiņu saistījumi_.

Saviem karstajiem taustiņiem un skriptiem izmanto `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītais aizmugures pakalpojums apstrādā ierakstīšanu un transkribēšanu.

### Vēl viena aizmugures pakalpojuma pievienošana

Papildu aizmugures pakalpojumi var integrēties, nemainot Omarchy:

- Nodrošini izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>` vietā `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, kļūmes gadījumā ar statusu, kas nav nulle. `stop` ir jāizpildās veiksmīgi, kad pakalpojumu sniedzējs ir dīkstāvē vai nav pieejams.
- Nodrošini `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē pakalpojumu sniedzēju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo aizmugures pakalpojumu un saglabā atlasi.
- Aizmugures pakalpojumu nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievieno Noklusējumu izvēlnes ierakstu, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Neobligātā darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
