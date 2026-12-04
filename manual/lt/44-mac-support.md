# Mac palaikymas

## Omarchy, skirta Apple Silicon

Omarchy for Apple Silicon yra oficialus Omacom sprendimas, pirmą kartą išleistas kartu su Omarchy 4.5. Ji įdiegiama šalia macOS, o paleidžiant Mac pasirenkate vieną iš dviejų.

Gavote pranešimą apie Omarchy Mac? Eikite į [Perėjimas iš Omarchy Mac](#coming-from-omarchy-mac).

Ji veikia šiuose Mac kompiuteriuose:

| Mac | Lustai |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 ir naujesni Mac kol kas nepalaikomi. M4 palaikymas testuojamas edge kanale ir bus pristatytas kitas. Diegimo programa patikrina jūsų Mac prieš ką nors keisdama.

Bet kuriame Apple Silicon Mac, įskaitant M4 ir naujesnius, galite paleisti Omarchy virtualioje mašinoje naudodami [Try Omarchy](https://github.com/omacom/try-omarchy).

### Ko jums reikia

- macOS 15 Sequoia arba naujesnės versijos ir administratoriaus paskyros
- Laisvos vietos diske, skirtos Omarchy. Diegimo programa pasiūlo dydį ir leidžia jį pakeisti.
- Mac atsarginės kopijos, maitinimo ir interneto ryšio. Diegimas atsisiunčia kelis gigabaitus.

### Diegimas

Diegiate iš macOS. Įdiekite Omarchy Installer naudodami [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Arba atsisiųskite Omarchy Installer iš [omarchy.org](https://omarchy.org/#install) ir atidarykite ją.

Diegimo programa patikrina jūsų Mac, parodo planą ir atlaisvina vietos Omarchy sumažindama macOS skaidinį. macOS lieka diske ir USB atmintinės nereikia. Baigus pirmąjį etapą, ji padeda užbaigti sąranką macOS Recovery aplinkoje: išjunkite kompiuterį, laikykite maitinimo mygtuką, kol pasirodys „Loading startup options“, pasirinkite Omarchy ir atlikite nurodytus veiksmus.

Pirmą kartą paleidus, Omarchy paprašys slaptažodžio, kuriuo šifruojamas jos diskas. Atkūrimo rakto nėra: jei pamiršite slaptažodį, jūsų Omarchy failų atkurti nepavyks.

Norėdami vėliau perjungti tarp Omarchy ir macOS, išjunkite kompiuterį, tada laikykite maitinimo mygtuką, kol pasirodys paleisties parinktys, ir pasirinkite vieną iš jų.

### Perėjimas iš Omarchy Mac

Omarchy Mac dabar yra Omarchy for Apple Silicon dalis, ir palaikomas kiekvienas Mac, kuriame ji veikė. Jūsų dabartinis diegimas veiks toliau, o jo sistemos paketai vis dar bus atnaujinami, tačiau Omarchy atnaujinimų jis daugiau negaus. Termino nėra ir atnaujinimo vietoje nėra: sukuriate atsarginę kopiją, pašalinate seną diegimą, įdiegiate iš naujo ir atkuriate. 2–5 veiksmai atliekami macOS, todėl prieš paleisdami iš naujo atidarykite šį puslapį telefone.

1. **Sukurkite atsarginę kopiją iš Omarchy, ne Mac kompiuteryje.** Pašalinus seną diegimą, jis bus ištrintas, o macOS negali nuskaityti Omarchy disko. Nukopijuokite savo namų aplanką į išorinį diską arba kitą kompiuterį, įskaitant SSH ir GPG raktus, naršyklės profilius ir neįkeltą darbą. Išsaugokite paketų sąrašą naudodami `pacman -Qqe > ~/packages.txt`. Sukurkite ir macOS atsarginę kopiją, nes tiek šalinant, tiek diegiant keičiamas jos disko dydis.
2. **Paleiskite Mac naudodami macOS.** Išjunkite, laikykite maitinimo mygtuką, kol pasirodys paleisties parinktys, ir pasirinkite macOS.
3. **Įdiekite Omarchy Installer**, kaip parodyta skyriuje [Diegimas](#installing).
4. **Pašalinkite seną diegimą.** Atidarykite Omarchy Installer ir pasirinkite Installation > Remove Omarchy. Ji parodys, ką ištrins, ir grąžins vietą macOS. Jei ji neatpažins jūsų diegimo, sustos nekeisdama disko. Prašykite pagalbos [Discord](https://discord.gg/tXFUdasqhY), užuot trynę skaidinius rankiniu būdu, nes taip galite ištrinti macOS.
5. **Įdiekite Omarchy for Apple Silicon** naudodami diegimo programą.
6. **Atkurkite failus.** Atkurkite nustatymus po vieną dalį, užuot kopijavę visą `~/.config` ant naujų numatytųjų nustatymų, nes seni nustatymai gali juos perrašyti.

### Verta žinoti

- M1 ir M2 MacBook kompiuteriuose pažadinimui iš miego režimo atidarykite dangtį arba paspauskite maitinimo mygtuką.
- Omarchy for Apple Silicon turi stabilų kanalą, kaip ir kiekvienas kitas Omarchy kompiuteris. Perjunkite skiltyje _Update > Channel_ Omarchy meniu.
- Klausimai arba problemos: klauskite mūsų [Discord](https://discord.gg/tXFUdasqhY).

[Diegimo programos README](https://github.com/omacom/omarchy-mac-installer#readme) aprašo leidimų kanalus, diegimo programos atnaujinimą ir Omarchy pašalinimą.

## Intel Mac

Atlikę paprastą testą, vien įdiegę Omarchy 2019 m. MacBook Pro pasiekėme 36 % našumo prieaugį.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Omarchy diegimas Mac kompiuteryje

Šiuo metu Omarchy palaiko buvimą **vienintele** įdiegta OS. Diegimo metu diskas bus išvalytas ir MacOS nebebus galima paleisti.

Vėliau, jei norėsite, vis tiek galėsite ją atkurti naudodami Internet Recovery.

Šioje dalyje laikysime, kad jau peržiūrėjote [Darbo pradžia](02-getting-started.md) ir turite paruoštą USB atmintinę. Jei ne, eikite ir padarykite tai dabar.

#### Secure Boot išjungimas

Norint paleisti paleidžiamą USB atmintinę ir OS, būtina išjungti Apple Secure Boot. Norėdami jį išjungti, atlikite šiuos veiksmus:

1. Išjunkite Mac
2. Įjunkite jį ir _nedelsdami_ paspauskite ir laikykite Command-R, kol pamatysite įkėlimo ekraną
3. Pasirinkite savo naudotoją ir, jei būsite paraginti, įveskite slaptažodį
4. Patekę į atkūrimo ekraną, meniu juostoje pasirinkite **Utilities > Startup Security Utility**
5. Kai būsite paraginti patvirtinti tapatybę, įveskite slaptažodį
6. Secure Boot parinktyse pasirinkite „No Security“
7. External Boot parinktyse pasirinkite „Allow booting from external or removable media“

#### Pradėkite diegimą

1. Įkiškite USB atmintinę
2. Paleiskite Mac iš naujo ir _nedelsdami_ paspauskite ir laikykite Option, kol pamatysite paleisties įrenginių ekraną
3. Pasirinkite oranžinį EFI Boot įrenginį
4. Tęskite [diegimą kaip įprasta](02-getting-started.md)

Diegimo programa aptinka Mac aparatinę įrangą ir automatiškai pritaiko reikiamus pataisymus: Broadcom Wi-Fi tvarkykles ir aparatinę programinę įrangą, FaceTime HD kameros tvarkyklę kompiuteriuose su Broadcom 1570 (jos aparatinė programinė įranga atsisiunčiama iš Apple, kai Mac prisijungia prie interneto, nes diegimo programa veikia neprisijungusi), SPI klaviatūros tvarkyklę MacBook modeliuose, kuriems jos reikia, ir NVMe pristabdymo pataisymą tiems patiems modeliams.

### Žinomi apribojimai

Bendruomenės nariai nuolat ieško šių iššūkių sprendimų, todėl jei tai jums kelia problemų, prisijunkite prie #omarchy-on-other mūsų [Discord](https://discord.gg/tXFUdasqhY) ir pažiūrėkite, ar nėra naujausių jų sprendimo būdų.

#### FaceTime HD kamera

Kameros tvarkyklė pakabina kompiuterį, jei ji įkelta Mac pereinant į užmigdymo režimą, todėl pirmiausia ji iškeliama. Jos negalima iškelti, kol programa laiko kamerą atidarytą, todėl užmigdymas atšaukiamas pranešimu, kuriame nurodoma programa: uždarykite ją ir bandykite užmigdyti dar kartą. Tai apima automatinį užmigdymą esant kritiniam akumuliatoriaus lygiui ir režimą „pristabdyti, tada užmigdyti“, kuris atmetamas dar prieš pristabdant. Įprastą pristabdymą pati tvarkyklė atmeta, kol kamera atidaryta, be pranešimo.

Kameros aparatinė programinė įranga atsisiunčiama iš Apple, todėl kamera veikia tik po to, kai Mac buvo prisijungęs prie interneto. Atsisiuntimas prasideda paleidžiant kompiuterį ir, kol problema yra tinklas, bandoma dar kartą kas 15 minučių; jei Apple failas pasikeitė, jis sustabdomas ir laukiama Omarchy atnaujinimo. Jei kamera nepasirodo, `journalctl -u facetimehd-firmware-fetcher` nurodo priežastį, `sudo systemctl restart facetimehd-firmware-fetcher` bando dar kartą, o paleidimas iš naujo įkelia tvarkyklę, jei atsisiuntimas baigėsi, bet kameros vis dar nėra.

#### Įrenginiai su T1 lustu

Apple T1 lustas buvo pristatytas 2016 m. pabaigoje ir naudotas tik pirmosios kartos MacBook Pro modeliuose su Touch Bar.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Modelis: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Modelis: A1708
- MacBook Pro 15-inch (2016) – Modelis: A1707

#### Žinomos problemos

- Touch Bar neveikia
- Garsas neveikia

#### Įrenginiai su T2 lustu

Apple T2 Security Chip buvo pristatytas 2017 m. T2 lusto gamyba nutraukta pereinant prie Apple silicon (M serijos lustų) nuo 2020 m.

- iMac Pro (2017) – Modelis: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Modelis: A1989
- MacBook Pro 15-inch (2018) – Modelis: A1990
- MacBook Air (Retina, 13-inch, 2018) – Modelis: A1932
- Mac mini (2018) – Modelis: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Modelis: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Modelis: A2178
- MacBook Pro 15-inch (2019) – Modelis: A1990
- iMac (Retina 5K, 27-inch, 2020) – Modelis: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Modelis: A2265
- MacBook Pro 15-inch (2020) – Modelis: A1990

Šiuose modeliuose diegimo programa automatiškai sukonfigūruoja pataisytą `linux-t2` branduolį, T2 garso konfigūraciją, Apple Broadcom Wi-Fi/Bluetooth aparatinę programinę įrangą ir ventiliatorių valdymą per `t2fanrd`. Touch Bar veikia naudodama branduolyje integruotą Boot Camp stiliaus palaikymą.

#### iMac Retina 5K (2017)

2017 m. 27 colių iMac neturi T2 lusto, todėl diegimo programa jį sukonfigūruoja kaip kitus Intel Mac.

- iMac (Retina 5K, 27-inch, 2017) – Modelis: A1419

#### Žinomos problemos

- Ekranas neveikia savo natūraliąja 5120×2880 raiška: skydelis sudarytas iš dviejų plytelių, o standartinė tvarkyklė įjungia tik vieną
- Garsas neveikia
- Ryškumo valdymas neturi jokio poveikio
- Miego režimas pakabina kompiuterį; jį atkurti galima tik išjungus ir vėl įjungus maitinimą

Bendruomenės pataisų programa šiam modeliui ištaiso ekraną, garsą ir ryškumą: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
