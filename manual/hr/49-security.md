# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo treba biti operativni sustav koji možete koristiti za _Pravi posao_ u _Stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Odmah nakon instalacije, bez ikakvog postavljanja s vaše strane:

- **Aktualni Omarchy ISO šifrira vaš sustav i datoteke.** Koristi LUKS, standardno šifriranje diska na Linuxu. Lozinka vašeg diska štiti vaše datoteke ako se računalo izgubi ili bude ukradeno. Starije instalacije možda su postavljene bez šifriranja.
- **Vatrozid je uključen.** Sav dolazni promet blokiran je osim onog malog dijela koji kućna mreža treba. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosne ispravke stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, distribucija je s neprekidnim izdanjima, pa je ispravak za bilo koju ranjivost dostupan čim je zapakiran. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možete promijeniti: vaše lozinke, kada ih računalo traži, kako predati računalo drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava pogon pri pokretanju, a druga je za prijavu i `sudo`. Postavljanje ih čini jednakima, a _Ažuriranje > Lozinka_ u izborniku Omarchy (`Super + Space`) mijenja obje zajedno, pa ostaju jednake. Traži trenutačnu lozinku pogona, zatim novu, mijenja lozinku pogona, a zatim vašu lozinku za prijavu postavlja da joj odgovara.

- Na računalu bez šifriranja pogona mijenja samo vašu lozinku za prijavu.
- Ako promjena bude prekinuta, ponovno pokrenite _Ažuriranje > Lozinka_. Traži lozinku koja sada otključava pogon, dovršava promjenu i postavlja vašu lozinku za prijavu na nju.
- Za promjenu lozinke drugog šifriranog pogona pokrenite `omarchy drive password` u terminalu.

## Sudo bez lozinke

Ponekad želite da `sudo` prestane pitati, najčešće kada AI agent za vas obavlja dugotrajan sustavni posao. _Postavljanje > Sigurnost > Sudo bez lozinke_ to uključuje, i ostaje uključeno, i nakon ponovnog pokretanja, dok ga ne isključite. Crvena ikona upozorenja stoji uz ostale pokazatelje u gornjoj traci cijelo to vrijeme. Kliknite je ili ponovno pokrenite naredbu da biste isključili sudo bez lozinke. Iz terminala to je `omarchy security passwordless sudo`.

Ako naredba javi pogrešku autorizacije ili čišćenja, riješite je prije ponovnog pokušaja: pogreška ne znači da je sudo bez lozinke isključen.

Budite jasni prema sebi oko ovoga: dok je uključeno, sve što radi kao vaš korisnik može raditi sve kao root bez pitanja. To je cijela poanta, i to je i cijeli rizik.

## Zaključavanje diska

Na računalu sa sigurnosnim čipom TPM 2.0, _Postavljanje > Sigurnost > Zaključavanje diska_ veže vaš šifrirani disk uz ovo računalo. I dalje pri pokretanju upisujete istu lozinku diska, ali ona djeluje samo zajedno s čipom, pa netko tko izvadi disk ili ga kopira ne može ga otvoriti samo lozinkom. Nova instalacija obično to sama uključuje kada računalo to podržava, ali ostavlja isključeno na šifriranom disku koji ste sami pripremili.

Uključivanje vam daje ključ za oporavak, osim ako ga disk već ima. Spremite ga u svoj upravitelj lozinki: otvara disk ako čip ikada bude resetiran ili zamijenjen. Ponovno odaberite Zaključavanje diska da biste ga isključili, što biste trebali učiniti prije premještanja diska u drugo računalo ili zamjene matične ploče. U terminalu `omarchy security tpm` radi isto.

## Prijava bez lozinke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Postavljanje > Sigurnost > Prijava bez lozinke_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće ravno na vašu radnu površinu. Buđenje iz mirovanja također prestaje tražiti vašu lozinku. Ostaje uključeno, s crvenom ikonom upozorenja u gornjoj traci, dok ne kliknete tu ikonu ili ga ponovno ne pokrenete da biste ga isključili, što uklanja ključ s diska.

