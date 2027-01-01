# Teksta iegūšana un diktēšana

Divi veidi, kā iegūt tekstu, to nerakstot: izvilkt to no jebkā ekrānā vai ierunāt to.

### Teksta iegūšana

Nospied `Super + Ctrl + Print Screen`, lai atlasītu ekrāna apgabalu teksta iegūšanai. Tesseract, atvērtā koda OCR (teksta atpazīšanas) dzinējs, pēc tam ātri pārvērtīs šo atlasi par tekstu un ievietos to starpliktuvē. Pēc tam vienkārši nospied `Super + V`, lai ielīmētu. Tas ir pieejams arī Omarchy izvēlnē sadaļā _Trigger > Capture_ kopā ar pārējiem [uztveršanas rīkiem](14-screenshots-recording.md).

Tas ir ļoti noderīgi, lai paņemtu adreses no attēlu kājenēm vai tālruņa numurus, kas iegulti vietņu virsrakstos.

![Paziņojums, kas apstiprina, ka atlasītais teksts ir kopēts starpliktuvē](images/text-extraction.webp)

### Diktēšana

Turi nospiestu `Right Alt` un runā, un nodiktētais teksts parādīsies fokusētajā ievades laukā. Vai arī nospied `Alt + Space`, lai sāktu diktēt, un vēlreiz, lai beigtu.

Tiek atbalstītas divas diktēšanas aizmugursistēmas (programmas, kas veic transkribēšanu), un ar abām darbojas vieni un tie paši karstie taustiņi. Izvēlies vienu Omarchy izvēlnē sadaļā _Setup > Dictation > Engine_. Aizmugursistēmas atlasīšana to instalē, ja tas ir nepieciešams, un padara to par diktēšanas noklusējumu.

| Aizmugursistēma | Kā tā darbojas | Iestatījumi |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Noklusējums jaunās instalācijās visās pārējās valodās, kur pirmā `Alt + Space` nospiešana to instalē (65MB lejupielāde). Izmanto mākoņa apstrādi bez bezsaistes modeļu lejupielādēm | Paša iestatījumu logs, kurā izvēlies mākoņa vai lokālu apstrādi. To aktuālu uztur `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Noklusējums jaunās instalācijās arābu, ķīniešu, nīderlandiešu, angļu, franču, vācu, grieķu, itāļu, japāņu, korejiešu, poļu, portugāļu, spāņu un vjetnamiešu valodā, un tā pati saklausa, kurā no tām tu runā. Darbojas pilnībā tavā datorā, bez konta un bez fona pakalpojuma. 430MB lejupielāde, plus aptuveni 440MB uz Intel Panther Lake, kur tā darbojas uz NPU. Tā izņem arī „um” un nepabeigtus iesākumus | Nekas nav jāiestata. Tā raksta visu uzreiz, kad beidz, vai arī, kamēr runā, ar _Setup > Dictation > Live_. Vārdi logā, kurā diktē, iznāk pareizi, jo tā lasa logu, kamēr tu runā, neko neglabājot un nekur nesūtot. Citus vārdus un terminus, ko tā saprot nepareizi, norādi sadaļā _Setup > Dictation > Words_, pa vienam rindā. Kamēr tā klausās, mūzika un video tiek pauzēti, augšējā joslā parādās mikrofona ikona un loga apakšā mirdzums seko tavai balsij |

Palaid `omarchy default dictation`, lai redzētu, kura ir atlasīta.

Dažas lietas, kas jāzina par taustiņiem:

- `Right Alt` sāk diktēšanu arī tad, ja to lieto kopā ar citu modifikatoru, tāpēc karstajiem taustiņiem, kuriem vajadzīgs Alt, izmanto `Left Alt`.
- Tastatūras izkārtojumos, kuros `Right Alt` ir AltGr, tostarp tad, ja šāds izkārtojums ir viens no tiem, uz kuriem tu pārslēdzies, turi to vienu pašu brīdi, lai diktētu. AltGr, nospiests kopā ar citu taustiņu, joprojām ievada tā rakstzīmi.
- Superwhisper atlasīšana atspējo tā paša turēšanas karsto taustiņu un iestata tā pārslēgšanu uz `Ctrl + Alt + Space`, turot to atsevišķi no Omarchy ierakstīšanas taustiņiem. Superwhisper prasa vismaz vienu paša ierakstīšanas karsto taustiņu, un tā atcelšanas karstais taustiņš paliek pieejams. Nekāda Superwhisper konfigurācija mapē `~/.config/hypr/` nav vajadzīga.
- Ja diktēšanu iestatīji pirms `Alt + Space` kļuva par noklusējumu, tev joprojām var būt `F9` kā turi-lai-runātu taustiņš vai `Super + Ctrl + X` diktēšanas pārslēgšanai. Aģentu panelis arī izmanto `Super + Ctrl + X`. Lai atbrīvotu šos taustiņus lietotnēm un panelim, noņem visas mantotās diktēšanas saistības sadaļā _Setup > Keyboard > Keybindings_.

Saviem karstajiem taustiņiem un skriptiem izmanto `omarchy dictation start`, `omarchy dictation stop` un `omarchy dictation toggle`. Atlasītā aizmugursistēma veic ierakstīšanu un transkribēšanu.

### Vēl vienas aizmugursistēmas pievienošana

Papildu aizmugursistēmas var integrēties, nemainot Omarchy:

- Nodrošini izpildāmu failu ar nosaukumu `omarchy-dictation-<backend>` ceļā `PATH`, kas pieņem `start`, `stop` un `toggle` un atgriežas nekavējoties, kļūmes gadījumā ar statusu, kas nav nulle. `stop` jāizdodas, kad nodrošinātājs ir dīkstāvē vai nav pieejams.
- Nodrošini `omarchy-install-dictation-<backend>` iestatīšanai; `omarchy default dictation <backend>` to palaiž. Tas konfigurē nodrošinātāju un pēc veiksmīgas iestatīšanas izsauc `omarchy-dictation-use <backend>`, kas aptur iepriekšējo aizmugursistēmu un saglabā atlasi.
- Aizmugursistēmu nosaukumos izmanto mazos burtus, ciparus un defises.
- Pievieno izvēlnes ierakstu zem `setup.dictation.engine`, izmantojot Omarchy izvēlnes paplašinājumu, lai izsauktu šo atlasītāju.
- Papildu darbvirsmas integrācija var atrasties `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
