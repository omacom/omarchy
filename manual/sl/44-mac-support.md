# Podpora za Mac

## Omarchy za Apple Silicon

Omarchy za Apple Silicon je uradna rešitev podjetja Omacom, prvič izdana z Omarchy 4.5. Namesti se poleg macOS, ob zagonu Maca pa izberete med obema.

Ste prejeli obvestilo o Omarchy Mac? Pojdite na [Prihajate iz Omarchy Mac](#coming-from-omarchy-mac).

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

Maci M4 in novejši še niso podprti. Podpora za M4 se preizkuša na kanalu edge in prihaja naslednja. Namestitveni program preveri vaš Mac, preden karkoli spremeni.

Na katerem koli Macu z Apple Silicon, vključno z M4 in novejšimi, lahko Omarchy zaženete v navideznem stroju s [Try Omarchy](https://github.com/omacom/try-omarchy).

### Kaj potrebujete

- macOS 15 Sequoia ali novejši in skrbniški račun
- Prostor na disku za Omarchy. Namestitveni program predlaga velikost in vam omogoča, da jo spremenite.
- Varnostno kopijo Maca, napajanje in internetno povezavo. Namestitev prenese več gigabajtov.

### Nameščanje

Namestitev izvedete iz macOS. Namestite Omarchy Installer s [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Ali pa prenesite Omarchy Installer z [omarchy.org](https://omarchy.org/#install) in ga odprite.

Namestitveni program preveri vaš Mac, vam pokaže načrt in naredi prostor za Omarchy tako, da skrči particijo macOS. macOS ostane na disku in pogon USB ni potreben. Ko je prva faza končana, vas vodi skozi dokončanje namestitve v macOS Recovery: izklopite, držite gumb za vklop, dokler se ne prikaže "Loading startup options", izberite Omarchy in sledite korakom.

Ob prvem zagonu vas Omarchy vpraša za geslo, ki šifrira njegov disk. Ključa za obnovitev ni: če geslo pozabite, datotek Omarchy ni mogoče obnoviti.

Če želite pozneje preklopiti med Omarchy in macOS, izklopite, nato držite gumb za vklop, dokler se ne prikažejo možnosti zagona, in izberite eno.

### Prihajate iz Omarchy Mac

Omarchy Mac je zdaj del Omarchy za Apple Silicon in vsak Mac, ki ga je poganjal, je podprt. Vaša trenutna namestitev še naprej deluje in njeni sistemski paketi se še vedno posodabljajo, vendar ne prejema več posodobitev Omarchy. Ni roka in ni nadgradnje na mestu: naredite varnostno kopijo, odstranite staro namestitev, namestite svežo in obnovite. Koraki od 2 do 5 potekajo v macOS, zato to stran odprite na telefonu, preden znova zaženete.

1. **Varnostno kopirajte iz Omarchy, zunaj Maca.** Odstranitev stare namestitve jo izbriše, macOS pa ne more brati diska Omarchy. Kopirajte svojo domačo mapo na zunanji pogon ali drug računalnik, vključno s ključi SSH in GPG, profili brskalnika in delom, ki še ni potisnjeno. Shranite seznam paketov z `pacman -Qqe > ~/packages.txt`. Varnostno kopirajte tudi macOS, saj odstranjevanje in nameščanje oboje spreminjata velikost njegovega diska.
2. **Zaženite Mac v macOS.** Izklopite, držite gumb za vklop, dokler se ne prikažejo možnosti zagona, in izberite macOS.
3. **Namestite Omarchy Installer**, kot je prikazano v [Nameščanje](#installing).
4. **Odstranite staro namestitev.** Odprite Omarchy Installer in izberite Installation > Remove Omarchy. Pokaže, kaj bo izbrisal, in vrne prostor macOS. Če vaše namestitve ne prepozna, se ustavi, ne da bi spremenil disk. Za pomoč prosite v [Discord](https://discord.gg/tXFUdasqhY), namesto da ročno brišete particije, kar lahko izbriše macOS.
5. **Namestite Omarchy za Apple Silicon** z namestitvenim programom.
6. **Obnovite datoteke.** Nastavitve vračajte po delih, namesto da vse iz `~/.config` kopirate čez nove privzete vrednosti, saj lahko stare nastavitve prepišejo nove.

### Dobro je vedeti

- Na MacBookih M1 in M2 se iz spanja prebudite tako, da odprete pokrov ali pritisnete gumb za vklop.
- Omarchy za Apple Silicon ima stabilni kanal kot vsaka druga naprava Omarchy. Preklopite pod _Update > Channel_ v meniju Omarchy.
- Vprašanja ali težave: vprašajte v našem [Discord](https://discord.gg/tXFUdasqhY).

[README namestitvenega programa](https://github.com/omacom/omarchy-mac-installer#readme) obravnava kanale izdaj, posodabljanje namestitvenega programa in odstranjevanje Omarchy.

## Maci z Intel

V preprostem preizkusu smo na MacBook Pro iz leta 2019 samo z namestitvijo Omarchy dosegli 36 % večjo zmogljivost.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Nameščanje Omarchy na Mac

Omarchy trenutno podpira le to, da je **edini** nameščeni OS. Med namestitvijo bo pogon izbrisan in MacOS ne bo več mogoče zagnati.

Pozneje ga lahko še vedno obnovite prek Internet Recovery, če želite.

Za ta del bomo predpostavili, da ste že pregledali [Začetek](02-getting-started.md) in imate pogon USB pripravljen. Če ga niste, to storite zdaj.

#### Onemogočite Secure Boot

Treba je onemogočiti Apple Secure Boot, da lahko zaženete zagonski USB in OS. Če ga želite onemogočiti, naredite naslednje:

1. Izklopite Mac
2. Vklopite ga in _takoj_ pritisnite in držite Command-R, dokler se ne prikaže zaslon za nalaganje
3. Izberite uporabnika in vnesite geslo, če ste pozvani
4. Ko ste na zaslonu za obnovitev, v menijski vrstici izberite **Utilities > Startup Security Utility**
5. Ko ste pozvani k preverjanju pristnosti, vnesite geslo
6. Med možnostmi Secure Boot izberite "No Security"
7. Med možnostmi External Boot izberite "Allow booting from external or removable media"

#### Začnite namestitev

1. Vstavite pogon USB
2. Znova zaženite Mac in _takoj_ pritisnite in držite Option, dokler se ne prikaže zaslon zagonskih naprav
3. Izberite oranžno napravo EFI Boot
4. Nadaljujte z [namestitvijo kot običajno](02-getting-started.md)

Namestitveni program zazna strojno opremo Mac in samodejno uporabi potrebne popravke: gonilnike in vdelano programsko opremo za Broadcom Wi-Fi, gonilnik kamere FaceTime HD na napravah z Broadcom 1570 (njegova vdelana programska oprema se prenese od Apple, ko je Mac povezan v omrežje, saj namestitveni program deluje brez povezave), gonilnik tipkovnice SPI na modelih MacBook, ki ga potrebujejo, in popravek za začasno zaustavitev NVMe za te iste modele.

### Znane omejitve

Člani skupnosti nenehno delajo na rešitvah za te izzive, zato se, če so za vas problematični, pridružite #omarchy-on-other v našem [Discord](https://discord.gg/tXFUdasqhY) in preverite, ali obstajajo kakšne posodobljene metode za njihovo odpravljanje.

#### Kamera FaceTime HD

Gonilnik kamere zamrzne napravo, če je naložen, ko Mac preide v hibernacijo, zato se pred tem odstrani. Odstraniti ga ni mogoče, medtem ko ima aplikacija odprto kamero, zato se hibernacija prekliče z obvestilom, ki poimenuje aplikacijo: zaprite jo in znova poskusite hibernirati. To vključuje samodejno hibernacijo pri kritični ravni baterije in zaustavitev-nato-hibernacijo, ki se zavrne, preden se zaustavi. Običajno začasno zaustavitev gonilnik sam zavrne, medtem ko je kamera odprta, brez obvestila.

Vdelana programska oprema kamere se prenese od Apple, zato kamera deluje šele, ko je bil Mac povezan v omrežje. Prenos se začne ob zagonu in se ponovi vsakih 15 minut, dokler je težava omrežje; če se je datoteka Apple spremenila, se ustavi in čaka na posodobitev Omarchy. Če se kamera ne prikaže, `journalctl -u facetimehd-firmware-fetcher` pove, zakaj, `sudo systemctl restart facetimehd-firmware-fetcher` poskusi znova, ponovni zagon pa naloži gonilnik, če se je prenos končal, kamera pa še vedno ni prisotna.

#### Naprave s čipom T1

Čip Apple T1 je bil uveden konec leta 2016 in je bil uporabljen izključno v modelih MacBook Pro prve generacije s Touch Bar.
- MacBook Pro 13-palčni (2016, dve vrati Thunderbolt 3) – Model: A1706
- MacBook Pro 13-palčni (2016, štiri vrata Thunderbolt 3) – Model: A1708
- MacBook Pro 15-palčni (2016) – Model: A1707

#### Znane težave

- Touch Bar ne deluje
- Zvok ne deluje

#### Naprave s čipom T2

Varnostni čip Apple T2 je bil uveden leta 2017. Čip T2 je bil ukinjen s prehodom na Apple silicon (čipe serije M), ki se je začel leta 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-palčni (2018, štiri vrata Thunderbolt 3) – Model: A1989
- MacBook Pro 15-palčni (2018) – Model: A1990
- MacBook Air (Retina, 13-palčni, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-palčni (2019, dve vrati Thunderbolt 3) – Model: A2159
- MacBook Pro 13-palčni (2019, štiri vrata Thunderbolt 3) – Model: A2178
- MacBook Pro 15-palčni (2019) – Model: A1990
- iMac (Retina 5K, 27-palčni, 2020) – Model: A2115 (iMac20,1 in iMac20,2)
- MacBook Pro 13-palčni (2020, dve vrati Thunderbolt 3) – Model: A2265
- MacBook Pro 15-palčni (2020) – Model: A1990

Na teh modelih namestitveni program samodejno nastavi popravljeno jedro `linux-t2`, konfiguracijo zvoka T2, Apple vdelano programsko opremo za Broadcom Wi-Fi/Bluetooth in nadzor ventilatorja prek `t2fanrd`. Touch Bar deluje z vgrajeno podporo jedra v slogu Boot Camp.

#### iMac Retina 5K (2017)

27-palčni iMac iz leta 2017 nima čipa T2, zato ga namestitveni program nastavi kot druge Mace z Intel.

- iMac (Retina 5K, 27-palčni, 2017) – Model: A1419

#### Znane težave

- Zaslon ne deluje v izvorni ločljivosti 5120×2880: plošča je sestavljena iz dveh ploščic, privzeti gonilnik pa osvetli samo eno
- Zvok ne deluje
- Nadzor svetlosti nima učinka
- Spanje zamrzne napravo; obnovi jo le izklop in ponovni vklop

Popravljalnik skupnosti za ta model odpravi težave z zaslonom, zvokom in svetlostjo: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
