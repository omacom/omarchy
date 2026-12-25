# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _Skutočnú prácu_ v _skutočnom svete_, kde strata laptopu nemôže viesť k bezpečnostnej núdzi. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Vaše heslo disku chráni vaše súbory, ak sa počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavená, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Pre prihlásenie odtlačkom prsta a FIDO2 pozrite si [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena vašich hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Pri nastavení sa nastavia rovnaké a _Update > Password_ v menu Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Spýta sa na aktuálne heslo disku, potom na nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Spýta sa na heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví vaše prihlasovacie heslo naň.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď za vás AI agent robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ to zapne a zostane to zapnuté, aj po reštartoch, kým to nevypnete. Po celý čas sedí vedľa ostatných indikátorov v hornom paneli červená varovná ikona. Kliknite na ňu alebo znova spustite príkaz, aby ste sudo bez hesla vypli. Z terminálu je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju pred ďalším pokusom: chyba neznamená, že sudo bez hesla je vypnuté.

Majte v tom jasno: kým je to zapnuté, čokoľvek bežiace pod vaším používateľom môže bez pýtania robiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Zámok disku

Na počítači s bezpečnostným čipom TPM 2.0 viaže _Setup > Security > Disk Lock_ váš šifrovaný disk na tento počítač. Pri štarte stále zadávate rovnaké heslo disku, ale funguje len spolu s čipom, takže niekto, kto disk vyberie alebo skopíruje, ho nemôže otvoriť len pomocou hesla. Nová inštalácia to zvyčajne zapne sama, keď to počítač podporuje, ale nechá to vypnuté na šifrovanom disku, ktorý ste si pripravili sami.

Zapnutím získate kľúč na obnovenie, pokiaľ ho disk už nemá. Uložte si ho do správcu hesiel: otvorí disk, ak sa čip niekedy resetuje alebo vymení. Opätovným zvolením Disk Lock ho vypnete, čo by ste mali urobiť pred presunutím disku do iného počítača alebo výmenou základnej dosky. V termináli robí to isté `omarchy security tpm`.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží do bootovacieho obrazu kľúč, ktorý odomyká disk, takže počítač nabootuje rovno na vašu plochu. Prebudenie zo spánku tiež prestane pýtať vaše heslo. Zostane zapnuté, s červenou varovnou ikonou v hornom paneli, kým na tú ikonu nekliknete alebo to nespustíte znova na vypnutie, čo odstráni kľúč z disku.

Kým je to zapnuté, šifrovanie už nechráni počítač pred niekým, kto si ho vezme: kľúč cestuje spolu s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Pre inštalácie takýchto počítačov bez obsluhy pozrite si [inštalácie bez obsluhy](06-unattended-installs.md).)

## SSH kľúče

Každý počítač s TPM, bezpečnostným čipom zabudovaným vo väčšine laptopov od roku 2016, môže mať vlastný SSH kľúč, viazaný na ten čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata laptopu znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key`, aby ste videli verejný kľúč tohto počítača. Prvýkrát jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať preč a použiť inde. Program bežiaci pod vami na tomto počítači ho stále môže používať, kým beží. TPM kľúče sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, ako napríklad Mac s Apple Silicon, nedostane od Omarchy žiadny kľúč. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v SSH menu zobrazili Publish a Revoke.

1. Zvoľte _Setup > Security > SSH > Publish Key to GitHub_ na každom počítači alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte žiadny nie je, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Nazvite ho menom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožní `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, zvoľte _Setup > Security > SSH > Allow Logins_ a vyberte získanie vašich kľúčov z GitHubu.
3. Keď pridáte alebo vyradíte počítač, zvoľte _Setup > Security > SSH > Sync Keys from GitHub_ (alebo spustite `omarchy security ssh sync`) na tých, na ktoré sa prihlasujete. Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHubu zmazali. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý na svoje ID účtu GitHub, takže ak niekto iný niekedy prevezme vaše používateľské meno, synchronizácia to odmietne, namiesto toho, aby pustila dnu ich kľúče. Po premenovaní vlastného účtu synchronizujte nové meno.

