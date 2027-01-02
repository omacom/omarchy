# Podrška za Mac

Omarchy radi na obje vrste Maca, ali te dvije instalacije imaju malo toga zajedničkog:

- **[Macovi s Apple Siliconom](#omarchy-for-apple-silicon)** (M1, M2, M3 i MacBook Neo) instaliraju se iz macOS-a, a Omarchy živi uz macOS.
- **[Intel Macovi](#intel-macs)** instaliraju se s USB sticka kao PC, a Omarchy zamjenjuje macOS.

Dobili ste obavijest o Omarchy Macu? Idite na [Dolazak s Omarchy Maca](#coming-from-omarchy-mac).

## Omarchy za Apple Silicon

Omarchy za Apple Silicon službeno je Omacom rješenje. Instalira se uz macOS, a vi pri pokretanju Maca birate između njih dvoje.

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

Macovi M4 i noviji još nisu podržani. Podrška za M4 testira se na edge kanalu i dolazi sljedeća. Instalacijski program provjerava vaš Mac prije nego što išta promijeni.

Na bilo kojem Macu s Apple Siliconom, uključujući M4 i novije, Omarchy možete pokrenuti u virtualnom stroju pomoću [Try Omarchy](https://github.com/omacom/try-omarchy).

### Što vam treba

- macOS 15 Sequoia ili noviji i administratorski račun
- Slobodan prostor na disku za Omarchy. Instalacijski program predlaže veličinu i omogućuje vam da je promijenite.
- Sigurnosna kopija vašeg Maca, napajanje i internetska veza. Instalacija preuzima nekoliko gigabajta.

### Instalacija

Instalirate iz macOS-a. macOS ostaje na disku i nije potreban USB pogon.

1. Nabavite Omarchy Installer. Ili ga instalirajte pomoću [Homebrewa](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Ili ga preuzmite s [omarchy.org](https://omarchy.org/#install) i otvorite ga.

2. Pokrenite instalacijski program. On provjerava vaš Mac, pokazuje vam plan i oslobađa prostor za Omarchy smanjivanjem particije macOS-a.
3. Kad prva faza završi, dovršite postavljanje u macOS Recoveryju, kako vas instalacijski program vodi kroz postupak: ugasite računalo, držite tipku za uključivanje dok se ne pojavi "Loading startup options", odaberite Omarchy i slijedite korake.
4. Pri prvom pokretanju odaberite lozinku koja šifrira Omarchyjev disk. Nema ključa za oporavak: ako zaboravite lozinku, vaše Omarchy datoteke ne mogu se oporaviti.

### Prebacivanje između Omarchyja i macOS-a

Ugasite računalo, zatim držite tipku za uključivanje dok se ne pojave opcije pokretanja i odaberite jednu.

### Dobro je znati

- Na M1 i M2 MacBookovima budite računalo iz stanja spavanja otvaranjem poklopca ili pritiskom tipke za uključivanje.
- Nove instalacije počinju na edge [kanalu](47-updates.md#four-channels). Postoji stabilan kanal kao i na svakom drugom Omarchy računalu: prebacite se pod _Update > Channel_ u Omarchy izborniku.
- Hibernacija i Secure Boot nisu dostupni na Macovima s Apple Siliconom.
- Pitanja ili problemi: pitajte na [Discordu](https://discord.gg/tXFUdasqhY).

[README instalacijskog programa](https://github.com/omacom/omarchy-mac-installer#readme) pokriva kanale izdanja, ažuriranje instalacijskog programa i uklanjanje Omarchyja.

## Intel Macovi

U jednostavnom testu MacBook Pro iz 2019. dobio je 36 % bolje performanse samo instaliranjem Omarchyja.

![Isti testni paket završava za 396 sekundi na macOS-u i 253 sekunde na Omarchyju](images/macbook-omarchy.webp)

Na Intel Macu Omarchy mora biti **jedini** instalirani OS. Tijekom instalacije pogon se briše i macOS se više neće moći pokrenuti. macOS i dalje možete kasnije vratiti putem Internet Recoveryja ako želite.

### Instalacija na Intel Macu

Najprije pročitajte [Instalacija Omarchyja](02-getting-started.md) i pripremite USB stick s x86 ISO-om. Zatim slijede dva dijela specifična za Mac: dopuštanje Macu da se pokrene s USB-a i pokretanje sa sticka.

#### 1. Onemogućite Secure Boot

Appleov Secure Boot mora biti isključen da bi se pokrenuli i USB stick i sam Omarchy:

1. Isključite Mac.
2. Uključite ga i _odmah_ pritisnite i držite `Cmd + R` dok ne vidite da se pojavljuje zaslon za učitavanje.
3. Odaberite svog korisnika i unesite lozinku ako se to od vas zatraži.
4. Kad se nađete na zaslonu za oporavak, na traci izbornika odaberite _Utilities > Startup Security Utility_.
5. Unesite lozinku kad se od vas zatraži autentifikacija.
6. Među opcijama Secure Boota odaberite **No Security**.
7. Među opcijama External Boota odaberite **Allow booting from external or removable media**.

#### 2. Pokrenite instalaciju

1. Umetnite USB stick.
2. Ponovno pokrenite Mac i _odmah_ pritisnite i držite `Option` dok ne vidite zaslon s uređajima za pokretanje.
3. Odaberite narančasti uređaj EFI Boot.
4. Nastavite s [uobičajenom instalacijom](02-getting-started.md).

Instalacijski program prepoznaje Mac hardver i automatski primjenjuje potrebne ispravke:

- Broadcom Wi-Fi upravljačke programe i firmware.
- Upravljački program za FaceTime HD kameru na računalima s Broadcomom 1570. Njegov firmware preuzima se s Applea nakon što se Mac poveže na internet, budući da instalacijski program radi izvan mreže.
- SPI upravljački program za tipkovnicu na modelima MacBooka kojima je potreban i ispravku za NVMe suspendiranje za te iste modele.

### Koji Intel Macovi rade i koliko dobro

Što radi ovisi uglavnom o tome koji Appleov sigurnosni čip Mac ima.

| Mac | Model | Čip | Što očekivati |
| --- | --- | --- | --- |
| MacBook Pro 13-inčni (2011) | A1278 (MacBookPro8,1) | None | Postavlja se automatski |
| MacBook Pro 13-inčni (2016, dva Thunderbolt 3 priključka) | A1706 | T1 | Touch Bar i zvuk ne rade |
| MacBook Pro 13-inčni (2016, četiri Thunderbolt 3 priključka) | A1708 | T1 | Touch Bar i zvuk ne rade |
| MacBook Pro 15-inčni (2016) | A1707 | T1 | Touch Bar i zvuk ne rade |
| iMac (Retina 5K, 27-inčni, 2017) | A1419 | None | Pogledajte [dolje](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Postavlja se automatski |
| MacBook Pro 13-inčni (2018, četiri Thunderbolt 3 priključka) | A1989 | T2 | Postavlja se automatski |
| MacBook Pro 15-inčni (2018) | A1990 | T2 | Postavlja se automatski |
| MacBook Air (Retina, 13-inčni, 2018) | A1932 | T2 | Postavlja se automatski |
| Mac mini (2018) | A1998 | T2 | Postavlja se automatski |
| MacBook Pro 13-inčni (2019, dva Thunderbolt 3 priključka) | A2159 | T2 | Postavlja se automatski |
| MacBook Pro 13-inčni (2019, četiri Thunderbolt 3 priključka) | A2178 | T2 | Postavlja se automatski |
| MacBook Pro 15-inčni (2019) | A1990 | T2 | Postavlja se automatski |
| iMac (Retina 5K, 27-inčni, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Postavlja se automatski |
| MacBook Pro 13-inčni (2020, dva Thunderbolt 3 priključka) | A2265 | T2 | Postavlja se automatski |
| MacBook Pro 15-inčni (2020) | A1990 | T2 | Postavlja se automatski |

Čip T1 korišten je samo u modelima MacBook Pro prve generacije s Touch Barom, od kraja 2016. Čip T2 uslijedio je 2017. i trajao je do prelaska na Apple Silicon 2020.

Na modelima T2 instalacijski program automatski postavlja zakrpani `linux-t2` kernel, T2 konfiguraciju zvuka, Appleov Broadcom Wi-Fi/Bluetooth firmware i upravljanje ventilatorom putem `t2fanrd`. Touch Bar radi na ugrađenoj podršci kernela u stilu Boot Campa.

Zajednica stalno radi na preostalim nedostacima, pa ako vam neki od njih predstavlja problem, pridružite se #omarchy-on-other na [Discordu](https://discord.gg/tXFUdasqhY) i provjerite postoji li ažuran ispravak.

#### iMac Retina 5K (2017)

27-inčni iMac iz 2017. nema čip T2, pa ga instalacijski program postavlja kao i ostale Intel Macove. Ima sljedeće poznate probleme:

- Zaslon ne radi na svojoj izvornoj rezoluciji 5120×2880: panel čine dvije pločice, a standardni upravljački program pali samo jednu.
- Zvuk ne radi.
- Kontrola svjetline nema učinka.
- Spavanje zaglavi računalo, a oporavlja ga samo isključivanje i ponovno uključivanje napajanja.

Zakrpa zajednice za ovaj model ispravlja zaslon, zvuk i svjetlinu: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kamera

Dvije stvari koje treba znati o ugrađenoj kameri na Intel Macovima:

**Radi tek nakon što je Mac bio na mreži.** Firmware kamere preuzima se s Applea. Preuzimanje počinje pri pokretanju i ponavlja se svakih 15 minuta dok je problem u mreži; ako se Appleova datoteka promijenila, zaustavlja se i čeka ažuriranje Omarchyja. Ako se kamera ne pojavi:

| Naredba | Što radi |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Objašnjava zašto preuzimanje nije uspjelo |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Ponovno pokušava preuzimanje |

Ako je preuzimanje završilo, ali kamere i dalje nema, ponovno pokrenite računalo da biste učitali upravljački program.

**Zatvorite aplikacije kamere prije nego što hibernirate.** Upravljački program kamere zaglavi računalo ako je učitan kad Mac hibernira, pa ga Omarchy prvo uklanja, a ne može ga ukloniti dok neka aplikacija drži kameru otvorenu. U tom slučaju hibernacija se otkazuje obaviješću koja imenuje aplikaciju: zatvorite je i ponovno hibernirajte. To uključuje automatsko hiberniranje pri kritičnoj razini baterije i suspend-then-hibernate, koje se odbija prije suspendiranja. Uobičajeno suspendiranje odbija sam upravljački program dok je kamera otvorena, bez obavijesti.

## Dolazak s Omarchy Maca

Omarchy Mac, raniji Omarchy za Macove s Apple Siliconom, sada je dio Omarchyja za Apple Silicon i svaki Mac koji ga je pokretao je podržan. Vaša trenutna instalacija nastavlja raditi, a njezini sistemski paketi i dalje se ažuriraju, ali više ne dobiva Omarchy ažuriranja.

Nema roka i nema nadogradnje na licu mjesta: napravite sigurnosnu kopiju, uklonite staru instalaciju, instalirate svježe i vratite podatke. Koraci od 2 do 5 odvijaju se u macOS-u, pa otvorite ovu stranicu na telefonu prije ponovnog pokretanja.

1. **Napravite sigurnosnu kopiju iz Omarchyja, izvan Maca.** Uklanjanje stare instalacije briše je, a macOS ne može čitati Omarchy disk. Kopirajte svoju početnu mapu na vanjski pogon ili drugo računalo, uključujući SSH i GPG ključeve, profile preglednika i neobjavljen rad. Spremite popis paketa pomoću `pacman -Qqe > ~/packages.txt`. Napravite sigurnosnu kopiju i macOS-a, budući da i uklanjanje i instaliranje mijenjaju veličinu njegova diska.
2. **Pokrenite Mac u macOS-u.** Ugasite računalo, držite tipku za uključivanje dok se ne pojave opcije pokretanja i odaberite macOS.
3. **Instalirajte Omarchy Installer** kao što je prikazano u [Instalaciji](#installing).
4. **Uklonite staru instalaciju.** Otvorite Omarchy Installer i odaberite _Installation > Remove Omarchy_. On pokazuje što će izbrisati i vraća prostor macOS-u. Ako ne prepozna vašu instalaciju, zaustavlja se bez mijenjanja diska. Zatražite pomoć na [Discordu](https://discord.gg/tXFUdasqhY) umjesto da particije brišete ručno, što može izbrisati macOS.
5. **Instalirajte Omarchy za Apple Silicon** pomoću instalacijskog programa.
6. **Vratite svoje datoteke.** Vraćajte postavke dio po dio umjesto da kopirate cijeli `~/.config` preko novih zadanih postavki, budući da stare postavke mogu nadjačati nove.
