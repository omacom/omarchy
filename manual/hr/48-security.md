# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možete koristiti za _Pravi posao_ u _Stvarnom svijetu_. Gdje gubitak prijenosnog računala ne može dovesti do sigurnosne krize. Evo što radimo:

1. *Šifriranje cijelog diska uvijek je uključeno*: Ovo je najvažniji korak za osiguravanje fizičke zaštite vaših podataka. Ako se vaše računalo izgubi ili ga ukradu, podaci su u potpunosti šifrirani pomoću standardnog LUKS-a (Linux Unified Key Setup).
2. *Vatrozid je prema zadanim postavkama omogućen*: Sav dolazni promet prema zadanim je postavkama blokiran, uz nekoliko iznimki: priključak 53317 za [LocalSend](https://localsend.org/); DNS upiti na vlastiti razrješivač računala na adresi Docker bridgea (172.17.0.1), prihvaćeni iz raspona privatnih adresa koje Docker daje svojim spremnicima; i multicast DNS (priključak 5353), koji pisačima i drugim uređajima na vašoj mreži omogućuje da se međusobno pronađu i tamo također objavljuje ime vašeg računala. Povrh toga, vatrozid zadržava standardna UFW-ova dopuštenja za ping, dobivanje adrese od vašeg usmjerivača (DHCP) i otkrivanje UPnP-a. Čak je i ssh isključen dok ga ne uključite putem _Postavljanje > Sigurnost > SSHD_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara priključak 22 (ograničen u brzini protiv grubog napada). Čak zaključavamo i pristup Dockeru pomoću postavki [ufw-docker](https://github.com/chaifeng/ufw-docker) kako bismo spriječili da vaši spremnici slučajno budu izloženi svijetu.
3. *Arch uvijek ima najnovija ažuriranja*: Arch, temeljna distribucija na kojoj je Omarchy izgrađen, rolling je distribucija. To znači da je svaka sigurnosna ranjivost koja se otkrije i zakrpa u bilo kojem paketu brzo dostupna za instalaciju pomoću `omarchy-update`. Na taj način uvijek koristite najnovije, najsigurnije verzije svega.
4. *Omarchy održava vlastite pakete i zrcalo*: Omarchy se prema zadanim postavkama oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima Arch Linux ARM) i vlastitog repozitorija paketa Omarchy Package Repository. Softver možete instalirati izravno iz AUR-a, ali osnovna instalacija to ne čini — samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.
5. *Cloudflare nas štiti od DDoS-a*: Distribucijska infrastruktura Omarchyja — ISO-i, paketi Omarchyja, Archovo zrcalo — zaštićena je iza Cloudflareova snažnog štita od DDoS-a i smještena na njihovu CDN-u. To pruža izvrsnu dostupnost.

## Promjena lozinki

Na šifriranoj instalaciji imate dvije lozinke: onu koja otključava pogon pri pokretanju i onu kojom se prijavljujete i koristite `sudo`. Postavljanje ih čini jednakima. _Ažuriranje > Lozinka_ u izborniku Omarchyja mijenja obje odjednom, pa ostaju jednake: traži trenutnu lozinku pogona, zatim novu, mijenja lozinku pogona i zatim postavlja vašu lozinku za prijavu da se podudara. Bez šifriranja pogona mijenja samo vašu lozinku za prijavu. Ako se promjena prekine, ponovno pokrenite _Ažuriranje > Lozinka_: traži lozinku koja sada otključava pogon, dovršava promjenu i postavlja vašu lozinku za prijavu na nju. Za promjenu lozinke drugog šifriranog pogona pokrenite `omarchy-drive-password` u terminalu.

## Predavanje računala koje ste već koristili

Ako svoje računalo predajete nekome drugome, ne morate ga ponovno instalirati. Pokrenite _Uklanjanje > Vraćanje na tvorničke postavke_ u izborniku Omarchyja, upišite `reset` za potvrdu, unesite svoju lozinku za šifriranje pogona ako se to zatraži i ponovno pokrenite. To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije i briše identitet računala — mrežne veze, ključeve domaćina i sve. Ono što se pojavi je čarobnjak za postavljanje od prvog pokretanja, spreman da njegov novi vlasnik unese svoje ime i lozinku, koja također otključava pogon ako je šifriran.

