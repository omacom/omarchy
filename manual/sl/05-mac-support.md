# Podpora za Mac

Omarchy deluje na obeh vrstah Macov, vendar imata namestitvi malo skupnega:

- **[Maci z Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 in MacBook Neo) se namestijo iz macOS in Omarchy živi ob macOS.
- **[Maci z Intelom](#intel-macs)** se namestijo s ključka USB kot PC in Omarchy nadomesti macOS.

Ste dobili obvestilo o Omarchy Mac? Pojdite na [Prehod z Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy za Apple Silicon

Omarchy za Apple Silicon je uradna rešitev Omacom. Namesti se ob macOS in ob zagonu Maca izberete med njima.

Deluje na teh Macih:

| Mac | Čipi |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Maci z M4 in novejši še niso podprti. Podpora za M4 se testira na kanalu edge in pride naslednja. Namestitveni program preveri vaš Mac, preden karkoli spremeni.

Na vsakem Macu z Apple Silicon, vključno z M4 in novejšimi, lahko Omarchy poganjate v navideznem stroju s [Try Omarchy](https://github.com/omacom/try-omarchy).

### Kaj potrebujete

- macOS 15 Sequoia ali novejši in skrbniški račun
- Prost prostor na disku za Omarchy. Namestitveni program predlaga velikost in vam omogoča, da jo spremenite.
- Varnostno kopijo svojega Maca, napajanje in internetno povezavo. Namestitev prenese več gigabajtov.

### Namestitev

Namestite iz macOS. macOS ostane na disku in ključek USB ni potreben.

1. Pridobite Omarchy Installer. Namestite ga lahko s [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Ali pa ga prenesite z [omarchy.org](https://omarchy.org/#install) in ga odprite.

2. Zaženite namestitveni program. Preveri vaš Mac, vam pokaže načrt in naredi prostor za Omarchy tako, da skrči particijo macOS.
3. Ko je prva stopnja končana, dokončajte nastavitev v macOS Recovery, kot vas vodi namestitveni program: izklopite računalnik, držite gumb za vklop, dokler se ne prikaže "Loading startup options", izberite Omarchy in sledite korakom.
4. Ob prvem zagonu izberite geslo, ki šifrira disk z Omarchy. Ključa za obnovitev ni: če geslo pozabite, datotek Omarchy ni mogoče obnoviti.

### Preklapljanje med Omarchy in macOS

Izklopite računalnik, nato držite gumb za vklop, dokler se ne prikažejo možnosti zagona, in izberite eno.

### Dobro je vedeti

- Pri MacBookih z M1 in M2 Mac zbudite iz spanja tako, da odprete pokrov ali pritisnete gumb za vklop.
- Nove namestitve se začnejo na [kanalu](47-updates.md#four-channels) edge. Stabilni kanal je na voljo kot na vsakem drugem računalniku z Omarchy: preklopite pod _Update > Channel_ v meniju Omarchy.
- Hibernacija in Secure Boot nista na voljo na Macih z Apple Silicon.
- Vprašanja ali težave: vprašajte na [Discordu](https://discord.gg/tXFUdasqhY).

[README namestitvenega programa](https://github.com/omacom/omarchy-mac-installer#readme) pokriva kanale izdaj, posodabljanje namestitvenega programa in odstranitev Omarchy.

## Maci z Intelom

V preprostem testu je MacBook Pro iz leta 2019 samo z namestitvijo Omarchy pridobil 36 % zmogljivosti.

![Isti nabor testov, ki se konča v 396 sekundah na macOS in 253 sekundah na Omarchy](images/macbook-omarchy.webp)

Na Macu z Intelom mora biti Omarchy **edini** nameščeni OS. Med namestitvijo se pogon izbriše in macOS ne bo več mogoče zagnati. Če želite, lahko macOS pozneje še vedno obnovite prek Internet Recovery.

### Namestitev na Mac z Intelom

Najprej preberite [Namestitev Omarchy](02-getting-started.md) in pripravite ključek USB z ISO za x86. Nato sta tu dva dela, specifična za Mac: omogočanje, da se Mac zažene z USB, in zagon s ključka.

#### 1. Onemogočite Secure Boot

Apple Secure Boot mora biti izklopljen za zagon tako ključka USB kot samega Omarchy:

1. Izklopite Mac.
2. Vklopite ga in _takoj_ pritisnite ter držite `Cmd + R`, dokler se ne prikaže zaslon za nalaganje.
3. Izberite svojega uporabnika in vnesite geslo, če ste k temu pozvani.
4. Ko ste na zaslonu za obnovitev, v menijski vrstici izberite _Utilities > Startup Security Utility_.
5. Vnesite geslo, ko ste pozvani k preverjanju pristnosti.
6. Med možnostmi Secure Boot izberite **No Security**.
7. Med možnostmi External Boot izberite **Allow booting from external or removable media**.

#### 2. Začnite namestitev

1. Vstavite ključek USB.
2. Znova zaženite Mac in _takoj_ pritisnite ter držite `Option`, dokler se ne prikaže zaslon z zagonskimi napravami.
3. Izberite oranžno napravo EFI Boot.
4. Nadaljujte z [namestitvijo kot običajno](02-getting-started.md).

Namestitveni program zazna strojno opremo Mac in samodejno uporabi potrebne popravke:

- Gonilniki in vdelana programska oprema za Broadcom Wi-Fi.
- Gonilnik za kamero FaceTime HD na računalnikih z Broadcom 1570. Njegova vdelana programska oprema se prenese od Apple, ko je Mac povezan v splet, saj namestitveni program deluje brez povezave.
- Gonilnik za tipkovnico SPI na modelih MacBook, ki ga potrebujejo, in popravek za suspend NVMe za te iste modele.

### Kateri Maci z Intelom delujejo in kako dobro

Kaj deluje, je odvisno predvsem od tega, kateri Apple varnostni čip ima Mac.

| Mac | Model | Čip | Kaj pričakovati |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | Brez | Nastavi se samodejno |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar in zvok ne delujeta |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar in zvok ne delujeta |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar in zvok ne delujeta |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Brez | Glejte [spodaj](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Nastavi se samodejno |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Nastavi se samodejno |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Nastavi se samodejno |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Nastavi se samodejno |
| Mac mini (2018) | A1998 | T2 | Nastavi se samodejno |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Nastavi se samodejno |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Nastavi se samodejno |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Nastavi se samodejno |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Nastavi se samodejno |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Nastavi se samodejno |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Nastavi se samodejno |

Čip T1 so uporabljali samo v modelih MacBook Pro prve generacije s Touch Bar, od konca leta 2016. Čip T2 je sledil leta 2017 in ostal do prehoda na Apple Silicon leta 2020.

Pri modelih T2 namestitveni program samodejno nastavi popravljeno jedro `linux-t2`, konfiguracijo zvoka T2, Apple vdelano programsko opremo Broadcom Wi-Fi/Bluetooth in nadzor ventilatorja prek `t2fanrd`. Touch Bar deluje na vgrajeni podpori jedra v slogu Boot Camp.

Skupnost nenehno dela na preostalih vrzelih, zato se, če vam katera povzroča težave, pridružite #omarchy-on-other na [Discordu](https://discord.gg/tXFUdasqhY) in preverite, ali obstaja posodobljen popravek.

#### iMac Retina 5K (2017)

27-palčni iMac iz leta 2017 nima čipa T2, zato ga namestitveni program nastavi kot druge Mace z Intelom. Ima te znane težave:

- Zaslon ne deluje pri izvorni ločljivosti 5120×2880: plošča je iz dveh ploščic in privzeti gonilnik prižge samo eno.
- Zvok ne deluje.
- Nadzor svetlosti nima učinka.
- Spanje povzroči, da računalnik obvisi, obnovi pa ga samo izklop in ponovni vklop.

Popravljalnik skupnosti za ta model popravi zaslon, zvok in svetlost: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

Dve stvari, ki ju morate vedeti o vgrajeni kameri na Macih z Intelom:

**Deluje šele, ko je bil Mac povezan v splet.** Vdelana programska oprema kamere se prenese od Apple. Prenos se začne ob zagonu in se ponovi vsakih 15 minut, dokler je težava omrežje; če se je Apple datoteka spremenila, se ustavi in čaka na posodobitev Omarchy. Če kamera ni prikazana:

| Ukaz | Kaj naredi |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Pove, zakaj prenos ni uspel |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Znova poskusi s prenosom |

Če se je prenos končal, kamere pa še vedno ni, znova zaženite računalnik, da naložite gonilnik.

**Zaprite aplikacije za kamero, preden preidete v hibernacijo.** Gonilnik kamere povzroči, da računalnik obvisi, če je naložen, ko Mac preide v hibernacijo, zato ga Omarchy najprej razloži, razložiti pa ga ni mogoče, medtem ko ima aplikacija kamero odprto. V tem primeru je hibernacija preklicana z obvestilom, ki poimenuje aplikacijo: zaprite jo in znova preidite v hibernacijo. To vključuje samodejno hibernacijo pri kritični ravni baterije in suspend-then-hibernate, ki je zavrjen, preden preide v suspend. Običajni suspend zavrne gonilnik sam, medtem ko je kamera odprta, brez obvestila.

## Prehod z Omarchy Mac

Omarchy Mac, prejšnji Omarchy za Mace z Apple Silicon, je zdaj del Omarchy za Apple Silicon in vsak Mac, ki ga je poganjal, je podprt. Vaša trenutna namestitev še naprej deluje in njeni sistemski paketi se še vedno posodabljajo, vendar ne prejema več posodobitev Omarchy.

Roka ni in nadgradnje na mestu ni: naredite varnostno kopijo, odstranite staro namestitev, namestite svežo in obnovite. Koraki od 2 do 5 potekajo v macOS, zato to stran odprite na telefonu, preden znova zaženete računalnik.

1. **Naredite varnostno kopijo iz Omarchy, izven Maca.** Odstranitev stare namestitve jo izbriše, macOS pa ne more brati diska Omarchy. Kopirajte svojo domačo mapo na zunanji pogon ali drug računalnik, vključno s ključi SSH in GPG, profili brskalnika in delom, ki še ni bilo poslano naprej. Seznam paketov shranite z `pacman -Qqe > ~/packages.txt`. Naredite varnostno kopijo tudi macOS, saj tako odstranitev kot namestitev spremenita velikost njegovega diska.
2. **Zaženite Mac v macOS.** Izklopite ga, držite gumb za vklop, dokler se ne prikažejo možnosti zagona, in izberite macOS.
3. **Namestite Omarchy Installer**, kot je prikazano v [Namestitev](#installing).
4. **Odstranite staro namestitev.** Odprite Omarchy Installer in izberite _Installation > Remove Omarchy_. Pokaže, kaj bo izbrisal, in vrne prostor macOS. Če vaše namestitve ne prepozna, se ustavi, ne da bi spremenil disk. Za pomoč prosite na [Discordu](https://discord.gg/tXFUdasqhY), namesto da particije brišete ročno, kar lahko izbriše macOS.
5. **Namestite Omarchy za Apple Silicon** z namestitvenim programom.
6. **Obnovite svoje datoteke.** Nastavitve vračajte po delih, namesto da kopirate celotno `~/.config` čez nove privzete vrednosti, saj jih lahko stare nastavitve prepišejo.
