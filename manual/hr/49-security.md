# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možete koristiti za _Stvarni posao_ u _Stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Izravno iz kutije, bez ičega što morate postaviti:

- **Trenutačni Omarchy ISO šifrira vaš sustav i datoteke.** Koristi LUKS, standardnu Linux enkripciju diska. Lozinka vašeg diska štiti vaše datoteke ako se računalo izgubi ili bude ukradeno. Starije instalacije možda su postavljene bez šifriranja.
- **Vatrozid je uključen.** Sav dolazni promet je blokiran osim onog malog dijela koji kućna mreža treba. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosne ispravke stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, distribucija je s kontinuiranim izdavanjem, pa je ispravak za bilo koju ranjivost dostupan čim je zapakiran. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možete promijeniti: vaše lozinke, kada ih računalo traži, kako predati računalo drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava disk pri pokretanju, a druga služi za prijavu i `sudo`. Postavljanje ih čini istima, a _Update > Password_ u Omarchy izborniku (`Super + Space`) mijenja ih obje zajedno, pa ostaju iste. Traži trenutačnu lozinku diska, zatim novu, mijenja lozinku diska, a zatim vašu lozinku za prijavu postavlja da joj odgovara.

- Na računalu bez šifriranja diska mijenja samo vašu lozinku za prijavu.
- Ako se promjena prekine, ponovno pokrenite _Update > Password_. Traži lozinku koja sada otključava disk, dovršava promjenu i vašu lozinku za prijavu postavlja na nju.
- Za promjenu lozinke drugog šifriranog diska pokrenite `omarchy drive password` u terminalu.

## sudo bez lozinke

Ponekad želite da vas `sudo` prestane pitati, najčešće kada AI agent za vas obavlja dugotrajan sustavski posao. _Setup > Security > Passwordless Sudo_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **Trajno**. Crvena ikona upozorenja pojavljuje se uz ostale pokazatelje u gornjoj traci dok je pristup aktivan. Kliknite je ili ponovno pokrenite naredbu da biste isključili pristup. Možete proslijediti i vlastiti broj minuta (od 1 do 1440) s `omarchy sudo passwordless 30` ili upotrijebiti `omarchy sudo passwordless permanent`.

Vremenski ograničen pristup automatski istječe, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućite.

Omarchy ažuriranje može vremenski ograničen pristup završiti ranije. A ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije ponovnog pokušaja: pogreška ne znači da je pristup bez lozinke isključen.

Budite potpuno svjesni ovoga: dok je uključeno, sve što se izvodi kao vaš korisnik može kao root učiniti bilo što, a da ga se ne pita. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neka računala moraju se pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Setup > Security > Passwordless Login_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće izravno na vašu radnu površinu, za **Sljedeće pokretanje**, **Sljedeća 3 pokretanja** ili **Uvijek**. Buđenje iz spavanja također vas prestaje pitati za lozinku. Ponovno ga pokrenite da biste ga isključili, što uklanja ključ s diska.

Dok je uključeno, šifriranje više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko koliko vam je potrebno. (Za instalacije takvih računala bez ruku pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH agent

Ako vaša SSH ključ ima pristupnu frazu, traži se od vas svaki put kada radite `ssh` ili `git push`. SSH agent drži otključani ključ za vas, pa pristupnu frazu upisujete jednom. Omarchy ga ne pokreće izravno iz kutije, ali ga je moguće uključiti u jednom koraku:

1. Odaberite _Setup > Security > SSH Agent_ u Omarchy izborniku.
2. Odjavite se i ponovno prijavite, pa svaka aplikacija zna za njega.

Prvi put kada upotrijebite ključ s pristupnom frazom, dijaloški okvir traži je od vas, s mogućnošću da je zapamti u vašem prstenu ključeva pa vas se više ne pita.

Da biste ga isključili, odaberite _Remove > Services > SSH Agent_ i odjavite se pa se ponovno prijavite.

Ako za svoje SSH ključeve koristite 1Password, ovo vam ne treba. 1Password ima vlastitog agenta.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušteno ulazno | Zašto |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dijeljenje datoteka |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da se međusobno pronađu. Tamo također objavljuje ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | Standardne UFW dozvole, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćaju se samo na adresi Docker mosta (172.17.0.1), vlastitom razrješivaču računala, iz privatnih raspona adresa koje Docker daje svojim spremnicima |

Još dvije stvari su zaključane za koje biste mogli očekivati da budu otvorene:

- **SSH je isključen** dok ga ne uključite putem _Setup > Security > SSHD_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek zatim otvara port 22 (s ograničenjem brzine protiv grubog nasilja).
- **Docker ne može slučajno otvoriti portove svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) kako bi spriječio izlaganje vaših spremnika.

