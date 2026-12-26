# Paziņojumi un uzziņas

Lietotņu un paša Omarchy paziņojumi nonāk fokusētā displeja augšējā labajā stūrī. Uzziņas ir paziņojumi, ko pieprasāt ar karsto taustiņu: datums un laiks, akumulatora statuss un pašreizējie laikapstākļi.

## Paziņojumi

Vienas un tās pašas lietotnes vai vietnes paziņojumi sakrājas kaudzītē, tāpēc pļāpīgs Slack kanāls neizstumj no ekrāna jūsu būvējuma kļūmi. Novietojiet kursoru virs kaudzītes, lai to izvērstu; kamēr lasāt, nekas jauns neieslīdēs zem jūsu rādītāja. Noklikšķiniet uz kartītes, lai pārietu uz vietu, no kuras tā nākusi. Noklikšķiniet ar labo pogu, ar vidējo pogu vai nospiediet ✕, lai to noraidītu.

Kartītes piedāvā to, ko tās nes: _Kopēt kodu_ verifikācijas kodiem (netiek glabāti [starpliktuves vēsturē](11-unified-clipboard-history.md) un tiek notīrīti pēc minūtes), kā arī visas pogas, ko nodrošina lietotne. Saites paziņojuma tekstā atveras, kad uz tām noklikšķina.

### Paziņojumu karstie taustiņi

| Karstais taustiņš | Funkcija |
| --- | --- |
| `Super + ,` | Noraidīt jaunāko paziņojumu vai atvērt to, uz ko tas norāda, kad tas to piedāvā |
| `Super + Alt + ,` | Noraidīt tikai pēdējo |
| `Super + Shift + ,` | Noraidīt tos visus |
| `Super + Shift + Alt + ,` | Atvērt vēsturi |
| `Super + Ctrl + ,` | Vadīt paziņojumus ar tastatūru |
| `Super + Ctrl + Alt + ,` | Apklusināt paziņojumus vai pārtraukt to apklusināšanu |

`Super + Ctrl + ,` ļauj izmantot paziņojumus bez peles. Jaunākais paziņojums ir atlasīts un tā pogas ir sanumurētas: nospiediet ciparu, lai izmantotu kādu no tām, `Return`, lai noklikšķinātu uz paziņojuma, `↑` un `↓`, lai pārvietotos starp paziņojumiem, `Delete`, lai noraidītu kādu, un `Esc`, lai atdotu tastatūru atpakaļ. Tas arī pats atlaižas pēc dažām dīkstāves sekundēm.

### Paziņojumu apklusināšana

`Super + Ctrl + Alt + ,` apklusina paziņojumus (netraucēt). Kamēr tas ir ieslēgts, nekas neuzlec, un pārsvītrotā zvana rādītājs atrodas augšējā joslā, lai atgādinātu, kāpēc darbvirsma ir kļuvusi klusa. Tas ir arī sadaļā _Trigger > Toggle_ Omarchy izvēlnē kopā ar pārējiem [pārslēgiem](16-toggles-idle-screensaver.md).

Trīs veidu ziņojumi joprojām tiek cauri: paša Omarchy apstiprinājumi par kaut ko, ko tikko izdarījāt ("Tēma nomainīta", "Ekrānuzņēmums saglabāts"), kritiski brīdinājumi, kas nosūtīti no komandrindas, un verifikācijas kodi. Tērzēšanas lietotnes, kas visu atzīmē kā kritisku, lai piespiedu kārtā izlauztos jums priekšā, nekvalificējas.

Paziņojumi tiek aizturēti tāpat, kamēr logs tajā displejā ir pilnekrāna režīmā, tāpēc spēle vai video netiek pārtraukts.

Tomēr nekas nepazūd. Atgrieziet pēdējos dažus atpakaļ ekrānā, aizturētus vai ne, ar `Super + Shift + Alt + ,`. Vēsture tiek glabāta vienu dienu.

## Uzziņas ar karstajiem taustiņiem

### Datums un laiks

`Super + Ctrl + Alt + T`

![Uzziņa, kurā redzama diena, laiks, datums un nedēļas numurs](images/notice-datetime.webp)

### Laikapstākļi

`Super + Ctrl + Alt + W`

![Laikapstākļu uzziņa ar pašreizējo temperatūru, vēju, mitrumu un trīs dienu prognozi](images/notice-weather.webp)

Atrašanās vieta tiek noteikta pēc jūsu IP adreses, kas parasti ir pietiekami tuvu, bet ne vienmēr. Varat to precizēt ar `omarchy weather location --set Malibu` vai norādīt to precīzi, pievienojot koordinātas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Palaidiet `omarchy weather location` atsevišķi, lai redzētu, kur, pēc tā domām, jūs atrodaties, un `--clear`, lai atgrieztos pie automātiskās noteikšanas.

Mērvienības (°C vai °F) seko piespraustās vietas valstij, kad tāda ir saglabāta, un meklēšanas ieteikuma izvēlēšanās saglabā tā valsti jūsu vietā. No termināļa norādiet divu burtu valsts kodu: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` saglabā Melburnu °C, pat ja jūsu sistēmas valoda ir ASV angļu valoda. Bez saglabātas valsts mērvienības seko valstij, ko ziņo laikapstākļu dienests, pēc tam jūsu sistēmas valodai un formātiem.

### Akumulators

`Super + Ctrl + Alt + B`

![Uzziņa, kurā redzams akumulatora uzlādes līmenis procentos, laiks līdz pilnai uzlādei un enerģijas patēriņš](images/notice-battery.webp)
