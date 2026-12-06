# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo treba biti operativni sustav koji možete koristiti za _Stvaran posao_ u _Stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Odmah po instalaciji, bez ikakvog podešavanja s vaše strane:

- **Trenutačna Omarchy ISO slika šifrira vaš sustav i datoteke.** Koristi LUKS, standardnu Linuxovu enkripciju diska. Lozinka za disk štiti vaše datoteke ako izgubite računalo ili vam ga ukradu. Starije instalacije možda su postavljene bez enkripcije.
- **Vatrozid je uključen.** Sav dolazni promet je blokiran, osim ono malo što kućna mreža treba. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosne ispravke stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, rolling je distribucija, pa je ispravak za bilo koju ranjivost dostupan čim se zapakira. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možete promijeniti: vaše lozinke, kada ih računalo traži, kako predati računalo drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava disk pri pokretanju, druga je za prijavu i `sudo`. Postavljanje ih čini jednakima, a _Update > Password_ u izborniku Omarchy (`Super + Space`) mijenja obje zajedno, pa ostaju jednake. Traži trenutačnu lozinku diska, zatim novu, mijenja lozinku diska, a potom postavlja vašu lozinku za prijavu da se podudara.

- Na računalu bez enkripcije diska mijenja samo vašu lozinku za prijavu.
- Ako se promjena prekine, ponovno pokrenite _Update > Password_. Tražit će lozinku koja trenutačno otključava disk, dovršiti promjenu i postaviti vašu lozinku za prijavu na tu lozinku.
- Za promjenu lozinke drugog šifriranog diska pokrenite `omarchy drive password` u terminalu.

## sudo bez lozinke

Ponekad želite da `sudo` prestane pitati, najčešće kada AI agent za vas obavlja dugotrajan dio posla na sustavu. _Setup > Security > Passwordless Sudo_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **trajno**. Crvena ikona upozorenja pojavljuje se pokraj ostalih pokazatelja u gornjoj traci dok je pristup aktivan. Kliknite je ili ponovno pokrenite naredbu da biste isključili pristup. Možete proslijediti i vlastiti broj minuta (od 1 do 1440) pomoću `omarchy security passwordless sudo 30` ili upotrijebiti `omarchy security passwordless sudo permanent`.

Vremenski ograničen pristup istječe automatski, uključujući odmah nakon nastavka iz mirovanja koje je prešlo rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućite.

Ažuriranje Omarchyja može ranije završiti vremenski ograničen pristup. A ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije ponovnog pokušaja: pogreška ne znači da je pristup bez lozinke isključen.

Budite potpuno svjesni ovoga: dok je uključen, sve što se izvodi kao vaš korisnik može učiniti bilo što kao root bez ikakvog pitanja. To je cijela poanta, a to je ujedno i cijeli rizik.

## Prijava bez lozinke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Setup > Security > Passwordless Login_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće izravno na vašu radnu površinu, za **sljedeće pokretanje**, **sljedeća 3 pokretanja** ili **uvijek**. Buđenje iz mirovanja također prestaje tražiti vašu lozinku. Ponovno ga pokrenite da biste ga isključili, što uklanja ključ s diska.

