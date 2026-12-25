# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo bi trebao biti operacijski sustav koji možete koristiti za _Pravi posao_ u _Stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne krize. Odmah po instalaciji, bez ikakvog postavljanja s vaše strane:

- **Trenutačna ISO slika sustava Omarchy šifrira vaš sustav i datoteke.** Koristi LUKS, standardnu Linuxovu enkripciju diska. Lozinka vašeg diska štiti vaše datoteke ako se vaše računalo izgubi ili ga ukradu. Starije instalacije možda su postavljene bez enkripcije.
- **Vatrozid je uključen.** Sav dolazni promet je blokiran osim ono malo što kućna mreža treba. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosni popravci stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, distribucija je s kontinuiranim izdanjima, pa je popravak za svaku ranjivost dostupan čim je zapakiran. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možete promijeniti: vaše lozinke, kada stroj traži njihovo unošenje, kako predati stroj drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava pogon pri pokretanju, druga služi za prijavu i `sudo`. Postavljanje ih čini jednakima, a _Ažuriranje > Lozinka_ u izborniku Omarchy (`Super + Space`) mijenja obje zajedno, pa ostaju jednake. Traži trenutačnu lozinku pogona, zatim novu, mijenja lozinku pogona, a zatim vašu lozinku za prijavu postavlja da joj odgovara.

- Na stroju bez enkripcije pogona mijenja samo vašu lozinku za prijavu.
- Ako se promjena prekine, ponovno pokrenite _Ažuriranje > Lozinka_. Tražit će lozinku koja trenutačno otključava pogon, dovršiti promjenu i postaviti vašu lozinku za prijavu na nju.
- Za promjenu lozinke drugog šifriranog pogona pokrenite `omarchy drive password` u terminalu.

## Sudo bez lozinke

Ponekad želite da `sudo` prestane tražiti lozinku, najčešće kada AI agent za vas obavlja dugotrajan sustavski posao. _Postavljanje > Sigurnost > Sudo bez lozinke_ to uključuje i ostaje uključeno, i nakon ponovnog pokretanja, dok ga ne isključite. Crvena ikona upozorenja cijelo vrijeme stoji pokraj ostalih pokazatelja u gornjoj traci. Kliknite je ili ponovno pokrenite naredbu da biste isključili sudo bez lozinke. Iz terminala to je `omarchy security passwordless sudo`.

Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije ponovnog pokušaja: pogreška ne znači da je sudo bez lozinke isključen.

Budite jasni sami sa sobom oko ovoga: dok je uključeno, sve što radi kao vaš korisnik može učiniti bilo što kao root, a da ga se ne pita. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neki se strojevi moraju pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeni stroj, kućni poslužitelj ili onaj koji ste predali agentu. _Postavljanje > Sigurnost > Prijava bez lozinke_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se stroj pokreće ravno na vašu radnu površinu. I buđenje iz stanja mirovanja prestaje tražiti vašu lozinku. Ostaje uključeno, s crvenom ikonom upozorenja u gornjoj traci, dok ne kliknete tu ikonu ili to ponovno ne pokrenete da biste ga isključili, čime se ključ uklanja s diska.

