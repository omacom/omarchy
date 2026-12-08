# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operacijski sustav koji možeš koristiti za _stvarni posao_ u _stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne krize. Odmah nakon instalacije, bez ikakvog podešavanja s tvoje strane:

- **Trenutačni Omarchy ISO šifrira tvoj sustav i datoteke.** Koristi LUKS, standardno Linux šifriranje diska. Tvoja lozinka za disk štiti tvoje datoteke ako ti je računalo izgubljeno ili ukradeno. Starije instalacije možda su postavljene bez šifriranja.
- **Vatrozid je uključen.** Sav dolazni promet blokiran je osim ono malo što kućnoj mreži treba. Pogledaj [vatrozid](#the-firewall).
- **Sigurnosne zakrpe stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, rolling je distribucija, pa je zakrpa za bilo koju ranjivost dostupna čim je zapakirana. Pokreni `omarchy update` i imaš je.
- **Tvoj softver dolazi s kratkog popisa izvora.** Pogledaj [odakle dolazi tvoj softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možeš promijeniti: tvoje lozinke, kada ih računalo traži, kako predati računalo drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledaj [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava disk pri pokretanju, druga je za prijavu i `sudo`. Postavljanje ih čini jednakima, a _Update > Password_ u izborniku Omarchy (`Super + Space`) mijenja ih zajedno, pa ostaju jednake. Traži trenutačnu lozinku za disk, zatim novu, mijenja onu za disk, a zatim tvoju lozinku za prijavu postavlja da joj odgovara.

- Na računalu bez šifriranja diska mijenja samo tvoju lozinku za prijavu.
- Ako se promjena prekine, ponovno pokreni _Update > Password_. Traži lozinku koja sada otključava disk, dovršava promjenu i na nju postavlja tvoju lozinku za prijavu.
- Za promjenu lozinke drugog šifriranog diska pokreni `omarchy drive password` u terminalu.

## sudo bez lozinke

Ponekad želiš da `sudo` prestane pitati, najčešće kada AI agent za tebe dugo radi na sustavu. _Setup > Security > Passwordless Sudo_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **trajno**. Dok je pristup aktivan, pokraj ostalih indikatora u gornjoj traci pojavljuje se crvena ikona upozorenja. Klikni je ili ponovno pokreni naredbu da isključiš pristup. Možeš proslijediti i vlastiti broj minuta (od 1 do 1440) pomoću `omarchy security passwordless sudo 30` ili upotrijebiti `omarchy security passwordless sudo permanent`.

Vremenski ograničen pristup istječe automatski, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućiš.

Ažuriranje Omarchyja može vremenski ograničen pristup završiti ranije. A ako naredba prijavi pogrešku autorizacije ili čišćenja, riješi je prije ponovnog pokušaja: pogreška ne znači da je pristup bez lozinke isključen.

Kod ovoga budi bistre glave: dok je uključen, sve što radi kao tvoj korisnik može sve raditi kao root bez pitanja. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao lozinku za disk: udaljeno računalo, kućni poslužitelj ili ono koje si predao agentu. _Setup > Security > Passwordless Login_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće ravno na tvoju radnu površinu, za **sljedeće pokretanje**, **sljedeća 3 pokretanja** ili **uvijek**. Buđenje iz spavanja također prestaje tražiti tvoju lozinku. Ponovno ga pokreni da ga isključiš, što uklanja ključ s diska.

Dok je uključen, šifriranje više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključi ga samo onoliko koliko ti treba. (Za instalacije takvih računala bez nadzora pogledaj [instalacije bez nadzora](06-unattended-installs.md).)

## SSH agent

Ako tvoj SSH ključ ima pristupnu frazu, traži je svaki put kada radiš `ssh` ili `git push`. SSH agent za tebe drži otključani ključ, pa pristupnu frazu upisuješ jednom. Omarchy ga ne pokreće odmah nakon instalacije, ali uključivanje je u jednom koraku:

1. Odaberi _Setup > Security > SSH Agent_ u izborniku Omarchy.
2. Odjavi se i ponovno prijavi, kako bi svaka aplikacija znala za njega.

Prvi put kada upotrijebiš ključ s pristupnom frazom, dijaloški okvir traži je, s mogućnošću da je zapamti u tvom privjesku za ključeve kako te više ne bi pitao.

Da ga isključiš, odaberi _Remove > Services > SSH Agent_ i odjavi se pa ponovno prijavi.

Ako za svoje SSH ključeve koristiš 1Password, ovo ti ne treba. 1Password ima vlastitog agenta.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušten ulaz | Zašto |
| --- | --- |
| Port 53317 | Dijeljenje datoteka putem [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na tvojoj mreži da se međusobno pronađu. Tamo također objavljuje ime tvog računala. |
| Ping, DHCP i UPnP otkrivanje | Standardne UFW-ove dozvole, uključujući dobivanje adrese od tvog routera |
| DNS upiti iz Docker kontejnera | Prihvaćaju se samo na Docker bridge adresi (172.17.0.1), vlastitom resolveru računala, iz raspona privatnih adresa koje Docker daje svojim kontejnerima |

Još dvije stvari zaključane su, a možda bi očekivao da budu otvorene:

- **SSH je isključen** dok ga ne uključiš putem _Setup > Security > SSHD_, što autorizira tvoj SSH ključ, isključuje prijave lozinkom i tek tada otvara port 22 (ograničen brzinom protiv brute force napada).
- **Docker ne može slučajno otvoriti portove prema svijetu.** Omarchy koristi postavke [ufw-docker](https://github.com/chaifeng/ufw-docker) kako tvoji kontejneri ne bi bili izloženi.

## Odakle dolazi tvoj softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima onih od Arch Linux ARM) i vlastitog Omarchy Package Repository. Softver možeš instalirati iz AUR-a, ali osnovna instalacija to ne čini. Samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.

Infrastruktura za distribuciju Omarchyja (ISO-i, Omarchy paketi, Arch mirror) hostana je na Cloudflareovom CDN-u, iza njegove DDoS zaštite, što je drži dostupnom. Sve je potpisano, pogledaj [ključeve za potpisivanje](#signing-keys).

## Predavanje računala koje si već koristio

Ako svoje računalo predaješ nekome drugome, ne moraš ga ponovno instalirati. Pokreni _Remove > Factory Reset_ u izborniku Omarchy, upiši `reset` za potvrdu, unesi svoju lozinku za šifriranje diska ako te pita i ponovno pokreni računalo.

To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje si napravio od instalacije i briše identitet računala: mrežne veze, host ključeve i sve. Ono što se ponovno podigne čarobnjak je za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, koja također otključava disk ako je šifriran.

Tri stvari koje trebaš znati unaprijed:

- Radi tako da vraća osnovnu [snimku](48-system-snapshots.md) koju instalacijski program napravi, pa je dostupno samo na računalima instaliranima s Omarchy ISO-a.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom disku briše tvoje datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je tamo bilo. Ako su podaci bili osjetljivi, prije ponovne instalacije i predaje računala upotrijebi postupak sigurnog brisanja proizvođača diska.
- Ako si uključio Secure Boot, [isključi ga](#turn-off-secure-boot) prije vraćanja. Računalo koje je za Secure Boot premješteno na systemd-boot vraća se na svoj izvorni bootloader, pa njegov sljedeći vlasnik Secure Boot postavlja od početka.

## Ključevi za potpisivanje

Svaki Omarchy ISO i paket potpisan je, pa možeš provjeriti da je ono što si preuzeo ono što je Omarchy objavio. Javni ključ za sve potpise ISO-a i pakete Omarchy repozitorija je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjeri na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i način je na koji svaka buduća promjena ključa stiže na tvoje računalo.

Potpis za bilo koje ISO izdanje možeš pronaći dodavanjem `.sig` njegovu URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot navodi tvoje računalo da provjeri jesu li bootloader (mali program koji pokreće Omarchy) i kernel potpisani prije nego što ih pokrene, pa se pri pokretanju ne može učitati ništa neovlašteno izmijenjeno. Ne treba ti za svakodnevnu upotrebu, ali nekim igrama treba, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD PC-ja i na UEFI ARM64 računalima s TPM 2.0, ARM SMMU i potpisanim ARM64 kernelom (`linux-omarchy-efi-signed`, poput podržanih Snapdragon prijenosnih računala). Nije dostupan na Macovima, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ni na ARM računalima bez TPM 2.0 ili upravljanja ključevima UEFI Secure Boota. ZBook treba zaobilazno rješenje za spavanje koje je u sukobu sa Secure Bootom.

Najlakši način da ga postaviš je _Setup > Security > Secure Boot_ u izborniku Omarchy (`Super + Space`), što te vodi kroz sve dolje i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku ista su stvar napravljena ručno.

Nekoliko koraka događa se u tvojim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće ravno u njega.

### Prije nego što počneš

Znaj čega se odričeš:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjeri svaku od ovih stvari:

- **Windows s BitLockerom?** [Obustavi BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u svojim UEFI postavkama.
- **Ažurno?** Pokreni `omarchy update` i ponovno pokreni računalo ako te to traži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključi **TPM 2.0**, sigurnosni čip u tvom računalu (često nazvan Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje što uređaji mogu dohvatiti u memoriji (Intel VT-d ili AMD-Vi).
- **Možeš li obrisati ključeve Secure Boota?** Tvoje UEFI postavke moraju ti to dopustiti. Neka prijenosna računala, poput mnogih Razer Bladea, to ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Još si na Limineu s MBR diskom?** Prije nego što se Omarchy može prebaciti na systemd-boot za Secure Boot, disk na kojem je tvoja EFI sistemska particija mora koristiti GPT. Prebacivanje se zaustavlja prije bilo kakvih promjena ako pronađe MBR (`dos`).
- **Koji bootloader?** Pokreni `omarchy boot backend`. Ako kaže `limine`, moraš koristiti izbornik, a ne korake u nastavku, jer prvo premješta tvoje računalo na systemd-boot, bootloader koji Secure Boot treba. To zahtijeva dva ponovna pokretanja i ne može se poništiti. Premještanje briše tvoje starije snimke, a Windows može ispasti iz izbornika za pokretanje, pa se prije početka pobrini da vlastiti izbornik za pokretanje tvog računala može pokrenuti Windows.

### Uključi Secure Boot

1. Provjeri je li tvoje računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spreman si. Ako prijavi problem, riješi ga (pogledaj [Rješavanje problema](#troubleshooting)) i ponovno pokreni provjeru.

2. Ako si već postavio Omarchy Secure Boot i zadržao njegove ključeve ili svojim ključevima upravljaš pomoću `sbctl`, preskoči na korak 3. Ako se oslanjaš na druge prilagođene ključeve Secure Boota, stani ovdje i provjeri s onim tko tim ključevima upravlja. Njihovo brisanje može spriječiti pokretanje drugog operacijskog sustava. U suprotnom se ponovno pokreni u svoje UEFI postavke pomoću `systemctl reboot --firmware-setup`, obriši sve ključeve Secure Boota kako je prikazano u tablici u nastavku, zatim spremi i izađi.

3. Natrag u Omarchyju, upiši ključeve Secure Boota:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 ponovno se pokreni ravno u UEFI postavke pomoću `systemctl reboot --firmware-setup` i postavi **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju odmah nakon **Clear All Secure Boot Keys** HP firmver može jednom obrisati novoupisane ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađi bez spremanja, upiši ih još jednom, zatim omogući **Secure Boot** u UEFI-ju. Na drugim modelima ponovno pokreni normalno.

4. Većina računala nakon ovoga sama uključi Secure Boot. Ako tvoje to ne učini, uključi ga u svojim UEFI postavkama. Na ASUS pločama također postavi **OS Type** na **Windows UEFI Mode**.

5. Provjeri radi li. Svaki redak trebao bi reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako si obustavio BitLocker, pokreni Windows i [ponovno ga uključi](#windows-and-bitlocker).

### Brisanje ključeva Secure Boota

Odaberi opciju koja briše **sve** ključeve. Nemoj odabrati **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Nazivi izbornika razlikuju se među modelima, pa provjeri priručnik svog računala ako je ne možeš pronaći.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogući **Custom Mode**, zatim **Delete All Keys**. Ostavi Custom Mode uključen. Ako zaslon nakon toga pri pokretanju na stolnom računalu s grafičkom karticom ostane crn, monitor priključi u matičnu ploču. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavi **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavi **Secure Boot Mode** na **Custom**, isključi **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavi **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovori ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavi **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdi pri ponovnom pokretanju. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavi **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je Windowsovo šifriranje diska i može zahtijevati svoj ključ za oporavak kada se postavljanje pokretanja promijeni. Pa ako uz to koristiš Windows s BitLockerom, obustavi ga dok postavljaš Secure Boot. (Obustavljanje je ovdje dovoljno. Instaliranje Omarchyja pokraj Windowsa drukčije je: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremi svoj 48-znamenkasti ključ za oporavak negdje drugdje, ne na ovo računalo. Zatim, prije mijenjanja bilo kakvih UEFI postavki, otvori terminal kao administrator u Windowsu i pokreni:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budeš spreman ponovno uključiti BitLocker, pokreni Windows iz vlastitog izbornika za pokretanje svog računala i pokreni ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključi Secure Boot

1. Ako koristiš Windows s BitLockerom, [prvo ga obustavi](#windows-and-bitlocker).
2. Ponovno se pokreni u svoje UEFI postavke pomoću `systemctl reboot --firmware-setup` i postavi **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokreni:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako si obustavio BitLocker, pokreni Windows i [ponovno ga uključi](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli upravljački su programi koje je tvoje računalo samo izgradilo, a Secure Boot takve ne može učitati. Ukloni paket `-dkms` koji navede i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijeni Omarchyjevom potpisanom verzijom, poput `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokreni `omarchy install gaming xbox-controllers`. Potpisani upravljački programi trebaju da `linux-omarchy` bude tvoj jedini kernel i da nije zadržan od ažuriranja. |
| Nedostaje TPM 2.0 | Uključi **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberi **SHA-256**. |
| IOMMU nije dostupan | Uključi **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokreni `sudo omarchy boot rebuild` i ponovno pokreni računalo. |
| Pogreška `immutable` ključa tijekom upisivanja | Tvoj firmver možda je obrisao samo jedan ključ. Ako postavljaš s novim ključevima, upotrijebi opciju koja briše **sve** ključeve Secure Boota. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključi **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama također postavi **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, poput `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokreni `sudo omarchy boot secure status` i upotrijebi `sudo sbctl remove-file <path>` za svaku putanju navedenu u retku `sbctl tracking`. Ako pogreška navodi kernel, ponovno ga instaliraj pomoću `sudo pacman -S linux-omarchy`. Ako navodi loader, pokreni `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokreni `sudo omarchy boot rebuild`. Nemoj koristiti `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | Prvo [isključi Secure Boot](#turn-off-secure-boot). |