Dok je uključeno, šifriranje više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam treba. (Za instalacije takvih računala bez nadzora pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH ključevi

Svako računalo s TPM-om, sigurnosnim čipom ugrađenim u većinu prijenosnih računala od 2016., može imati vlastiti SSH ključ, vezan uz taj čip. Ništa tajno nikada se ne kopira između vaših računala, a gubitak prijenosnog računala znači uklanjanje jednog ključa. Pokrenite `omarchy security ssh key` da biste vidjeli javni ključ ovog računala. Prvi put ga stvara.

Ključ radi bez pristupne fraze ili upita, a njegova je datoteka beskorisna na bilo kojem drugom računalu, pa se ne može kopirati i koristiti drugdje. Program koji radi kao vi na ovom računalu i dalje ga može koristiti dok radi. TPM ključevi su ECDSA, a ne Ed25519, što i GitHub i OpenSSH prihvaćaju.

Računalo bez TPM-a, kao što je Apple Silicon Mac, od Omarchyja ne dobiva ključ. Donesite vlastiti, s pristupnom frazom.

Za korištenje ključa između vaših računala prijavite se naredbom `gh auth login` da bi se u SSH izborniku prikazale mogućnosti Publish i Revoke.

1. Odaberite _Postavljanje > Sigurnost > SSH > Objavi ključ na GitHub_ na svakom računalu ili pokrenite `omarchy security ssh publish`. Stvara ključ ako ga još nema, kopira ga i otvara GitHubovu stranicu za njegovo dodavanje. Naslovite ga imenom računala kako biste ih mogli razlikovati. To vam također omogućuje `git push` putem SSH-a.
2. Na računalu na koje se želite prijaviti odaberite _Postavljanje > Sigurnost > SSH > Dopusti prijave_ i odaberite preuzimanje svojih ključeva s GitHuba.
3. Kada dodate ili umirovite računalo, odaberite _Postavljanje > Sigurnost > SSH > Sinkroniziraj ključeve s GitHuba_ (ili pokrenite `omarchy security ssh sync`) na onima na koja se prijavljujete. Dodaje ključeve objavljene u međuvremenu i uklanja one koje ste izbrisali s GitHuba. Ključevi koje ste dodali ručno ostaju netaknuti. Svaki račun vezan je uz svoj GitHub ID računa, pa ako netko drugi ikada preuzme vaše korisničko ime, sinkronizacija odbija umjesto da pusti njihove ključeve. Nakon preimenovanja vlastitog računa sinkronizirajte novo ime.

Za umirovljenje računala ili odsijecanje izgubljenog odaberite _Postavljanje > Sigurnost > SSH > Opozovi ključ na GitHubu_ (ili pokrenite `omarchy security ssh revoke`). Otvara GitHubovu stranicu vaših ključeva i prikazuje otisak ovog računala kako biste mogli izbrisati pravi, zatim sinkronizirajte kao u koraku 3. Ako izbrišete posljednji ključ na svom GitHub računu, sinkronizacija odbija umjesto da vas zaključa van, pa ručno uklonite njegov redak `github:` iz `~/.ssh/authorized_keys`.

Ako svaki ključ na sinkroniziranom računu već ima lokalna SSH ograničenja, sinkronizacija bilježi njegov GitHub ID računa u komentaru `# omarchy-ssh-sync` u `~/.ssh/authorized_keys`. Uklonite taj komentar da biste prestali sinkronizirati, a zadržali ograničene ključeve.

GitHub uklanja ključeve koji s njim nisu korišteni godinu dana. Računalo koje se ikada prijavljuje samo na vaša druga računala otpasti će na taj način, a sljedeća sinkronizacija uklonit će mu pristup.

## SSH agent

Na računalu s TPM-om Omarchy odmah pokreće SSH agenta: TPM agenta, koji drži ključ ovog računala. Ostali ključevi koje dodate naredbom `ssh-add` idu na OpenSSHov vlastiti agent iza njega, pa jedan agent poslužuje oba, a pristupnu frazu ključa upisujete jednom po prijavi.

Ako ste prije postavili stariji gcr agent, Omarchy ga je ostavio na miru. Odaberite _Postavljanje > Sigurnost > SSH > Prijeđi na TPM_ za prelazak, zatim se odjavite i ponovno prijavite. Stvara ključ ovog računala, a ako `~/.ssh/config` šalje ssh prema gcr, usmjerava taj redak na TPM agenta i zadržava staru datoteku kao `~/.ssh/config.bak`. Pokrenite `ssh-add path/to/private-key` nakon svake prijave da biste otključali ključ koji je gcr otključavao iz vašeg prstena ključeva.

Ako koristite 1Password za SSH, njegov redak `IdentityAgent` u `~/.ssh/config` šalje ssh pokraj ključa ovog računala, i `omarchy security ssh key` to kaže. Uklonite taj redak da biste koristili TPM ključ ili zadržite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje kako TPM agentu omogućiti da dosegne i ključeve 1Passworda.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušteno | Zašto |
| --- | --- |
| Port 53317 | Dijeljenje datoteka putem [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da se međusobno pronađu. Tamo također objavljuje ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | Standardna dopuštenja UFW-a, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćaju se samo na adresi Docker mosta (172.17.0.1), vlastitom razrješivaču računala, iz privatnih raspona adresa koje Docker daje svojim spremnicima |

Još dvije stvari zaključane su, a možda biste očekivali da budu otvorene:

- **SSH je isključen** dok ga ne uključite putem _Postavljanje > Sigurnost > SSH > Dopusti prijave_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara port 22 (ograničen po brzini protiv napada grubom silom). _Zaustavi prijave_ u istom izborniku ponovno ga isključuje.
- **Docker ne može slučajno otvoriti portove svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) da vaši spremnici ne budu izloženi.

## Odakle dolazi vaš softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima onih Arch Linux ARM-a) i vlastitog repozitorija Omarchy Package Repository. Softver možete instalirati iz AUR-a, ali osnovna instalacija to ne čini. Samo nekoliko neobaveznih instalacija, kao što su preglednici trećih strana, povlači iz AUR-a.

Infrastruktura za distribuciju Omarchyja (ISO-i, Omarchy paketi, Arch zrcalo) smještena je na Cloudflareovom CDN-u, iza njegove DDoS zaštite, što je drži dostupnom. Sve je potpisano, pogledajte [ključeve za potpisivanje](#signing-keys).

## Predaja računala koje ste već koristili

Ako svoje računalo predajete nekom drugome, ne morate ga ponovno instalirati. Pokrenite _Uklanjanje > Vraćanje na tvorničke postavke_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite lozinku za šifriranje pogona ako se traži i ponovno pokrenite.

To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije i čisti identitet računala: mrežne veze, host ključeve i sve ostalo. Ono što se pojavi jest čarobnjak za postavljanje od prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i lozinku, koja također otključava pogon ako je šifriran.

Tri stvari koje treba prvo znati:

- Radi obnovom osnovne [snimke](48-system-snapshots.md) koju instalacijski program napravi, pa je dostupan samo na računalima instaliranim iz Omarchy ISO-a.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom pogonu briše vaše datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je tamo bilo. Ako su podaci bili osjetljivi, koristite postupak sigurnog brisanja proizvođača pogona prije ponovne instalacije i predaje računala.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije resetiranja. Računalo koje je za Secure Boot premješteno na systemd-boot vraća se na izvorni bootloader, pa njegov sljedeći vlasnik postavlja Secure Boot od početka.

## Ključevi za potpisivanje

Svaki Omarchy ISO i paket je potpisan, pa možete provjeriti da je ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve potpise ISO-a i pakete Omarchy repozitorija je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i način je na koji svaka buduća promjena ključa stiže na vaše računalo.

Potpis za bilo koje izdanje ISO-a možete pronaći dodavanjem `.sig` na njegov URL, kao što su `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, kao što je `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da vaše računalo prije pokretanja provjeri jesu li bootloader (mali program koji pokreće Omarchy) i kernel potpisani, pa se ništa izmijenjeno ne može učitati pri pokretanju. Ne trebate ga za svakodnevnu uporabu, ali neke igre trebaju, kao što je [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD PC-a te na UEFI ARM64 računalima s TPM 2.0, ARM SMMU i potpisanim ARM64 kernelom (`linux-omarchy-efi-signed`, kao što su podržana Snapdragon prijenosna računala). Nije dostupan na Macovima, Raspberry Pi, Steam Decku ni ARM računalima bez TPM 2.0 ili upravljanja ključevima UEFI Secure Boota.

Najlakši način postavljanja jest _Postavljanje > Sigurnost > Secure Boot_ u izborniku Omarchy (`Super + Space`), koji vas vodi kroz postavljanje i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku isto su to učinjeno ručno. Na MSI pločama također provjerite unaprijed postavljenu postavku firmwarea u koraku 4 od [Uključivanje Secure Boota](#turn-on-secure-boot).

Nekoliko koraka događa se u vašim UEFI postavkama, zaslonu za postavljanje firmwarea koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće ravno u njega.

### Prije početka

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se obnoviti.

Zatim provjerite svaku od ovih stavki:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u svojim UEFI postavkama.
- **Ažurno?** Pokrenite `omarchy update` i ponovno pokrenite ako to traži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često nazvan Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje ono što uređaji mogu dosegnuti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li očistiti ključeve Secure Boota?** Vaše UEFI postavke moraju vam to dopustiti. Neka prijenosna računala, kao mnoga Razer Blade, ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Još ste na Limine s MBR diskom?** Prije nego što Omarchy može prijeći na systemd-boot za Secure Boot, disk koji drži vašu EFI particiju sustava mora koristiti GPT. Prelazak se zaustavlja prije bilo kakvih promjena ako pronađe MBR (`dos`).
- **Koji bootloader?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik umjesto koraka u nastavku, jer prvo premješta vaše računalo na systemd-boot, bootloader koji Secure Boot treba. To traje dva ponovna pokretanja i ne može se poništiti. Premještanje briše vaše starije snimke, a Windows može otpasti iz izbornika za pokretanje, pa se pobrinite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows prije nego što počnete.

### Uključivanje Secure Boota

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako javi problem, ispravite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili svojim ključevima upravljate pomoću `sbctl`, preskočite na korak 3. Ako se oslanjate na druge prilagođene ključeve Secure Boota, stanite ovdje i provjerite s onim tko upravlja tim ključevima. Njihovo brisanje može spriječiti pokretanje drugog operativnog sustava. U suprotnom se ponovno pokrenite u svoje UEFI postavke naredbom `systemctl reboot --firmware-setup`, očistite sve ključeve Secure Boota kao što je prikazano u tablici u nastavku, zatim spremite i izađite.

3. Natrag u Omarchyju upišite ključeve Secure Boota:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 ponovno se pokrenite ravno u UEFI postavke naredbom `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju neposredno nakon **Clear All Secure Boot Keys** HP firmware može jednom obrisati novoupisane ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađite bez spremanja, ponovno ih upišite još jednom, zatim u UEFI-u omogućite **Secure Boot**. Na ostalim modelima ponovno pokrenite normalno.

4. Većina računala nakon ovoga sama uključuje Secure Boot. Ako vaše ne, uključite ga u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**.

   Na MSI pločama, ako vaše UEFI postavke imaju mogućnost **Secure Boot Preset**, pobrinite se da je postavljena na **Maximum Security**, čak i ako se Secure Boot automatski uključio. Učinite to prije nastavljanja BitLockera ako ste ga obustavili. Unaprijed postavljena postavka **Hardware/OS Compatibility** može dopustiti komponente za pokretanje koje ne prolaze provjere potpisa.

5. Provjerite radi li. Svaki redak trebao bi reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva Secure Boota

Odaberite mogućnost koja briše **sve** ključeve. Nemojte odabrati **Restore Factory Keys**, **Reset All Keys** ni **Reset BIOS Defaults**. Imena izbornika razlikuju se među modelima, pa provjerite priručnik svog računala ako je ne možete pronaći.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: uključite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Na modelima s InsydeH2O izbornikom _Security_ (kao što je XPS 13 DX13260) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ uključite **Custom Mode** i postavite **Delete all Keys** na **YES**; prihvatite bilo koji potvrdni kod prikazan pri ponovnom pokretanju. Pogledajte [Rješavanje problema](#troubleshooting). Ako zaslon nakon toga pri pokretanju ostane crn na stolnom računalu s grafičkom karticom, umjesto toga priključite monitor u matičnu ploču. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdite pri ponovnom pokretanju. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je Windowsovo šifriranje diska i može zatražiti svoj ključ za oporavak kada se postava za pokretanje promijeni. Pa ako također koristite Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustavljanje je ovdje dovoljno. Instaliranje Omarchyja pokraj Windowsa je drugačije: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovom računalu. Zatim, prije mijenjanja bilo kakvih UEFI postavki, otvorite terminal kao administrator u Windowsu i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje vašeg računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključivanje Secure Boota

1. Ako koristite Windows s BitLockerom, [najprije ga obustavite](#windows-and-bitlocker).
2. Ponovno se pokrenite u svoje UEFI postavke naredbom `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli su upravljački programi koje je vaše računalo samo izgradilo, i Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji navede i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom verzijom, kao što je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi trebaju `linux-omarchy` kao vaš jedini kernel, i da nije zadržan od ažuriranja. |
| TPM 2.0 nedostaje | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU nije dostupan | Uključite **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite. |
| Pogreška ključa `immutable` tijekom upisa | Vaš firmware možda je očistio samo jedan ključ. Ako postavljate s novim ključevima, koristite mogućnost koja briše **sve** ključeve Secure Boota. |
| Postavljanje vas stalno traži da očistite ključeve ili UEFI nudi samo **Audit Mode** | Na pogođenom Dell firmwareu očistite sve ključeve Secure Boota i odaberite **Audit Mode** u UEFI-u. Na XPS 13 DX13260 InsydeH2O firmwareu (kartica _Security_) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ postavite **Custom Mode** na **Enabled** i **Delete all Keys** na **YES**, te prihvatite potvrdni kod prikazan pri ponovnom pokretanju. Provedba Secure Boota ostaje isključena dok je firmware u Audit Mode. Pokrenite Omarchy i otvorite _Postavljanje > Sigurnost > Secure Boot_. Odaberite **Re-enroll Secure Boot keys** ako se ponudi, zatim potvrdite **Enable Secure Boot now?** i slijedite upute čarobnjaka za ponovno pokretanje. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, kao što je `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokrenite `sudo omarchy boot secure status` i koristite `sudo sbctl remove-file <path>` za svaku putanju navedenu u retku `sbctl tracking`. Ako pogreška imenuje kernel, ponovno ga instalirajte naredbom `sudo pacman -S linux-omarchy`. Ako imenuje loader, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Nemojte koristiti `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili obnova snimke odbija se pokrenuti | [Najprije isključite Secure Boot](#turn-off-secure-boot). |