Dok je uključen, enkripcija više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam je potreban. (Za instalacije takvih računala bez nadzora pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH agent

Ako vaš SSH ključ ima zaporku, traži se od vas svaki put kada izvedete `ssh` ili `git push`. SSH agent čuva otključani ključ za vas, pa zaporku upisujete samo jednom. Omarchy ga ne pokreće odmah po instalaciji, ali uključivanje je u jednom koraku:

1. Odaberite _Setup > Security > SSH Agent_ u izborniku Omarchy.
2. Odjavite se i ponovno prijavite, kako bi svaka aplikacija znala za njega.

Prvi put kada upotrijebite ključ sa zaporkom, dijaloški okvir traži je, s mogućnošću da je zapamti u vašem prstenu ključeva kako vas se više ne bi pitalo.

Da biste ga isključili, odaberite _Remove > Services > SSH Agent_ i odjavite se i ponovno prijavite.

Ako za svoje SSH ključeve koristite 1Password, ovo vam ne treba. 1Password ima vlastitog agenta.

## Vatrozid

Vatrozid je uključen prema zadanim postavkama i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušten ulaz | Zašto |
| --- | --- |
| Port 53317 | Dijeljenje datoteka putem [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da pronađu jedni druge. Također tamo objavljuje ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | Standardne UFW-ove dozvole, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćaju se samo na adresi Dockerova mosta (172.17.0.1), vlastitom razrješivaču računala, iz privatnih raspona adresa koje Docker daje svojim spremnicima |

Još dvije stvari zaključane su za koje biste mogli očekivati da budu otvorene:

- **SSH je isključen** dok ga ne uključite putem _Setup > Security > SSHD_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara port 22 (s ograničenjem brzine protiv napada grubom silom).
- **Docker ne može slučajno otvoriti portove prema svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) kako vaši spremnici ne bi bili izloženi.

## Odakle dolazi vaš softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima iz repozitorija Arch Linux ARM) i iz vlastitog repozitorija Omarchy Package Repository. Softver možete instalirati iz AUR-a, ali osnovna instalacija to ne čini. Samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.

Distribucijska infrastruktura Omarchyja (ISO slike, paketi Omarchy i Archovo zrcalo) smještena je na Cloudflareovu CDN-u, iza njegove DDoS zaštite, što je održava dostupnom. Sve je potpisano, pogledajte [ključeve za potpisivanje](#signing-keys).

## Predavanje računala koje ste već koristili

Ako svoje računalo predajete nekome drugome, ne morate ga ponovno instalirati. Pokrenite _Remove > Factory Reset_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite lozinku za enkripciju diska ako se traži i ponovno pokrenite računalo.

To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije i briše identitet računala: mrežne veze, ključeve računala i sve ostalo. Ono što se ponovno pokrene jest čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, koja također otključava disk ako je šifriran.

Tri stvari koje trebate znati unaprijed:

- Radi vraćanjem osnovne [snimke](48-system-snapshots.md) koju instalacijski program napravi, pa je dostupno samo na računalima instaliranima s Omarchy ISO slike.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom disku briše vaše datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je tamo bilo. Ako su podaci bili osjetljivi, upotrijebite postupak sigurnog brisanja proizvođača diska prije ponovne instalacije i predaje računala.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije vraćanja. Računalo koje je zbog Secure Boota prebačeno na systemd-boot vraća se na izvorni pokretački program, pa njegov sljedeći vlasnik postavlja Secure Boot od početka.

## Ključevi za potpisivanje

Svaka Omarchy ISO slika i paket su potpisani, pa možete provjeriti da je ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve potpise ISO slika i pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i način je na koji svaka buduća promjena ključa stiže na vaše računalo.

Potpis za bilo koje izdanje ISO slike možete pronaći dodavanjem `.sig` na njegov URL, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO slike kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da vaše računalo prije pokretanja provjeri jesu li pokretački program (mali program koji pokreće Omarchy) i jezgra potpisani, pa se pri pokretanju ne može učitati ništa neovlašteno izmijenjeno. Ne trebate ga za svakodnevnu upotrebu, ali neke igre ga trebaju, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD računala te na UEFI ARM64 računalima s TPM 2.0, ARM SMMU i potpisanom ARM64 jezgrom (`linux-omarchy-efi-signed`, kao što su podržana prijenosna računala Snapdragon). Nije dostupan na Mac računalima, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ni na ARM računalima bez TPM 2.0 ili upravljanja ključevima UEFI Secure Boot. ZBook treba zaobilazno rješenje za mirovanje koje je u sukobu sa Secure Bootom.

Najlakši način da ga postavite jest _Setup > Security > Secure Boot_ u izborniku Omarchy (`Super + Space`), koji vas vodi kroz sve dolje navedeno i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku isto su to, ali učinjeno ručno.

Nekoliko koraka odvija se u vašim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće izravno u njega.

### Prije nego što počnete

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjerite svaku od ovih stavki:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u UEFI postavkama.
- **Ažurirano?** Pokrenite `omarchy update` i ponovno pokrenite ako se to od vas zatraži.
- **TPM 2.0 i IOMMU uključeni?** U UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često nazvan Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje ono što uređaji mogu dohvatiti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li izbrisati ključeve za Secure Boot?** Vaše UEFI postavke moraju vam to dopustiti. Neka prijenosna računala, poput mnogih Razer Blade, to ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Koji pokretački program?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik umjesto koraka u nastavku, jer prvo prebacuje vaše računalo na systemd-boot, pokretački program koji Secure Boot treba. To zahtijeva dva ponovna pokretanja i ne može se poništiti. Prebacivanje briše vaše starije snimke, a Windows može nestati iz izbornika za pokretanje, pa se prije početka uvjerite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows.

### Uključivanje Secure Boota

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako prijavi problem, ispravite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili upravljate ključevima pomoću `sbctl`, preskočite na korak 3. Ako se oslanjate na druge prilagođene ključeve za Secure Boot, zaustavite se ovdje i provjerite s onim tko upravlja tim ključevima. Njihovo brisanje može spriječiti pokretanje drugog operativnog sustava. U suprotnom ponovno pokrenite u UEFI postavke pomoću `systemctl reboot --firmware-setup`, izbrišite sve ključeve za Secure Boot kao što je prikazano u tablici u nastavku, zatim spremite i izađite.

3. Natrag u Omarchyju upišite ključeve za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 ponovno pokrenite izravno u UEFI postavke pomoću `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju odmah nakon **Clear All Secure Boot Keys** HP-ov firmver može jednom izbrisati novoupisane ključeve (čak i kada izravno uđete u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađite bez spremanja, ponovno upišite još jednom, zatim omogućite **Secure Boot** u UEFI-ju. Na drugim modelima ponovno pokrenite normalno.

4. Većina računala nakon ovoga sama uključi Secure Boot. Ako vaše to ne učini, uključite ga u UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**.

5. Provjerite radi li. Svaki redak treba reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva za Secure Boot

Odaberite opciju koja briše **sve** ključeve. Nemojte odabrati **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Nazivi izbornika razlikuju se među modelima, pa provjerite priručnik vašeg računala ako ga ne možete pronaći.

| Marka | Gdje ga pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogućite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Ako zaslon nakon toga pri pokretanju na stolnom računalu s grafičkom karticom ostane crn, priključite monitor izravno na matičnu ploču. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdite kada se ponovno pokrenete. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je Windowsova enkripcija diska i može zatražiti ključ za oporavak kada se postava pokretanja promijeni. Dakle, ako također koristite Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustava je ovdje dovoljna. Instaliranje Omarchyja uz Windows je drugačije: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovo računalo. Zatim, prije mijenjanja bilo kakvih UEFI postavki, otvorite terminal kao administrator u sustavu Windows i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključivanje Secure Boota

1. Ako koristite Windows s BitLockerom, [prvo ga obustavite](#windows-and-bitlocker).
2. Ponovno pokrenite u UEFI postavke pomoću `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli su upravljački programi koje je vaše računalo samo izgradilo, a Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji navodi i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom verzijom, poput `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi zahtijevaju da `linux-omarchy` bude vaša jedina jezgra i da nije zadržana od ažuriranja. |
| Nedostaje TPM 2.0 | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU nije dostupan | Uključite **Intel VT-d** ili **AMD-Vi** u UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite. |
| Pogreška `immutable` ključa tijekom upisa | Vaš firmver možda je izbrisao samo jedan ključ. Ako postavljate s novim ključevima, upotrijebite opciju koja briše **sve** ključeve za Secure Boot. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, poput `sbctl sign`, ponovno je potpisao datoteke za pokretanje Omarchyja. Pokrenite `sudo omarchy boot secure status` i upotrijebite `sudo sbctl remove-file <path>` za svaku putanju navedenu u retku `sbctl tracking`. Ako pogreška navodi jezgru, ponovno je instalirajte pomoću `sudo pacman -S linux-omarchy`. Ako navodi učitavač, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Nemojte koristiti `sbctl sign` na datotekama Omarchyja. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | Prvo [isključite Secure Boot](#turn-off-secure-boot). |
