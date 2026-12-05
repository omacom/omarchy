# Paziņojumi

Paziņojumi nonāk fokusētā displeja augšējā labajā stūrī. Ar ātro taustiņu paziņojumiem vari arī ātri piekļūt datumam un laikam, akumulatora statusam un pašreizējiem laikapstākļiem.

## Paziņojumi

Paziņojumi no vienas lietotnes vai vietnes sakrājas kaudzītē, tāpēc pļāpīgs Slack kanāls neizstumj tavu būvējuma kļūmi no ekrāna. Novieto kursoru virs kaudzītes, lai to izvērstu; kamēr lasi, nekas jauns neieslīd zem kursora. Noklikšķini uz kartītes, lai pārietu uz tās avotu, noklikšķini ar labo pogu, ar vidējo pogu vai nospied ✕, lai to noraidītu.

Kartītes piedāvā to, ko tās satur: _Kopēt kodu_ verifikācijas kodiem (netiek iekļauti [starpliktuves vēsturē](08-unified-clipboard-history.md) un tiek notīrīti pēc minūtes), kā arī visas pogas, ko nodrošina lietotne. Saites paziņojuma tekstā atveras, uz tām noklikšķinot.

`Super + ,` noraida jaunāko paziņojumu vai atver to, uz ko tas norāda, kad tas to piedāvā, `Super + Alt + ,` noraida tikai pēdējo, `Super + Shift + ,` noraida tos visus, un `Super + Shift + Alt + ,` atver vēsturi. Lai tos izmantotu bez peles, nospied `Super + Ctrl + ,`. Tiek atlasīts jaunākais paziņojums un tā pogas tiek numurētas: nospied skaitli, lai kādu izmantotu, `Enter`, lai noklikšķinātu uz paziņojuma, `↑` un `↓`, lai pārvietotos starp paziņojumiem, `Delete`, lai kādu noraidītu, un `Esc`, lai atdotu tastatūru atpakaļ. Pēc dažām dīkstāves sekundēm tā arī pati atlaižas.

Paziņojumu apklusināšana tos aiztur, izņemot pašas Omarchy apstiprinājumus, ārkārtas brīdinājumus un verifikācijas kodus, kurus tu tikko pieprasīji. Paziņojumi tāpat tiek aizturēti, kamēr kāds logs tajā displejā ir pilnekrāna režīmā, lai netiktu pārtraukta spēle vai video. Atgriez pēdējos dažus ekrānā, aizturētus vai ne, ar `Super + Shift + Alt + ,`. Vēsture tiek glabāta vienu dienu.

## Ātro taustiņu paziņojumi

### Datums un laiks

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Laikapstākļi

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Atrašanās vieta tiek noteikta pēc tavas IP adreses, kas parasti ir pietiekami precīzi, bet ne vienmēr. Vari to nofiksēt ar `omarchy weather location --set Malibu` vai norādīt precīzi, pievienojot koordinātas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Palaid `omarchy weather location` vienu pašu, lai redzētu, kur, pēc tā domām, tu atrodies, un `--clear`, lai atgrieztos pie automātiskās noteikšanas.

Mērvienības seko nofiksētās vietas valstij, kad tāda ir saglabāta, un meklēšanas ieteikuma izvēle saglabā tā valsti tavā vietā. No CLI norādi divu burtu kodu: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` saglabā Melburnu °C režīmā `en_US` sesijā pat tad, kad wttr.in nav pieejams. Bez saglabātas valsts mērvienības seko wttr.in norādītajai valstij, pēc tam sesijas lokalizācijai.

### Akumulators

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
