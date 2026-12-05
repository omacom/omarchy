# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možete koristiti za _stvarni posao_ u _stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne krize. Odmah po instalaciji, bez ikakvog vašeg postavljanja:

- **Trenutačni Omarchy ISO šifrira vaš sustav i datoteke.** Koristi LUKS, standardno šifriranje diska u Linuxu. Vaša lozinka za disk štiti vaše datoteke ako izgubite računalo ili vam ga ukradu. Starije instalacije možda su postavljene bez šifriranja.
- **Vatrozid je uključen.** Sav dolazni promet je blokiran, osim onog malog dijela koji kućnoj mreži treba. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosni ispravci stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, distribucija je s kontinuiranim izdanjima, pa je ispravak za svaku ranjivost dostupan čim je zapakiran. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možete promijeniti: vaše lozinke, kada ih stroj traži, kako predati stroj drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava pogon pri pokretanju, a druga služi za prijavu i `sudo`. Postavljanje ih čini jednakima, a _Update > Password_ u izborniku Omarchy (`Super + Space`) mijenja obje zajedno, pa ostaju jednake. Najprije traži trenutačnu lozinku pogona, zatim novu, mijenja lozinku pogona i potom vašu lozinku za prijavu postavlja da joj odgovara.

- Na stroju bez šifriranja pogona mijenja samo vašu lozinku za prijavu.
- Ako se promjena prekine, ponovno pokrenite _Update > Password_. Tražit će lozinku koja trenutačno otključava pogon, dovršiti promjenu i na nju postaviti vašu lozinku za prijavu.
- Za promjenu lozinke drugog šifriranog pogona pokrenite `omarchy drive password` u terminalu.

## sudo bez lozinke

Ponekad želite da `sudo` prestane tražiti lozinku, najčešće kad AI agent za vas obavlja dugotrajan sustavski posao. _Setup > Security > Passwordless Sudo_ pita koliko dugo želite dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **Trajno**. Dok je pristup aktivan, uz ostale pokazatelje u gornjoj traci pojavljuje se crvena ikona upozorenja. Kliknite je ili ponovno pokrenite naredbu kako biste pristup isključili. Možete navesti i vlastiti broj minuta (od 1 do 1440) pomoću `omarchy sudo passwordless 30` ili upotrijebiti `omarchy sudo passwordless permanent`.

Vremenski ograničen pristup automatski istječe, pa i odmah nakon nastavka rada iz mirovanja koje je prešlo rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućite.

Ažuriranje Omarchyja može vremenski ograničen pristup završiti ranije. A ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije novog pokušaja: pogreška ne znači da je pristup bez lozinke isključen.

Budite potpuno svjesni ovoga: dok je uključeno, sve što radi pod vašim korisnikom može kao root učiniti bilo što, a da ga se ništa ne pita. To je cijela poanta, a ujedno i cijeli rizik.

## Prijava bez lozinke

Neki se strojevi moraju pokrenuti kad nema nikoga tko bi upisao lozinku diska: udaljeni stroj, kućni poslužitelj ili stroj koji ste predali agentu. _Setup > Security > Passwordless Login_ u sliku za pokretanje stavlja ključ koji otključava disk, pa se stroj pokreće ravno na vašu radnu površinu, za **Sljedeće pokretanje**, **Sljedeća 3 pokretanja** ili **Uvijek**. Ni buđenje iz mirovanja više ne traži vašu lozinku. Ponovno ga pokrenite kako biste to isključili, čime se ključ uklanja s diska.

