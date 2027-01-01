# Mac palaikymas

Omarchy veikia abiejų rūšių Mac kompiuteriuose, bet abu diegimai turi mažai bendra:

- **[Apple Silicon Mac kompiuteriai](#omarchy-for-apple-silicon)** (M1, M2, M3 ir MacBook Neo) diegiami iš macOS, ir Omarchy gyvena šalia macOS.
- **[Intel Mac kompiuteriai](#intel-macs)** diegiami iš USB atmintinės kaip asmeniniame kompiuteryje, ir Omarchy pakeičia macOS.

Gavote pranešimą apie Omarchy Mac? Eikite į [Atvykstate iš Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy, skirta Apple Silicon

Omarchy, skirta Apple Silicon, yra oficialus Omacom sprendimas. Ji įsidiegia šalia macOS, o paleidžiant Mac pasirenkate vieną iš dviejų.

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

M4 ir naujesni Mac kol kas nepalaikomi. M4 palaikymas testuojamas edge kanale ir bus kitas. Diegimo programa patikrina jūsų Mac prieš ką nors keisdama.

Bet kuriame Apple Silicon Mac, įskaitant M4 ir naujesnius, galite paleisti Omarchy virtualioje mašinoje su [Try Omarchy](https://github.com/omacom/try-omarchy).

### Ko jums reikia

- macOS 15 Sequoia arba naujesnės versijos ir administratoriaus paskyros
- Laisvos vietos diske Omarchy. Diegimo programa pasiūlo dydį ir leidžia jį pakeisti.
- Mac atsarginės kopijos, maitinimo ir interneto ryšio. Diegimas atsisiunčia kelis gigabaitus.

### Diegimas

Diegiate iš macOS. macOS lieka diske ir USB atmintinės nereikia.

1. Gaukite Omarchy Installer. Arba įdiekite jį su [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Arba atsisiųskite jį iš [omarchy.org](https://omarchy.org/#install) ir atidarykite.

2. Paleiskite diegimo programą. Ji patikrina jūsų Mac, parodo planą ir atlaisvina vietos Omarchy sumažindama macOS skaidinį.
3. Kai pirmasis etapas baigtas, užbaikite sąranką macOS Recovery aplinkoje, kaip jus ves diegimo programa: išjunkite kompiuterį, laikykite nuspaudę maitinimo mygtuką, kol pasirodys "Loading startup options", pasirinkite Omarchy ir vykdykite nurodymus.
4. Pirmą kartą paleisdami pasirinkite slaptažodį, kuris šifruoja Omarchy diską. Atkūrimo rakto nėra: jei pamiršite slaptažodį, jūsų Omarchy failų atkurti nepavyks.

### Perjungimas tarp Omarchy ir macOS

Išjunkite kompiuterį, tada laikykite nuspaudę maitinimo mygtuką, kol pasirodys paleidimo parinktys, ir pasirinkite vieną.

### Verta žinoti

- M1 ir M2 MacBook kompiuteriuose iš miego režimo pabuskite atidarę dangtį arba paspaudę maitinimo mygtuką.
- Nauji diegimai prasideda edge [kanale](47-updates.md#four-channels). Yra stabilus kanalas, kaip ir kiekviename kitame Omarchy kompiuteryje: perjunkite skiltyje _Update > Channel_ Omarchy meniu.
- Hibernacija ir Secure Boot Apple Silicon Mac kompiuteriuose negalimos.
- Klausimai ar problemos: klauskite [Discord](https://discord.gg/tXFUdasqhY).

[Diegimo programos README](https://github.com/omacom/omarchy-mac-installer#readme) apima leidimų kanalus, diegimo programos atnaujinimą ir Omarchy pašalinimą.

## Intel Mac kompiuteriai

Paprastame teste 2019 m. MacBook Pro vien įdiegus Omarchy našumas padidėjo 36%.

![Tas pats testų rinkinys baigiasi per 396 sekundes macOS sistemoje ir per 253 sekundes Omarchy sistemoje](images/macbook-omarchy.webp)

Intel Mac kompiuteryje Omarchy turi būti **vienintelė** įdiegta OS. Diegimo metu diskas išvalomas ir macOS nebebus galima paleisti. Jei norėsite, vėliau vis tiek galėsite atkurti macOS per Internet Recovery.

### Diegimas Intel Mac kompiuteryje

Pirmiausia perskaitykite [Omarchy diegimas](02-getting-started.md) ir pasiruoškite USB atmintinę su x86 ISO. Tada yra dvi Mac būdingos dalys: leisti Mac paleisti iš USB ir paleisti iš atmintinės.

#### 1. Išjunkite Secure Boot

Apple Secure Boot turi būti išjungtas, kad būtų galima paleisti ir USB atmintinę, ir pačią Omarchy:

1. Išjunkite Mac.
2. Įjunkite jį ir _nedelsdami_ nuspauskite bei laikykite `Cmd + R`, kol pamatysite įkėlimo ekraną.
3. Pasirinkite savo naudotoją ir, jei prašoma, įveskite slaptažodį.
4. Patekę į atkūrimo ekraną, meniu juostoje pasirinkite _Utilities > Startup Security Utility_.
5. Kai prašoma patvirtinti tapatybę, įveskite slaptažodį.
6. Secure Boot parinktyse pasirinkite **No Security**.
7. External Boot parinktyse pasirinkite **Allow booting from external or removable media**.

#### 2. Pradėkite diegimą

1. Įkiškite USB atmintinę.
2. Paleiskite Mac iš naujo ir _nedelsdami_ nuspauskite bei laikykite `Option`, kol pamatysite paleidimo įrenginių ekraną.
3. Pasirinkite oranžinį EFI Boot įrenginį.
4. Tęskite [diegimą kaip įprasta](02-getting-started.md).

Diegimo programa aptinka Mac aparatinę įrangą ir automatiškai pritaiko reikiamus pataisymus:

- Broadcom Wi-Fi tvarkykles ir programinę aparatinę įrangą.
- FaceTime HD kameros tvarkyklę kompiuteriuose su Broadcom 1570. Jos programinė aparatinė įranga atsisiunčiama iš Apple, kai Mac prisijungia prie interneto, nes diegimo programa veikia neprisijungusi.
- SPI klaviatūros tvarkyklę MacBook modeliuose, kuriems jos reikia, ir NVMe sustabdymo pataisymą tiems patiems modeliams.

### Kurie Intel Mac kompiuteriai veikia ir kaip gerai

Tai, kas veikia, daugiausia priklauso nuo to, kokį Apple saugos lustą turi Mac.

| Mac | Modelis | Lustas | Ko tikėtis |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | Nėra | Nustatoma automatiškai |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar ir garsas neveikia |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar ir garsas neveikia |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar ir garsas neveikia |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Nėra | Žr. [toliau](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Nustatoma automatiškai |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Nustatoma automatiškai |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Nustatoma automatiškai |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Nustatoma automatiškai |
| Mac mini (2018) | A1998 | T2 | Nustatoma automatiškai |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Nustatoma automatiškai |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Nustatoma automatiškai |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Nustatoma automatiškai |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Nustatoma automatiškai |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Nustatoma automatiškai |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Nustatoma automatiškai |

T1 lustas buvo naudojamas tik pirmos kartos MacBook Pro modeliuose su Touch Bar nuo 2016 m. pabaigos. T2 lustas pasirodė 2017 m. ir buvo naudojamas iki perėjimo prie Apple Silicon 2020 m.

T2 modeliuose diegimo programa automatiškai nustato pataisytą `linux-t2` branduolį, T2 garso konfigūraciją, Apple Broadcom Wi-Fi/Bluetooth programinę aparatinę įrangą ir ventiliatoriaus valdymą per `t2fanrd`. Touch Bar veikia naudodama branduolyje įtaisytą Boot Camp stiliaus palaikymą.

Bendruomenė nuolat dirba ties likusiais trūkumais, todėl jei kuris nors jums kelia problemų, prisijunkite prie #omarchy-on-other [Discord](https://discord.gg/tXFUdasqhY) ir pažiūrėkite, ar yra naujas pataisymas.

#### iMac Retina 5K (2017)

2017 m. 27 colių iMac neturi T2 lusto, todėl diegimo programa jį nustato kaip kitus Intel Mac kompiuterius. Jis turi šias žinomas problemas:

- Ekranas neveikia savo natūralia 5120×2880 raiška: skydelis yra dvi plytelės, o standartinė tvarkyklė apšviečia tik vieną.
- Garsas neveikia.
- Ryškumo valdymas neturi jokio poveikio.
- Miego režimas užstrigdina kompiuterį, ir jį atkuria tik išjungus ir vėl įjungus maitinimą.

Bendruomenės pataisymo programa šiam modeliui sutvarko ekraną, garsą ir ryškumą: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kamera

Du dalykai, kuriuos reikia žinoti apie įtaisytą kamerą Intel Mac kompiuteriuose:

**Ji veikia tik tada, kai Mac buvo prisijungęs prie interneto.** Kameros programinė aparatinė įranga atsisiunčiama iš Apple. Atsisiuntimas prasideda paleidžiant kompiuterį ir kartojamas kas 15 minučių, kol problema yra tinklas; jei Apple failas pasikeitė, jis sustoja ir laukia Omarchy atnaujinimo. Jei kamera nepasirodo:

| Komanda | Ką ji daro |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Pasako, kodėl atsisiuntimas nepavyko |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Bando atsisiųsti dar kartą |

Jei atsisiuntimas baigėsi, bet kameros vis tiek nėra, paleiskite kompiuterį iš naujo, kad įkeltumėte tvarkyklę.

**Prieš hibernuodami uždarykite kameros programas.** Kameros tvarkyklė užstrigdina kompiuterį, jei ji įkelta, kai Mac hibernuoja, todėl Omarchy pirmiausia ją iškelia, o jos negalima iškelti, kol programa laiko kamerą atidarytą. Tokiu atveju hibernacija atšaukiama pranešimu, kuriame įvardijama programa: uždarykite ją ir hibernuokite dar kartą. Tai apima automatinę hibernaciją esant kritiniam akumuliatoriaus lygiui ir sustabdymą, po kurio eina hibernacija, kuris atmetamas prieš sustabdant. Įprastą sustabdymą atmeta pati tvarkyklė, kol kamera atidaryta, be pranešimo.

## Atvykstate iš Omarchy Mac

Omarchy Mac, ankstesnė Omarchy, skirta Apple Silicon Mac kompiuteriams, dabar yra Omarchy, skirtos Apple Silicon, dalis, ir palaikomas kiekvienas Mac, kuriame ji veikė. Jūsų dabartinis diegimas veikia toliau, o jo sistemos paketai vis dar atsinaujina, bet jis nebegaus Omarchy atnaujinimų.

Termino nėra ir atnaujinimo vietoje nėra: padarote atsarginę kopiją, pašalinate seną diegimą, įdiegiate iš naujo ir atkuriate. 2–5 veiksmai vyksta macOS, todėl prieš paleisdami iš naujo atidarykite šį puslapį telefone.

1. **Padarykite atsarginę kopiją iš Omarchy už Mac ribų.** Pašalinus seną diegimą, jis ištrinamas, o macOS negali skaityti Omarchy disko. Nukopijuokite savo namų aplanką į išorinį diską arba kitą kompiuterį, įskaitant SSH ir GPG raktus, naršyklės profilius ir neįkeltą darbą. Įrašykite paketų sąrašą su `pacman -Qqe > ~/packages.txt`. Padarykite atsarginę macOS kopiją taip pat, nes tiek šalinimas, tiek diegimas keičia jos disko dydį.
2. **Paleiskite Mac su macOS.** Išjunkite, laikykite nuspaudę maitinimo mygtuką, kol pasirodys paleidimo parinktys, ir pasirinkite macOS.
3. **Įdiekite Omarchy Installer** kaip parodyta skyriuje [Diegimas](#installing).
4. **Pašalinkite seną diegimą.** Atidarykite Omarchy Installer ir pasirinkite _Installation > Remove Omarchy_. Ji parodo, ką ištrins, ir grąžina vietą macOS. Jei ji neatpažįsta jūsų diegimo, ji sustoja nekeisdama disko. Paprašykite pagalbos [Discord](https://discord.gg/tXFUdasqhY), užuot trynę skaidinius ranka, nes taip galima ištrinti macOS.
5. **Įdiekite Omarchy, skirtą Apple Silicon** su diegimo programa.
6. **Atkurkite failus.** Grąžinkite nustatymus po vieną dalį, užuot kopijavę visą `~/.config` ant naujų numatytųjų nustatymų, nes seni nustatymai gali juos perrašyti.
