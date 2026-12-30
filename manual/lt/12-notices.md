# Pranešimai ir informaciniai pranešimai

Programų ir pačios Omarchy pranešimai atsiranda viršutiniame dešiniajame sufokusuoto ekrano kampe, nebent jūsų tema juos patalpina kur kitur. Informaciniai pranešimai yra pranešimai, kurių paprašote sparčiuoju klavišu: data ir laikas, baterijos būsena ir dabartiniai orai.

## Pranešimai

To paties programos ar svetainės pranešimai sukraunami į kaladę, todėl plepus Slack kanalas nenustums jūsų surinkimo klaidos nuo ekrano. Užveskite žymeklį ant kaladės, kad ji išsiskleistų; kol skaitote, po jūsų žymekliu neįslys nieko naujo. Spustelėkite kortelę, kad pereitumėte ten, iš kur ji atkeliavo. Norėdami ją atmesti, spustelėkite dešiniuoju pelės mygtuku, viduriniuoju mygtuku arba paspauskite ✕.

Kortelės siūlo tai, ką atsineša: _Kopijuoti kodą_ patvirtinimo kodams (jie neįtraukiami į [iškarpinės istoriją](11-unified-clipboard-history.md) ir išvalomi po minutės) bei visus programos pateikiamus mygtukus. Pranešimo tekste esančios nuorodos atidaromos jas spustelėjus.

### Pranešimų spartieji klavišai

| Spartusis klavišas | Funkcija |
| --- | --- |
| `Super + ,` | Atmesti naujausią pranešimą arba atidaryti tai, į ką jis nukreipia, kai jis tai siūlo |
| `Super + Alt + ,` | Atmesti tik paskutinį |
| `Super + Shift + ,` | Atmesti juos visus |
| `Super + Shift + Alt + ,` | Atidaryti istoriją |
| `Super + Ctrl + ,` | Valdyti pranešimus klaviatūra |
| `Super + Ctrl + Alt + ,` | Nutildyti pranešimus arba nustoti juos tildyti |

`Super + Ctrl + ,` leidžia naudotis pranešimais be pelės. Pasirenkamas naujausias pranešimas, o jo mygtukai sunumeruojami: paspauskite skaičių, kad pasinaudotumėte vienu iš jų, `Return`, kad spustelėtumėte pranešimą, `↑` ir `↓`, kad judėtumėte tarp pranešimų, `Delete`, kad atmestumėte vieną, ir `Esc`, kad grąžintumėte klaviatūrą. Po kelių neveiklumo sekundžių jis taip pat pats paleidžia.

### Pranešimų nutildymas

`Super + Ctrl + Alt + ,` nutildo pranešimus (netrukdyti). Kol tai įjungta, niekas neiššoka, o viršutinėje juostoje esantis perbraukto varpelio indikatorius primena, kodėl darbalaukis nutilo. Tai taip pat rasite Omarchy meniu skiltyje _Paleidiklis > Perjungti_, kartu su kitais [perjungikliais](16-toggles-idle-screensaver.md).

Trijų rūšių pranešimai vis tiek prasibrauna: pačios Omarchy patvirtinimai apie tai, ką ką tik padarėte („Tema pakeista“, „Ekrano kopija išsaugota“), kritiniai įspėjimai, atsiųsti iš komandinės eilutės, ir patvirtinimo kodai. Pokalbių programos, kurios viską pažymi kaip kritinius dalykus, kad priverstinai prasibrautų jums prieš akis, tam netinka.

Pranešimai taip pat sulaikomi, kol tame ekrane langas veikia viso ekrano režimu, todėl žaidimas ar vaizdo įrašas nebus pertrauktas.

Tačiau niekas nedingsta. Paskutinius kelis grąžinkite į ekraną, sulaikytus ar ne, paspausdami `Super + Shift + Alt + ,`. Istorija saugoma vieną dieną.

## Informaciniai pranešimai sparčiaisiais klavišais

### Data ir laikas

`Super + Ctrl + Alt + T`

![Informacinis pranešimas, rodantis dieną, laiką, datą ir savaitės numerį](images/notice-datetime.webp)

### Orai

`Super + Ctrl + Alt + W`

![Oro informacinis pranešimas su dabartine temperatūra, vėju, drėgme ir trijų dienų prognoze](images/notice-weather.webp)

Vieta nustatoma pagal jūsų IP adresą, kurio paprastai pakanka, bet ne visada. Galite ją patikslinti komanda `omarchy weather location --set Malibu` arba nurodyti tiksliai, pridėdami koordinates: `omarchy weather location --set Malibu 34.0259,-118.7798`. Paleiskite `omarchy weather location` atskirai, kad pamatytumėte, kur, jos manymu, esate, ir `--clear`, kad grįžtumėte prie automatinio nustatymo.

Vienetai (°C arba °F) priklauso nuo prisegtos vietos šalies, kai tokia išsaugota, o pasirinkus paieškos pasiūlymą, jos šalis išsaugoma už jus. Iš terminalo perduokite dviejų raidžių šalies kodą: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` išlaiko Melbourne °C, net kai jūsų sistemos kalba yra JAV anglų. Kai išsaugotos šalies nėra, vienetai priklauso nuo šalies, kurią nurodo orų tarnyba, o tada – nuo jūsų sistemos kalbos ir formatų.

### Baterija

`Super + Ctrl + Alt + B`

![Informacinis pranešimas, rodantis baterijos procentą, laiką iki visiško įkrovimo ir energijos sąnaudas](images/notice-battery.webp)
