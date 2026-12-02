# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možete koristiti za _Stvarni rad_ u _Stvarnom svijetu_. Gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Evo što radimo:

1. *Potpuna enkripcija diska uvijek je uključena*: Ovo je najvažniji korak za osiguravanje fizičke zaštite vaših podataka. Ako je vaše računalo izgubljeno ili ukradeno, podaci su potpuno kriptirani standardnim LUKS-om (Linux Unified Key Setup).
2. *Vatrozid je omogućen prema zadanim postavkama*: Sav dolazni promet blokiran je prema zadanim postavkama, uz nekoliko iznimki: priključak 53317 za [LocalSend](https://localsend.org/); DNS upiti prema vlastitom razrješitelju računala na adresi Docker mosta (172.17.0.1), prihvaćeni iz privatnih raspona adresa koje Docker daje svojim kontejnerima; i multicast DNS (priključak 5353), koji pisačima i drugim uređajima na vašoj mreži omogućuje da pronađu jedni druge i tamo također oglašava ime vašeg računala. Povrh toga, vatrozid zadržava standardna UFW dopuštenja za ping, dobivanje adrese od vašeg usmjerivača (DHCP) i UPnP otkrivanje. Čak je i ssh isključen dok ga ne uključite putem _Setup > Security > SSHD_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara priključak 22 (s ograničenjem brzine protiv napada grubom silom). Čak i pristup Dockeru zaključavamo pomoću postavke [ufw-docker](https://github.com/chaifeng/ufw-docker) kako bismo spriječili da vaši kontejneri slučajno budu izloženi svijetu.
3. *Arch uvijek ima najnovija ažuriranja*: Arch, temeljna distribucija na kojoj je izgrađen Omarchy, distribucija je s neprekidnim izdanjima. To znači da je svaka sigurnosna ranjivost koja se otkrije i zakrpa u bilo kojem paketu brzo dostupna za instalaciju pomoću `omarchy-update`. Na taj način uvijek koristite najnovije, najsigurnije verzije svega.
4. *Omarchy održava vlastite pakete i zrcalo*: Omarchy se prema zadanim postavkama oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima Arch Linux ARM) i vlastitog repozitorija Omarchy Package Repository. Softver možete instalirati izravno iz AUR-a, ali osnovna instalacija to ne čini — samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.
5. *Cloudflare nas štiti od DDoS-a*: Infrastruktura za distribuciju Omarchyja — ISO-ovi, paketi Omarchyja, Arch zrcalo — zaštićena je iza snažnog Cloudflareova štita od DDoS-a i hostira se na njihovom CDN-u. To pruža izvrsnu dostupnost.

## Promjena lozinki

Imate dvije lozinke na kriptiranoj instalaciji: onu koja otključava pogon pri pokretanju i onu kojom se prijavljujete i koristite `sudo`. Postavljanje ih čini istima. _Update > Password_ u izborniku Omarchy mijenja obje odjednom, pa ostaju iste: traži trenutnu lozinku pogona, zatim novu, mijenja lozinku pogona i zatim postavlja vašu lozinku za prijavu da se podudara. Bez enkripcije pogona mijenja samo vašu lozinku za prijavu. Ako se promjena prekine, ponovno pokrenite _Update > Password_: tražit će lozinku koja sada otključava pogon, dovršiti promjenu i na nju postaviti vašu lozinku za prijavu. Za promjenu lozinke drugog kriptiranog pogona pokrenite `omarchy-drive-password` u terminalu.

## Predaja računala koje ste već koristili

Ako svoje računalo predajete nekom drugom, ne morate ga ponovno instalirati. Pokrenite _Remove > Factory Reset_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite lozinku za enkripciju pogona ako se to zatraži i ponovno pokrenite računalo. To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije te briše identitet računala — mrežne veze, ključeve hosta i sve ostalo. Ono što se ponovno pokrene jest čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, koja također otključava pogon ako je kriptiran.

Radi tako da vraća osnovnu snimku koju instalacijski program napravi, pa je dostupan samo na računalima instaliranim s Omarchy ISO-a. A na pogonu instaliranom bez enkripcije, kako su stariji instalacijski programi dopuštali, vraćanje je brisanje, a ne sigurno brisanje, pa ako su podaci bili osjetljivi, umjesto toga napravite svježu instalaciju.

## sudo bez lozinke

