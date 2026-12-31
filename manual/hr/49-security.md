# Sigurnost

Omarchy sigurnost shvaća iznimno ozbiljno. Ovo treba biti operacijski sustav koji možete koristiti za _stvarni rad_ u _stvarnom svijetu_, u kojem gubitak prijenosnog računala ne može dovesti do sigurnosne uzbune. Odmah nakon instalacije, bez ikakvog podešavanja s vaše strane:

- **Trenutačni Omarchy ISO šifrira vaš sustav i datoteke.** Koristi LUKS, standardno šifriranje diska u Linuxu. Zaporka diska štiti vaše datoteke ako računalo izgubite ili vam ga ukradu. Starije instalacije možda su postavljene bez šifriranja.
- **Vatrozid je uključen.** Sav dolazni promet blokiran je, osim ono malo što kućnoj mreži treba. Pogledajte [vatrozid](#the-firewall).
- **Sigurnosni popravci stižu brzo.** Arch, distribucija na kojoj se temelji Omarchy, rolling je distribucija, pa je popravak svake ranjivosti dostupan čim se zapakira. Pokrenite `omarchy update` i imate ga.
- **Vaš softver dolazi s kratkog popisa izvora.** Pogledajte [odakle dolazi vaš softver](#where-your-software-comes-from).

Ostatak ovog poglavlja govori o tome što možete promijeniti: svoje zaporke, kada ih računalo traži, kako predati računalo drugome i Secure Boot. Za prijavu otiskom prsta i pomoću FIDO2 pogledajte [hardversku autentifikaciju](38-hardware-authentication.md).

## Mijenjanje zaporki

Šifrirana instalacija ima dvije zaporke: jedna otključava pogon pri pokretanju, a druga služi za prijavu i `sudo`. Postavljanje ih izjednačuje, a _Ažuriranje > Zaporka_ u izborniku Omarchy (`Super + Space`) mijenja obje zajedno, pa ostaju iste. Najprije traži trenutačnu zaporku pogona, zatim novu, mijenja zaporku pogona, a potom vašu zaporku za prijavu postavlja tako da se podudara.

- Na računalu bez šifriranja pogona mijenja samo vašu zaporku za prijavu.
- Ako se promjena prekine, ponovno pokrenite _Ažuriranje > Zaporka_. Tražit će zaporku koja sada otključava pogon, dovršiti promjenu i postaviti vašu zaporku za prijavu na nju.
- Za promjenu zaporke drugog šifriranog pogona pokrenite `omarchy drive password` u terminalu.

## Dijeljenje računala

_Postavke > Korisnici > Dodaj_ daje nekome drugome račun na vašem računalu. Svatko odabire vlastitu zaporku, a ta je zaporka sve što treba da se kaže tko ste: upišete svoju kad se računalo pokrene i otvorit će se vaša radna površina, upišete njihovu i otvorit će se njihova. Zaslon za prijavu radi na isti način.

Da biste promijenili osobu, zaključajte zaslon i neka ta osoba upiše svoju zaporku. Vaša radna površina ostaje otvorena iza njihove i vraća se onakva kakvu ste je ostavili kad zaključate njihovu i upišete svoju. Ikona ljudi na desnom kraju gornje trake pokazuje tko je prijavljen i koliko prostora zauzimaju svačije datoteke; odabir nekoga ondje zaključava zaslon za vas. Gašenje ili ponovno pokretanje upozorava vas kad je netko drugi još prijavljen.

- **Administratori** mogu mijenjati sustav te dodavati ili brisati ljude. **Standardni** korisnici to ne mogu.
- Svaka zaporka mora se razlikovati od svih ostalih. Administrator može postaviti novu za bilo koga pod _Postavke > Korisnici_. Standardni korisnici svoju mijenjaju pod _Ažuriranje > Zaporka_, osim na šifriranom računalu, gdje to radi administrator.
- Na šifriranom računalu zaporka svake osobe otvara disk, pa je disk siguran samo koliko i najslabija od njih. Računi u svakodnevnoj upotrebi sprečavaju ljude da ulaze u tuđe datoteke, ali netko tko može otvoriti disk i zna kako može pročitati sve na njemu, pa računalo dijelite s ljudima kojima vjerujete.
- Zaključavanje diska (ispod) radi za jednu osobu. Dodavanje druge osobe isključuje ga, zajedno s njegovim ključem za oporavak.
- Kad nekoga izbrišete, njegova zaporka prestaje otvarati disk. Možete zadržati njegove datoteke, koje tada postaju vaše.

## sudo bez zaporke

Ponekad želite da `sudo` prestane tražiti zaporku, najčešće kad AI agent za vas obavlja dugotrajan sustavski posao. _Postavke > Sigurnost > Sudo bez zaporke_ to uključuje i ostaje uključeno, i nakon ponovnog pokretanja, dok ga ne isključite. Ikona upozorenja, crvena u većini tema, cijelo vrijeme stoji pokraj ostalih pokazatelja u gornjoj traci. Kliknite je ili ponovno pokrenite naredbu da biste isključili sudo bez zaporke. Iz terminala je to `omarchy security passwordless sudo`.

Ako naredba prijavi pogrešku autorizacije ili čišćenja, riješite je prije novog pokušaja: pogreška ne znači da je sudo bez zaporke isključen.

Kod ovoga budite otvorenih očiju: dok je uključeno, sve što radi kao vaš korisnik može raditi bilo što kao root, a da ga se ne pita. To je cijela poanta, a to je i cijeli rizik.

## Zaključavanje diska

Na računalu sa sigurnosnim čipom TPM 2.0, _Postavke > Sigurnost > Zaključavanje diska_ veže vaš šifrirani disk uz ovo računalo. I dalje pri pokretanju upisujete istu zaporku diska, ali ona radi samo zajedno s čipom, pa netko tko izvadi disk ili ga kopira ne može ga otvoriti samo zaporkom. Nova instalacija to obično sama uključuje kad računalo to podržava, ali ostavlja isključenim na šifriranom disku koji ste sami pripremili.

Uključivanje vam daje ključ za oporavak, osim ako ga disk već ima. Spremite ga u svoj upravitelj zaporki: on otvara disk ako se čip ikada resetira ili zamijeni. Ponovno odaberite Zaključavanje diska da biste ga isključili, što biste trebali učiniti prije premještanja diska u drugo računalo ili zamjene matične ploče. U terminalu isto radi `omarchy security tpm`.

## Prijava bez zaporke

Neka se računala moraju pokrenuti bez ikoga tko bi upisao zaporku diska: udaljeno računalo, kućni poslužitelj ili ono koje ste predali agentu. _Postavke > Sigurnost > Prijava bez zaporke_ stavlja ključ koji otključava disk u sliku za pokretanje, pa se računalo pokreće ravno na vašu radnu površinu. Buđenje iz mirovanja ili s neaktivnog zaslona također prestaje tražiti vašu zaporku, pa vas se pita samo kad ste zaslon sami zaključali. Ostaje uključeno, s ikonom upozorenja u gornjoj traci, dok ne kliknete tu ikonu ili ga ponovno ne pokrenete da biste ga isključili, čime se ključ uklanja s diska.

Dok je uključeno, šifriranje više ne štiti računalo od nekoga tko ga uzme: ključ putuje s njim. Uključite ga samo onoliko koliko vam treba. (Za instalacije takvih računala bez nadzora pogledajte [instalacije bez nadzora](06-unattended-installs.md).)

## SSH ključevi

Svako računalo s TPM-om, sigurnosnim čipom ugrađenim u većinu prijenosnih računala od 2016., može imati vlastiti SSH ključ, vezan uz taj čip. Ništa se tajno nikada ne kopira između vaših računala, a gubitak prijenosnog računala znači uklanjanje jednog ključa. Pokrenite `omarchy security ssh key` da biste vidjeli javni ključ ovog računala. Prvi put ga stvara.

Ključ radi bez lozinke ili upita, a njegova je datoteka beskorisna na bilo kojem drugom računalu, pa se ne može kopirati i upotrijebiti drugdje. Program koji radi kao vi na ovom računalu i dalje ga može koristiti dok radi. TPM ključevi su ECDSA, a ne Ed25519, što i GitHub i OpenSSH prihvaćaju.

Računalo bez TPM-a, kao što je Apple Silicon Mac, od Omarchyja ne dobiva ključ. Donesite vlastiti, s lozinkom.

Da biste ključ koristili između svojih računala, prijavite se s `gh auth login` da bi se u SSH izborniku prikazali Objavi i Opozovi.

1. Odaberite _Postavke > Sigurnost > SSH > Objavi ključ na GitHubu_ na svakom računalu ili pokrenite `omarchy security ssh publish`. Stvara ključ ako ga još nema, kopira ga i otvara GitHubovu stranicu za njegovo dodavanje. Naslovite ga imenom računala, da ih možete razlikovati. To je i ono što vam omogućuje `git push` preko SSH-a.
2. Na računalu na koje se želite prijaviti odaberite _Postavke > Sigurnost > SSH > Dopusti prijave_ i odlučite preuzeti svoje ključeve s GitHuba.
3. Kad dodate ili umirovite računalo, odaberite _Postavke > Sigurnost > SSH > Sinkroniziraj ključeve s GitHuba_ (ili pokrenite `omarchy security ssh sync`) na onima na koja se prijavljujete. Dodaje ključeve objavljene u međuvremenu i uklanja one koje ste izbrisali s GitHuba. Ključevi koje ste dodali ručno ostaju netaknuti. Svaki je račun prikvačen za svoj GitHub ID računa, pa ako netko drugi ikada preuzme vaše korisničko ime, sinkronizacija odbija, umjesto da pusti njihove ključeve. Nakon preimenovanja vlastitog računa sinkronizirajte novo ime.

Da biste umirovili računalo ili odsjekli ono koje ste izgubili, odaberite _Postavke > Sigurnost > SSH > Opozovi ključ na GitHubu_ (ili pokrenite `omarchy security ssh revoke`). Otvara GitHubovu stranicu vaših ključeva i pokazuje otisak ovog računala, da možete izbrisati pravi, a zatim sinkronizirajte kao u koraku 3. Ako izbrišete posljednji ključ na svom GitHub računu, sinkronizacija odbija, umjesto da vas zaključa van, pa ručno uklonite njegov redak `github:` iz `~/.ssh/authorized_keys`.

Ako svaki ključ na sinkroniziranom računu već ima lokalna SSH ograničenja, sinkronizacija bilježi njegov GitHub ID računa u komentaru `# omarchy-ssh-sync` u `~/.ssh/authorized_keys`. Uklonite taj komentar da biste prestali sinkronizirati, a zadržali svoje ograničene ključeve.

GitHub uklanja ključeve koji se s njim nisu koristili godinu dana. Računalo koje se ikada prijavljuje samo na vaša druga računala otpasti će na taj način, a sljedeća sinkronizacija uklanja mu pristup.

## SSH agent

Na računalu s TPM-om Omarchy odmah pokreće SSH agenta: TPM agenta, koji drži ključ ovog računala. Ostali ključevi koje dodate s `ssh-add` idu dalje na OpenSSH-ov vlastiti agent iza njega, pa jedan agent poslužuje oboje, a lozinku ključa upisujete jednom po prijavi.

Ako ste prije postavili stariji gcr agent, Omarchy ga je ostavio na miru. Odaberite _Postavke > Sigurnost > SSH > Prebaci na TPM_ da biste prešli, a zatim se odjavite i ponovno prijavite. Stvara ključ ovog računala, a ako `~/.ssh/config` šalje ssh prema gcr-u, usmjerava taj redak na TPM agenta i zadržava staru datoteku kao `~/.ssh/config.bak`. Pokrenite `ssh-add path/to/private-key` nakon svake prijave da biste otključali ključ koji je gcr otključavao iz vašeg privjeska ključeva.

Ako za SSH koristite 1Password, njegov redak `IdentityAgent` u `~/.ssh/config` šalje ssh mimo ključa ovog računala, a `omarchy security ssh key` to i kaže. Uklonite taj redak da biste koristili TPM ključ ili zadržite oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje kako dopustiti TPM agentu da dosegne i 1Passwordove ključeve.

## Vatrozid

Vatrozid je uključen prema zadanim postavkama i blokira sav dolazni promet, uz nekoliko iznimki:

| Dopušteno | Zašto |
| --- | --- |
| Port 53317 | Dijeljenje datoteka [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Omogućuje pisačima i drugim uređajima na vašoj mreži da se međusobno pronađu. Ondje objavljuje i ime vašeg računala. |
| Ping, DHCP i UPnP otkrivanje | Standardne UFW-ove dozvole, uključujući dobivanje adrese od vašeg usmjerivača |
| DNS upiti iz Docker spremnika | Prihvaćeni samo na adresi Docker bridgea (172.17.0.1), vlastitom razrješivaču računala, iz privatnih raspona adresa koje Docker daje svojim spremnicima |

Još dvije stvari zaključane su, a možda biste očekivali da budu otvorene:

- **SSH je isključen** dok ga ne uključite putem _Postavke > Sigurnost > SSH > Dopusti prijave_, čime se autorizira vaš SSH ključ, isključuju prijave zaporkom i tek tada otvara port 22 (s ograničenjem brzine protiv brute force napada). _Zaustavi prijave_ u istom izborniku ponovno ga isključuje.
- **Docker ne može slučajno otvoriti portove prema svijetu.** Omarchy koristi postavku [ufw-docker](https://github.com/chaifeng/ufw-docker) da vaši spremnici ne bi bili izloženi.

## Odakle dolazi vaš softver

Prema zadanim postavkama Omarchy se oslanja samo na pakete iz Archovih vlastitih repozitorija core/extra/multilib (na ARM računalima Arch Linux ARM-ovih) i na vlastiti Omarchy Package Repository. Ugrađeni instalateri preglednika i uređivača također koriste te repozitorije. Softver iz AUR-a i dalje možete instalirati pomoću _Instaliraj > AUR_.

Omarchyjeva distribucijska infrastruktura (ISO-i, Omarchy paketi, Arch mirror) smještena je na Cloudflareovom CDN-u, iza njegove DDoS zaštite, koja je održava dostupnom. Sve je potpisano, pogledajte [ključeve za potpisivanje](#signing-keys).

## Predaja računala koje ste već koristili

Ako svoje računalo predajete nekome drugome, ne morate ga ponovno instalirati. Pokrenite _Ukloni > Vraćanje na tvorničke postavke_ u izborniku Omarchy, upišite `reset` za potvrdu, unesite svoju zaporku za šifriranje pogona ako se traži i ponovno pokrenite računalo.

Time se briše svaki korisnički račun i sve u `/home`, odbacuju svi paketi i promjene sustava koje ste napravili od instalacije i briše identitet računala: mrežne veze, ključevi hosta i sve ostalo. Ono što se ponovno digne jest čarobnjak za postavljanje s prvog pokretanja, spreman da njegov novi vlasnik unese vlastito ime i zaporku, koja otključava i pogon ako je šifriran.

Tri stvari koje treba znati prije toga:

- Radi tako da vraća osnovnu [snimku](48-system-snapshots.md) koju instalater napravi, pa je dostupno samo na računalima instaliranim s Omarchy ISO-a.
- Vraćanje na tvorničke postavke nije sigurno brisanje. Na nešifriranom pogonu briše vaše datoteke, a na šifriranom mijenja zaporku bez ponovnog šifriranja onoga što je bilo ondje. Ako su podaci bili osjetljivi, prije ponovne instalacije i predaje računala upotrijebite postupak sigurnog brisanja proizvođača pogona.
- Ako ste uključili Secure Boot, [isključite ga](#turn-off-secure-boot) prije resetiranja. Računalo koje je za Secure Boot premješteno na systemd-boot vraća se na izvorni bootloader, pa njegov sljedeći vlasnik postavlja Secure Boot od početka.

## Ključevi za potpisivanje

Svaki Omarchy ISO i paket potpisan je, pa možete provjeriti da je ono što ste preuzeli ono što je Omarchy objavio. Javni ključ za sve potpise ISO-a i pakete iz Omarchy repozitorija jest `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([provjerite na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paket `omarchy/omarchy-keyring` također ga sadrži i tako svaka buduća promjena ključa stiže na vaše računalo.

Potpis za svako izdanje ISO-a možete pronaći dodavanjem `.sig` njegovu URL-u, kao što je `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ili `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-i kineskog izdanja umjesto toga počinju s `omarchy-cn`, kao što je `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot čini da vaše računalo prije pokretanja provjeri jesu li bootloader (mali program koji pokreće Omarchy) i kernel potpisani, pa se pri pokretanju ne može učitati ništa neovlašteno izmijenjeno. Ne treba vam za svakodnevnu upotrebu, ali nekim igrama treba, kao što je [Fortnite](23-gaming.md#fortnite).

Radi na većini Intel i AMD PC-ja i na UEFI ARM64 računalima s TPM 2.0, ARM SMMU i potpisanim ARM64 kernelom (`linux-omarchy-efi-signed`, kao što su podržana Snapdragon prijenosna računala). Nije dostupan na Macovima, Raspberry Pi-ju, Steam Decku ni ARM računalima bez TPM 2.0 ili upravljanja ključevima UEFI Secure Boota.

Najlakši način da ga postavite jest _Postavke > Sigurnost > Secure Boot_ u izborniku Omarchy (`Super + Space`), koji vas vodi kroz postavljanje i ponovno se otvara nakon svakog ponovnog pokretanja. Ako te stavke izbornika nema, Secure Boot nije dostupan na ovoj instalaciji. Koraci u nastavku isto su to, učinjeno ručno. Na MSI pločama provjerite i tvorničku postavku firmvera u koraku 4 pod [Uključite Secure Boot](#turn-on-secure-boot).

Nekoliko koraka događa se u vašim UEFI postavkama, zaslonu za postavljanje firmvera koji se nekada zvao BIOS. `systemctl reboot --firmware-setup` ponovno pokreće ravno u njega.

### Prije nego što počnete

Znajte čega se odričete:

- Hibernacija ne radi dok je Secure Boot uključen.
- Neke starije snimke ne mogu se vratiti.

Zatim provjerite svaku od ovih stvari:

- **Windows s BitLockerom?** [Obustavite BitLocker](#windows-and-bitlocker) prije mijenjanja bilo čega u svojim UEFI postavkama.
- **Ažurno?** Pokrenite `omarchy update` i ponovno pokrenite računalo ako to zatraži.
- **TPM 2.0 i IOMMU uključeni?** U svojim UEFI postavkama uključite **TPM 2.0**, sigurnosni čip u vašem računalu (često se zove Intel PTT ili AMD fTPM), i **IOMMU**, koji ograđuje što uređaji mogu dosegnuti u memoriji (Intel VT-d ili AMD-Vi).
- **Možete li očistiti ključeve Secure Boota?** Vaše UEFI postavke moraju vam to dopustiti. Neka prijenosna računala, kao mnogi Razer Bladeovi, ne dopuštaju, pa još ne mogu koristiti Secure Boot.
- **Još ste na Limineu s MBR diskom?** Prije nego što se Omarchy može prebaciti na systemd-boot za Secure Boot, disk koji drži vašu EFI particiju sustava mora koristiti GPT. Prebacivanje se zaustavlja prije promjena ako pronađe MBR (`dos`).
- **Koji bootloader?** Pokrenite `omarchy boot backend`. Ako kaže `limine`, morate koristiti izbornik, a ne korake u nastavku, jer najprije premješta vaše računalo na systemd-boot, bootloader koji Secure Boot treba. To traži dva ponovna pokretanja i ne može se poništiti. Premještanje briše vaše starije snimke, a Windows može ispasti iz izbornika za pokretanje, pa se prije početka uvjerite da vlastiti izbornik za pokretanje vašeg računala može pokrenuti Windows.

### Uključite Secure Boot

1. Provjerite je li vaše računalo spremno.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ako ne ispiše ništa, spremni ste. Ako prijavi problem, popravite ga (pogledajte [Rješavanje problema](#troubleshooting)) i ponovno pokrenite provjeru.

2. Ako ste već postavili Omarchy Secure Boot i zadržali njegove ključeve ili svojim ključevima upravljate pomoću `sbctl`, preskočite na korak 3. Ako se oslanjate na druge prilagođene ključeve Secure Boota, stanite ovdje i provjerite s onim tko tim ključevima upravlja. Njihovo mijenjanje može spriječiti pokretanje drugog operacijskog sustava. U suprotnom ponovno pokrenite računalo u svoje UEFI postavke pomoću `systemctl reboot --firmware-setup` i slijedite korake za svoj firmver u nastavku da biste ušli u Setup Mode. Spremite konačne promjene i pokrenite Omarchy.

3. Natrag u Omarchyju registrirajte ključeve Secure Boota:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 ponovno pokrenite ravno u UEFI postavke pomoću `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Enabled** prije pokretanja Omarchyja. Pri prvom pokretanju odmah nakon **Clear All Secure Boot Keys** HP-ov firmver može jednom obrisati novoregistrirane ključeve (čak i pri izravnom ulasku u UEFI); ako UEFI i dalje pokazuje **Platform Key: Not Enrolled**, izađite bez spremanja, registrirajte ih još jednom, a zatim omogućite **Secure Boot** u UEFI-ju. Na drugim modelima ponovno pokrenite normalno.

4. Većina računala nakon ovoga sama uključi Secure Boot. Ako vaše ne, uključite ga u svojim UEFI postavkama. Na ASUS pločama postavite i **OS Type** na **Windows UEFI Mode**.

   Na MSI pločama, ako vaše UEFI postavke imaju opciju **Secure Boot Preset**, provjerite je li postavljena na **Maximum Security**, čak i ako se Secure Boot uključio automatski. Učinite to prije nastavka BitLockera ako ste ga obustavili. Tvornička postavka **Hardware/OS Compatibility** može dopustiti komponente za pokretanje koje ne prođu provjere potpisa.

5. Provjerite radi li. Svaki redak trebao bi reći `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Brisanje ključeva Secure Boota

Koristite korake za svoj firmver da biste ušli u Setup Mode. Na drugim markama odaberite opciju koja briše **sve** ključeve Secure Boota. **Restore Factory Keys** odaberite samo kad ti koraci to traže. Izbjegavajte **Reset All Keys** i **Reset BIOS Defaults**. Imena izbornika razlikuju se među modelima, pa provjerite priručnik svog računala ako ne možete pronaći opciju.

| Marka | Gdje to pronaći |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: omogućite **Custom Mode**, zatim **Delete All Keys**. Ostavite Custom Mode uključen. Na modelima s izbornikom _Security_ InsydeH2O (kao što je XPS 13 DX13260) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ omogućite **Custom Mode** i postavite **Delete all Keys** na **YES**; prihvatite svaki potvrdni kod prikazan pri ponovnom pokretanju. Pogledajte [Rješavanje problema](#troubleshooting). Ako zaslon nakon toga pri pokretanju na stolnom računalu s grafičkom karticom ostane crn, priključite monitor u matičnu ploču. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na nekim modelima **Reset to Setup Mode** ne briše ih sve. |
| **ASUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, isključite **Provision Factory Default Keys**, zatim _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Reset to Setup Mode_. Odgovorite ne ako ponudi **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: postavite **Secure Boot Mode** na **Custom**, zatim _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ili _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys**, zatim potvrdite pri ponovnom pokretanju. |
| **Framework** | _Security > Secure Boot > PK Options_: izbrišite samo **Platform Key (PK)**. Ostavite **Enforce Secure Boot** kakav jest dok brišete PK. Izbjegavajte **Erase all Secure Boot Settings**, što na pogođenom firmveru može sakriti stanje Secure Boota od Linuxa. Ako ste već izbrisali ključeve, isključite **Enforce Secure Boot**, odaberite **Restore Secure Boot to Factory Settings**, zatim spremite i jednom pokrenite Omarchy. Vratite se u firmver da biste izbrisali PK i ostavite **Enforce Secure Boot** isključen dok Omarchy ne registrira svoje ključeve. Nakon registriranja i ponovnog pokretanja ponovno uključite **Enforce Secure Boot** u UEFI-ju ako Secure Boot ostane isključen. |

### Windows i BitLocker

BitLocker je Windowsovo šifriranje diska i može zatražiti svoj ključ za oporavak kad se postavke pokretanja promijene. Pa ako uz to koristite Windows s BitLockerom, obustavite ga dok postavljate Secure Boot. (Obustava je ovdje dovoljna. Instaliranje Omarchyja pokraj Windowsa drukčije je: za to BitLocker mora biti [potpuno isključen](04-dual-boot-install.md#bitlocker).)

Najprije spremite svoj 48-znamenkasti ključ za oporavak negdje drugdje, a ne na ovo računalo. Zatim, prije mijenjanja bilo kakvih UEFI postavki, otvorite terminal kao administrator u Windowsu i pokrenite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kad ste spremni ponovno uključiti BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje svog računala i pokrenite ovo u administratorskom terminalu.

```powershell
manage-bde -protectors -enable C:
```

### Isključite Secure Boot

1. Ako koristite Windows s BitLockerom, [najprije ga obustavite](#windows-and-bitlocker).
2. Ponovno pokrenite računalo u svoje UEFI postavke pomoću `systemctl reboot --firmware-setup` i postavite **Secure Boot** na **Disabled**.
3. Natrag u Omarchyju pokrenite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ako ste obustavili BitLocker, pokrenite Windows i [ponovno ga uključite](#windows-and-bitlocker).

### Rješavanje problema

| Problem | Rješenje |
|---|---|
| Provjera spominje DKMS module | DKMS moduli su upravljački programi koje je vaše računalo samo izgradilo, a Secure Boot ih ne može učitati. Uklonite paket `-dkms` koji navodi i njegovu preostalu mapu u `/var/lib/dkms` ili ga zamijenite Omarchyjevom potpisanom verzijom, kao što je `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Za Xbox kontrolere pokrenite `omarchy install gaming xbox-controllers`. Potpisani upravljački programi zahtijevaju da `linux-omarchy` bude vaš jedini kernel i da ga se ne zadržava od ažuriranja. |
| TPM 2.0 nedostaje | Uključite **TPM 2.0** (Intel PTT ili AMD fTPM) u svojim UEFI postavkama. Ako postoji postavka PCR banke, odaberite **SHA-256**. |
| IOMMU je nedostupan | Uključite **Intel VT-d** ili **AMD-Vi** u svojim UEFI postavkama. |
| `iommu.passthrough=0 missing or overridden` | Pokrenite `sudo omarchy boot rebuild` i ponovno pokrenite računalo. |
| Pogreška `immutable` ključa tijekom registriranja | Postojeći firmverski ključ možda blokira registriranje. Ako postavljate s novim ključevima, slijedite [upute za svoj firmver](#clearing-secure-boot-keys) da biste ušli u Setup Mode. |
| Postavljanje vas stalno traži da očistite ključeve ili UEFI nudi samo **Audit Mode** | Na pogođenom Dellovom firmveru očistite sve ključeve Secure Boota i odaberite **Audit Mode** u UEFI-ju. Na firmveru InsydeH2O za XPS 13 DX13260 (kartica _Security_) postavite **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, zatim pod _Expert Key Management_ postavite **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** te prihvatite potvrdni kod prikazan pri ponovnom pokretanju. Provedba Secure Boota ostaje isključena dok je firmver u Audit Mode. Pokrenite Omarchy i otvorite _Postavke > Sigurnost > Secure Boot_. Odaberite **Ponovno registriraj ključeve Secure Boota** ako se ponudi, zatim potvrdite **Uključiti Secure Boot sada?** i slijedite upute čarobnjaka za ponovno pokretanje. |
| `SecureBoot=0` nakon ponovnog pokretanja | Uključite **Secure Boot** u svojim UEFI postavkama. Na ASUS pločama postavite i **OS Type** na **Windows UEFI Mode**. |
| Pogreška `extra signature` | Drugi alat, kao što je `sbctl sign`, ponovno je potpisao Omarchyjeve datoteke za pokretanje. Pokrenite `sudo omarchy boot secure status` i upotrijebite `sudo sbctl remove-file <path>` za svaku stazu navedenu u retku `sbctl tracking`. Ako pogreška imenuje kernel, ponovno ga instalirajte pomoću `sudo pacman -S linux-omarchy`. Ako imenuje učitavač, pokrenite `sudo pacman -S systemd-boot-omarchy-signed`. Zatim pokrenite `sudo omarchy boot rebuild`. Nemojte koristiti `sbctl sign` na Omarchyjevim datotekama. |
| Vraćanje na tvorničke postavke ili vraćanje snimke odbija se pokrenuti | Najprije [isključite Secure Boot](#turn-off-secure-boot). |
