# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možete koristiti za _stvarni rad_ u _stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Odmah po instalaciji, bez ikakvog podešavanja s vaše strane:

- **Trenutačni Omarchy ISO šifrira vaš sustav i datoteke.** Koristi LUKS, standardno šifriranje diska za Linux. Vaša lozinka za disk štiti vaše datoteke ako izgubite računalo ili vam ga ukradu. Starije instalacije možda su postavljene bez šifriranja.
- **Vatrozid je uključen.** Sav dolazni promet blokiran je osim ono malo što kućnoj mreži treba. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosni popravci stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, distribucija je s neprekidnim izdanjima, pa je popravak za svaku ranjivost dostupan čim se zapakira. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možete promijeniti: vaše lozinke, kada ih stroj traži, kako predati stroj drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 ključem pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava disk pri pokretanju, a druga služi za prijavu i `sudo`. Postavljanje ih čini jednakima, a _Update > Password_ u izborniku Omarchy (`Super + Space`) mijenja obje zajedno, pa ostaju jednake. Traži trenutačnu lozinku za disk, zatim novu, mijenja lozinku diska i potom vašu lozinku za prijavu postavlja da joj odgovara.

- Na stroju bez šifriranja diska mijenja samo vašu lozinku za prijavu.
- Ako se promjena prekine, ponovno pokrenite _Update > Password_. Tražit će lozinku koja sada otključava disk, dovršiti promjenu i postaviti vašu lozinku za prijavu na nju.
- Za promjenu lozinke drugog šifriranog diska pokrenite `omarchy drive password` u terminalu.

## sudo bez lozinke

Ponekad želite da `sudo` prestane pitati, najčešće kada AI agent za vas obavlja dugotrajan sustavni posao. _Setup > Security > Passwordless Sudo_ to uključuje i ostaje uključeno, i nakon ponovnog pokretanja, dok ga ne isključite. Ikona upozorenja, crvena u većini tema, cijelo vrijeme sjedi pokraj ostalih pokazatelja u gornjoj traci. Kliknite je ili ponovno pokrenite naredbu da biste isključili sudo bez lozinke. Iz terminala to je `omarchy security passwordless sudo`.

Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije ponovnog pokušaja: pogreška ne znači da je sudo bez lozinke isključen.

Budite trezveni u vezi s ovim: dok je uključeno, sve što radi kao vaš korisnik može učiniti bilo što kao root bez pitanja. To je cijela poanta, a to je i cijeli rizik.

## Zaključavanje diska

Na računalu sa sigurnosnim čipom TPM 2.0, _Setup > Security > Disk Lock_ veže vaš šifrirani disk za ovo računalo. I dalje pri pokretanju upisujete istu lozinku za disk, ali ona radi samo zajedno s čipom, pa netko tko izvadi disk ili ga kopira ne može ga otvoriti samo lozinkom. Nova instalacija obično to sama uključuje kada računalo to podržava, ali ostavlja isključeno na šifriranom disku koji ste sami pripremili.

Uključivanje vam daje ključ za oporavak, osim ako ga disk već ima. Spremite ga u svoj upravitelj lozinki: otvara disk ako se čip ikada resetira ili zamijeni. Ponovno odaberite Disk Lock da biste ga isključili, što biste trebali učiniti prije premještanja diska na drugo računalo ili zamjene matične ploče. U terminalu `omarchy security tpm` čini isto.

## Prijava bez lozinke

Neki strojevi moraju se pokrenuti bez ikoga tko bi upisao lozinku za disk: udaljeni stroj, kućni poslužitelj ili onaj koji ste predali agentu. _Setup > Security > Passwordless Login_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se stroj podiže izravno na vašu radnu površinu. Buđenje iz spavanja također prestaje tražiti vašu lozinku. Ostaje uključeno, s ikonom upozorenja u gornjoj traci, dok ne kliknete tu ikonu ili ga ponovno ne pokrenete da biste ga isključili, čime se ključ uklanja s diska.

