# Prekės ženklas

Ekrano užsklanda ir langas „Apie“ rodo Omarchy logotipą, nupieštą teksto ženklais. Galite jį pakeisti savo įmonės logotipu, savo kūriniu arba keliais žodžiais. Abu keičiami Omarchy meniu, pasirinkus _Išvaizda > Prekės ženklas_ (`Super + Space`).

### Ekrano užsklanda

Ekrano užsklandos logotipą pakeisite pasirinkę _Išvaizda > Prekės ženklas > Ekrano užsklanda_. Tai ASCII logotipas, todėl tekstą galite redaguoti tiesiogiai, tačiau taip pat galite pateikti png arba svg vaizdą, ir Omarchy jį konvertuos į ASCII. Atrodo gana šauniai.

![Ekrano užsklanda, animuojanti Omarchy logotipą teksto ženklais](images/branding-screensaver.webp)

Tame meniu yra trys įrašai:

- **Redaguoti tekstą** jūsų redaktoriuje atidaro `~/.config/omarchy/branding/screensaver.txt`. Įveskite arba įklijuokite, ką tik norite: ASCII kūrinį, savo vardą, nepadorų žodį. Išsaugokite ir uždarykite, ir ekrano užsklanda iš karto paleidžiama, kad galėtumėte ją pamatyti.
- **Nustatyti iš vaizdo** atidaro png arba svg failų pasirinkimo langą, konvertuoja vaizdą į ASCII ir parodo rezultatą. Logotipai su aiškiu siluetu tinka daug geriau nei nuotraukos.
- **Atkurti numatytąjį** grąžina Omarchy logotipą.

### Langas „Apie“

Tos pačios trys parinktys, skirtos langui _Apie_, kurį atidarote iš Omarchy meniu, yra _Išvaizda > Prekės ženklas > Apie_ ir veikia identiškai. Failas yra `~/.config/omarchy/branding/about.txt`, o langas „Apie“ iššoka po kiekvieno pakeitimo. Lango „Apie“ kūrinys konvertuojamas į mažesnį dydį nei ekrano užsklandos, nes jis turi tilpti lange, o ne užpildyti visą jūsų ekraną.

Kol langas atidarytas, kas kelias sekundes per kūrinį nuslenka ryškios baltos šviesos juosta. Jūsų kūrinys ją taip pat gauna, jei kiekvienas jo ženklas yra vieno stulpelio pločio, o būtent tokį ir sukuria _Nustatyti iš vaizdo_. Kūrinys, sukurtas iš emoji arba dvigubo pločio ženklų, lieka nejudantis, ir ekranas taip pat lieka nejudantis, jei turite savo fastfetch konfigūraciją. Tai padaryta tyčia, tai ne klaida.

![Langas „Apie“ su Omarchy logotipu šalia aparatinės ir programinės įrangos informacijos](images/branding-about.webp)

### Vaizdų konvertavimas patiems

Abi _Nustatyti iš vaizdo_ parinktys tiesiog iškviečia `omarchy transcode ascii`, kurį galite paleisti tiesiogiai, jei norite patys valdyti konvertavimą:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Jis priima `--width` ir `--height`, nurodomus terminalo stulpeliais ir eilutėmis, `--mode` su reikšme `braille` (numatytąja ir daug smulkesne) arba `block`, `--threshold` procentais, pagal kuriuos nusprendžiama, kurie pikseliai laikomi logotipo dalimi, ir `--invert` tam atvejui, kai jūsų logotipas yra šviesus tamsiame fone. Jei konvertavimo rezultatas atrodo kaip dėmė, paprastai reikia pasukti būtent slenksčio rankenėlę.

### Žodžiai vietoj logotipo

`omarchy ascii` piešia tekstą šriftu Delta Corps Priest 1, FIGlet šriftu, kuriuo nupieštas ir pats Omarchy žodinis ženklas, todėl ekrano užsklanda gali ką nors pasakyti, o ne rodyti paveikslėlį:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Jis priima tekstą kaip argumentus arba, kai argumentų nepateikiama, skaito jį iš konvejerio. Šriftą sudaro tik raidės ir tarpai, jokių skaitmenų ar skyrybos ženklų, todėl visa kita paliekama lauk, o komanda jums pasako, kuriuos ženklus ji atmetė.
