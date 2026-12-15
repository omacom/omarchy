# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možete koristiti za _pravi posao_ u _pravom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne krize. Odmah po instalaciji, bez ikakvog postavljanja s vaše strane:

- **Trenutačni Omarchy ISO šifrira vaš sustav i datoteke.** Koristi LUKS, standardnu Linuxovu enkripciju diska. Lozinka za vaš disk štiti vaše datoteke ako izgubite računalo ili vam ga ukradu. Starije instalacije možda su postavljene bez enkripcije.
- **Vatrozid je uključen.** Sav dolazni promet je blokiran, osim ono malo što kućnoj mreži treba. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosne ispravke stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, distribucija je s neprekidnim izdanjima, pa je ispravak za bilo koju ranjivost dostupan čim je zapakiran. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možete promijeniti: vaše lozinke, kada ih računalo traži, kako predati računalo drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava disk pri pokretanju, a druga služi za prijavu i `sudo`. Postavljanje ih čini jednakima, a _Update > Password_ u Omarchy izborniku (`Super + Space`) mijenja obje zajedno, pa ostaju jednake. Traži trenutačnu lozinku za disk, zatim novu, mijenja lozinku diska, a zatim postavlja vašu lozinku za prijavu da se podudara.

- Na računalu bez enkripcije diska mijenja samo vašu lozinku za prijavu.
- Ako se promjena prekine, ponovno pokrenite _Update > Password_. Tražit će lozinku koja sada otključava disk, dovršiti promjenu i na nju postaviti vašu lozinku za prijavu.
- Za promjenu lozinke drugog šifriranog diska pokrenite `omarchy drive password` u terminalu.

## sudo bez lozinke

Ponekad želite da `sudo` prestane tražiti lozinku, najčešće kada AI agent za vas obavlja dugotrajan sustavski posao. _Setup > Security > Passwordless Sudo_ pita koliko dugo dopustiti pristup: **15 minutes**, **1 Hour**, **1 Day** ili **Permanently**. Dok je pristup aktivan, uz ostale pokazatelje u gornjoj traci pojavljuje se crvena ikona upozorenja. Kliknite je ili ponovno pokrenite naredbu da biste isključili pristup. Možete i proslijediti vlastiti broj minuta (od 1 do 1440) s `omarchy security passwordless sudo 30` ili upotrijebiti `omarchy security passwordless sudo permanent`.

Vremenski ograničen pristup automatski istječe, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućite.

Omarchy ažuriranje može ranije završiti vremenski ograničen pristup. A ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije ponovnog pokušaja: pogreška ne znači da je pristup bez lozinke isključen.

Budite trezveni oko ovoga: dok je uključeno, sve što se izvodi kao vaš korisnik može bilo što činiti kao root bez pitanja. U tome je cijela poanta, a u tome je i cijeli rizik.

## Prijava bez lozinke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao lozinku za disk: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Setup > Security > Passwordless Login_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće ravno na vašu radnu površinu, za **Next boot**, **Next 3 boots** ili **Always**. Buđenje iz mirovanja također prestaje tražiti vašu lozinku. Ponovno ga pokrenite da biste ga isključili, čime se ključ uklanja s diska.