Dok je uključeno, šifriranje više ne štiti stroj od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam treba. (Za instalacije takvih strojeva bez nadzora pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH ključevi

Svako računalo s TPM-om, sigurnosnim čipom ugrađenim u većinu prijenosnih računala od 2016., može imati vlastiti SSH ključ, vezan za taj čip. Ništa tajno nikada se ne kopira između vaših računala, a gubitak prijenosnog računala znači uklanjanje jednog ključa. Pokrenite `omarchy security ssh key` da biste vidjeli javni ključ ovog računala. Prvi put ga stvara.

Ključ radi bez lozinke ili upita, a njegova je datoteka beskorisna na bilo kojem drugom stroju, pa se ne može kopirati i koristiti drugdje. Program koji na ovom računalu radi kao vi i dalje ga može koristiti dok radi. TPM ključevi su ECDSA, a ne Ed25519, što i GitHub i OpenSSH prihvaćaju.

Računalo bez TPM-a, poput Maca s Apple Siliconom, od Omarchyja ne dobiva ključ. Donesite vlastiti, s lozinkom.

Da biste ključ koristili između svojih računala, prijavite se s `gh auth login` da biste u SSH izborniku prikazali Publish i Revoke.

1. Odaberite _Setup > Security > SSH > Publish Key to GitHub_ na svakom računalu ili pokrenite `omarchy security ssh publish`. Stvara ključ ako ga još nema, kopira ga i otvara GitHubovu stranicu za njegovo dodavanje. Nazovite ga imenom računala, da biste ih mogli razlikovati. To je i ono što vam omogućuje `git push` putem SSH-a.
2. Na računalu na koje se želite prijaviti odaberite _Setup > Security > SSH > Allow Logins_ i odaberite preuzimanje svojih ključeva s GitHuba.
3. Kada dodate ili povučete računalo, odaberite _Setup > Security > SSH > Sync Keys from GitHub_ (ili pokrenite `omarchy security ssh sync`) na onima na koja se prijavljujete. Dodaje ključeve objavljene u međuvremenu i uklanja one koje ste izbrisali s GitHuba. Ključevi koje ste dodali ručno ostaju netaknuti. Svaki je račun vezan za svoj GitHub ID računa, pa ako netko drugi ikada preuzme vaše korisničko ime, sinkronizacija odbija pustiti njegove ključeve umjesto da ih pusti unutra. Nakon preimenovanja vlastitog računa sinkronizirajte novo ime.

Da biste povukli računalo ili isključili ono koje ste izgubili, odaberite _Setup > Security > SSH > Revoke Key on GitHub_ (ili pokrenite `omarchy security ssh revoke`). Otvara GitHubovu stranicu vaših ključeva i prikazuje otisak ovog računala, da biste mogli izbrisati pravi, a zatim sinkronizirajte kao u 3. koraku. Ako izbrišete zadnji ključ na svom GitHub računu, sinkronizacija odbija izvršiti se radije nego da vas zaključa van, pa ručno uklonite njegov redak `github:` iz `~/.ssh/authorized_keys`.

Ako svaki ključ na sinkroniziranom računu već ima lokalna SSH ograničenja, sinkronizacija bilježi njegov GitHub ID računa u komentaru `# omarchy-ssh-sync` u `~/.ssh/authorized_keys`. Uklonite taj komentar da biste prestali sinkronizirati, a zadržali svoje ograničene ključeve.

GitHub uklanja ključeve koji se s njim nisu koristili godinu dana. Računalo koje se ikada prijavljuje samo na vaša druga računala tako će otpasti, a sljedeća sinkronizacija uklonit će mu pristup.

## SSH agent

Na računalu s TPM-om Omarchy odmah po instalaciji pokreće SSH agenta: TPM agenta, koji drži ključ ovog računala. Ostali ključevi koje dodate s `ssh-add` idu na OpenSSH-ova vlastitog agenta iza njega, pa jedan agent poslužuje oboje, a lozinku ključa upisujete jednom po prijavi.

Ako ste prije postavili starijeg gcr agenta, Omarchy ga je ostavio na miru. Odaberite _Setup > Security > SSH > Switch to TPM_ da biste prešli, a zatim se odjavite i ponovno prijavite. Stvara ključ ovog računala, a ako `~/.ssh/config` šalje ssh na gcr, usmjerava taj redak na TPM agenta i čuva staru datoteku kao `~/.ssh/config.bak`. Pokrenite `ssh-add path/to/private-key` nakon svake prijave da biste otključali ključ koji je gcr otključavao iz vašeg prstena ključeva.

Ako koristite 1Password za SSH, njegov redak `IdentityAgent` u `~/.ssh/config` šalje ssh mimo ključa ovog računala, a `omarchy security ssh key` to i kaže. Uklonite taj redak da biste koristili TPM ključ ili zadržite oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje kako TPM agentu omogućiti da dosegne i ključeve 1Passworda.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušteno dolazno | Zašto |
| --- | --- |
| Port 53317 | Dijeljenje datoteka putem [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da se međusobno pronađu. Tamo također oglašava ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | Standardna dopuštenja UFW-a, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćaju se samo na adresi Docker mosta (172.17.0.1), vlastitom razrješivaču računala, iz privatnih raspona adresa koje Docker daje svojim spremnicima |

Još dvije stvari zaključane su za koje biste mogli očekivati da budu otvorene:

- **SSH je isključen** dok ga ne uključite putem _Setup > Security > SSH > Allow Logins_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara port 22 (s ograničenjem brzine protiv grubog forsiranja). _Stop Logins_ u istom izborniku ponovno ga isključuje.
- **Docker ne može slučajno otvoriti portove svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) kako vaši spremnici ne bi bili izloženi.

## Odakle dolazi vaš softver

Prema zadanim postavkama, Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM strojevima onih Arch Linux ARM-a) i svog vlastitog Omarchy Package Repository. Ugrađeni instalateri preglednika i uređivača također koriste te repozitorije. I dalje možete instalirati softver iz AUR-a pomoću _Install > AUR_.