Dok je uključeno, enkripcija više ne štiti stroj od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam treba. (Za instalacije takvih strojeva bez ručnog rada pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH ključevi

Svako računalo s TPM-om, sigurnosnim čipom ugrađenim u većinu prijenosnih računala od 2016., može imati vlastiti SSH ključ, vezan uz taj čip. Ništa se tajno nikada ne kopira između vaših računala, a gubitak prijenosnog računala znači uklanjanje jednog ključa. Pokrenite `omarchy security ssh key` da biste vidjeli javni ključ ovog računala. Prvi put ga stvara.

Ključ radi bez zaporke ili upita, a njegova je datoteka beskorisna na bilo kojem drugom stroju, pa se ne može kopirati i koristiti drugdje. Program koji radi kao vi na ovom računalu i dalje ga može koristiti dok radi. TPM ključevi su ECDSA, a ne Ed25519, što i GitHub i OpenSSH prihvaćaju.

Računalo bez TPM-a, kao što je Apple Silicon Mac, od Omarchyja ne dobiva ključ. Donesite vlastiti, sa zaporkom.

Da biste ključ koristili između svojih računala, prijavite se naredbom `gh auth login` kako bi se u SSH izborniku prikazali Publish i Revoke.

1. Odaberite _Postavljanje > Sigurnost > SSH > Objavi SSH ključ na GitHubu_ na svakom računalu ili pokrenite `omarchy security ssh publish`. Stvara ključ ako ga još nema, kopira ga i otvara GitHubovu stranicu za njegovo dodavanje. Naslovite ga imenom računala kako biste ih mogli razlikovati. To vam također omogućuje `git push` putem SSH-a.
2. Na računalu na koje se želite prijaviti odaberite _Postavljanje > Sigurnost > SSH > Dopusti SSH prijave_ i odaberite preuzimanje svojih ključeva s GitHuba.
3. Kada dodate ili umirovite računalo, odaberite _Postavljanje > Sigurnost > SSH > Sinkroniziraj SSH ključeve s GitHuba_ (ili pokrenite `omarchy security ssh sync`) na onima na koja se prijavljujete. Dodaje ključeve objavljene u međuvremenu i uklanja one koje ste izbrisali s GitHuba. Ključevi koje ste dodali ručno ostaju netaknuti. Svaki je račun pričvršćen za svoj GitHub ID računa, pa ako netko drugi ikada preuzme vaše korisničko ime, sinkronizacija odbija radnju umjesto da pusti njihove ključeve unutra. Nakon preimenovanja vlastitog računa sinkronizirajte novo ime.

Da biste umirovili računalo ili odsjekli ono koje ste izgubili, odaberite _Postavljanje > Sigurnost > SSH > Opozovi SSH ključ na GitHubu_ (ili pokrenite `omarchy security ssh revoke`). Otvara GitHubovu stranicu vaših ključeva i prikazuje otisak ovog računala kako biste mogli izbrisati pravi, a zatim sinkronizirajte kao u koraku 3. Ako izbrišete posljednji ključ na svom GitHub računu, sinkronizacija odbija radnju umjesto da vas zaključa vani, pa ručno uklonite njegov redak `github:` iz `~/.ssh/authorized_keys`.

Ako svaki ključ na sinkroniziranom računu već ima lokalna SSH ograničenja, sinkronizacija bilježi njegov GitHub ID računa u komentar `# omarchy-ssh-sync` u `~/.ssh/authorized_keys`. Uklonite taj komentar da biste zaustavili sinkronizaciju, a zadržali svoje ograničene ključeve.

GitHub uklanja ključeve koji s njim nisu korišteni godinu dana. Računalo koje se ikada prijavljuje samo na vaša druga računala otpasti će na taj način, a sljedeća sinkronizacija uklonit će mu pristup.

## SSH agent

Na računalu s TPM-om Omarchy odmah po instalaciji pokreće SSH agenta: TPM agenta, koji drži ključ ovog računala. Ostali ključevi koje dodate naredbom `ssh-add` idu dalje na OpenSSH-ov vlastiti agent iza njega, pa jedan agent poslužuje oboje, a zaporku ključa upisujete jednom po prijavi.

Ako ste prije postavili stariji gcr agent, Omarchy ga je ostavio na miru. Odaberite _Postavljanje > Sigurnost > SSH > Prebaci SSH na TPM_ da biste prešli, zatim se odjavite i ponovno prijavite. Stvara ključ ovog računala, a ako `~/.ssh/config` šalje ssh na gcr, usmjerava taj redak na TPM agenta i zadržava staru datoteku kao `~/.ssh/config.bak`. Pokrenite `ssh-add path/to/private-key` nakon svake prijave da biste otključali ključ koji je gcr otključavao iz vašeg privjeska ključeva.

Ako koristite 1Password za SSH, njegov redak `IdentityAgent` u `~/.ssh/config` šalje ssh mimo ključa ovog računala, a `omarchy security ssh key` to i kaže. Uklonite taj redak da biste koristili TPM ključ ili zadržite oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje kako dopustiti TPM agentu da dosegne i 1Passwordove ključeve.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušteni dolazni promet | Zašto |
| --- | --- |
| Priključak 53317 | Dijeljenje datoteka putem [LocalSend](https://localsend.org/) |
| Multicast DNS (priključak 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da pronađu jedni druge. Ondje također objavljuje ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | Standardne UFW-ove dozvole, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćeni samo na adresi Dockerova mosta (172.17.0.1), vlastitom razrješivaču računala, iz raspona privatnih adresa koje Docker daje svojim spremnicima |

Još su dvije stvari zaključane za koje biste mogli očekivati da budu otvorene:

- **SSH je isključen** dok ga ne uključite putem _Postavljanje > Sigurnost > SSH > Dopusti SSH prijave_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara priključak 22 (s ograničenjem brzine protiv napada grubom silom). _Zaustavi SSH prijave_ u istom izborniku ponovno ga isključuje.
- **Docker ne može slučajno otvoriti priključke prema svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) kako vaši spremnici ne bi bili izloženi.

## Odakle dolazi vaš softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM strojevima Arch Linux ARM-ovih) i vlastitog repozitorija paketa Omarchy. Softver možete instalirati iz AUR-a, ali osnovna instalacija to ne čini. Samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.

Omarchyjeva distribucijska infrastruktura (ISO slike, paketi Omarchy, Archovo zrcalo) smještena je na Cloudflareovom CDN-u, iza njegove DDoS zaštite, što je održava dostupnom. Sve je potpisano, pogledajte [ključeve za potpisivanje](#signing-keys).

## Predavanje stroja koji ste već koristili

Ako svoj stroj predajete nekome drugome, ne morate ga ponovno instalirati. Pokrenite _Ukloni > Vraćanje na tvorničke postavke_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite lozinku enkripcije pogona ako se traži i ponovno pokrenite sustav.

Time se briše svaki korisnički račun i sve u `/home`, odbacuju se svi paketi i promjene sustava koje ste napravili od instalacije te se briše identitet stroja: mrežne veze, ključevi glavnog računala i sve ostalo. Ono što se ponovno pokrene čarobnjak je za postavljanje s prvog pokretanja, spreman da novi vlasnik unese vlastito ime i lozinku, koja također otključava pogon ako je šifriran.

Tri stvari koje treba znati unaprijed:

- Radi tako da vraća osnovnu [snimku](48-system-snapshots.md) koju instalacijski program napravi, pa je dostupno samo na strojevima instaliranima s ISO slike Omarchy.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom pogonu briše vaše datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je ondje bilo. Ako su podaci bili osjetljivi, koristite proizvođačev postupak sigurnog brisanja pogona prije ponovne instalacije i predaje stroja.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije vraćanja. Stroj koji je premješten na systemd-boot radi Secure Boota vraća se na izvorni program za pokretanje, pa njegov sljedeći vlasnik postavlja Secure Boot od početka.

## Ključevi za potpisivanje

Svaka ISO slika i paket Omarchyja potpisani su, pa možete provjeriti da je ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve potpise ISO slika i pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i način je na koji svaka buduća promjena ključa dolazi do vašeg stroja.

Potpis za svako izdanje ISO slike možete pronaći dodavanjem `.sig` njegovu URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO slike kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da vaše računalo provjeri jesu li program za pokretanje (mali program koji pokreće Omarchy) i jezgra potpisani prije nego što ih pokrene, pa se ništa neovlašteno izmijenjeno ne može učitati pri pokretanju. Ne trebate ga za svakodnevnu uporabu, ali neke igre trebaju, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD računala te na UEFI ARM64 strojevima s TPM 2.0, ARM SMMU i potpisanom ARM64 jezgrom (`linux-omarchy-efi-signed`, kao što su podržana Snapdragon prijenosna računala). Nije dostupan na Macovima, Raspberry Piju, Steam Decku, HP ZBook Ultra G3a 16 ili ARM strojevima bez TPM 2.0 ili upravljanja ključevima UEFI Secure Boota. ZBooku treba zaobilazno rješenje za mirovanje koje je u sukobu sa Secure Bootom.

Najlakši način da ga postavite je _Postavljanje > Sigurnost > Secure Boot_ u izborniku Omarchy (`Super + Space`), koji vas vodi kroz postavljanje i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku isto su to učinjeno ručno. Na MSI pločama također provjerite unaprijed postavljenu postavku firmvera u koraku 4 odjeljka [Uključivanje Secure Boota](#turn-on-secure-boot).

Nekoliko koraka događa se u vašim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće sustav ravno u njega.

### Prije nego što počnete

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjerite svako od ovoga:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u svojim UEFI postavkama.
- **Ažurno?** Pokrenite `omarchy update` i ponovno pokrenite sustav ako to zatraži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često nazvan Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje ono što uređaji mogu dosegnuti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li očistiti ključeve Secure Boota?** Vaše UEFI postavke moraju vam to dopustiti. Neka prijenosna računala, poput mnogih Razer Bladeova, to ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Još uvijek na Limineu s MBR diskom?** Prije nego što se Omarchy može prebaciti na systemd-boot za Secure Boot, disk koji drži vašu particiju sustava EFI mora koristiti GPT. Prebacivanje se zaustavlja prije unošenja promjena ako pronađe MBR (`dos`).
- **Koji program za pokretanje?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik, a ne korake u nastavku, jer prvo premješta vaše računalo na systemd-boot, program za pokretanje koji Secure Boot treba. To zahtijeva dva ponovna pokretanja i ne može se poništiti. Premještanje briše vaše starije snimke, a Windows može otpasti s izbornika za pokretanje, pa se prije početka pobrinite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows.

### Uključivanje Secure Boota

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako prijavi problem, popravite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili upravljate svojim ključevima pomoću `sbctl`, preskočite na korak 3. Ako se oslanjate na druge prilagođene ključeve Secure Boota, stanite ovdje i provjerite s onim tko upravlja tim ključevima. Njihovo brisanje može spriječiti pokretanje drugog operacijskog sustava. U suprotnom ponovno pokrenite sustav u svoje UEFI postavke naredbom `systemctl reboot --firmware-setup`, očistite sve ključeve Secure Boota kako je prikazano u tablici u nastavku, zatim spremite i izađite.

3. Natrag u Omarchyju upišite ključeve Secure Boota:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 ponovno pokrenite sustav ravno u UEFI postavke naredbom `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju odmah nakon **Clear All Secure Boot Keys** HP-ov firmver može jednom izbrisati novouvrštene ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađite bez spremanja, još jednom upišite ključeve, zatim omogućite **Secure Boot** u UEFI-ju. Na drugim modelima ponovno pokrenite sustav normalno.

4. Većina računala sama uključi Secure Boot nakon ovoga. Ako vaše to ne učini, uključite ga u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**.

   Na MSI pločama, ako vaše UEFI postavke imaju opciju **Secure Boot Preset**, pobrinite se da je postavljena na **Maximum Security**, čak i ako se Secure Boot automatski uključio. Učinite to prije nastavka BitLockera ako ste ga obustavili. Unaprijed postavljena postavka **Hardware/OS Compatibility** može dopustiti komponente za pokretanje koje ne prođu provjere potpisa.

5. Provjerite radi li. Svaki redak trebao bi reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva Secure Boota

Odaberite opciju koja briše **sve** ključeve. Nemojte odabrati **Restore Factory Keys**, **Reset All Keys** ili **Reset BIOS Defaults**. Nazivi izbornika razlikuju se među modelima, pa provjerite priručnik svog računala ako ga ne možete pronaći.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogućite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Na modelima s InsydeH2O izbornikom _Security_ (kao što je XPS 13 DX13260) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ omogućite **Custom Mode** i postavite **Delete all Keys** na **YES**; prihvatite svaki potvrdni kod prikazan pri ponovnom pokretanju. Pogledajte [Rješavanje problema](#troubleshooting). Ako zaslon nakon toga pri pokretanju ostane crn na stolnom računalu s grafičkom karticom, priključite monitor u matičnu ploču umjesto toga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdite kada se ponovno pokrenete. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je Windowsova enkripcija diska i može zatražiti svoj ključ za oporavak kada se postavljanje pokretanja promijeni. Pa ako također koristite Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustava je ovdje dovoljna. Instalacija Omarchyja pokraj Windowsa drukčija je: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovom računalu. Zatim, prije mijenjanja bilo kojih UEFI postavki, otvorite terminal kao administrator u Windowsu i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje vašeg računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključivanje Secure Boota

1. Ako koristite Windows s BitLockerom, [prvo ga obustavite](#windows-and-bitlocker).
2. Ponovno pokrenite sustav u svoje UEFI postavke naredbom `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Popravak |
|---|---|
| Provjera spominje DKMS module | DKMS moduli su upravljački programi koje je vaše računalo samo izgradilo, a Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji navodi i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom verzijom, kao što je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi trebaju da `linux-omarchy` bude vaša jedina jezgra i da nije zadržana od ažuriranja. |
| Nedostaje TPM 2.0 | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU je nedostupan | Uključite **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite sustav. |
| Pogreška `immutable` ključa tijekom upisivanja | Vaš je firmver možda očistio samo jedan ključ. Ako postavljate s novim ključevima, koristite opciju koja briše **sve** ključeve Secure Boota. |
| Postavljanje vas stalno traži da očistite ključeve ili UEFI nudi samo **Audit Mode** | Na zahvaćenom Dellovu firmveru očistite sve ključeve Secure Boota i odaberite **Audit Mode** u UEFI-ju. Na firmveru XPS 13 DX13260 InsydeH2O (kartica _Security_) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ postavite **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** te prihvatite potvrdni kod prikazan pri ponovnom pokretanju. Provedba Secure Boota ostaje isključena dok je firmver u načinu Audit Mode. Pokrenite Omarchy i otvorite _Postavljanje > Sigurnost > Secure Boot_. Odaberite **Re-enroll Secure Boot keys** ako se ponudi, zatim potvrdite **Enable Secure Boot now?** i slijedite upute čarobnjaka za ponovno pokretanje. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, kao što je `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokrenite `sudo omarchy boot secure status` i koristite `sudo sbctl remove-file <path>` za svaku stazu navedenu u retku `sbctl tracking`. Ako pogreška navodi jezgru, ponovno je instalirajte naredbom `sudo pacman -S linux-omarchy`. Ako navodi program za učitavanje, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Nemojte koristiti `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | Prvo [isključite Secure Boot](#turn-off-secure-boot). |