Radi tako da vraća osnovnu snimku koju instalacijski program napravi, pa je dostupno samo na računalima instaliranim s ISO-a Omarchyja. A na pogonu instaliranom bez šifriranja, kako su stariji instalacijski programi dopuštali, vraćanje je brisanje, a ne sigurno brisanje, pa ako su podaci bili osjetljivi, umjesto toga napravite svježu instalaciju. Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije vraćanja. Računalo koje je zbog Secure Boota premješteno na systemd-boot vraća se na izvorni program za pokretanje sustava, pa njegov sljedeći vlasnik Secure Boot postavlja od početka.

## Sudo bez lozinke

Ponekad želite da `sudo` prestane tražiti lozinku, najčešće kada AI agent za vas obavlja dugačak dio posla na sustavu. _Postavljanje > Sigurnost > Sudo bez lozinke_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **Trajno**. Dok je pristup aktivan, uz ostale pokazatelje na traci izbornika pojavljuje se crvena ikona upozorenja. Kliknite je ili ponovno pokrenite naredbu da biste isključili pristup. Možete proslijediti i vlastiti broj minuta (od 1 do 1440) pomoću `omarchy-sudo-passwordless 30` ili upotrijebiti `omarchy-sudo-passwordless permanent`.

Vremenski ograničen pristup automatski istječe, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućite.

Ažuriranje ili uklanjanje paketa postavki Omarchyja završava svako privremeno odobrenje prije nego što se promijeni njegova podrška za istek. Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije nego što pokušate omogućiti drugo odobrenje; pogreška ne znači da je pristup bez lozinke neaktivan.

Budite potpuno svjesni ovoga: dok je uključeno, sve što se izvodi kao vaš korisnik može kao root učiniti bilo što bez pitanja. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Postavljanje > Sigurnost > Prijava bez lozinke_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće izravno na vašu radnu površinu, za **Sljedeće pokretanje**, **Sljedeća 3 pokretanja** ili **Uvijek**. Buđenje iz mirovanja također prestaje tražiti vašu lozinku. Pokrenite ga ponovno da biste ga isključili, što uklanja ključ s diska.

Dok je uključeno, šifriranje više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam je potrebno.

## Secure Boot

