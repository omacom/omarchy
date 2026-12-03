# Podrška za Mac

## Omarchy za Apple Silicon

Omarchy za Apple Silicon službeno je rješenje tvrtke Omacom, prvi put objavljeno s Omarchyjem 4.5. Instalira se uz macOS, a između ta dva sustava birate pri pokretanju Maca.

Dobili ste obavijest o Omarchy Macu? Idite na [Dolazak s Omarchy Maca](#coming-from-omarchy-mac).

Radi na ovim Macovima:

| Mac | Čipovi |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Macovi s čipom M4 i noviji još nisu podržani. Podrška za M4 testira se na kanalu edge i stiže sljedeća. Instalacijski program provjerava vaš Mac prije nego što bilo što promijeni.

Na bilo kojem Macu s Apple Siliconom, uključujući M4 i novije, Omarchy možete pokrenuti u virtualnom stroju pomoću alata [Try Omarchy](https://github.com/omacom/try-omarchy).

### Što vam treba

- macOS 15 Sequoia ili noviji i administratorski račun
- Slobodan prostor na disku za Omarchy. Instalacijski program predlaže veličinu i dopušta vam da je promijenite.
- Sigurnosna kopija vašeg Maca, napajanje i internetska veza. Instalacija preuzima nekoliko gigabajta.

### Instalacija

Instalirate iz macOS-a. Instalirajte Omarchy Installer pomoću [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Ili preuzmite Omarchy Installer s [omarchy.org](https://omarchy.org/#install) i otvorite ga.

Instalacijski program provjerava vaš Mac, pokazuje vam plan i oslobađa prostor za Omarchy smanjivanjem particije macOS-a. macOS ostaje na disku i nije potreban USB pogon. Kad prva faza završi, vodi vas kroz dovršetak postavljanja u macOS Recoveryju: isključite računalo, držite gumb za uključivanje dok se ne pojavi "Loading startup options", odaberite Omarchy i slijedite korake.

Pri prvom pokretanju Omarchy traži lozinku koja šifrira njegov disk. Nema ključa za oporavak: ako zaboravite lozinku, vaše datoteke u Omarchyju ne mogu se oporaviti.

Za prebacivanje između Omarchyja i macOS-a kasnije isključite računalo, zatim držite gumb za uključivanje dok se ne pojave opcije pokretanja i odaberite jedan sustav.

### Dolazak s Omarchy Maca

Omarchy Mac sada je dio Omarchyja za Apple Silicon i podržan je svaki Mac koji ga je pokretao. Vaša trenutačna instalacija nastavlja raditi, a njezini se sistemski paketi i dalje ažuriraju, ali više ne dobiva ažuriranja Omarchyja. Nema roka i nema nadogradnje na mjestu: napravite sigurnosnu kopiju, uklonite staru instalaciju, instalirajte iznova i vratite podatke. Koraci od 2 do 5 odvijaju se u macOS-u, pa otvorite ovu stranicu na telefonu prije ponovnog pokretanja.

1. **Napravite sigurnosnu kopiju iz Omarchyja, izvan Maca.** Uklanjanje stare instalacije briše je, a macOS ne može čitati disk Omarchyja. Kopirajte svoju početnu mapu na vanjski pogon ili drugo računalo, uključujući SSH i GPG ključeve, profile preglednika i rad koji još niste poslali dalje. Spremite popis paketa pomoću `pacman -Qqe > ~/packages.txt`. Napravite sigurnosnu kopiju i macOS-a, jer uklanjanje i instalacija mijenjaju veličinu njegova diska.
2. **Pokrenite Mac u macOS-u.** Isključite računalo, držite gumb za uključivanje dok se ne pojave opcije pokretanja i odaberite macOS.
3. **Instalirajte Omarchy Installer** kako je prikazano u odjeljku [Instalacija](#installing).
4. **Uklonite staru instalaciju.** Otvorite Omarchy Installer i odaberite Installation > Remove Omarchy. Pokazuje što će izbrisati i vraća prostor macOS-u. Ako ne prepozna vašu instalaciju, zaustavlja se bez promjena na disku. Zatražite pomoć u [Discord](https://discord.gg/tXFUdasqhY) umjesto da particije brišete ručno, jer to može izbrisati macOS.
5. **Instalirajte Omarchy za Apple Silicon** pomoću instalacijskog programa.
6. **Vratite svoje datoteke.** Vraćajte postavke jednu po jednu umjesto da kopirate cijeli `~/.config` preko novih zadanih postavki, jer stare postavke mogu nadjačati nove.

### Dobro je znati

- Na MacBookovima s čipovima M1 i M2 probudite računalo iz mirovanja otvaranjem poklopca ili pritiskom na gumb za uključivanje.
- Pitanja ili problemi: pitajte u našem [Discord](https://discord.gg/tXFUdasqhY).

[README instalacijskog programa](https://github.com/omacom/omarchy-mac-installer#readme) pokriva kanale izdanja, ažuriranje instalacijskog programa i uklanjanje Omarchyja.

## Intel Macovi

U jednostavnom testu uspjeli smo postići 36% veće performanse na MacBook Prou iz 2019. samo instalacijom Omarchyja.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Instaliranje Omarchyja na Mac

Omarchy trenutačno podržava samo to da bude **jedini** OS instaliran. Tijekom instalacije pogon će biti obrisan i MacOS se više neće moći pokrenuti.

I dalje ga možete kasnije vratiti putem Internet Recoveryja ako želite.

Za potrebe ovog dijela pretpostavit ćemo da ste već pročitali [Početak rada](02-getting-started.md) i da vam je USB pogon spreman. Ako niste, učinite to sada.

#### Onemogućite Secure Boot

Potrebno je onemogućiti Appleov Secure Boot kako biste mogli pokrenuti USB za pokretanje, kao i OS. Da biste ga onemogućili, učinite sljedeće:

1. Isključite Mac
2. Uključite ga i _odmah_ pritisnite i držite Command-R dok se ne pojavi zaslon učitavanja
3. Odaberite svog korisnika i unesite lozinku ako se to zatraži
4. Kad se nađete na zaslonu za oporavak, na traci izbornika odaberite **Utilities > Startup Security Utility**
5. Unesite lozinku kad se zatraži autentifikacija
6. Odaberite "No Security" među opcijama Secure Boota
7. Odaberite "Allow booting from external or removable media" među opcijama External Boota

#### Započnite instalaciju

1. Umetnite USB pogon
2. Ponovno pokrenite Mac i _odmah_ pritisnite i držite Option dok se ne pojavi zaslon s uređajima za pokretanje
3. Odaberite narančasti uređaj EFI Boot
4. Nastavite s [instalacijom kao i inače](02-getting-started.md)

Instalacijski program prepoznaje hardver Maca i automatski primjenjuje potrebne popravke: upravljačke programe i firmver za Broadcom Wi-Fi, upravljački program za kameru FaceTime HD na računalima s Broadcomom 1570 (njezin se firmver preuzima od Applea kad Mac dođe na mrežu, jer instalacijski program radi izvan mreže), upravljački program za SPI tipkovnicu na modelima MacBooka kojima je potreban te popravak za NVMe mirovanje za iste te modele.

### Poznata ograničenja

Članovi zajednice stalno rade na rješenjima za ove izazove, pa ako vam oni predstavljaju problem, pridružite se kanalu #omarchy-on-other u našem [Discord](https://discord.gg/tXFUdasqhY) i provjerite postoje li ažurne metode za njihovo rješavanje.

#### Kamera FaceTime HD

Upravljački program kamere zaglavi računalo ako je učitan kad Mac hibernira, pa se prvo uklanja iz memorije. Ne može se ukloniti dok neka aplikacija drži kameru otvorenu, pa se hibernacija otkazuje uz obavijest koja imenuje aplikaciju: zatvorite je i ponovno hibernirajte. To uključuje automatsku hibernaciju pri kritičnoj razini baterije i suspend-then-hibernate, što se odbija prije nego što računalo uđe u mirovanje. Obično mirovanje odbija sam upravljački program dok je kamera otvorena, bez obavijesti.

Firmver kamere preuzima se od Applea, pa kamera radi tek kad Mac bude na mreži. Preuzimanje počinje pri pokretanju i ponavlja se svakih 15 minuta dok je problem mreža; ako se Appleova datoteka promijenila, zaustavlja se i čeka ažuriranje Omarchyja. Ako se kamera ne pojavi, `journalctl -u facetimehd-firmware-fetcher` kaže zašto, `sudo systemctl restart facetimehd-firmware-fetcher` pokušava ponovno, a ponovno pokretanje učitava upravljački program ako je preuzimanje završilo, ali kamere i dalje nema.

#### Uređaji s čipom T1

Appleov čip T1 predstavljen je krajem 2016. i korišten isključivo u modelima MacBook Pro prve generacije s Touch Barom.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### Poznati problemi

- Touch Bar ne radi
- Zvuk ne radi

#### Uređaji s čipom T2

Appleov sigurnosni čip T2 predstavljen je 2017. Čip T2 ukinut je s prijelazom na Apple silicon (čipove serije M) počevši od 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

Na ovim modelima instalacijski program automatski postavlja zakrpani kernel `linux-t2`, konfiguraciju zvuka za T2, Appleov firmver za Broadcom Wi-Fi/Bluetooth i upravljanje ventilatorom putem `t2fanrd`. Touch Bar radi na ugrađenoj podršci kernela u stilu Boot Campa.

#### iMac Retina 5K (2017)

27-inčni iMac iz 2017. nema čip T2, pa ga instalacijski program postavlja kao i ostale Intel Macove.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### Poznati problemi

- Zaslon ne radi u izvornoj razlučivosti 5120×2880: panel čine dvije pločice, a standardni upravljački program pali samo jednu
- Zvuk ne radi
- Kontrola svjetline nema učinka
- Mirovanje zaglavi računalo; oporavlja ga samo isključivanje i ponovno uključivanje

Zakrpa zajednice za ovaj model popravlja zaslon, zvuk i svjetlinu: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
