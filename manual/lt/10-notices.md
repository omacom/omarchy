# Pranešimai

Pranešimai pasirodo fokusuoto ekrano viršutiniame dešiniajame kampe. Naudodami sparčiųjų klavišų pranešimus taip pat galite greitai pasiekti datą ir laiką, akumuliatoriaus būseną ir dabartinį orą.

## Pranešimai

Iš tos pačios programos ar svetainės atkeliavę pranešimai susidėlioja į kaladę, todėl plepus Slack kanalas nenustums jūsų kūrimo klaidos už ekrano ribų. Užveskite žymeklį ant kaladės, kad ją išskleistumėte; kol skaitote, po žymekliu niekas naujo neįslys. Spustelėkite kortelę, kad pereitumėte ten, iš kur ji atkeliavo, spustelėkite dešiniuoju ar viduriniuoju pelės mygtuku arba paspauskite ✕, kad ją atmestumėte.

Kortelės siūlo tai, ką turi: _Kopijuoti kodą_ patvirtinimo kodams (nelaikoma [iškarpinės istorijoje](08-unified-clipboard-history.md) ir išvaloma po minutės), taip pat visus programos pateikiamus mygtukus. Pranešimo tekste esančios nuorodos atidaromos jas spustelėjus.

`Super + ,` atmeta naujausią pranešimą arba atidaro tai, ką jis nurodo, kai tai siūlo, `Super + Alt + ,` atmeta tik paskutinį, `Super + Shift + ,` atmeta juos visus, o `Super + Shift + Alt + ,` atidaro istoriją. Norėdami juos naudoti be pelės, paspauskite `Super + Ctrl + ,`. Naujausias pranešimas pažymimas, o jo mygtukai sunumeruojami: paspauskite skaičių, kad naudotumėte vieną, `Enter`, kad spustelėtumėte pranešimą, `↑` ir `↓`, kad judėtumėte tarp pranešimų, `Delete`, kad atmestumėte vieną, ir `Esc`, kad grąžintumėte klaviatūrą. Po kelių sekundžių neveikimo ji taip pat paleidžiama savaime.

Pranešimų nutildymas juos sulaiko, išskyrus pačios Omarchy patvirtinimus, skubius įspėjimus ir patvirtinimo kodus, kurių paprašėte prieš akimirką. Naudodami `Super + Shift + Alt + ,` vėl parodykite ekrane paskutinius kelis, sulaikytus ar ne. Istorija saugoma vieną dieną.

## Sparčiųjų klavišų pranešimai

### Data ir laikas

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Oras

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Vieta nustatoma pagal jūsų IP adresą, kuris paprastai būna pakankamai artimas, bet ne visada. Galite ją patikslinti naudodami `omarchy weather location --set Malibu` arba nurodyti tiksliai pridėdami koordinates: `omarchy weather location --set Malibu 34.0259,-118.7798`. Paleiskite `omarchy weather location` atskirai, kad pamatytumėte, kur, jos manymu, esate, ir `--clear`, kad grįžtumėte prie automatinio nustatymo.

Vienetai atitinka prisegtos vietos šalį, kai ji išsaugota, o paieškos pasiūlymo pasirinkimas išsaugo jos šalį už jus. Iš CLI perduokite dviejų raidžių kodą: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` išlaiko Melbourne °C `en_US` sesijoje, net kai wttr.in nepasiekiamas. Jei šalis neišsaugota, vienetai nustatomi pagal wttr.in nurodytą šalį, o tada pagal sesijos lokalę.

### Akumuliatorius

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