Ponekad želite da `sudo` prestane pitati, najčešće kada AI agent za vas obavlja dugačak dio posla na sustavu. _Setup > Security > Passwordless Sudo_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **trajno**. Crvena ikona upozorenja pojavljuje se pokraj ostalih pokazatelja na traci izbornika dok je pristup aktivan. Kliknite je ili ponovno pokrenite naredbu da biste isključili pristup. Možete proslijediti i vlastiti broj minuta (od 1 do 1440) s `omarchy-sudo-passwordless 30` ili upotrijebiti `omarchy-sudo-passwordless permanent`.

Vremenski ograničen pristup automatski istječe, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućite.

Ažuriranje ili uklanjanje Omarchyjeva paketa postavki završava svako privremeno odobrenje prije nego što se promijeni njegova podrška za istek. Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije nego što pokušate omogućiti drugo odobrenje; pogreška ne znači da je pristup bez lozinke neaktivan.

Budite jasni u vezi s ovim: dok je uključeno, sve što radi kao vaš korisnik može učiniti bilo što kao root bez pitanja. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neka računala moraju se pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Setup > Security > Passwordless Login_ stavlja ključ koji otključava disk u sliku pokretanja, pa se računalo pokreće izravno na vašu radnu površinu, za **sljedeće pokretanje**, **sljedeća 3 pokretanja** ili **uvijek**. Buđenje iz spavanja također prestaje tražiti vašu lozinku. Pokrenite ga ponovno da biste ga isključili, što uklanja ključ s diska.

Dok je uključeno, enkripcija više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam je potrebno.

## Secure Boot

Omarchy nudi neobavezni UEFI Secure Boot na x86_64 s Omarchyjevim potpisanim programima za pokretanje i kernelima. Ne generirate, ne pohranjujete niti rotirate ključeve za potpisivanje kernela na svom računalu: Omarchy centralno potpisuje program za pokretanje i kernel, a `omarchy-boot-secure` upisuje Omarchyjev javni Root CA uz Microsoftove ključeve.

Prije omogućavanja Secure Boota potvrdite da vaše računalo ispunjava ove zahtjeve:

