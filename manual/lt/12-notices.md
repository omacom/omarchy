# Pranešimai ir informaciniai pranešimai

Programų ir pačios Omarchy pranešimai rodomi viršutiniame dešiniajame sufokusuoto ekrano kampe. Informaciniai pranešimai yra pranešimai, kurių paprašote sparčiuoju klavišu: data ir laikas, akumuliatoriaus būsena ir dabartiniai orai.

## Pranešimai

Tos pačios programos ar svetainės pranešimai sudedami į kaladę, kad plepus Slack kanalas nenustumtų pranešimo apie nepavykusį surinkimą už ekrano ribų. Užveskite žymeklį ant kaladės, kad ji išsiskleistų; kol skaitote, po žymekliu nepakišamas joks naujas pranešimas. Spustelėkite kortelę, kad pereitumėte ten, iš kur ji atkeliavo. Dešiniuoju pelės mygtuku, viduriniuoju mygtuku arba ✕ atmeskite ją.

Kortelės siūlo tai, ką atsineša: _Copy code_ patvirtinimo kodams (jie neįtraukiami į [iškarpinės istoriją](11-unified-clipboard-history.md) ir po minutės išvalomi) bei visus programos pateikiamus mygtukus. Pranešimo tekste esančios nuorodos atidaromos jas spustelėjus.

### Pranešimų spartieji klavišai

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + ,` | Atmesti naujausią pranešimą arba atidaryti tai, į ką jis rodo, kai tai siūlo |
| `Super + Alt + ,` | Atmesti tik paskutinį |
| `Super + Shift + ,` | Atmesti juos visus |
| `Super + Shift + Alt + ,` | Atidaryti istoriją |
| `Super + Ctrl + ,` | Valdyti pranešimus klaviatūra |
| `Super + Ctrl + Alt + ,` | Nutildyti pranešimus arba nustoti juos tildyti |

`Super + Ctrl + ,` leidžia naudotis pranešimais be pelės. Pasirenkamas naujausias pranešimas, o jo mygtukai sunumeruojami: paspauskite skaičių, kad pasinaudotumėte vienu, `Return`, kad spustelėtumėte pranešimą, `↑` ir `↓`, kad judėtumėte tarp pranešimų, `Delete`, kad vieną atmestumėte, ir `Esc`, kad grąžintumėte klaviatūrą. Po kelių neveiklumo sekundžių ji taip pat pati paleidžia.

### Pranešimų nutildymas

`Super + Ctrl + Alt + ,` nutildo pranešimus (netrukdyti). Kol tai įjungta, niekas neiššoka, o perbraukto varpelio indikatorius viršutinėje juostoje primena, kodėl darbalaukis nutilo. Tai taip pat yra Omarchy meniu skiltyje _Trigger > Toggle_, kartu su kitais [perjungikliais](16-toggles-idle-screensaver.md).

Trys pranešimų rūšys vis tiek prasiskverbia: pačios Omarchy patvirtinimai apie tai, ką ką tik padarėte ("Theme changed", "Screenshot saved"), kritiniai įspėjimai, siunčiami iš komandinės eilutės, ir patvirtinimo kodai. Pokalbių programos, kurios viską žymi kaip kritinius pranešimus, kad priverstinai išlistų prieš jus, tam netinka.

Pranešimai taip pat sulaikomi, kol tame ekrane langas veikia viso ekrano režimu, kad žaidimas ar vaizdo įrašas nebūtų pertrauktas.

Tačiau niekas nedingsta. Paskutinius kelis vėl parodykite ekrane, sulaikytus ar ne, paspausdami `Super + Shift + Alt + ,`. Istorija saugoma vieną dieną.

## Pranešimai sparčiaisiais klavišais

### Data ir laikas

`Super + Ctrl + Alt + T`

![Informacinis pranešimas, rodantis dieną, laiką, datą ir savaitės numerį](images/notice-datetime.webp)

### Orai

`Super + Ctrl + Alt + W`

![Orų informacinis pranešimas su dabartine temperatūra, vėju, drėgme ir trijų dienų prognoze](images/notice-weather.webp)

Vieta nustatoma pagal jūsų IP adresą, kurio paprastai pakanka, bet ne visada. Galite ją patikslinti komanda `omarchy weather location --set Malibu` arba nurodyti tiksliai, pridėdami koordinates: `omarchy weather location --set Malibu 34.0259,-118.7798`. Paleiskite `omarchy weather location` atskirai, kad pamatytumėte, kur, jos manymu, esate, o `--clear` grąžins automatinį nustatymą.

Vienetai (°C arba °F) atitinka prisegtos vietos šalį, kai ji išsaugota, o pasirinkus paieškos pasiūlymą, jo šalis išsaugoma už jus. Iš terminalo perduokite dviejų raidžių šalies kodą: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` išlaiko Melbourne °C, net kai jūsų sistemos kalba yra anglų (JAV). Kai išsaugotos šalies nėra, vienetai atitinka šalį, kurią nurodo orų tarnyba, o tada – jūsų sistemos kalbą ir formatus.

### Akumuliatorius

`Super + Ctrl + Alt + B`

![Informacinis pranešimas, rodantis akumuliatoriaus įkrovos procentą, laiką iki visiško įkrovimo ir energijos sąnaudas](images/notice-battery.webp)
