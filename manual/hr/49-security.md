# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo je zamišljeno kao operativni sustav koji možete koristiti za _Pravi posao_ u _Stvarnom svijetu_, gdje gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Odmah nakon instalacije, bez ikakvog postavljanja s vaše strane:

- **Trenutačni Omarchy ISO šifrira vaš sustav i datoteke.** Koristi LUKS, standardnu Linuxovu enkripciju diska. Lozinka vašeg diska štiti vaše datoteke ako izgubite računalo ili vam ga ukradu. Starije instalacije možda su postavljene bez enkripcije.
- **Vatrozid je uključen.** Sav dolazni promet je blokiran, osim onog malog dijela koji je potreban kućnoj mreži. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosni popravci stižu brzo.** Arch, distribucija na kojoj je Omarchy izgrađen, distribucija je s neprekidnim ažuriranjima, pa je popravak za svaku ranjivost dostupan čim se zapakira. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja odnosi se na ono što možete promijeniti: vaše lozinke, kada ih računalo traži, kako predati računalo drugome i Secure Boot. Za prijavu otiskom prsta i FIDO2 pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje vaših lozinki

Šifrirana instalacija ima dvije lozinke: jedna otključava pogon pri pokretanju, a druga je za prijavu i `sudo`. Postavljanje ih čini istima, a _Ažuriranje > Lozinka_ u izborniku Omarchy (`Super + Space`) mijenja ih obje zajedno, pa ostaju iste. Traži trenutačnu lozinku pogona, zatim novu, mijenja lozinku pogona i zatim postavlja vašu lozinku za prijavu da se podudara.

- Na računalu bez enkripcije pogona mijenja samo vašu lozinku za prijavu.
- Ako se promjena prekine, ponovno pokrenite _Ažuriranje > Lozinka_. Traži lozinku koja sada otključava pogon, dovršava promjenu i postavlja vašu lozinku za prijavu na nju.
- Za promjenu lozinke drugog šifriranog pogona pokrenite `omarchy drive password` u terminalu.

## sudo bez lozinke

Ponekad želite da `sudo` prestane tražiti lozinku, najčešće kada AI agent za vas obavlja dugotrajan sustavski posao. _Postavljanje > Sigurnost > sudo bez lozinke_ to uključuje i ostaje uključeno, i nakon ponovnih pokretanja, dok ga ne isključite. Crvena ikona upozorenja cijelo vrijeme stoji pokraj ostalih pokazatelja u gornjoj traci. Kliknite je ili ponovno pokrenite naredbu da biste isključili sudo bez lozinke. Iz terminala je to `omarchy security passwordless sudo`.

Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije ponovnog pokušaja: pogreška ne znači da je sudo bez lozinke isključen.

Budite jasni u vezi s ovim: dok je uključeno, sve što se izvodi kao vaš korisnik može raditi sve kao root bez pitanja. To je cijela poanta, a to je i cijeli rizik.

## Zaključavanje diska

Na računalu sa sigurnosnim čipom TPM 2.0, _Postavljanje > Sigurnost > Zaključavanje diska_ povezuje vaš šifrirani disk s ovim računalom. I dalje pri pokretanju upisujete istu lozinku diska, ali ona radi samo zajedno s čipom, pa netko tko izvadi disk ili ga kopira ne može ga otvoriti samo lozinkom. Nova instalacija to obično sama uključuje kada računalo to podržava, ali ostavlja isključenim na šifriranom disku koji ste sami pripremili.

Uključivanje vam daje ključ za oporavak, osim ako ga disk već ima. Spremite ga u svoj upravitelj lozinki: otvara disk ako se čip ikada resetira ili zamijeni. Ponovno odaberite Zaključavanje diska da biste ga isključili, što biste trebali učiniti prije premještanja diska u drugo računalo ili zamjene matične ploče. U terminalu `omarchy security tpm` čini isto.