Secure Boot čini da vaše računalo prije pokretanja provjeri jesu li program za pokretanje sustava i jezgra potpisani. Neke ga igre trebaju, poput [Fortnite](26-gaming.md#fortnite). Radi na većini PC-ja s Intelom i AMD-om. Nije dostupan na ARM računalima (prijenosna računala RTX Spark, DGX Spark, prijenosna računala Snapdragon, Raspberry Pi), Macovima, Steam Decku ili HP ZBook Ultra G3a 16. ZBook treba zaobilazno rješenje za mirovanje koje je u sukobu sa Secure Bootom.

### Prije nego što počnete

- Ako također koristite Windows s BitLockerom, [obustavite BitLocker](#windows-and-bitlocker) prije promjene bilo čega u postavkama UEFI-ja.
- Pokrenite `omarchy update` i ponovno pokrenite ako to od vas zatraži.
- U postavkama UEFI-ja uključite **TPM 2.0** (često nazvan Intel PTT ili AMD fTPM) i **IOMMU** (Intel VT-d ili AMD-Vi).
- Vaše postavke UEFI-ja moraju vam dopustiti brisanje ključeva Secure Boota. Neka prijenosna računala, poput mnogih Razer Bladea, to ne dopuštaju i još ne mogu koristiti Secure Boot.
- Najlakši je način _Postavljanje > Sigurnost > Secure Boot_ u izborniku Omarchyja (`Super + Space`), koji vas vodi kroz sve u nastavku i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji.
- Najprije pokrenite `omarchy-boot-backend`. Ako kaže `limine`, morate koristiti izbornik jer najprije premješta vaše računalo na systemd-boot, program za pokretanje sustava koji Secure Boot treba. Za to su potrebna dva ponovna pokretanja i ne može se poništiti. Premještanje briše vaše starije snimke, a Windows može nestati iz izbornika za pokretanje, pa prije početka provjerite može li vlastiti izbornik za pokretanje vašeg računala pokrenuti Windows.
- Hibernacija ne radi dok je Secure Boot uključen, a neke starije snimke ne mogu se vratiti.

### Uključivanje Secure Boota

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako prijavi problem, ispravite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili svojim ključevima upravljate pomoću `sbctl`, preskočite na korak 3. Ako se oslanjate na druge prilagođene ključeve Secure Boota, zaustavite se ovdje i provjerite s onim tko upravlja tim ključevima. Njihovo brisanje može spriječiti pokretanje drugog operativnog sustava. U suprotnom se ponovno pokrenite u postavke UEFI-ja pomoću `systemctl reboot --firmware-setup`, obrišite sve ključeve Secure Boota kako je prikazano u tablici u nastavku, zatim spremite i izađite.

3. Natrag u Omarchyju uključite Secure Boot i ponovno pokrenite:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Većina računala nakon ovoga sama uključi Secure Boot. Ako vaše to ne učini, uključite ga u postavkama UEFI-ja. Na pločama ASUS također postavite **OS Type** na **Windows UEFI Mode**.

5. Provjerite radi li. Svaki bi redak trebao reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva Secure Boota

Odaberite opciju koja briše **sve** ključeve. Nemojte odabrati **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Nazivi izbornika razlikuju se među modelima, pa ako je ne možete pronaći, provjerite priručnik svog računala.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogućite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Ako nakon toga zaslon pri pokretanju ostane crn na stolnom računalu s grafičkom karticom, umjesto toga priključite monitor na matičnu ploču. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, zatim potvrdite kada se ponovno pokrenete. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

Ako također koristite Windows s BitLockerom, spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovo računalo. Prije promjene bilo kakvih postavki UEFI-ja otvorite terminal kao administrator u Windowsu i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje vašeg računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključivanje Secure Boota

1. Ako koristite Windows s BitLockerom, [najprije ga obustavite](#windows-and-bitlocker).
2. Ponovno se pokrenite u postavke UEFI-ja pomoću `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | Secure Boot ne može učitati upravljačke programe koje je vaše računalo samo izgradilo. Uklonite paket `-dkms` koji navodi i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom verzijom, poput `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi zahtijevaju da `linux-omarchy` bude vaša jedina jezgra i da nije zadržana od ažuriranja. |
| TPM 2.0 nedostaje | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u postavkama UEFI-ja. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU nije dostupan | Uključite **Intel VT-d** ili **AMD-Vi** u postavkama UEFI-ja. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy-boot-rebuild` i ponovno pokrenite. |
| Pogreška `immutable` ključa tijekom upisa | Vaš je firmver možda obrisao samo jedan ključ. Ako postavljate s novim ključevima, upotrijebite opciju koja briše **sve** ključeve Secure Boota. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u postavkama UEFI-ja. Na pločama ASUS također postavite **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, poput `sbctl sign`, ponovno je potpisao datoteke za pokretanje Omarchyja. Pokrenite `sudo omarchy boot secure status` i upotrijebite `sudo sbctl remove-file <path>` za svaku putanju navedenu u retku `sbctl tracking`. Ako pogreška navodi jezgru, ponovno je instalirajte pomoću `sudo pacman -S linux-omarchy`. Ako navodi program za pokretanje, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy-boot-rebuild`. Nemojte koristiti `sbctl sign` na datotekama Omarchyja. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | Najprije [isključite Secure Boot](#turn-off-secure-boot). |

## Ključevi za potpisivanje

Javni ključ za sve potpise ISO-a i paket repozitorija Omarchyja je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i koristit će se za neometano uvođenje svih mogućih ažuriranja.

Potpis za bilo koje izdanje ISO-a možete pronaći dodavanjem `.sig` na njegov URL, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