Dok je uključeno, enkripcija više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko koliko vam treba. (Za instalacije takvih računala bez nadzora pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH ključevi

Svako računalo s TPM-om, sigurnosnim čipom ugrađenim u većinu prijenosnih računala od 2016., može imati vlastiti SSH ključ, vezan uz taj čip. Ništa tajno nikada se ne kopira između vaših računala, a gubitak prijenosnog računala znači uklanjanje jednog ključa. Pokrenite `omarchy security ssh key` da biste vidjeli javni ključ ovog računala. Prvi put ga stvara.

Ključ radi bez lozinke ili upita, a njegova je datoteka beskorisna na bilo kojem drugom računalu, pa se ne može kopirati i koristiti drugdje. Program koji se na ovom računalu izvodi kao vi i dalje ga može koristiti dok radi. TPM ključevi su ECDSA, a ne Ed25519, što i GitHub i OpenSSH prihvaćaju.

Računalo bez TPM-a, poput Apple Silicon Maca, od Omarchyja ne dobiva ključ. Donesite vlastiti, s lozinkom.

Da biste ključ koristili između svojih računala, prijavite se s `gh auth login` da biste u SSH izborniku prikazali Publish i Revoke.

1. Odaberite _Setup > Security > SSH > Publish SSH Key to GitHub_ na svakom računalu ili pokrenite `omarchy security ssh publish`. Stvara ključ ako ga još nema, kopira ga i otvara GitHubovu stranicu za njegovo dodavanje. Naslovite ga imenom računala da biste ih mogli razlikovati. To vam također omogućuje `git push` putem SSH-a.
2. Na računalu na koje se želite prijaviti odaberite _Setup > Security > SSH > Allow SSH Logins_ i odlučite preuzeti svoje ključeve s GitHuba.
3. Kada dodate ili umirovite računalo, odaberite _Setup > Security > SSH > Sync SSH Keys from GitHub_ (ili pokrenite `omarchy security ssh sync`) na onima na koja se prijavljujete. Dodaje ključeve objavljene od tada i uklanja one koje ste izbrisali s GitHuba. Ključevi koje ste dodali ručno ostaju netaknuti. Svaki je račun prikvačen za svoj GitHub ID računa, pa ako netko drugi ikada preuzme vaše korisničko ime, sinkronizacija odbija pustiti njegove ključeve, umjesto da ih propusti. Nakon preimenovanja vlastitog računa sinkronizirajte novo ime.

Da biste umirovili računalo ili odsjekli izgubljeno, odaberite _Setup > Security > SSH > Revoke SSH Key on GitHub_ (ili pokrenite `omarchy security ssh revoke`). Otvara GitHubovu stranicu vaših ključeva i prikazuje otisak ovog računala, pa možete izbrisati pravi, a zatim sinkronizirati kao u 3. koraku. Ako izbrišete posljednji ključ na svom GitHub računu, sinkronizacija odbija da vas ne bi zaključala, pa ručno uklonite njegov redak `github:` iz `~/.ssh/authorized_keys`.

Ako svaki ključ na sinkroniziranom računu već ima lokalna SSH ograničenja, sinkronizacija bilježi njegov GitHub ID računa u komentaru `# omarchy-ssh-sync` u `~/.ssh/authorized_keys`. Uklonite taj komentar da biste zaustavili sinkronizaciju, a zadržali svoje ograničene ključeve.

GitHub uklanja ključeve koji se s njim nisu koristili godinu dana. Računalo koje se ikada prijavljuje samo na vaša druga računala tako će otpasti, a sljedeća sinkronizacija uklanja mu pristup.

## SSH agent

Na računalu s TPM-om Omarchy odmah po instalaciji pokreće SSH agenta: TPM agenta, koji drži ključ ovog računala. Ostali ključevi koje dodate s `ssh-add` idu dalje na OpenSSH-ov vlastiti agent iza njega, pa jedan agent poslužuje oboje, a lozinku ključa upisujete jednom po prijavi.

Ako ste prije postavili starijeg gcr agenta, Omarchy ga je ostavio na miru. Odaberite _Setup > Security > SSH > Switch SSH to TPM_ da biste prešli, a zatim se odjavite i ponovno prijavite. Stvara ključ ovog računala, a ako `~/.ssh/config` šalje ssh na gcr, taj redak usmjerava na TPM agenta i čuva staru datoteku kao `~/.ssh/config.bak`. Pokrenite `ssh-add path/to/private-key` nakon svake prijave da biste otključali ključ koji je gcr otključavao iz vašeg privjeska za ključeve.

Ako za SSH koristite 1Password, njegov redak `IdentityAgent` u `~/.ssh/config` šalje ssh mimo ključa ovog računala, a `omarchy security ssh key` to i kaže. Uklonite taj redak da biste koristili TPM ključ ili zadržite oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje kako TPM agentu dopustiti da dosegne i 1Passwordove ključeve.

## Vatrozid

Vatrozid je uključen prema zadanim postavkama i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušten ulaz | Zašto |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dijeljenje datoteka |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da se međusobno pronađu. Tamo također objavljuje ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | UFW-ove standardne dozvole, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćaju se samo na adresi Docker mosta (172.17.0.1), vlastitom razrješivaču računala, iz privatnih raspona adresa koje Docker daje svojim spremnicima |

Još su dvije stvari zaključane za koje biste možda očekivali da budu otvorene:

- **SSH je isključen** dok ga ne uključite putem _Setup > Security > SSH > Allow SSH Logins_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek zatim otvara port 22 (ograničene brzine protiv grube sile). _Stop SSH Logins_ u istom izborniku ponovno ga isključuje.
- **Docker ne može slučajno otvoriti portove prema svijetu.** Omarchy koristi postavljanje [ufw-docker](https://github.com/chaifeng/ufw-docker) kako vaši spremnici ne bi bili izloženi.

## Odakle dolazi vaš softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima iz repozitorija Arch Linux ARM) i vlastitog Omarchy repozitorija paketa. Softver možete instalirati iz AUR-a, ali osnovna instalacija to ne čini. Samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.

Omarchyjeva distribucijska infrastruktura (ISO-i, Omarchy paketi, Arch ogledalo) smještena je na Cloudflareovom CDN-u, iza njegove DDoS zaštite, što je drži dostupnom. Sve je potpisano, pogledajte [potpisne ključeve](#signing-keys).

## Predaja računala koje ste već koristili

Ako svoje računalo predajete nekom drugom, ne morate ga ponovno instalirati. Pokrenite _Remove > Factory Reset_ u Omarchy izborniku, upišite `reset` za potvrdu, unesite lozinku za enkripciju diska ako se traži i ponovno pokrenite računalo.

Time se briše svaki korisnički račun i sve u `/home`, odbacuju svi paketi i promjene sustava koje ste napravili od instalacije i čisti identitet računala: mrežne veze, ključevi glavnog računala i sve. Ono što se vrati je čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, koja također otključava disk ako je šifriran.

Tri stvari koje treba znati unaprijed:

- Radi vraćanjem osnovne [snimke](48-system-snapshots.md) koju instalacijski program snima, pa je dostupan samo na računalima instaliranim s Omarchy ISO-a.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom disku briše vaše datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je bilo ondje. Ako su podaci bili osjetljivi, prije ponovne instalacije i predaje računala upotrijebite postupak sigurnog brisanja proizvođača diska.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije vraćanja. Računalo koje je za Secure Boot prebačeno na systemd-boot vraća se na izvorni bootloader, pa njegov sljedeći vlasnik postavlja Secure Boot od početka.

## Potpisni ključevi

Svaki Omarchy ISO i paket je potpisan, pa možete provjeriti da je ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve potpise ISO-a i pakete Omarchy repozitorija je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i tako svaka buduća promjena ključa stiže na vaše računalo.

Potpis za bilo koje ISO izdanje možete pronaći dodavanjem `.sig` na njegov URL, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da vaše računalo provjeri jesu li bootloader (mali program koji pokreće Omarchy) i jezgra potpisani prije nego što ih pokrene, pa se ništa neovlašteno izmijenjeno ne može učitati pri pokretanju. Ne treba vam za svakodnevnu upotrebu, ali nekim igrama treba, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD PC-ja i na UEFI ARM64 računalima s TPM 2.0, ARM SMMU i potpisanom ARM64 jezgrom (`linux-omarchy-efi-signed`, poput podržanih Snapdragon prijenosnih računala). Nije dostupan na Macovima, Raspberry Piju, Steam Decku, HP ZBook Ultra G3a 16 ni ARM računalima bez TPM 2.0 ili upravljanja ključevima UEFI Secure Boota. ZBook treba zaobilazno rješenje za mirovanje koje je u sukobu sa Secure Bootom.

Najlakši način za postavljanje je _Setup > Security > Secure Boot_ u Omarchy izborniku (`Super + Space`), koji vas vodi kroz sve dolje navedeno i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku ista su stvar učinjena ručno.

Nekoliko koraka događa se u vašim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće ravno u njega.

### Prije nego što počnete

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjerite svako od ovoga:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u svojim UEFI postavkama.
- **Ažurno?** Pokrenite `omarchy update` i ponovno pokrenite računalo ako to zatraži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često nazivan Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje što uređaji mogu dosegnuti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li očistiti ključeve za Secure Boot?** Vaše UEFI postavke to moraju dopustiti. Neka prijenosna računala, poput mnogih Razer Bladeova, to ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Još uvijek na Limineu s MBR diskom?** Prije nego što Omarchy može prijeći na systemd-boot za Secure Boot, disk koji nosi vašu EFI sustavsku particiju mora koristiti GPT. Prebacivanje se zaustavlja prije bilo kakvih promjena ako pronađe MBR (`dos`).
- **Koji bootloader?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik, a ne korake u nastavku, jer prvo premješta vaše računalo na systemd-boot, bootloader koji Secure Boot treba. Za to su potrebna dva ponovna pokretanja i ne može se poništiti. Premještanje briše vaše starije snimke, a Windows može otpasti s izbornika za pokretanje, pa se prije početka uvjerite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows.

### Uključivanje Secure Boota

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako prijavi problem, ispravite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili svojim ključevima upravljate s `sbctl`, preskočite na 3. korak. Ako se oslanjate na druge prilagođene ključeve za Secure Boot, ovdje stanite i provjerite s onim tko tim ključevima upravlja. Njihovo brisanje može spriječiti pokretanje drugog operativnog sustava. U suprotnom se ponovno pokrenite u UEFI postavke s `systemctl reboot --firmware-setup`, očistite sve ključeve za Secure Boot kako je prikazano u tablici u nastavku, zatim spremite i izađite.

3. Natrag u Omarchyju upišite ključeve za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 ponovno se pokrenite ravno u UEFI postavke s `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju neposredno nakon **Clear All Secure Boot Keys** HP-ov firmver može jednom obrisati novoupisane ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađite bez spremanja, još jednom upišite ključeve, zatim u UEFI-ju omogućite **Secure Boot**. Na drugim modelima ponovno pokrenite normalno.

4. Većina računala nakon ovoga sama uključi Secure Boot. Ako vaše to ne učini, uključite ga u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**.

5. Provjerite radi li. Svaki redak treba reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva za Secure Boot

Odaberite opciju koja briše **sve** ključeve. Nemojte odabrati **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Imena izbornika razlikuju se među modelima, pa provjerite priručnik svog računala ako je ne možete pronaći.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogućite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Ako zaslon nakon toga pri pokretanju na stolnom računalu s grafičkom karticom ostane crn, priključite monitor u matičnu ploču. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdite pri ponovnom pokretanju. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je Windowsova enkripcija diska i može zatražiti svoj ključ za oporavak kada se promijeni postavljanje pokretanja. Pa ako uz to koristite Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustava je ovdje dovoljna. Instaliranje Omarchyja uz Windows je drugačije: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovo računalo. Zatim, prije mijenjanja bilo kakvih UEFI postavki, otvorite terminal kao administrator u Windowsu i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje vašeg računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključivanje Secure Boota

1. Ako koristite Windows s BitLockerom, [prvo ga obustavite](#windows-and-bitlocker).
2. Ponovno se pokrenite u UEFI postavke s `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli su upravljački programi koje je vaše računalo samo izgradilo, a Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji imenuje i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom inačicom, poput `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi trebaju da `linux-omarchy` bude vaša jedina jezgra i da nije zadržan od ažuriranja. |
| TPM 2.0 nedostaje | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU je nedostupan | Uključite **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite računalo. |
| Pogreška `immutable` ključa tijekom upisivanja | Vaš je firmver možda očistio samo jedan ključ. Ako postavljate s novim ključevima, upotrijebite opciju koja briše **sve** ključeve za Secure Boot. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, poput `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokrenite `sudo omarchy boot secure status` i upotrijebite `sudo sbctl remove-file <path>` za svaku stazu navedenu u retku `sbctl tracking`. Ako pogreška imenuje jezgru, ponovno je instalirajte s `sudo pacman -S linux-omarchy`. Ako imenuje učitavač, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Nemojte koristiti `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | [Prvo isključite Secure Boot](#turn-off-secure-boot). |