Dok je uključeno, šifriranje više ne štiti stroj od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam treba. (Za instalacije takvih strojeva bez nadzora pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH agent

Ako vaš SSH ključ ima zaporku, tražit će je svaki put kad pokrenete `ssh` ili `git push`. SSH agent za vas drži otključani ključ, pa zaporku upisujete samo jednom. Omarchy ga ne pokreće odmah po instalaciji, ali uključuje se u jednom koraku:

1. Odaberite _Setup > Security > SSH Agent_ u izborniku Omarchy.
2. Odjavite se i ponovno prijavite, kako bi sve aplikacije znale za njega.

Kad prvi put upotrijebite ključ sa zaporkom, dijaloški okvir tražit će je, uz mogućnost da je zapamtite u svom privjesku ključeva kako je više ne biste morali upisivati.

Kako biste ga isključili, odaberite _Remove > Services > SSH Agent_ te se odjavite i ponovno prijavite.

Ako za svoje SSH ključeve koristite 1Password, ovo vam ne treba. 1Password ima vlastitog agenta.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušteno dolazno | Zašto |
| --- | --- |
| Port 53317 | Dijeljenje datoteka putem [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da se međusobno pronađu. Tamo oglašava i ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | Standardne UFW-ove dozvole, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćaju se samo na adresi Dockerova mosta (172.17.0.1), vlastitom razrješitelju računala, iz privatnih raspona adresa koje Docker daje svojim spremnicima |

Još su dvije stvari zaključane za koje biste mogli očekivati da su otvorene:

- **SSH je isključen** dok ga ne uključite putem _Setup > Security > SSHD_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara port 22 (s ograničenjem brzine protiv napada grubom silom).
- **Docker ne može slučajno otvoriti portove svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) kako vaši spremnici ne bi bili izloženi.

## Odakle dolazi vaš softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM strojevima iz repozitorija Arch Linux ARM) i iz vlastitog Omarchy Package Repository. Softver možete instalirati iz AUR-a, ali osnovna instalacija to ne čini. Samo nekoliko izbornih instalacija, poput preglednika trećih strana, povlači iz AUR-a.

Omarchyjeva distribucijska infrastruktura (ISO-i, Omarchy paketi, Arch zrcalo) smještena je na Cloudflareovom CDN-u, iza njegove zaštite od DDoS napada, što je održava dostupnom. Sve je potpisano, pogledajte [ključeve za potpisivanje](#signing-keys).

## Predavanje stroja koji ste već koristili

Ako svoj stroj predajete nekome drugome, ne morate ga ponovno instalirati. Pokrenite _Remove > Factory Reset_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite lozinku za šifriranje pogona ako se to zatraži i ponovno pokrenite računalo.

To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije te briše identitet stroja: mrežne veze, ključeve domaćina i sve ostalo. Ono što se nakon toga pokrene jest čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, koja otključava i pogon ako je šifriran.

Tri stvari koje trebate znati prije toga:

- Radi tako da vraća osnovnu [snimku](48-system-snapshots.md) koju instalacijski program napravi, pa je dostupno samo na strojevima instaliranima s Omarchy ISO-a.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom pogonu briše vaše datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je tamo bilo. Ako su podaci bili osjetljivi, prije ponovne instalacije i predaje stroja upotrijebite postupak sigurnog brisanja proizvođača pogona.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije vraćanja. Stroj koji je zbog Secure Boota prebačen na systemd-boot vraća se na izvorni program za pokretanje, pa njegov sljedeći vlasnik Secure Boot postavlja od početka.

## Ključevi za potpisivanje

Svaki Omarchy ISO i paket je potpisan, pa možete provjeriti je li ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve potpise ISO-a i pakete iz Omarchy repozitorija jest `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Sadrži ga i paket `omarchy/omarchy-keyring`, a tako svaka buduća promjena ključa stiže na vaš stroj.

Potpis za svako izdanje ISO-a možete pronaći dodavanjem `.sig` njegovu URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da vaše računalo prije pokretanja provjeri jesu li program za pokretanje (mali program koji pokreće Omarchy) i jezgra potpisani, pa se pri pokretanju ne može učitati ništa neovlašteno izmijenjeno. Ne treba vam za svakodnevnu uporabu, ali nekim igrama treba, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD PC-ja. Nije dostupan na ARM strojevima (prijenosna računala RTX Spark, DGX Spark, prijenosna računala Snapdragon, Raspberry Pi), Macovima, Steam Decku ni HP ZBook Ultra G3a 16. ZBook treba zaobilazno rješenje za mirovanje koje je u sukobu sa Secure Bootom.

Najlakše ga je postaviti putem _Setup > Security > Secure Boot_ u izborniku Omarchy (`Super + Space`), što vas vodi kroz sve u nastavku i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku isto su to, obavljeno ručno.

Nekoliko koraka odvija se u vašim UEFI postavkama, zaslonu za postavljanje firmwarea koji se nekad zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće računalo ravno u njega.

### Prije nego što počnete

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjerite svaku od ovih stavki:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije nego što bilo što promijenite u svojim UEFI postavkama.
- **Je li sve ažurirano?** Pokrenite `omarchy update` i ponovno pokrenite računalo ako to zatraži.
- **Jesu li TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često se zove Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje što uređaji mogu dohvatiti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li obrisati ključeve za Secure Boot?** Vaše UEFI postavke moraju vam to dopuštati. Neka prijenosna računala, poput mnogih Razer Bladeova, to ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Koji program za pokretanje?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik, a ne korake u nastavku, jer on vaše računalo najprije prebacuje na systemd-boot, program za pokretanje koji Secure Boot treba. Za to su potrebna dva ponovna pokretanja i ne može se poništiti. Taj prelazak briše vaše starije snimke, a Windows može nestati iz izbornika za pokretanje, pa se prije početka uvjerite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows.

### Uključite Secure Boot

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako prijavi problem, riješite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste Omarchy Secure Boot već postavili i zadržali njegove ključeve ili svojim ključevima upravljate pomoću `sbctl`, preskočite na korak 3. Ako se oslanjate na druge prilagođene ključeve za Secure Boot, stanite ovdje i provjerite s onim tko tim ključevima upravlja. Njihovo brisanje može spriječiti pokretanje drugog operativnog sustava. U suprotnom se ponovno pokrenite u svoje UEFI postavke pomoću `systemctl reboot --firmware-setup`, obrišite sve ključeve za Secure Boot kako je prikazano u tablici u nastavku, zatim spremite i izađite.

3. Natrag u Omarchyju uključite Secure Boot i ponovno pokrenite računalo:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Većina računala nakon ovoga sama uključi Secure Boot. Ako vaše to ne učini, uključite ga u svojim UEFI postavkama. Na ASUS pločama postavite i **OS Type** na **Windows UEFI Mode**.

5. Provjerite radi li. Svaki redak treba reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva za Secure Boot

Odaberite opciju koja briše **sve** ključeve. Nemojte odabrati **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Imena izbornika razlikuju se među modelima, pa provjerite priručnik svog računala ako to ne možete pronaći.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogućite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Ako zaslon nakon toga pri pokretanju ostane crn na stolnom računalu s grafičkom karticom, monitor umjesto toga priključite u matičnu ploču. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, zatim potvrdite kad se ponovno pokrenete. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je Windowsovo šifriranje diska i može zatražiti svoj ključ za oporavak kad se postavke pokretanja promijene. Dakle, ako koristite i Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustavljanje je ovdje dovoljno. Instaliranje Omarchyja uz Windows drukčije je: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Najprije spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovo računalo. Zatim, prije mijenjanja bilo kakvih UEFI postavki, u Windowsu otvorite terminal kao administrator i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje svog računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključite Secure Boot

1. Ako koristite Windows s BitLockerom, [najprije ga obustavite](#windows-and-bitlocker).
2. Ponovno se pokrenite u svoje UEFI postavke pomoću `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli su upravljački programi koje je vaše računalo samo izgradilo, a Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji navede i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom inačicom, poput `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi trebaju da `linux-omarchy` bude vaša jedina jezgra i da nije zadržan od ažuriranja. |
| Nedostaje TPM 2.0 | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU nije dostupan | Uključite **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite računalo. |
| Pogreška `immutable` ključa tijekom upisa | Vaš je firmware možda obrisao samo jedan ključ. Ako postavljate s novim ključevima, upotrijebite opciju koja briše **sve** ključeve za Secure Boot. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama postavite i **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, poput `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokrenite `sudo omarchy boot secure status` i upotrijebite `sudo sbctl remove-file <path>` za svaku stazu navedenu u retku `sbctl tracking`. Ako pogreška imenuje jezgru, ponovno je instalirajte pomoću `sudo pacman -S linux-omarchy`. Ako imenuje program za učitavanje, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Nemojte koristiti `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | [Najprije isključite Secure Boot](#turn-off-secure-boot). |