Distribucijska infrastruktura Omarchyja (ISO-i, Omarchy paketi, Arch zrcalo) smještena je na Cloudflareovu CDN-u, iza njegove DDoS zaštite, što je čini dostupnom. Sve je potpisano, pogledajte [ključeve za potpisivanje](#signing-keys).

## Predaja stroja koji ste već koristili

Ako svoj stroj predajete nekom drugome, ne morate ga ponovno instalirati. Pokrenite _Remove > Factory Reset_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite lozinku za šifriranje diska ako se traži i ponovno pokrenite sustav.

To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i sustavne promjene koje ste napravili od instalacije i briše identitet stroja: mrežne veze, ključeve domaćina i sve. Ono što se ponovno podigne čarobnjak je za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, što također otključava disk ako je šifriran.

Tri stvari koje prvo treba znati:

- Radi vraćanjem osnovne [snimke](48-system-snapshots.md) koju instalater napravi, pa je dostupan samo na strojevima instaliranim s Omarchy ISO-a.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom disku briše vaše datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je tamo bilo. Ako su podaci bili osjetljivi, prije ponovne instalacije i predaje stroja upotrijebite postupak sigurnog brisanja proizvođača diska.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije resetiranja. Stroj koji je za Secure Boot premješten na systemd-boot vraća se na izvorni program za pokretanje, pa njegov sljedeći vlasnik Secure Boot postavlja od početka.

## Ključevi za potpisivanje

Svaki Omarchy ISO i paket potpisan je, pa možete provjeriti da je ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve potpise ISO-a i pakete Omarchy repozitorija je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i tako svaka buduća promjena ključa dolazi na vaš stroj.

Potpis za bilo koje izdanje ISO-a možete pronaći dodavanjem `.sig` njegovu URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot tjera vaše računalo da provjeri jesu li program za pokretanje (mali program koji pokreće Omarchy) i jezgra potpisani prije nego što ih pokrene, pa se ništa neovlašteno izmijenjeno ne može učitati pri pokretanju. Ne treba vam za svakodnevnu upotrebu, ali nekim igrama treba, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intelovih i AMD-ovih PC-ja te na UEFI ARM64 strojevima s TPM 2.0, ARM SMMU i potpisanom ARM64 jezgrom (`linux-omarchy-efi-signed`, poput podržanih Snapdragon prijenosnih računala). Nije dostupan na Macovima, Raspberry Piju, Steam Decku ni ARM strojevima bez TPM 2.0 ili upravljanja ključevima UEFI Secure Boota.

Najlakši način da ga postavite je _Setup > Security > Secure Boot_ u izborniku Omarchy (`Super + Space`), koji vas vodi kroz postavljanje i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku isto su to učinjeno ručno. Na MSI pločama provjerite i unaprijed postavljenu postavku firmvera u 4. koraku odjeljka [Uključivanje Secure Boota](#turn-on-secure-boot).

Nekoliko koraka odvija se u vašim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće izravno u njega.

### Prije nego što počnete

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjerite svako od ovoga:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u svojim UEFI postavkama.
- **Ažurno?** Pokrenite `omarchy update` i ponovno pokrenite sustav ako to zatraži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često nazvan Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje što uređaji mogu dosegnuti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li očistiti ključeve Secure Boota?** Vaše UEFI postavke moraju vam to dopustiti. Neka prijenosna računala, poput mnogih Razer Bladeova, ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Još uvijek na Limineu s MBR diskom?** Prije nego što Omarchy može prijeći na systemd-boot za Secure Boot, disk koji drži vašu EFI particiju sustava mora koristiti GPT. Prelazak se zaustavlja prije bilo kakvih promjena ako pronađe MBR (`dos`).
- **Koji program za pokretanje?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik umjesto koraka u nastavku, jer prvo premješta vaše računalo na systemd-boot, program za pokretanje koji Secure Boot treba. To zahtijeva dva ponovna pokretanja i ne može se poništiti. Premještanje briše vaše starije snimke, a Windows može ispasti iz izbornika za pokretanje, pa se prije početka pobrinite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows.

### Uključivanje Secure Boota

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako prijavi problem, riješite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili svojim ključevima upravljate s `sbctl`, preskočite na 3. korak. Ako se oslanjate na druge prilagođene ključeve Secure Boota, stanite ovdje i provjerite s onim tko upravlja tim ključevima. Njihova promjena može spriječiti pokretanje drugog operativnog sustava. U suprotnom, ponovno pokrenite sustav u svoje UEFI postavke s `systemctl reboot --firmware-setup` i slijedite korake za svoj firmver u nastavku da biste ušli u Setup Mode. Spremite konačne promjene i pokrenite Omarchy.

3. Natrag u Omarchyju, upišite ključeve Secure Boota:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14, ponovno pokrenite izravno u UEFI postavke s `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju neposredno nakon **Clear All Secure Boot Keys**, HP firmver može jednom obrisati novoupisane ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađite bez spremanja, upišite ih još jednom, a zatim u UEFI-ju omogućite **Secure Boot**. Na drugim modelima ponovno pokrenite normalno.

4. Većina računala nakon ovoga sama uključuje Secure Boot. Ako vaše ne, uključite ga u svojim UEFI postavkama. Na ASUS pločama postavite i **OS Type** na **Windows UEFI Mode**.

   Na MSI pločama, ako vaše UEFI postavke imaju opciju **Secure Boot Preset**, pobrinite se da je postavljena na **Maximum Security**, čak i ako se Secure Boot automatski uključio. Učinite to prije nastavka BitLockera ako ste ga obustavili. Unaprijed postavljena postavka **Hardware/OS Compatibility** može dopustiti komponente za pokretanje koje ne prolaze provjere potpisa.

5. Provjerite radi li. Svaki redak trebao bi reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva Secure Boota

Upotrijebite korake za svoj firmver da biste ušli u Setup Mode. Na drugim markama odaberite opciju koja briše **sve** ključeve Secure Boota. Odaberite **Restore Factory Keys** samo kada ti koraci to traže. Izbjegavajte **Reset All Keys** i **Reset BIOS Defaults**. Nazivi izbornika razlikuju se među modelima, pa provjerite priručnik svog računala ako ne možete pronaći opciju.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogućite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Na modelima s InsydeH2O izbornikom _Security_ (poput XPS 13 DX13260), postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ omogućite **Custom Mode** i postavite **Delete all Keys** na **YES**; prihvatite svaki potvrdni kôd prikazan pri ponovnom pokretanju. Pogledajte [Rješavanje problema](#troubleshooting). Ako zaslon nakon toga pri pokretanju ostane crn na stolnom računalu s grafičkom karticom, priključite monitor u matičnu ploču umjesto toga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdite pri ponovnom pokretanju. |
| **Framework** | _Security > Secure Boot > PK Options_: izbrišite samo **Platform Key (PK)**. Ostavite **Enforce Secure Boot** kako jest dok brišete PK. Izbjegavajte **Erase all Secure Boot Settings**, što na pogođenom firmveru može sakriti stanje Secure Boota od Linuxa. Ako ste već izbrisali ključeve, isključite **Enforce Secure Boot**, odaberite **Restore Secure Boot to Factory Settings**, zatim spremite i jednom pokrenite Omarchy. Vratite se u firmver da biste izbrisali PK i ostavite **Enforce Secure Boot** isključen dok Omarchy ne upiše svoje ključeve. Nakon upisivanja i ponovnog pokretanja, ponovno uključite **Enforce Secure Boot** u UEFI-ju ako Secure Boot ostane isključen. |

### Windows i BitLocker

BitLocker je Windowsovo šifriranje diska i može zahtijevati svoj ključ za oporavak kada se postavke pokretanja promijene. Pa ako uz to koristite i Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustavljanje je ovdje dovoljno. Instaliranje Omarchyja pokraj Windowsa drukčije je: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovom računalu. Zatim, prije mijenjanja bilo kakvih UEFI postavki, otvorite terminal kao administrator u Windowsu i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje svog računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključivanje Secure Boota

1. Ako koristite Windows s BitLockerom, [prvo ga obustavite](#windows-and-bitlocker).
2. Ponovno pokrenite sustav u svoje UEFI postavke s `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli upravljački su programi koje je vaše računalo samo izgradilo, a Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji navodi i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom inačicom, poput `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi zahtijevaju da `linux-omarchy` bude vaša jedina jezgra i da nije zadržan od ažuriranja. |
| TPM 2.0 nedostaje | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU nije dostupan | Uključite **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite sustav. |
| Pogreška `immutable` ključa tijekom upisivanja | Postojeći ključ firmvera možda blokira upisivanje. Ako postavljate s novim ključevima, slijedite [upute za svoj firmver](#clearing-secure-boot-keys) da biste ušli u Setup Mode. |
| Postavljanje vas stalno traži da očistite ključeve ili UEFI nudi samo **Audit Mode** | Na pogođenom Dell firmveru očistite sve ključeve Secure Boota i u UEFI-ju odaberite **Audit Mode**. Na XPS 13 DX13260 InsydeH2O firmveru (kartica _Security_) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ postavite **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** te prihvatite potvrdni kôd prikazan pri ponovnom pokretanju. Provedba Secure Boota ostaje isključena dok je firmver u Audit Modeu. Pokrenite Omarchy i otvorite _Setup > Security > Secure Boot_. Odaberite **Re-enroll Secure Boot keys** ako se ponudi, zatim potvrdite **Enable Secure Boot now?** i slijedite upute čarobnjaka za ponovno pokretanje. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama postavite i **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, poput `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokrenite `sudo omarchy boot secure status` i upotrijebite `sudo sbctl remove-file <path>` za svaku stazu navedenu u retku `sbctl tracking`. Ako pogreška navodi jezgru, ponovno je instalirajte s `sudo pacman -S linux-omarchy`. Ako navodi program za učitavanje, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Ne koristite `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | Prvo [isključite Secure Boot](#turn-off-secure-boot). |
