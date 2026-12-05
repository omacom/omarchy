# Pranešimai

Pranešimai atsiranda viršutiniame dešiniajame sufokusuoto ekrano kampe. Naudodami sparčiųjų klavišų pranešimus taip pat galite greitai pasiekti datą ir laiką, akumuliatoriaus būseną ir dabartinius orus.

## Pranešimai

Pranešimai iš tos pačios programos ar svetainės sukraunami į kaladę, todėl plepus Slack kanalas nenustums jūsų kūrimo klaidos nuo ekrano. Užveskite žymeklį ant kaladės, kad ji išsiskleistų; kol skaitote, po jūsų žymekliu neįslys nieko naujo. Spustelėkite kortelę, kad pereitumėte ten, iš kur ji atkeliavo, spustelėkite dešiniuoju, viduriniu pelės mygtuku arba paspauskite ✕, kad ją atmestumėte.

Kortelės siūlo tai, ką atsineša: _Copy code_ patvirtinimo kodams (nelaikoma [iškarpinės istorijoje](08-unified-clipboard-history.md) ir išvaloma po minutės), taip pat visus mygtukus, kuriuos pateikia programa. Nuorodos pranešimo tekste atidaromos jas spustelėjus.

`Super + ,` atmeta naujausią pranešimą arba atidaro tai, į ką jis rodo, kai tokią galimybę siūlo, `Super + Alt + ,` atmeta tik paskutinį, `Super + Shift + ,` atmeta juos visus, o `Super + Shift + Alt + ,` atidaro istoriją. Norėdami juos naudoti be pelės, paspauskite `Super + Ctrl + ,`. Pasirenkamas naujausias pranešimas, o jo mygtukai sunumeruojami: paspauskite skaičių, kad panaudotumėte vieną, `Enter`, kad spustelėtumėte pranešimą, `↑` ir `↓`, kad judėtumėte tarp pranešimų, `Delete`, kad atmestumėte vieną, ir `Esc`, kad grąžintumėte klaviatūrą. Po kelių sekundžių neveikimo ji taip pat paleidžia klaviatūrą savaime.

Pranešimų nutildymas juos sulaiko, išskyrus pačios Omarchy patvirtinimus, skubius įspėjimus ir patvirtinimo kodus, kurių ką tik paprašėte. Pranešimai taip pat sulaikomi, kai tame ekrane langas veikia viso ekrano režimu, todėl žaidimas ar vaizdo įrašas nebus pertrauktas. Paskutinius kelis grąžinkite į ekraną, sulaikytus ar ne, paspaudę `Super + Shift + Alt + ,`. Istorija saugoma vieną dieną.

## Sparčiųjų klavišų pranešimai

### Data ir laikas

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Orai

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Vieta nustatoma pagal jūsų IP adresą, kurio paprastai pakanka, tačiau ne visada. Galite ją patikslinti naudodami `omarchy weather location --set Malibu` arba nurodyti tiksliai pridėdami koordinates: `omarchy weather location --set Malibu 34.0259,-118.7798`. Paleiskite `omarchy weather location` atskirai, kad pamatytumėte, kur, jos manymu, esate, ir `--clear`, kad grįžtumėte prie automatinio nustatymo.

Vienetai atitinka prisegtos vietos šalį, kai ji išsaugota, o pasirinkus paieškos pasiūlymą, jo šalis išsaugoma už jus. Iš CLI perduokite dviejų raidžių kodą: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` išlaiko Melbourne °C `en_US` sesijoje, net kai wttr.in nepasiekiamas. Jei išsaugotos šalies nėra, vienetai atitinka wttr.in praneštą šalį, o tada – sesijos lokalę.

### Akumuliatorius

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
