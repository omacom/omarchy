# Informatīvie paziņojumi

Paziņojumi nonāk fokusētā displeja augšējā labajā stūrī. Ar karsto taustiņu paziņojumiem vari arī ātri piekļūt datumam un laikam, akumulatora statusam un pašreizējiem laikapstākļiem.

## Paziņojumi

Viena un tā paša lietotnes vai vietnes paziņojumi sakrājas kaudzītē, tāpēc pļāpīgs Slack kanāls neizstumj no ekrāna tavu būvējuma kļūmi. Novieto kursoru virs kaudzītes, lai to izvērstu; kamēr lasi, nekas jauns neieslīd zem kursora. Noklikšķini uz kartītes, lai pārietu uz tās izcelsmes vietu, vai noklikšķini ar labo pogu, ar vidējo pogu vai nospied ✕, lai to noraidītu.

Kartītes piedāvā to, ko tās satur: _Kopēt kodu_ verifikācijas kodiem (netiek saglabāti [starpliktuves vēsturē](08-unified-clipboard-history.md) un tiek notīrīti pēc minūtes), kā arī visas pogas, ko nodrošina lietotne. Saites paziņojuma tekstā atveras, noklikšķinot uz tām.

`Super + ,` noraida jaunāko paziņojumu vai atver to, uz ko tas norāda, ja tāda iespēja tiek piedāvāta, `Super + Alt + ,` noraida tikai pēdējo, `Super + Shift + ,` noraida tos visus, bet `Super + Shift + Alt + ,` atver vēsturi. Lai tos izmantotu bez peles, nospied `Super + Ctrl + ,`. Tiek atlasīts jaunākais paziņojums un tā pogas tiek numurētas: nospied ciparu, lai izmantotu kādu no tām, `Enter`, lai noklikšķinātu uz paziņojuma, `↑` un `↓`, lai pārvietotos starp paziņojumiem, `Delete`, lai noraidītu kādu no tiem, un `Esc`, lai atdotu tastatūru atpakaļ. Pēc dažām dīkstāves sekundēm tā arī pati atlaižas.

Paziņojumu apklusināšana tos aiztur, izņemot pašas Omarchy apstiprinājumus, ārkārtas brīdinājumus un verifikācijas kodus, kurus tu tikko pieprasīji. Parādi ekrānā pēdējos dažus, neatkarīgi no tā, vai tie tika aizturēti vai ne, ar `Super + Shift + Alt + ,`. Vēsture tiek glabāta vienu dienu.

## Paziņojumi ar karstajiem taustiņiem

### Datums un laiks

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Laikapstākļi

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Atrašanās vieta tiek noteikta pēc tavas IP adreses, kas parasti ir pietiekami tuvu, bet ne vienmēr. Vari to precizēt ar `omarchy weather location --set Malibu` vai norādīt pavisam precīzi, pievienojot koordinātas: `omarchy weather location --set Malibu 34.0259,-118.7798`. Palaid `omarchy weather location` vienu pašu, lai redzētu, kur tā domā, ka tu atrodies, un `--clear`, lai atgrieztos pie automātiskās noteikšanas.

Ja ir saglabāta piesprausta vieta, mērvienības seko tās valstij, un, izvēloties meklēšanas ieteikumu, tā valsts tiek saglabāta tavā vietā. No CLI norādi divu burtu kodu: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` saglabā Melburnu °C režīmā `en_US` sesijā pat tad, ja wttr.in nav pieejams. Ja valsts nav saglabāta, mērvienības seko wttr.in ziņotajai valstij, pēc tam sesijas lokalizācijai.

### Akumulators

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