Ak chcete vyradiť počítač alebo odrezať ten, ktorý ste stratili, zvoľte _Setup > Security > SSH > Revoke Key on GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a ukáže odtlačok tohto počítača, aby ste mohli zmazať ten správny, a potom synchronizujte ako v kroku 3. Ak zmažete posledný kľúč na svojom účte GitHub, synchronizácia to odmietne, namiesto toho, aby vás zamkla vonku, takže odstráňte jeho riadok `github:` z `~/.ssh/authorized_keys` ručne.

Ak už má každý kľúč na synchronizovanom účte lokálne SSH obmedzenia, synchronizácia zaznamená jeho ID účtu GitHub v komentári `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte ten komentár, aby ste prestali synchronizovať a zároveň si ponechali svoje obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré s ním neboli použité rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto odpadne a ďalšia synchronizácia mu odstráni prístup.

## SSH agent

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii SSH agenta: TPM agenta, ktorý drží kľúč tohto počítača. Ďalšie kľúče, ktoré pridáte pomocou `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oboch a prístupovú frázu kľúča zadávate raz za prihlásenie.

Ak ste si predtým nastavili staršieho gcr agenta, Omarchy ho nechal na pokoji. Zvoľte _Setup > Security > SSH > Switch to TPM_ na presun, potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača a ak `~/.ssh/config` posiela ssh do gcr, nasmeruje ten riadok na TPM agenta a ponechá starý súbor ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key`, aby ste odomkli kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak používate 1Password pre SSH, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` to povie. Odstráňte ten riadok, aby ste používali TPM kľúč, alebo si ponechajte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť TPM agentovi dosiahnuť aj na kľúče 1Password.

## Firewall

Firewall je v predvolenom nastavení zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Dôvod |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj meno vášho počítača. |
| Ping, DHCP a UPnP discovery | Štandardné povolenia UFW vrátane získania adresy z vášho routera |
| DNS queries z Docker kontajnerov | Akceptované len na adrese Docker bridge (172.17.0.1), vlastnom resolveri počítača, z privátnych rozsahov adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSH > Allow Logins_, čo autorizuje váš SSH kľúč, vypne prihlásenia heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti brute force). _Stop Logins_ v tom istom menu ho znova vypne.
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

V predvolenom nastavení sa Omarchy spolieha len na balíčky z vlastných repozitárov Archu core/extra/multilib (na ARM počítačoch z repozitárov Arch Linux ARM) a z vlastného Omarchy Package Repository. Softvér z AUR inštalovať môžete, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, ako prehliadače tretích strán, ťahá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíčky Omarchy, mirror Archu) je hostovaná na CDN Cloudflare, za jeho DDoS ochranou, ktorá ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak odovzdávate svoj počítač niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v menu Omarchy, napíšte `reset` na potvrdenie, zadajte heslo šifrovania disku, ak vás vyzve, a reštartujte.