## Prijava bez lozinke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao lozinku diska: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Postavljanje > Sigurnost > Prijava bez lozinke_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće izravno na vašu radnu površinu. Buđenje iz stanja mirovanja također prestaje tražiti vašu lozinku. Ostaje uključeno, s crvenom ikonom upozorenja u gornjoj traci, dok ne kliknete tu ikonu ili ga ponovno ne pokrenete da biste ga isključili, što uklanja ključ s diska.

Dok je uključeno, enkripcija više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko dugo koliko vam je potrebno. (Za instalacije takvih računala bez nadzora pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH ključevi

Svako računalo s TPM-om, sigurnosnim čipom ugrađenim u većinu prijenosnih računala od 2016., može imati vlastiti SSH ključ, vezan uz taj čip. Ništa se tajno nikada ne kopira između vaših računala, a gubitak prijenosnog računala znači uklanjanje jednog ključa. Pokrenite `omarchy security ssh key` da biste vidjeli javni ključ ovog računala. Prvi put stvara jedan.

Ključ radi bez lozinke ili upita, a njegova je datoteka beskorisna na bilo kojem drugom računalu, pa se ne može kopirati i koristiti drugdje. Program koji se na ovom računalu izvodi kao vi i dalje ga može koristiti dok radi. TPM ključevi su ECDSA, a ne Ed25519, što i GitHub i OpenSSH prihvaćaju.

Računalo bez TPM-a, kao što je Apple Silicon Mac, od Omarchyja ne dobiva ključ. Donesite vlastiti, s lozinkom.

Za korištenje ključa između vaših računala prijavite se s `gh auth login` da bi se u SSH izborniku prikazali Objavi i Opozovi.

1. Odaberite _Postavljanje > Sigurnost > SSH > Objavi SSH ključ na GitHubu_ na svakom računalu ili pokrenite `omarchy security ssh publish`. Stvara ključ ako ga još nema, kopira ga i otvara GitHubovu stranicu za njegovo dodavanje. Naslovite ga imenom računala kako biste ih mogli razlikovati. To je i ono što vam omogućuje `git push` preko SSH-a.
2. Na računalu na koje se želite prijaviti odaberite _Postavljanje > Sigurnost > SSH > Dopusti SSH prijave_ i odaberite preuzimanje svojih ključeva s GitHuba.
3. Kada dodate ili umirovite računalo, odaberite _Postavljanje > Sigurnost > SSH > Sinkroniziraj SSH ključeve s GitHuba_ (ili pokrenite `omarchy security ssh sync`) na onima na koja se prijavljujete. Dodaje ključeve objavljene od tada i uklanja one koje ste izbrisali s GitHuba. Ključevi koje ste dodali ručno ostaju netaknuti. Svaki je račun vezan uz svoj GitHub ID računa, pa ako netko drugi ikada preuzme vaše korisničko ime, sinkronizacija odbija umjesto da pusti njihove ključeve. Nakon preimenovanja vlastitog računa sinkronizirajte novo ime.

Za umirovljenje računala ili isključivanje izgubljenog odaberite _Postavljanje > Sigurnost > SSH > Opozovi SSH ključ na GitHubu_ (ili pokrenite `omarchy security ssh revoke`). Otvara GitHubovu stranicu vaših ključeva i prikazuje otisak ovog računala kako biste mogli izbrisati pravi, a zatim sinkronizirajte kao u koraku 3. Ako izbrišete posljednji ključ na svom GitHub računu, sinkronizacija odbija umjesto da vas zaključa van, pa ručno uklonite njegov redak `github:` iz `~/.ssh/authorized_keys`.

Ako svaki ključ na sinkroniziranom računu već ima lokalna SSH ograničenja, sinkronizacija bilježi njegov GitHub ID računa u komentaru `# omarchy-ssh-sync` u `~/.ssh/authorized_keys`. Uklonite taj komentar da biste prestali sinkronizirati, a zadržali svoje ograničene ključeve.

GitHub uklanja ključeve koji s njim nisu korišteni godinu dana. Računalo koje se ikada prijavljuje samo na vaša druga računala tako će otpasti, a sljedeća sinkronizacija uklanja mu pristup.

## SSH agent

Na računalu s TPM-om Omarchy odmah pokreće SSH agenta: TPM agenta, koji drži ključ ovog računala. Ostali ključevi koje dodate s `ssh-add` idu dalje na OpenSSH-ov vlastiti agent iza njega, pa jedan agent poslužuje oboje, a lozinku ključa upisujete jednom po prijavi.

Ako ste prije postavili stariji gcr agent, Omarchy ga je ostavio na miru. Odaberite _Postavljanje > Sigurnost > SSH > Prebaci SSH na TPM_ za prelazak, zatim se odjavite i ponovno prijavite. Stvara ključ ovog računala, a ako `~/.ssh/config` šalje ssh na gcr, usmjerava taj redak na TPM agenta i zadržava staru datoteku kao `~/.ssh/config.bak`. Pokrenite `ssh-add path/to/private-key` nakon svake prijave da biste otključali ključ koji je gcr otključavao iz vašeg prstena ključeva.

Ako koristite 1Password za SSH, njegov redak `IdentityAgent` u `~/.ssh/config` šalje ssh mimo ključa ovog računala i `omarchy security ssh key` to kaže. Uklonite taj redak da biste koristili TPM ključ ili zadržite oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje kako dopustiti TPM agentu da dosegne i 1Passwordove ključeve.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušten ulaz | Zašto |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dijeljenje datoteka |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da se međusobno pronađu. Tamo također objavljuje ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | Standardne UFW-ove dozvole, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćeni samo na adresi Docker mosta (172.17.0.1), vlastitom razrješivaču računala, iz raspona privatnih adresa koje Docker daje svojim spremnicima |

Još su dvije stvari zaključane za koje biste mogli očekivati da budu otvorene:

- **SSH je isključen** dok ga ne uključite putem _Postavljanje > Sigurnost > SSH > Dopusti SSH prijave_, što autorizira vaš SSH ključ, isključuje prijave lozinkom i tek tada otvara port 22 (s ograničenjem brzine protiv grube sile). _Zaustavi SSH prijave_ u istom izborniku ponovno ga isključuje.
- **Docker ne može slučajno otvoriti portove prema svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) kako bi spriječio izlaganje vaših spremnika.

