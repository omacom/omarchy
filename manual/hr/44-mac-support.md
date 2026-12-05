# Podrška za Mac

## Omarchy za Apple Silicon

Omarchy za Apple Silicon službeno je Omacom rješenje, prvi put objavljeno s Omarchyjem 4.5. Instalira se uz macOS, a pri pokretanju Maca birate između ta dva sustava.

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

Macovi s M4 i noviji još nisu podržani. Podrška za M4 testira se na edge kanalu i stiže sljedeća. Instalacijski program provjerava vaš Mac prije nego što bilo što promijeni.

Na bilo kojem Macu s Apple Siliconom, uključujući M4 i novije, Omarchy možete pokrenuti u virtualnom stroju pomoću [Try Omarchy](https://github.com/omacom/try-omarchy).

### Što vam je potrebno

- macOS 15 Sequoia ili noviji i administratorski račun
- Slobodan prostor na disku za Omarchy. Instalacijski program predlaže veličinu i dopušta vam da je promijenite.
- Sigurnosna kopija vašeg Maca, napajanje i internetska veza. Instalacija preuzima nekoliko gigabajta.

### Instalacija

Instalirate iz macOS-a. Instalirajte Omarchy Installer pomoću [Homebrewa](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Ili preuzmite Omarchy Installer s [omarchy.org](https://omarchy.org/#install) i otvorite ga.

Instalacijski program provjerava vaš Mac, pokazuje vam plan i oslobađa prostor za Omarchy smanjivanjem particije macOS-a. macOS ostaje na disku i USB pogon nije potreban. Kad prva faza završi, vodi vas kroz dovršetak postavljanja u macOS Recoveryju: isključite računalo, držite tipku za uključivanje dok se ne pojavi "Loading startup options", odaberite Omarchy i slijedite korake.

Pri prvom pokretanju Omarchy traži lozinku kojom šifrira svoj disk. Nema ključa za oporavak: ako zaboravite lozinku, vaše Omarchy datoteke ne mogu se oporaviti.

Za prebacivanje između Omarchyja i macOS-a kasnije, isključite računalo, zatim držite tipku za uključivanje dok se ne pojave mogućnosti pokretanja i odaberite jednu.

### Dolazak s Omarchy Maca

Omarchy Mac sada je dio Omarchyja za Apple Silicon, a svaki Mac koji ga je pokretao je podržan. Vaša trenutačna instalacija nastavlja raditi, a njezini se sistemski paketi i dalje ažuriraju, ali više ne dobiva Omarchy ažuriranja. Nema roka i nema nadogradnje na licu mjesta: napravite sigurnosnu kopiju, uklonite staru instalaciju, instalirajte iznova i vratite podatke. Koraci 2 do 5 odvijaju se u macOS-u, pa otvorite ovu stranicu na telefonu prije ponovnog pokretanja.

1. **Napravite sigurnosnu kopiju iz Omarchyja, izvan Maca.** Uklanjanje stare instalacije briše je, a macOS ne može čitati Omarchy disk. Kopirajte svoju početnu mapu na vanjski pogon ili drugo računalo, uključujući SSH i GPG ključeve, profile preglednika i rad koji niste poslali. Spremite popis paketa pomoću `pacman -Qqe > ~/packages.txt`. Napravite sigurnosnu kopiju i macOS-a, jer i uklanjanje i instaliranje mijenjaju veličinu njegova diska.
2. **Pokrenite Mac u macOS-u.** Isključite računalo, držite tipku za uključivanje dok se ne pojave mogućnosti pokretanja i odaberite macOS.
3. **Instalirajte Omarchy Installer** kao što je prikazano u [Instalaciji](#installing).
4. **Uklonite staru instalaciju.** Otvorite Omarchy Installer i odaberite Installation > Remove Omarchy. Pokazuje što će izbrisati i vraća prostor macOS-u. Ako ne prepozna vašu instalaciju, zaustavlja se bez mijenjanja diska. Zatražite pomoć na [Discordu](https://discord.gg/tXFUdasqhY) umjesto da particije brišete ručno, što može izbrisati macOS.
5. **Instalirajte Omarchy za Apple Silicon** pomoću instalacijskog programa.
6. **Vratite svoje datoteke.** Vraćajte postavke dio po dio umjesto da kopirate cijeli `~/.config` preko novih zadanih postavki, jer stare postavke mogu nadjačati nove.

### Dobro je znati

- Na MacBookovima s M1 i M2 probudite računalo iz mirovanja otvaranjem poklopca ili pritiskom na tipku za uključivanje.
- Omarchy za Apple Silicon ima stabilni kanal kao i svaki drugi Omarchy stroj. Prebacite se pod _Update > Channel_ u izborniku Omarchyja.
- Pitanja ili problemi: pitajte na našem [Discordu](https://discord.gg/tXFUdasqhY).

[README instalacijskog programa](https://github.com/omacom/omarchy-mac-installer#readme) pokriva kanale izdanja, ažuriranje instalacijskog programa i uklanjanje Omarchyja.

## Macovi s Intelom

U jednostavnom testu, samo instaliranjem Omarchyja uspjeli smo postići 36% bolje performanse na MacBook Prou iz 2019.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Instaliranje Omarchyja na Mac

Omarchy trenutačno podržava samo da bude **jedini** instalirani OS. Tijekom instalacije pogon će biti obrisan i MacOS se više neće moći pokrenuti.

I dalje ga kasnije možete vratiti putem Internet Recoveryja ako želite.

Za ovaj dio pretpostavit ćemo da ste već pregledali [Početak rada](02-getting-started.md) i da vam je USB pogon spreman. Ako niste, učinite to sada.

#### Onemogućite Secure Boot

Potrebno je onemogućiti Appleov Secure Boot kako biste mogli pokrenuti USB za pokretanje, kao i OS. Da biste ga onemogućili, učinite sljedeće:

1. Isključite Mac
2. Uključite ga i _odmah_ pritisnite i držite Command-R dok se ne pojavi zaslon za učitavanje
3. Odaberite svog korisnika i unesite lozinku ako se to zatraži
4. Kad ste na zaslonu za oporavak, na traci izbornika odaberite **Utilities > Startup Security Utility**
5. Unesite lozinku kad se zatraži autentifikacija
6. Odaberite "No Security" među mogućnostima Secure Boota
7. Odaberite "Allow booting from external or removable media" među mogućnostima External Boota

#### Pokretanje instalacije

1. Umetnite USB pogon
2. Ponovno pokrenite Mac i _odmah_ pritisnite i držite Option dok se ne pojavi zaslon s uređajima za pokretanje
3. Odaberite narančasti uređaj EFI Boot
4. Nastavite s [instalacijom kao i obično](02-getting-started.md)

Instalacijski program prepoznaje Mac hardver i automatski primjenjuje potrebne ispravke: Broadcom Wi-Fi upravljačke programe i firmver, upravljački program za FaceTime HD kameru na strojevima s Broadcomom 1570 (njezin se firmver preuzima od Applea nakon što se Mac poveže na internet, jer instalacijski program radi izvan mreže), SPI upravljački program za tipkovnicu na modelima MacBooka kojima je potreban i ispravak za obustavu NVMe-a za te iste modele.

### Poznata ograničenja

Članovi zajednice stalno rade na rješenjima za te izazove, pa ako vam oni predstavljaju problem, pridružite se kanalu #omarchy-on-other na našem [Discordu](https://discord.gg/tXFUdasqhY) i provjerite postoje li ažurne metode za njihovo rješavanje.

#### FaceTime HD kamera

Upravljački program kamere zamrzava stroj ako je učitan kad Mac hibernira, pa se prije toga uklanja. Ne može se ukloniti dok neka aplikacija drži kameru otvorenu, pa se hibernacija otkazuje uz obavijest koja imenuje aplikaciju: zatvorite je i ponovno hibernirajte. To uključuje automatsku hibernaciju pri kritičnoj razini baterije i obustavu pa hibernaciju, koja se odbija prije nego što se stroj obustavi. Običnu obustavu odbija sam upravljački program dok je kamera otvorena, bez obavijesti.

Firmver kamere preuzima se od Applea, pa kamera radi tek nakon što Mac bude na mreži. Preuzimanje počinje pri pokretanju i ponavlja se svakih 15 minuta dok je problem mreža; ako se Appleova datoteka promijenila, zaustavlja se i čeka ažuriranje Omarchyja. Ako se kamera ne pojavi, `journalctl -u facetimehd-firmware-fetcher` govori zašto, `sudo systemctl restart facetimehd-firmware-fetcher` pokušava ponovno, a ponovno pokretanje učitava upravljački program ako je preuzimanje završilo, ali kamere još nema.

#### Uređaji s čipom T1

Čip Apple T1 uveden je krajem 2016. i korišten je isključivo u prvoj generaciji modela MacBook Pro s Touch Barom.
- MacBook Pro 13-inčni (2016, dva Thunderbolt 3 priključka) – Model: A1706
- MacBook Pro 13-inčni (2016, četiri Thunderbolt 3 priključka) – Model: A1708
- MacBook Pro 15-inčni (2016) – Model: A1707

#### Poznati problemi

- Touch Bar ne radi
- Zvuk ne radi

#### Uređaji s čipom T2

Sigurnosni čip Apple T2 uveden je 2017. Čip T2 ukinut je prelaskom na Apple silicon (čipove serije M) počevši od 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inčni (2018, četiri Thunderbolt 3 priključka) – Model: A1989
- MacBook Pro 15-inčni (2018) – Model: A1990
- MacBook Air (Retina, 13-inčni, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inčni (2019, dva Thunderbolt 3 priključka) – Model: A2159
- MacBook Pro 13-inčni (2019, četiri Thunderbolt 3 priključka) – Model: A2178
- MacBook Pro 15-inčni (2019) – Model: A1990
- iMac (Retina 5K, 27-inčni, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inčni (2020, dva Thunderbolt 3 priključka) – Model: A2265
- MacBook Pro 15-inčni (2020) – Model: A1990

Na tim modelima instalacijski program automatski postavlja zakrpani `linux-t2` kernel, T2 konfiguraciju zvuka, Appleov Broadcom Wi-Fi/Bluetooth firmver i upravljanje ventilatorom putem `t2fanrd`. Touch Bar radi na ugrađenoj podršci kernela u stilu Boot Campa.

#### iMac Retina 5K (2017)

27-inčni iMac iz 2017. nema čip T2, pa ga instalacijski program postavlja kao i ostale Macove s Intelom.

- iMac (Retina 5K, 27-inčni, 2017) – Model: A1419

#### Poznati problemi

- Zaslon ne radi na izvornih 5120×2880: panel čine dvije pločice, a standardni upravljački program osvjetljava samo jednu
- Zvuk ne radi
- Kontrola svjetline nema učinka
- Spavanje zamrzava stroj; oporavlja ga samo ciklus napajanja

Zakrpa zajednice za ovaj model ispravlja zaslon, zvuk i svjetlinu: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