- **x86_64 UEFI firmware** s **TPM 2.0** i **hardverskim IOMMU-om** (Intel VT-d ili AMD-Vi) omogućenim u UEFI postavkama. BIOS/legacy pokretanje, Intel i T2 Macovi, Steam Deck, HP ZBook Ultra G3a 16 i ARM (`aarch64`) danas nisu podržani.
- **`systemd-boot` aktivan:** provjerite s `omarchy-boot-backend`. Ako vaše računalo koristi Limine, prvo se prebacite s _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), što zahtijeva dva uspješna pokretanja za dovršetak, i potvrdite `Switch: active` s `omarchy-boot-switch status`. Prebacivanje uklanja Limine snimke i može izbaciti unose drugih OS-ova iz izbornika pokretanja.
- **Nema aktivnih DKMS modula:** pod zaključavanjem kernela, lokalno izgrađeni nepotpisani DKMS moduli ne mogu se učitati. Uklonite sve pakete `*-dkms` i preostala stabla pod `/var/lib/dkms` ili se prebacite na unaprijed izgrađene Omarchy pakete upravljačkih programa (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (ili postojeći `sbctl` ključevi):** vaš firmware mora vam dopustiti da izbrišete Secure Boot ključeve u Setup Mode kako bi `omarchy-boot-secure` mogao upisati Omarchyjev Root CA. Prijenosna računala čiji firmware skriva upravljanje Secure Boot ključevima (poput mnogih modela Razer Blade) ne mogu upisati prilagođene CA-ove dok Omarchy ne isporuči Microsoftov potpisani shim.
- **Kompromis s hibernacijom:** zaključavanje kernela blokira nastavak neprovjerenih slika hibernacije, pa hibernacija nije dostupna dok je Secure Boot omogućen.

### Omogućavanje Secure Boota

1. Pokrenite `omarchy update` i ponovno pokrenite računalo ako je instaliran novi kernel.

2. Instalirajte alat za postavljanje i provjerite svoje računalo prije dodirivanja UEFI postavki:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Ako dvostruko pokrećete Windows s **BitLockerom**, obustavite BitLocker u povišenom Windows PowerShellu **prije** promjene bilo kakvih Secure Boot ključeva ili postavki (uključujući ažuriranja ključeva User Modea) i držite pri ruci svoj 48-znamenkasti BitLocker ključ za oporavak:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Uđite u UEFI Setup Mode (jednokratni korak u BIOS-u).** Preskočite ovaj korak ako već upravljate ključevima sa `sbctl` u User Modeu ili ako je Omarchyjev Root CA već upisan. Izradite sigurnosnu kopiju svih prilagođenih ključeva koje želite zadržati, ponovno pokrenite računalo u UEFI postavke s `systemctl reboot --firmware-setup` i izbrišite **sve** Secure Boot ključeve (nemojte odabrati _Restore Factory Keys_, Dellov _Reset All Keys_ ili _Reset BIOS Defaults_):

   | Firmware / dobavljač | Gdje ući u Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (zadržite _Enforce Secure Boot_ omogućen). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Ostavite _Custom Mode_ omogućen i izbjegavajte _Reset All Keys_. Na Dell XPS stolnim računalima s diskretnim GPU-ima (poput XPS 8950/8960), prebacite monitor na integrirani izlaz zaslona ako POST postane prazan nakon brisanja ključeva. |
   | **ThinkPad / Lenovo** | Upotrijebite opciju specifičnu za model pod _Security > Secure Boot_ koja briše **sve** Secure Boot ključeve. Brisanje samo `PK` može ostaviti `KEK` i `db` nepromjenjivima. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ ili _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (ili _Delete all Secure Boot variables_). |

5. Pokrenite se natrag u Omarchy i omogućite Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Ponovno pokrenite računalo. Mnoge ploče automatski uključuju Secure Boot nakon upisa; ako ga vaša ostavi isključenim, otvorite UEFI postavke i postavite **Secure Boot** na **Enabled**. Nakon ponovnog pokretanja u Omarchy, provjerite prolaze li svih 14 provjera:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Ako dvostruko pokrećete Windows, pokrenite Windows putem izbornika pokretanja vašeg firmwarea da biste potvrdili da se čisto pokreće. Ako je BitLocker obustavljen u koraku 3., provjerite vraća li `Confirm-SecureBootUEFI` `True` u povišenom PowerShellu i nastavite BitLocker kako bi se ponovno zapečatio prema ažuriranoj bazi podataka Secure Boota:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nikada nemojte pokretati `sbctl sign` na Omarchyjevom kernelu ili `systemd-boot` — oboje stiže unaprijed potpisano od Omarchyja, a `omarchy-boot-secure` odbija lokalno ponovno potpisane kopije.

### Onemogućavanje Secure Boota

1. Ako dvostruko pokrećete Windows s BitLockerom, obustavite BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) prije promjene UEFI Secure Boot postavki ili vraćanja tvorničkih ključeva.
2. Ponovno pokrenite računalo u postavke UEFI firmwarea i postavite **Secure Boot** na **Disabled**.
3. Pokrenite se natrag u Omarchy i pokrenite:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` odbija dok firmware i dalje prijavljuje da je Secure Boot omogućen, tako da ne možete slučajno ostaviti svoje računalo u stanju da se ne može pokrenuti. Nakon onemogućavanja, po želji možete vratiti tvorničke ključeve u BIOS-u i zatim pokrenuti Windows da biste nastavili BitLocker.

### Rješavanje problema

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Uklonite navedeni paket `*-dkms` i preostali direktorij pod `/var/lib/dkms` ili se prebacite na unaprijed izgrađeni potpisani paket poput `linux-omarchy-nvidia-open` ili `linux-omarchy-nvidia-580xx`, zatim ponovno pokrenite `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` ili `db-...`:** Samo je `PK` izbrisan. Upotrijebite opciju firmwarea koja briše **sve** Secure Boot ključeve, ponovno pokrenite računalo i ponovno pokušajte `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` ili `Signed systemd-boot loader has an extra signature`:** Prestanite pratiti prijavljenu stazu s `sudo sbctl remove-file <path>`, ponovno instalirajte `linux-omarchy` ili `systemd-boot-omarchy-signed`, pokrenite `sudo omarchy-boot-rebuild` i ponovno pokušajte.
- **`Omarchy Secure Boot is enabled` tijekom vraćanja na tvorničke postavke ili vraćanja stare snimke:** Prvo isključite Secure Boot u firmwareu i pokrenite `sudo omarchy-boot-secure disable`.

## Ključevi za potpisivanje

Javni ključ za sve potpise ISO-a i pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ovo sadrži i koristit će se za besprijekorno uvođenje svih potencijalnih ažuriranja.

Potpis za bilo koje ISO izdanje možete pronaći dodavanjem `.sig` njegovom URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
