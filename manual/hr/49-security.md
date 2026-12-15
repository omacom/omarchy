# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operacijski sustav koji možeš koristiti za _Pravi posao_ u _Stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne krize. Odmah nakon instalacije, bez ikakvog postavljanja s tvoje strane:

- **Trenutačna ISO slika sustava Omarchy šifrira tvoj sustav i datoteke.** Koristi LUKS, standardno šifriranje diska na Linuxu. Tvoja lozinka diska štiti tvoje datoteke ako ti računalo izgube ili ukradu. Starije instalacije možda su postavljene bez šifriranja.
- **Vatrozid je uključen.** Sav dolazni promet je blokiran osim onog malog dijela koji kućnoj mreži treba. Pogledaj [vatrozid](#the-firewall).
- **Sigurnosne ispravke stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, rolling je distribucija, pa je ispravak za bilo koju ranjivost dostupan čim je zapakiran. Pokreni `omarchy update` i imaš ga.
- **Tvoj softver dolazi s kratkog popisa izvora.** Pogledaj [odakle dolazi tvoj softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možeš promijeniti: tvoje lozinke, kada ih računalo traži, kako predati računalo drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledaj [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava disk pri pokretanju, druga je za prijavu i `sudo`. Postavljanje ih čini jednakima, a _Ažuriranje > Lozinka_ u izborniku Omarchy (`Super + Space`) mijenja obje zajedno, pa ostaju jednake. Pita za trenutačnu lozinku diska, zatim za novu, mijenja lozinku diska i zatim postavlja tvoju lozinku za prijavu da se podudara.

- Na računalu bez šifriranja diska mijenja samo tvoju lozinku za prijavu.
- Ako se promjena prekine, ponovno pokreni _Ažuriranje > Lozinka_. Pita za lozinku koja sada otključava disk, dovršava promjenu i postavlja tvoju lozinku za prijavu na nju.
- Za promjenu lozinke drugog šifriranog diska pokreni `omarchy drive password` u terminalu.

## sudo bez lozinke

Ponekad želiš da `sudo` prestane pitati, najčešće kad AI agent za tebe obavlja dugačak dio posla na sustavu. _Postavljanje > Sigurnost > sudo bez lozinke_ pita koliko dugo dopustiti pristup: **15 minuta**, **1 sat**, **1 dan** ili **Trajno**. Crvena ikona upozorenja pojavljuje se pokraj ostalih pokazatelja u gornjoj traci dok je pristup aktivan. Klikni je ili ponovno pokreni naredbu da pristup isključiš. Možeš proslijediti i vlastiti broj minuta (od 1 do 1440) s `omarchy security passwordless sudo 30` ili upotrijebiti `omarchy security passwordless sudo permanent`.

Vremenski ograničen pristup automatski istječe, uključujući odmah nakon nastavka iz obustave koja je prešla rok. Ponovno pokretanje računala završava ga ranije. Trajni pristup preživljava ponovna pokretanja i ostaje omogućen dok ga ne onemogućiš.

Ažuriranje sustava Omarchy može ranije završiti vremenski ograničen pristup. A ako naredba prijavi pogrešku autorizacije ili čišćenja, riješi je prije novog pokušaja: pogreška ne znači da je pristup bez lozinke isključen.

Budi bistre glave oko ovoga: dok je uključen, sve što radi kao tvoj korisnik može sve raditi kao root bez pitanja. To je cijela poanta, a to je i cijeli rizik.

## Prijava bez lozinke

Neka računala moraju se pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje si predao agentu. _Postavljanje > Sigurnost > Prijava bez lozinke_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće ravno na tvoju radnu površinu, za **Sljedeće pokretanje**, **Sljedeća 3 pokretanja** ili **Uvijek**. Buđenje iz spavanja također prestaje pitati za tvoju lozinku. Pokreni to ponovno da isključiš, što uklanja ključ s diska.

Dok je uključeno, šifriranje više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključi ga samo onoliko dugo koliko ti treba. (Za instalacije takvih računala bez nadzora pogledaj [instalacije bez nadzora](06-unattended-installs.md).)

## SSH ključevi

Svako računalo s TPM-om, sigurnosnim čipom ugrađenim u većinu prijenosnih računala od 2016., može imati vlastiti SSH ključ, vezan za taj čip. Ništa tajno nikada se ne kopira između tvojih računala, a gubitak prijenosnog računala znači uklanjanje jednog ključa. Pokreni `omarchy security ssh key` da vidiš javni ključ ovog računala. Prvi put ga stvara.

Ključ radi bez zaporke ili upita, a njegova je datoteka beskorisna na bilo kojem drugom računalu, pa ga se ne može kopirati i koristiti drugdje. Program koji radi kao ti na ovom računalu i dalje ga može koristiti dok radi. TPM ključevi su ECDSA, a ne Ed25519, što i GitHub i OpenSSH prihvaćaju.

Računalo bez TPM-a, kao što je Apple Silicon Mac, od sustava Omarchy ne dobiva ključ. Donesi vlastiti, sa zaporkom.

Za korištenje ključa između tvojih računala prijavi se s `gh auth login` da se u izborniku SSH prikažu Objavi i Opozovi.

1. Odaberi _Postavljanje > Sigurnost > SSH > Objavi SSH ključ na GitHub_ na svakom računalu ili pokreni `omarchy security ssh publish`. Stvara ključ ako ga još nema, kopira ga i otvara stranicu GitHuba za njegovo dodavanje. Naslovi ga imenom računala, pa ih možeš razlikovati. To ti također omogućuje `git push` putem SSH-a.
2. Na računalu na koje se želiš prijaviti odaberi _Postavljanje > Sigurnost > SSH > Dopusti SSH prijave_ i odaberi preuzimanje svojih ključeva s GitHuba.
3. Kad dodaš ili povučeš računalo, odaberi _Postavljanje > Sigurnost > SSH > Sinkroniziraj SSH ključeve s GitHuba_ (ili pokreni `omarchy security ssh sync`) na onima na koja se prijavljuješ. Dodaje ključeve objavljene od tada i uklanja one koje si izbrisao s GitHuba. Ključevi koje si dodao ručno ostaju netaknuti. Svaki račun prikvačen je za svoj GitHub ID računa, pa ako netko drugi ikada preuzme tvoje korisničko ime, sinkronizacija odbija radije nego da pusti njihove ključeve unutra. Nakon preimenovanja vlastitog računa sinkroniziraj novo ime.

Za povlačenje računala ili odsijecanje onoga koje si izgubio odaberi _Postavljanje > Sigurnost > SSH > Opozovi SSH ključ na GitHubu_ (ili pokreni `omarchy security ssh revoke`). Otvara stranicu GitHuba s tvojim ključevima i prikazuje otisak ovog računala, pa možeš izbrisati pravi, a zatim sinkronizirati kao u 3. koraku. Ako izbrišeš posljednji ključ na svom računu GitHuba, sinkronizacija odbija radije nego da te zaključa van, pa ručno ukloni njegovu liniju `github:` iz `~/.ssh/authorized_keys`.

Ako svaki ključ na sinkroniziranom računu već ima lokalna SSH ograničenja, sinkronizacija bilježi njegov GitHub ID računa u komentaru `# omarchy-ssh-sync` u `~/.ssh/authorized_keys`. Ukloni taj komentar da prestaneš sinkronizirati, a zadržiš svoje ograničene ključeve.

GitHub uklanja ključeve koji s njim nisu korišteni godinu dana. Računalo koje se ikada prijavljuje samo na tvoja druga računala otpasti će na taj način, a sljedeća sinkronizacija uklanja mu pristup.

## SSH agent

Na računalu s TPM-om Omarchy odmah nakon instalacije pokreće SSH agenta: TPM agenta, koji drži ključ ovog računala. Ostali ključevi koje dodaš s `ssh-add` idu dalje na vlastitog agenta sustava OpenSSH iza njega, pa jedan agent poslužuje oboje, a zaporku ključa upisuješ jednom po prijavi.

Ako si prije postavio stariji gcr agent, Omarchy ga je ostavio na miru. Odaberi _Postavljanje > Sigurnost > SSH > Prebaci SSH na TPM_ za prelazak, a zatim se odjavi i ponovno prijavi. Stvara ključ ovog računala, a ako `~/.ssh/config` šalje ssh na gcr, usmjerava tu liniju na TPM agenta i čuva staru datoteku kao `~/.ssh/config.bak`. Pokreni `ssh-add path/to/private-key` nakon svake prijave da otključaš ključ koji je gcr nekada otključavao iz tvog privjeska ključeva.

Ako koristiš 1Password za SSH, njegova linija `IdentityAgent` u `~/.ssh/config` šalje ssh pokraj ključa ovog računala, a `omarchy security ssh key` to kaže. Ukloni tu liniju da koristiš TPM ključ ili zadrži oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje kako pustiti TPM agenta da dosegne i ključeve sustava 1Password.

## Vatrozid

Vatrozid je uključen prema zadanim postavkama i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušteno unutra | Zašto |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dijeljenje datoteka |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na tvojoj mreži da pronađu jedni druge. Ondje objavljuje i ime tvog računala. |
| Ping, DHCP i UPnP otkrivanje | Standardne dozvole sustava UFW, uključujući dobivanje adrese od tvog usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćeno samo na adresi Docker mosta (172.17.0.1), vlastitom razrješitelju računala, iz privatnih raspona adresa koje Docker daje svojim spremnicima |

Još dvije stvari zaključane su, a možda bi očekivao da budu otvorene:

- **SSH je isključen** dok ga ne uključiš putem _Postavljanje > Sigurnost > SSH > Dopusti SSH prijave_, što autorizira tvoj SSH ključ, isključuje prijave lozinkom i tek tada otvara port 22 (ograničene brzine protiv grubog napadanja). _Zaustavi SSH prijave_ u istom izborniku ponovno ga isključuje.
- **Docker ne može slučajno otvoriti portove svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) da tvoji spremnici ne budu izloženi.

## Odakle dolazi tvoj softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz vlastitih repozitorija sustava Arch core/extra/multilib (sustava Arch Linux ARM na ARM računalima) i vlastitog repozitorija Omarchy Package Repository. Softver možeš instalirati iz AUR-a, ali osnovna instalacija to ne čini. Samo nekoliko neobaveznih instalacija, poput preglednika trećih strana, povlači iz AUR-a.

Distribucijska infrastruktura sustava Omarchy (ISO slike, paketi Omarchy, zrcalo sustava Arch) smještena je na CDN-u sustava Cloudflare, iza njegove DDoS zaštite, što je održava dostupnom. Sve je potpisano, pogledaj [ključeve za potpisivanje](#signing-keys).

## Predavanje računala koje si već koristio

Ako svoje računalo predaješ nekome drugome, ne moraš ga ponovno instalirati. Pokreni _Ukloni > Vraćanje na tvorničke postavke_ u izborniku Omarchy, upiši `reset` za potvrdu, unesi lozinku za šifriranje diska ako te pita i ponovno pokreni.

To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje si napravio od instalacije i čisti identitet računala: mrežne veze, ključeve domaćina i sve. Ono što se ponovno pojavi čarobnjak je za postavljanje s prvog pokretanja, spreman za novog vlasnika da unese vlastito ime i lozinku, što također otključava disk ako je šifriran.

Tri stvari koje treba prvo znati:

- Radi vraćanjem osnovne [snimke sustava](48-system-snapshots.md) koju instalacijski program napravi, pa je dostupno samo na računalima instaliranim s ISO slike sustava Omarchy.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom disku briše tvoje datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je ondje bilo. Ako su podaci bili osjetljivi, upotrijebi postupak sigurnog brisanja proizvođača diska prije ponovne instalacije i predaje računala.
- Ako si uključio Secure Boot, [isključi ga](#turn-off-secure-boot) prije vraćanja. Računalo koje je prebačeno na systemd-boot zbog Secure Boota vraća se na izvorni pokretač, pa njegov sljedeći vlasnik postavlja Secure Boot od početka.

## Ključevi za potpisivanje

Svaka ISO slika i paket sustava Omarchy potpisani su, pa možeš provjeriti da je ono što si preuzeo ono što je Omarchy objavio. Javni ključ za sve potpise ISO slika i pakete repozitorija Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjeri na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i način je na koji svaka buduća promjena ključa stiže na tvoje računalo.

Potpis za bilo koje izdanje ISO slike možeš pronaći dodavanjem `.sig` na njegov URL, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO slike kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da tvoje računalo provjeri da su pokretač (mali program koji pokreće Omarchy) i kernel potpisani prije nego što ih pokrene, pa se pri pokretanju ne može učitati ništa neovlašteno izmijenjeno. Ne treba ti za svakodnevnu upotrebu, ali nekim igrama treba, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD PC računala i na UEFI ARM64 računalima s TPM 2.0, ARM SMMU i potpisanim ARM64 kernelom (`linux-omarchy-efi-signed`, poput podržanih Snapdragon prijenosnih računala). Nije dostupan na Macovima, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ili ARM računalima bez TPM 2.0 ili upravljanja ključevima za UEFI Secure Boot. ZBook treba zaobilazno rješenje za spavanje koje je u sukobu sa Secure Bootom.

Najlakši način da ga postaviš je _Postavljanje > Sigurnost > Secure Boot_ u izborniku Omarchy (`Super + Space`), što te vodi kroz postavljanje i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika ondje nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku isto su to učinjeno ručno. Na MSI pločama također provjeri unaprijed postavljenu postavku firmvera u 4. koraku odjeljka [Uključi Secure Boot](#turn-on-secure-boot).

Nekoliko koraka događa se u tvojim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće ravno u njega.

### Prije nego što počneš

Znaj čega se odričeš:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke sustava ne mogu se vratiti.

Zatim provjeri svaku od ovih stavki:

- **Windows s BitLockerom?** [Obustavi BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u svojim UEFI postavkama.
- **Ažurno?** Pokreni `omarchy update` i ponovno pokreni ako te to zatraži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključi **TPM 2.0**, sigurnosni čip u tvom računalu (često zvan Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje što uređaji mogu dosegnuti u memoriji (Intel VT-d ili AMD-Vi).
- **Možeš li očistiti ključeve za Secure Boot?** Tvoje UEFI postavke moraju ti to dopustiti. Neka prijenosna računala, poput mnogih Razer Blade, to ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Još uvijek na Limineu s MBR diskom?** Prije nego što Omarchy može prebaciti na systemd-boot zbog Secure Boota, disk koji drži tvoju EFI sistemsku particiju mora koristiti GPT. Prebacivanje se zaustavlja prije unošenja promjena ako pronađe MBR (`dos`).
- **Koji pokretač?** Pokreni `omarchy boot backend`. Ako kaže `limine`, moraš koristiti izbornik, a ne korake u nastavku, jer prvo prebacuje tvoje računalo na systemd-boot, pokretač koji Secure Boot treba. To zahtijeva dva ponovna pokretanja i ne može se poništiti. Prebacivanje briše tvoje starije snimke sustava, a Windows može otpasti s izbornika za pokretanje, pa se pobrini da vlastiti izbornik za pokretanje tvog računala može pokrenuti Windows prije nego što počneš.

### Uključi Secure Boot

1. Provjeri je li tvoje računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spreman si. Ako prijavi problem, riješi ga (pogledaj [Rješavanje problema](#troubleshooting)) i ponovno pokreni provjeru.

2. Ako si već postavio Omarchy Secure Boot i zadržao njegove ključeve ili upravljaš svojim ključevima s `sbctl`, preskoči na 3. korak. Ako se oslanjaš na druge prilagođene ključeve za Secure Boot, stani ovdje i provjeri s onim tko upravlja tim ključevima. Njihovo brisanje može spriječiti pokretanje drugog operacijskog sustava. U suprotnom se ponovno pokreni u svoje UEFI postavke s `systemctl reboot --firmware-setup`, očisti sve ključeve za Secure Boot kako je prikazano u tablici u nastavku, a zatim spremi i izađi.

3. Natrag u sustavu Omarchy upiši ključeve za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 ponovno se pokreni ravno u UEFI postavke s `systemctl reboot --firmware-setup` i postavi **Secure Boot** na **Enabled** prije pokretanja sustava Omarchy. Pri prvom pokretanju odmah nakon **Clear All Secure Boot Keys** HP firmver može jednom obrisati novoupisane ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađi bez spremanja, upiši još jednom, a zatim omogući **Secure Boot** u UEFI-ju. Na drugim modelima ponovno pokreni normalno.

4. Većina računala sama uključi Secure Boot nakon ovoga. Ako tvoje to ne učini, uključi ga u svojim UEFI postavkama. Na ASUS pločama također postavi **OS Type** na **Windows UEFI Mode**.

   Na MSI pločama, ako tvoje UEFI postavke imaju opciju **Secure Boot Preset**, pobrini se da je postavljena na **Maximum Security**, čak i ako se Secure Boot automatski uključio. Učini to prije nastavka BitLockera ako si ga obustavio. Unaprijed postavljena postavka **Hardware/OS Compatibility** može dopustiti komponente za pokretanje koje ne prođu provjere potpisa.

5. Provjeri da radi. Svaka linija mora reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako si obustavio BitLocker, pokreni Windows i [ponovno ga uključi](#windows-and-bitlocker).

### Brisanje ključeva za Secure Boot

Odaberi opciju koja briše **sve** ključeve. Nemoj odabrati **Restore Factory Keys**, **Reset All Keys** ili **Reset BIOS Defaults**. Nazivi izbornika razlikuju se među modelima, pa provjeri priručnik svog računala ako to ne možeš pronaći.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogući **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Na modelima s izbornikom _Security_ sustava InsydeH2O (poput XPS 13 DX13260) postavi **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ omogući **Custom Mode** i postavi **Delete all Keys** na **YES**; prihvati svaki potvrdni kôd prikazan pri ponovnom pokretanju. Pogledaj [Rješavanje problema](#troubleshooting). Ako zaslon nakon toga pri pokretanju na stolnom računalu s grafičkom karticom ostane crn, uključi monitor u matičnu ploču umjesto toga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavi **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavi **Secure Boot Mode** na **Custom**, isključi **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavi **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovori ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavi **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdi kad se ponovno pokreneš. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je šifriranje diska sustava Windows i može zahtijevati svoj ključ za oporavak kad se postavke pokretanja promijene. Pa ako također koristiš Windows s BitLockerom, obustavi ga dok postavljaš Secure Boot. (Obustavljanje je ovdje dovoljno. Instaliranje sustava Omarchy pokraj Windowsa drukčije je: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremi svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovo računalo. Zatim, prije mijenjanja bilo kojih UEFI postavki, otvori terminal kao administrator u Windowsu i pokreni:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad budeš spreman ponovno uključiti BitLocker, pokreni Windows iz vlastitog izbornika za pokretanje svog računala i pokreni ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključi Secure Boot

1. Ako koristiš Windows s BitLockerom, [prvo ga obustavi](#windows-and-bitlocker).
2. Ponovno se pokreni u svoje UEFI postavke s `systemctl reboot --firmware-setup` i postavi **Secure Boot** na **Disabled**.
3. Natrag u sustavu Omarchy pokreni:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako si obustavio BitLocker, pokreni Windows i [ponovno ga uključi](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli upravljački su programi koje je tvoje računalo samo izgradilo, a Secure Boot ih ne može učitati. Ukloni paket `-dkms` koji navodi i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijeni potpisanom inačicom sustava Omarchy, poput `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokreni `omarchy install gaming xbox-controllers`. Potpisani upravljački programi trebaju da `linux-omarchy` bude tvoj jedini kernel i da nije zadržan od ažuriranja. |
| Nedostaje TPM 2.0 | Uključi **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberi **SHA-256**. |
| IOMMU je nedostupan | Uključi **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokreni `sudo omarchy boot rebuild` i ponovno pokreni. |
| Pogreška `immutable` ključa tijekom upisivanja | Tvoj firmver možda je očistio samo jedan ključ. Ako postavljaš s novim ključevima, upotrijebi opciju koja briše **sve** ključeve za Secure Boot. |
| Postavljanje te stalno traži da očistiš ključeve ili UEFI nudi samo **Audit Mode** | Na pogođenom Dell firmveru očisti sve ključeve za Secure Boot i odaberi **Audit Mode** u UEFI-ju. Na firmveru XPS 13 DX13260 InsydeH2O (kartica _Security_) postavi **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ postavi **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** te prihvati potvrdni kôd prikazan pri ponovnom pokretanju. Provedba Secure Boota ostaje isključena dok je firmver u Audit Mode. Pokreni Omarchy i otvori _Postavljanje > Sigurnost > Secure Boot_. Odaberi **Ponovno upiši ključeve za Secure Boot** ako se ponudi, zatim potvrdi **Omogućiti Secure Boot sada?** i slijedi upute čarobnjaka za ponovno pokretanje. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključi **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama također postavi **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, poput `sbctl sign`, ponovno je potpisao datoteke za pokretanje sustava Omarchy. Pokreni `sudo omarchy boot secure status` i upotrijebi `sudo sbctl remove-file <path>` za svaku putanju navedenu na liniji `sbctl tracking`. Ako pogreška imenuje kernel, ponovno ga instaliraj s `sudo pacman -S linux-omarchy`. Ako imenuje učitavač, pokreni `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokreni `sudo omarchy boot rebuild`. Nemoj koristiti `sbctl sign` na datotekama sustava Omarchy. |
| Vraćanje na tvorničke postavke ili vraćanje snimke sustava odbija se pokrenuti | [Prvo isključi Secure Boot](#turn-off-secure-boot). |