To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíčky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže identitu počítača: sieťové pripojenia, hostiteľské kľúče a všetko. Čo sa vráti, je sprievodca nastavením z prvého spustenia, pripravený pre nového majiteľa, aby zadal svoje meno a heslo, ktoré tiež odomkne disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje obnovením základného [snímku](48-system-snapshots.md), ktorý inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do továrenských nastavení nie je bezpečné vymazanie. Na nešifrovanom disku zmaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli dáta citlivé, použite pred preinštalovaním a odovzdaním počítača procedúru bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, [vypnite ho](#turn-off-secure-boot) pred resetom. Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k svojmu pôvodnému bootloaderu, takže jeho ďalší majiteľ nastaví Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a balíček Omarchy je podpísané, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnilo. Verejný kľúč pre všetky podpisy ISO a balíčky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho tiež obsahuje a je spôsobom, ako akákoľvek budúca zmena kľúča dosiahne váš počítač.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, ako `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície namiesto toho začínajú `omarchy-cn`, ako `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečí, že váš počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a kernel podpísané, takže sa pri štarte nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, ako [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine PC s Intel a AMD a na UEFI ARM64 počítačoch s TPM 2.0, ARM SMMU a podpísaným ARM64 kernelom (`linux-omarchy-efi-signed`, ako sú podporované laptopy Snapdragon). Nie je dostupný na Macoch, Raspberry Pi, Steam Decku, HP ZBook Ultra G3a 16 ani na ARM počítačoch bez TPM 2.0 alebo bez správy kľúčov UEFI Secure Boot. ZBook potrebuje workaround pre spánok, ktorý koliduje so Secure Boot.

Najjednoduchší spôsob nastavenia je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam tá položka menu nie je, Secure Boot nie je na tejto inštalácii dostupný. Kroky nižšie sú to isté urobené ručne. Na doskách MSI tiež skontrolujte predvoľbu firmvéru v kroku 4 časti [Zapnutie Secure Boot](#turn-on-secure-boot).

Niekoľko krokov sa odohráva vo vašich nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi nazývala BIOS. `systemctl reboot --firmware-setup` reštartuje rovno do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každé z tohto:

- **Windows s BitLockerom?** [Pozastavte BitLocker](#windows-and-bitlocker) pred zmenou čohokoľvek vo vašich nastaveniach UEFI.
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** Vo vašich nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré laptopy, ako mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s MBR diskom?** Skôr než môže Omarchy prejsť na systemd-boot pre Secure Boot, disk obsahujúci vašu systémovú partíciu EFI musí používať GPT. Prepnutie sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. Trvá to dva reštarty a nemožno to vrátiť späť. Presun zmaže vaše staršie snímky a Windows môže vypadnúť z bootovacieho menu, takže sa pred začatím uistite, že vlastné bootovacie menu vášho počítača dokáže spustiť Windows.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, tu zastavte a poraďte sa s tým, kto tie kľúče spravuje. Ich vymazanie môže zabrániť inému operačnému systému v bootovaní. V opačnom prípade reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapíšte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte rovno do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Enabled** pred bootovaním Omarchy. Pri prvom boote bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zapísané kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zapíšte ešte raz a potom povoľte **Secure Boot** v UEFI. Na iných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto Secure Boot zapne sama. Ak váš nie, zapnite ho vo vašich nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak vaše nastavenia UEFI majú možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením BitLockera, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť bootovacie komponenty, ktoré neprejdú kontrolou podpisu.

5. Skontrolujte, že to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Zvoľte možnosť, ktorá vymaže **všetky** kľúče. Nevoľte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy menu sa medzi modelmi líšia, takže ak to nemôžete nájsť, pozrite si manuál k vášmu počítaču.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s menu _Security_ InsydeH2O (ako XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ povoľte **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozrite si [Riešenie problémov](#troubleshooting). Ak obrazovka potom zostane pri spustení čierna na desktope s grafickou kartou, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku Windowsu a môže vyžadovať svoj kľúč na obnovenie, keď sa zmení nastavenie bootovania. Takže ak používate aj Windows s BitLockerom, pozastavte ho, kým nastavujete Secure Boot. (Tu stačí pozastavenie. Inštalácia Omarchy vedľa Windowsu je iná: na to musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny kľúč na obnovenie niekde inde než na tomto počítači. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windowse terminál ako administrátor a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení BitLocker znova zapnúť, spustite Windows z vlastného bootovacieho menu vášho počítača a spustite toto v administrátorskom termináli.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s BitLockerom, najprv [ho pozastavte](#windows-and-bitlocker).
2. Reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína DKMS moduly | DKMS moduly sú ovládače, ktoré si váš počítač sám zostavil, a Secure Boot ich nemôže načítať. Odstráňte balíček `-dkms`, ktorý menuje, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, ako `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bol vaším jediným kernelom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) vo vašich nastaveniach UEFI. Ak existuje nastavenie PCR banky, zvoľte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** vo vašich nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas zapisovania | Váš firmvér možno vymazal len jeden kľúč. Ak nastavujete s novými kľúčmi, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| Nastavenie vás stále žiada o vymazanie kľúčov alebo UEFI ponúka len **Audit Mode** | Na postihnutom firmvéri Dell vymažte všetky kľúče Secure Boot a zvoľte **Audit Mode** v UEFI. Na firmvéri XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Boot zostáva vypnuté, kým je firmvér v Audit Mode. Nabootujte Omarchy a otvorte _Setup > Security > Secure Boot_. Zvoľte **Re-enroll Secure Boot keys**, ak je ponúknuté, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** vo vašich nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, ako `sbctl sign`, znova podpísal bootovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba menuje kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak menuje loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnovenie snímky odmieta bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
