# Paziņojumi un informatīvie ziņojumi

Paziņojumi no lietotnēm un no pašas Omarchy parādās fokusētā displeja augšējā labajā stūrī, ja vien tava tēma tos neliek citur. Informatīvie ziņojumi ir paziņojumi, ko pieprasi ar karsto taustiņu: datums un laiks, akumulatora statuss un pašreizējie laikapstākļi.

## Paziņojumi

Paziņojumi no vienas un tās pašas lietotnes vai vietnes sakraujas kaudzītē, lai runīgs Slack kanāls neaizstumtu no ekrāna tavu būvēšanas kļūmi. Novieto kursoru virs kaudzītes, lai to izvērstu vēdeklī; nekas jauns neiebrauks zem tava rādītāja, kamēr lasi. Noklikšķini uz kartītes, lai pārietu uz to, no kurienes tā nāk. Noklikšķini ar labo pogu, vidējo pogu vai nospied ✕, lai to aizvērtu.

Kartītes piedāvā to, ko tās nes: _Kopēt kodu_ verifikācijas kodiem (netiek saglabāti [starpliktuves vēsturē](11-unified-clipboard-history.md) un tiek notīrīti pēc minūtes), kā arī jebkuras pogas, ko nodrošina lietotne. Saites paziņojuma tekstā atveras, kad uz tām noklikšķina.

### Paziņojumu karstie taustiņi

| Karstais taustiņš | Funkcija |
| --- | --- |
| `Super + ,` | Aizvērt jaunāko paziņojumu vai atvērt to, uz ko tas norāda, kad tas to piedāvā |
| `Super + Alt + ,` | Aizvērt tikai pēdējo |
| `Super + Shift + ,` | Aizvērt visus |
| `Super + Shift + Alt + ,` | Atvērt vēsturi |
| `Super + Ctrl + ,` | Vadīt paziņojumus ar tastatūru |
| `Super + Ctrl + Alt + ,` | Apklusināt paziņojumus vai pārtraukt to apklusināšanu |

`Super + Ctrl + ,` ļauj izmantot paziņojumus bez peles. Jaunākais paziņojums ir atlasīts un tā pogas ir sanumurētas: nospied ciparu, lai izmantotu kādu no tām, `Return`, lai noklikšķinātu uz paziņojuma, `↑` un `↓`, lai pārvietotos starp paziņojumiem, `Delete`, lai aizvērtu kādu, un `Esc`, lai atdotu tastatūru. Tas arī pats pārstāj darboties pēc dažām sekundēm bez darbības.

### Paziņojumu apklusināšana

`Super + Ctrl + Alt + ,` apklusina paziņojumus (netraucēt). Kamēr tas ir ieslēgts, nekas neuzlec, un pārsvītrota zvana indikators atrodas augšējā joslā, lai atgādinātu, kāpēc darbvirsma ir kļuvusi tik klusa. Tas ir pieejams arī zem _Trigger > Toggle_ Omarchy izvēlnē kopā ar pārējiem [pārslēgiem](16-toggles-idle-screensaver.md).

Trīs veidu ziņojumi joprojām tiek cauri: pašas Omarchy apstiprinājumi par kaut ko, ko tikko izdarīji ("Tēma nomainīta", "Ekrānuzņēmums saglabāts"), kritiski brīdinājumi, kas nosūtīti no komandrindas, un verifikācijas kodi. Tērzēšanas lietotnes, kas visu atzīmē kā kritisku, lai piespiestu sev ceļu tev priekšā, nekvalificējas.

Paziņojumi tiek aizturēti tāpat, kamēr logs tajā displejā ir pilnekrāna režīmā, lai spēle vai video netiktu pārtraukts.

Tomēr nekas netiek zaudēts. Ar `Super + Shift + Alt + ,` atgriez uz ekrāna pēdējos dažus, aizturētus vai ne. Vēsture tiek glabāta dienu.

## Karsto taustiņu informatīvie ziņojumi

### Datums un laiks

`Super + Ctrl + Alt + T`

![Informatīvs ziņojums, kurā redzama diena, laiks, datums un nedēļas numurs](images/notice-datetime.webp)

### Laikapstākļi

`Super + Ctrl + Alt + W`

![Laikapstākļu informatīvs ziņojums ar pašreizējo temperatūru, vēju, mitrumu un trīs dienu prognozi](images/notice-weather.webp)

Atrašanās vieta tiek noteikta pēc tavas IP adreses, kas parasti ir pietiekami tuvu, bet ne vienmēr. Vari to precizēt ar `omarchy weather location --set Malibu` vai būt precīzs, pievienojot koordinātas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Palaid `omarchy weather location` atsevišķi, lai redzētu, kur, pēc tā domām, tu atrodies, un `--clear`, lai atgrieztos pie automātiskās noteikšanas.

Vienības (°C vai °F) seko piespraustās vietas valstij, kad tāda ir saglabāta, un meklēšanas ieteikuma izvēle saglabā tās valsti tavā vietā. No termināļa nodod divu burtu valsts kodu: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` nodrošina, ka Melbourne izmanto °C pat tad, ja tavas sistēmas valoda ir ASV angļu valoda. Bez saglabātas valsts vienības seko valstij, ko ziņo laikapstākļu pakalpojums, pēc tam tavas sistēmas valodai un formātiem.

### Akumulators

`Super + Ctrl + Alt + B`

![Informatīvs ziņojums, kurā redzams akumulatora procentuālais līmenis, laiks līdz pilnai uzlādei un enerģijas patēriņš](images/notice-battery.webp)