## Odakle dolazi vaš softver

Prema zadanim postavkama, Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (Arch Linux ARM na ARM računalima) i svog vlastitog Omarchy Package Repository. Softver možete instalirati iz AUR, ali osnovna instalacija to ne čini. Samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR.

Omarchyjeva distribucijska infrastruktura (ISO-i, Omarchy paketi, Arch zrcalo) hostirana je na Cloudflare CDN-u, iza njegove DDoS zaštite, što je drži dostupnom. Sve je potpisano, pogledajte [ključeve za potpisivanje](#signing-keys).

## Predaja računala koje ste već koristili

Ako svoje računalo predajete nekome drugome, ne morate ga ponovno instalirati. Pokrenite _Remove > Factory Reset_ u Omarchy izborniku, upišite `reset` za potvrdu, unesite lozinku za šifriranje diska ako se traži i ponovno pokrenite računalo.

To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije i briše identitet računala: mrežne veze, host ključeve i sve. Ono što se ponovno pojavi je čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, koja također otključava disk ako je šifriran.

Tri stvari koje prvo trebate znati:

- Djeluje tako da vraća osnovnu [snimku](48-system-snapshots.md) koju instalacijski program napravi, pa je dostupno samo na računalima instaliranim s Omarchy ISO-a.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom disku briše vaše datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je tamo bilo. Ako su podaci bili osjetljivi, upotrijebite postupak sigurnog brisanja proizvođača diska prije ponovne instalacije i predaje računala.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije vraćanja. Računalo koje je premješteno na systemd-boot za Secure Boot vraća se na svoj izvorni bootloader, pa njegov sljedeći vlasnik postavlja Secure Boot od početka.

## Ključevi za potpisivanje

Svaki Omarchy ISO i paket je potpisan, pa možete provjeriti da je ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve ISO potpise i pakete Omarchy repozitorija je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i način je na koji svaka buduća promjena ključa dopire do vašeg računala.

Potpis za bilo koje ISO izdanje možete pronaći dodavanjem `.sig` njegovom URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da vaše računalo prije pokretanja provjeri jesu li bootloader (mali program koji pokreće Omarchy) i kernel potpisani, pa se pri pokretanju ne može učitati ništa neovlašteno izmijenjeno. Ne trebate ga za svakodnevnu uporabu, ali neke igre trebaju, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD PC-ja i na UEFI ARM64 računalima s TPM 2.0, ARM SMMU i potpisanim ARM64 kernelom (`linux-omarchy-efi-signed`, poput podržanih Snapdragon prijenosnih računala). Nije dostupan na Macovima, Raspberry Pi, Steam Decku, HP ZBook Ultra G3a 16 ni ARM računalima bez TPM 2.0 ili upravljanja UEFI Secure Boot ključevima. ZBook treba zaobilazno rješenje za spavanje koje je u sukobu sa Secure Bootom.

Najlakši način da ga postavite je _Setup > Security > Secure Boot_ u Omarchy izborniku (`Super + Space`), što vas vodi kroz sve dolje i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku ista su stvar napravljena ručno.

Nekoliko koraka događa se u vašim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće izravno u njega.

### Prije nego što počnete

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjerite svako od ovoga:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u vašim UEFI postavkama.
- **Ažurno?** Pokrenite `omarchy update` i ponovno pokrenite računalo ako to zatraži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često nazvan Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje ono što uređaji mogu dosegnuti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li izbrisati Secure Boot ključeve?** Vaše UEFI postavke moraju vam to dopustiti. Neka prijenosna računala, poput mnogih Razer Bladea, to ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Koji bootloader?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik umjesto koraka u nastavku, jer prvo premješta vaše računalo na systemd-boot, bootloader koji Secure Boot treba. To zahtijeva dva ponovna pokretanja i ne može se poništiti. Premještanje briše vaše starije snimke, a Windows može ispasti iz izbornika za pokretanje, pa se prije početka pobrinite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows.

### Uključivanje značajke Secure Boot

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako prijavi problem, popravite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili upravljate svojim ključevima s `sbctl`, preskočite na korak 3. Ako se oslanjate na druge prilagođene Secure Boot ključeve, stanite ovdje i provjerite s onim tko upravlja tim ključevima. Njihovo brisanje može spriječiti pokretanje drugog operativnog sustava. U suprotnom, ponovno pokrenite u svoje UEFI postavke s `systemctl reboot --firmware-setup`, izbrišite sve Secure Boot ključeve kako je prikazano u tablici u nastavku, zatim spremite i izađite.

3. Natrag u Omarchyju, upišite Secure Boot ključeve:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14, ponovno pokrenite izravno u UEFI postavke s `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju neposredno nakon **Clear All Secure Boot Keys**, HP firmver može jednom izbrisati novoupisane ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađite bez spremanja, upišite još jednom, zatim omogućite **Secure Boot** u UEFI-ju. Na drugim modelima ponovno pokrenite normalno.

4. Većina računala nakon ovoga sama uključi Secure Boot. Ako vaše ne, uključite ga u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**.

5. Provjerite radi li. Svaki redak trebao bi reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva za Secure Boot

Odaberite opciju koja briše **sve** ključeve. Nemojte odabrati **Restore Factory Keys**, **Reset All Keys** ili **Reset BIOS Defaults**. Nazivi izbornika razlikuju se među modelima, pa provjerite priručnik svog računala ako ga ne možete pronaći.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: uključite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Ako zaslon nakon toga pri pokretanju ostane crn na stolnom računalu s grafičkom karticom, priključite monitor izravno na matičnu ploču. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdite pri ponovnom pokretanju. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je Windowsova enkripcija diska i može zatražiti svoj ključ za oporavak kada se postavka pokretanja promijeni. Pa ako također koristite Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustavljanje je ovdje dovoljno. Instaliranje Omarchyja uz Windows je drugačije: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovom računalu. Zatim, prije mijenjanja bilo kakvih UEFI postavki, otvorite terminal kao administrator u Windowsu i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje vašeg računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključivanje značajke Secure Boot

1. Ako koristite Windows s BitLockerom, [prvo ga obustavite](#windows-and-bitlocker).
2. Ponovno pokrenite u svoje UEFI postavke s `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Popravak |
|---|---|
| Provjera spominje DKMS module | DKMS moduli su upravljački programi koje je vaše računalo samo izgradilo i Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji navodi i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom verzijom, poput `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi trebaju da `linux-omarchy` bude vaš jedini kernel i da ne bude zadržan od ažuriranja. |
| TPM 2.0 nedostaje | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU je nedostupan | Uključite **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite računalo. |
| Pogreška `immutable` ključa tijekom upisivanja | Vaš je firmver možda izbrisao samo jedan ključ. Ako postavljate s novim ključevima, upotrijebite opciju koja briše **sve** Secure Boot ključeve. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, poput `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokrenite `sudo omarchy boot secure status` i upotrijebite `sudo sbctl remove-file <path>` za svaku stazu navedenu u retku `sbctl tracking`. Ako pogreška navodi kernel, ponovno ga instalirajte s `sudo pacman -S linux-omarchy`. Ako navodi učitavač, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Nemojte koristiti `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | Prvo [isključite Secure Boot](#turn-off-secure-boot). |