## Odakle dolazi vaš softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima Arch Linux ARM-ovih) i vlastitog repozitorija paketa Omarchy Package Repository. Softver možete instalirati iz AUR-a, ali osnovna instalacija to ne čini. Samo nekoliko izbornih instalacija, poput preglednika trećih strana, povlači iz AUR-a.

Omarchyjeva distribucijska infrastruktura (ISO-i, Omarchy paketi, Arch zrcalo) hostirana je na Cloudflareovom CDN-u, iza njegove DDoS zaštite, što je čini dostupnom. Sve je potpisano, pogledajte [ključeve za potpisivanje](#signing-keys).

## Predavanje računala koje ste već koristili

Ako svoje računalo predajete nekome drugome, ne morate ga ponovno instalirati. Pokrenite _Uklanjanje > Vraćanje na tvorničke postavke_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite lozinku za enkripciju pogona ako se traži i ponovno pokrenite.

To briše svaki korisnički račun i sve u `/home`, odbacuje sve pakete i promjene sustava koje ste napravili od instalacije i briše identitet računala: mrežne veze, ključeve hosta i sve ostalo. Ono što se vraća je čarobnjak za postavljanje s prvog pokretanja, spreman da novi vlasnik unese svoje ime i lozinku, što također otključava pogon ako je šifriran.

Tri stvari koje treba prvo znati:

- Radi vraćanjem osnovne [snimke](48-system-snapshots.md) koju instalacijski program snima, pa je dostupno samo na računalima instaliranim s Omarchy ISO-a.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom pogonu briše vaše datoteke, a na šifriranom mijenja lozinku bez ponovnog šifriranja onoga što je tamo bilo. Ako su podaci bili osjetljivi, prije ponovne instalacije i predaje računala upotrijebite postupak sigurnog brisanja proizvođača pogona.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije resetiranja. Računalo koje je premješteno na systemd-boot za Secure Boot vraća se na izvorni bootloader, pa njegov sljedeći vlasnik postavlja Secure Boot od početka.

## Ključevi za potpisivanje

Svaki Omarchy ISO i paket je potpisan, pa možete provjeriti da je ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve potpise ISO-a i pakete Omarchy repozitorija je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i način je na koji svaka buduća promjena ključa dolazi do vašeg računala.

Potpis za svako izdanje ISO-a možete pronaći dodavanjem `.sig` njegovom URL-u, poput `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, poput `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da vaše računalo provjeri jesu li bootloader (mali program koji pokreće Omarchy) i kernel potpisani prije nego što ih pokrene, pa se ništa neovlašteno izmijenjeno ne može učitati pri pokretanju. Ne trebate ga za svakodnevnu upotrebu, ali neke ga igre trebaju, poput [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD PC-ja i na UEFI ARM64 računalima s TPM 2.0, ARM SMMU i potpisanim ARM64 kernelom (`linux-omarchy-efi-signed`, kao što su podržana Snapdragon prijenosna računala). Nije dostupan na Macovima, Raspberry Pi-ju, Steam Decku, HP ZBook Ultra G3a 16 ili ARM računalima bez TPM 2.0 ili upravljanja ključevima za UEFI Secure Boot. ZBook treba zaobilazno rješenje za mirovanje koje je u sukobu sa Secure Bootom.

Najlakši način postavljanja je _Postavljanje > Sigurnost > Secure Boot_ u izborniku Omarchy (`Super + Space`), koji vas vodi kroz postavljanje i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku isto su to učinjeno ručno. Na MSI pločama također provjerite unaprijed postavljenu postavku firmvera u koraku 4 od [Uključite Secure Boot](#turn-on-secure-boot).

Nekoliko se koraka događa u vašim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće izravno u njega.

### Prije nego što počnete

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjerite svako od ovoga:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u svojim UEFI postavkama.
- **Ažurno?** Pokrenite `omarchy update` i ponovno pokrenite ako to traži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često se zove Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje ono što uređaji mogu dosegnuti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li očistiti ključeve za Secure Boot?** Vaše UEFI postavke moraju vam to dopustiti. Neka prijenosna računala, poput mnogih Razer Bladeova, ne dopuštaju i još ne mogu koristiti Secure Boot.
- **Još uvijek na Limineu s MBR diskom?** Prije nego što se Omarchy može prebaciti na systemd-boot za Secure Boot, disk koji drži vašu EFI particiju sustava mora koristiti GPT. Prebacivanje se zaustavlja prije unošenja promjena ako pronađe MBR (`dos`).
- **Koji bootloader?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik, a ne korake u nastavku, jer prvo premješta vaše računalo na systemd-boot, bootloader koji Secure Boot treba. To zahtijeva dva ponovna pokretanja i ne može se poništiti. Premještanje briše vaše starije snimke, a Windows može ispasti iz izbornika za pokretanje, pa se prije početka uvjerite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows.

### Uključite Secure Boot

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispisuje ništa, spremni ste. Ako prijavi problem, popravite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili upravljate svojim ključevima s `sbctl`, preskočite na korak 3. Ako se oslanjate na druge prilagođene ključeve za Secure Boot, stanite ovdje i provjerite s onim tko upravlja tim ključevima. Njihovo brisanje može spriječiti pokretanje drugog operativnog sustava. U suprotnom ponovno pokrenite u svoje UEFI postavke s `systemctl reboot --firmware-setup`, očistite sve ključeve za Secure Boot kako je prikazano u tablici u nastavku, zatim spremite i izađite.

3. Natrag u Omarchyju upišite ključeve za Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 ponovno pokrenite izravno u UEFI postavke s `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju odmah nakon **Clear All Secure Boot Keys** HP firmver može jednom obrisati novoupisane ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje prikazuje **Platform Key: Not Enrolled**, izađite bez spremanja, ponovno upišite još jednom, zatim omogućite **Secure Boot** u UEFI-ju. Na drugim modelima ponovno pokrenite normalno.

4. Većina računala sama uključi Secure Boot nakon ovoga. Ako vaše ne, uključite ga u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**.

   Na MSI pločama, ako vaše UEFI postavke imaju opciju **Secure Boot Preset**, provjerite je li postavljena na **Maximum Security**, čak i ako se Secure Boot automatski uključio. Učinite to prije nastavka BitLockera ako ste ga obustavili. Unaprijed postavljena postavka **Hardware/OS Compatibility** može dopustiti komponente za pokretanje koje ne prođu provjere potpisa.

5. Provjerite radi li. Svaki redak treba reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva za Secure Boot

Odaberite opciju koja briše **sve** ključeve. Nemojte odabrati **Restore Factory Keys**, **Reset All Keys** ili **Reset BIOS Defaults**. Imena izbornika razlikuju se među modelima, pa provjerite priručnik svog računala ako ih ne možete pronaći.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogućite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Na modelima s InsydeH2O izbornikom _Security_ (kao što je XPS 13 DX13260) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ omogućite **Custom Mode** i postavite **Delete all Keys** na **YES**; prihvatite svaki potvrdni kod prikazan pri ponovnom pokretanju. Pogledajte [Rješavanje problema](#troubleshooting). Ako zaslon nakon toga pri pokretanju na stolnom računalu s grafičkom karticom ostane crn, priključite monitor u matičnu ploču umjesto toga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdite pri ponovnom pokretanju. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ostavite **Enforce Secure Boot** uključen. |

### Windows i BitLocker

BitLocker je Windowsova enkripcija diska i može zahtijevati svoj ključ za oporavak kada se postavljanje pokretanja promijeni. Pa ako također koristite Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustava je ovdje dovoljna. Instaliranje Omarchyja uz Windows je drugačije: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Prvo spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovo računalo. Zatim, prije mijenjanja bilo kakvih UEFI postavki, otvorite terminal kao administrator u Windowsu i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kada budete spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje svog računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključite Secure Boot

1. Ako koristite Windows s BitLockerom, [prvo ga obustavite](#windows-and-bitlocker).
2. Ponovno pokrenite u svoje UEFI postavke s `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli su upravljački programi koje je vaše računalo samo izgradilo, a Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji navodi i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom verzijom, kao što je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi trebaju `linux-omarchy` kao vaš jedini kernel, a ne zadržan od ažuriranja. |
| TPM 2.0 nedostaje | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU je nedostupan | Uključite **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite. |
| Pogreška `immutable` ključa tijekom upisa | Vaš firmver možda je očistio samo jedan ključ. Ako postavljate s novim ključevima, upotrijebite opciju koja briše **sve** ključeve za Secure Boot. |
| Postavljanje vas stalno traži da očistite ključeve ili UEFI nudi samo **Audit Mode** | Na pogođenom Dell firmveru očistite sve ključeve za Secure Boot i odaberite **Audit Mode** u UEFI-ju. Na firmveru XPS 13 DX13260 InsydeH2O (kartica _Security_) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ postavite **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** i prihvatite potvrdni kod prikazan pri ponovnom pokretanju. Provedba Secure Boota ostaje isključena dok je firmver u Audit Mode. Pokrenite Omarchy i otvorite _Postavljanje > Sigurnost > Secure Boot_. Odaberite **Re-enroll Secure Boot keys** ako se ponudi, zatim potvrdite **Enable Secure Boot now?** i slijedite upute čarobnjaka za ponovno pokretanje. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama također postavite **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, kao što je `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokrenite `sudo omarchy boot secure status` i upotrijebite `sudo sbctl remove-file <path>` za svaku stazu navedenu u retku `sbctl tracking`. Ako pogreška navodi kernel, ponovno ga instalirajte s `sudo pacman -S linux-omarchy`. Ako navodi učitavač, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Nemojte koristiti `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | Prvo [isključite Secure Boot](#turn-off-secure-boot). |
