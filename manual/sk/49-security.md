# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete použiť na _Real Work_ v _Real World_, kde strata notebooku nemôže viesť k bezpečnostnej havárii. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Vaše heslo disku chráni vaše súbory, ak sa váš počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je blokovaná okrem toho mála, čo domáca sieť potrebuje. Pozri [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavený, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozri [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich stroj pýta, ako odovzdať stroj ďalej a Secure Boot. Pre prihlásenie odtlačkom prsta a FIDO2 pozri [hardvérovú autentifikáciu](38-hardware-authentication.md).

## Zmena vašich hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri boote a druhé je na prihlásenie a `sudo`. Inštalácia ich nastaví rovnaké a _Update > Password_ v menu Omarchy (`Super + Space`) mení obe spolu, takže zostanú rovnaké. Pýta si aktuálne heslo disku, potom nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na stroji bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Pýta si heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví vaše prihlasovacie heslo naň.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite `omarchy drive password` v termináli.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď AI agent pre vás robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa pýta, ako dlho povoliť prístup: **15 minút**, **1 Hour**, **1 Day** alebo **Permanently**. Červená varovná ikona sa objaví vedľa ostatných indikátorov v hornom paneli, kým je prístup aktívny. Kliknite na ňu alebo spustite príkaz znova, aby ste prístup vypli. Môžete tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy security passwordless sudo 30` alebo použiť `omarchy security passwordless sudo permanent`.

Časovaný prístup vyprší automaticky, vrátane okamžite po obnovení z uspania, ktoré prekročilo termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup prežije reštarty a zostáva povolený, kým ho nevypnete.

Aktualizácia Omarchy môže časovaný prístup ukončiť predčasne. A ak príkaz hlási chybu autorizácie alebo čistenia, vyriešte ju pred ďalším pokusom: chyba neznamená, že prístup bez hesla je vypnutý.

Buďte v tomto triezvi: kým je zapnutý, čokoľvek bežiace pod vaším používateľom môže robiť čokoľvek ako root bez opýtania. To je celý jeho zmysel a zároveň celé riziko.

## Prihlásenie bez hesla

Niektoré stroje musia štartovať bez toho, aby tam niekto zadával heslo disku: vzdialený stroj, domáci server alebo stroj, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží kľúč, ktorý odomyká disk, do bootovacieho obrazu, takže stroj nabootuje rovno na vašu plochu, pre **Next boot**, **Next 3 boots** alebo **Always**. Zobudenie zo spánku tiež prestane pýtať vaše heslo. Spustite ho znova, aby ste ho vypli, čo odstráni kľúč z disku.

Kým je zapnuté, šifrovanie už nechráni stroj pred niekým, kto ho vezme: kľúč cestuje s ním. Zapínajte ho len na tak dlho, ako potrebujete. (Pre inštalácie takýchto strojov bez obsluhy pozri [inštalácie bez obsluhy](06-unattended-installs.md).)

## SSH kľúče

Každý počítač s TPM, bezpečnostným čipom zabudovaným vo väčšine notebookov od roku 2016, môže mať vlastný SSH kľúč, viazaný na tento čip. Nič tajné sa nikdy nekopíruje medzi vašimi počítačmi a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key`, aby ste videli verejný kľúč tohto počítača. Prvýkrát jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je zbytočný na akomkoľvek inom stroji, takže ho nemožno skopírovať preč a použiť inde. Program bežiaci pod vami na tomto počítači ho stále môže použiť, kým beží. TPM kľúče sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, ako napríklad Apple Silicon Mac, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete použiť kľúč medzi vašimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v SSH menu zobrazili Publish a Revoke.

1. Vyberte _Setup > Security > SSH > Publish SSH Key to GitHub_ na každom počítači alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte žiadny neexistuje, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Nazvite ho menom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožňuje `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Setup > Security > SSH > Allow SSH Logins_ a zvolte stiahnutie vašich kľúčov z GitHubu.
3. Keď pridávate alebo vyraďujete počítač, vyberte _Setup > Security > SSH > Sync SSH Keys from GitHub_ (alebo spustite `omarchy security ssh sync`) na tých, na ktoré sa prihlasujete. Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste vymazali z GitHubu. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k svojmu GitHub account ID, takže ak niekto iný niekedy prevezme vaše používateľské meno, sync odmietne, namiesto toho, aby pustil dnu jeho kľúče. Po premenovaní vlastného účtu synchronizujte nové meno.

Ak chcete vyradiť počítač alebo odrezať stratený, vyberte _Setup > Security > SSH > Revoke SSH Key on GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a ukáže odtlačok tohto počítača, aby ste mohli vymazať ten správny, potom synchronizujte ako v kroku 3. Ak vymažete posledný kľúč na svojom účte GitHub, sync odmietne, namiesto toho, aby vás uzamkol von, takže odstráňte jeho riadok `github:` z `~/.ssh/authorized_keys` ručne.

Ak každý kľúč na synchronizovanom účte už má lokálne SSH obmedzenia, sync zaznamená jeho GitHub account ID do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte tento komentár, aby ste zastavili synchronizáciu a zároveň si ponechali svoje obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré s ním neboli použité rok. Počítač, ktorý sa vždy prihlasuje len na vaše ostatné počítače, takto odpadne a ďalšia synchronizácia odstráni jeho prístup.

## SSH agent

Na počítači s TPM Omarchy spúšťa SSH agenta hneď po inštalácii: TPM agenta, ktorý drží kľúč tohto počítača. Ostatné kľúče, ktoré pridáte pomocou `ssh-add`, idú do vlastného agenta OpenSSH za ním, takže jeden agent obslúži oba a prístupovú frázu kľúča zadáte raz za prihlásenie.

Ak ste si predtým nastavili staršieho gcr agenta, Omarchy ho nechal na pokoji. Vyberte _Setup > Security > SSH > Switch SSH to TPM_, aby ste prešli, potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača a ak `~/.ssh/config` posiela ssh do gcr, nasmeruje tento riadok na TPM agenta a ponechá starý súbor ako `~/.ssh/config.bak`. Spustite `ssh-add path/to/private-key` po každom prihlásení, aby ste odomkli kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak používate 1Password pre SSH, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` to povie. Odstráňte tento riadok, aby ste použili TPM kľúč, alebo si ponechajte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť TPM agentovi dostať sa aj ku kľúčom 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Tiež tam oznamuje meno vášho počítača. |
| Ping, DHCP a UPnP discovery | Štandardné povolenia UFW, vrátane získania adresy z vášho routera |
| DNS dotazy z Docker kontajnerov | Akceptované len na adrese Docker bridge (172.17.0.1), vlastnom resolveri počítača, z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom |

Dve ďalšie veci sú uzamknuté, pri ktorých by ste mohli čakať, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSH > Allow SSH Logins_, čo autorizuje váš SSH kľúč, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti brute force). _Stop SSH Logins_ v tom istom menu ho znova vypne.
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

Predvolene sa Omarchy spolieha len na balíky z vlastných repozitárov Arch core/extra/multilib (na ARM strojoch z repozitárov Arch Linux ARM) a svojho vlastného Omarchy Package Repository. Môžete inštalovať softvér z AUR, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, ako prehliadače tretích strán, ťahá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíky Omarchy, Arch mirror) je hostovaná na CDN Cloudflare, za jeho ochranou proti DDoS, čo ju udržiava dostupnú. Všetko je podpísané, pozri [podpisové kľúče](#signing-keys).

## Odovzdanie stroja, ktorý ste už používali

Ak odovzdávate svoj stroj niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v menu Omarchy, napíšte `reset` na potvrdenie, zadajte heslo šifrovania disku, ak budete požiadaní, a reštartujte.

To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíky a systémové zmeny, ktoré ste urobili od inštalácie, a vymaže identitu stroja: sieťové pripojenia, host keys a všetko. Čo sa vráti, je sprievodca nastavením z prvého bootu, pripravený pre svojho nového majiteľa zadať svoje vlastné meno a heslo, ktoré tiež odomkne disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje tak, že obnoví základný [snapshot](48-system-snapshots.md), ktorý inštalátor urobí, takže je k dispozícii len na strojoch nainštalovaných z ISO Omarchy.
- Factory reset nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli dáta citlivé, použite postup bezpečného vymazania od výrobcu disku pred preinštalovaním a odovzdaním stroja.
- Ak ste zapli Secure Boot, [vypnite ho](#turn-off-secure-boot) pred resetom. Stroj, ktorý bol presunutý na systemd-boot pre Secure Boot, sa vráti k svojmu pôvodnému bootloaderu, takže jeho ďalší majiteľ nastaví Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a balík Omarchy je podpísaný, takže môžete skontrolovať, že to, čo ste stiahli, je to, čo Omarchy zverejnil. Verejný kľúč pre všetky podpisy ISO a balíky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balík `omarchy/omarchy-keyring` ho tiež obsahuje a je to spôsob, ako sa k vášmu stroju dostane akákoľvek budúca zmena kľúča.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, ako `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície namiesto toho začínajú na `omarchy-cn`, ako `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že váš počítač skontroluje, či bootloader (malý program, ktorý spúšťa Omarchy) a kernel sú podpísané, predtým, ako ich spustí, takže pri boote sa nemôže načítať nič, s čím bolo manipulované. Na každodenné použitie ho nepotrebujete, ale niektoré hry áno, ako [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine PC s Intel a AMD a na UEFI ARM64 strojoch s TPM 2.0, ARM SMMU a podpísaným ARM64 kernelom (`linux-omarchy-efi-signed`, ako podporované notebooky Snapdragon). Nie je k dispozícii na Macoch, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na ARM strojoch bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot. ZBook potrebuje obchádzku pre spánok, ktorá koliduje so Secure Boot.

Najjednoduchší spôsob, ako ho nastaviť, je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie všetkým nižšie a po každom reboote sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot nie je na tejto inštalácii k dispozícii. Kroky nižšie sú to isté urobené ručne.

Niekoľko krokov sa deje vo vašich nastaveniach UEFI, obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. `systemctl reboot --firmware-setup` reštartuje rovno do nej.

### Predtým, ako začnete

Vedzte, čoho sa vzdávate:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snapshoty nemožno obnoviť.

Potom skontrolujte každé z tohto:

- **Windows s BitLocker?** [Pozastavte BitLocker](#windows-and-bitlocker) pred zmenou čohokoľvek vo vašich nastaveniach UEFI.
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** Vo vašich nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, kam môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, ako mnohé Razer Blades, to nerobia a zatiaľ nemôžu používať Secure Boot.
- **Stále na Limine s MBR diskom?** Predtým, ako môže Omarchy prepnúť na systemd-boot pre Secure Boot, disk, ktorý drží vašu systémovú partíciu EFI, musí používať GPT. Prepnutie sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. To trvá dva reštarty a nemožno to vrátiť späť. Presun vymaže vaše staršie snapshoty a Windows môže odpadnúť z boot menu, takže sa pred začatím uistite, že vlastné boot menu vášho počítača dokáže spustiť Windows.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nič nevypíše, ste pripravení. Ak hlási problém, opravte ho (pozri [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zastaviť bootovanie iného operačného systému. Inak reštartujte do vašich nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapíšte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte rovno do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Enabled** pred bootovaním Omarchy. Pri prvom boote bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zapísané kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zapíšte ešte raz, potom povoľte **Secure Boot** v UEFI. Na ostatných modeloch reštartujte normálne.

4. Väčšina počítačov zapne Secure Boot sama po tomto. Ak váš nie, zapnite ho vo vašich nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**.

5. Skontrolujte, že funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, nabootujte do Windows a [zapnite ho znova](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy menu sa líšia medzi modelmi, takže si pozrite manuál vášho počítača, ak ho nemôžete nájsť.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s _Security_ menu InsydeH2O (ako XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ povoľte **Custom Mode** a nastavte **Delete all Keys** na **YES**; akceptujte akýkoľvek potvrdzovací kód zobrazený pri reboote. Pozri [Riešenie problémov](#troubleshooting). Ak obrazovka po tom zostane čierna pri štarte na desktope s grafickou kartou, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom potvrďte pri reboote. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku Windowsu a môže vyžadovať svoj recovery key, keď sa zmení bootovacie nastavenie. Takže ak používate aj Windows s BitLocker, pozastavte ho, kým nastavujete Secure Boot. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na to musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv uložte svoj 48-miestny recovery key niekam inam než na tento počítač. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte terminál ako administrátor vo Windows a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení znova zapnúť BitLocker, spustite Windows z vlastného boot menu vášho počítača a spustite toto v administrátorskom termináli.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s BitLocker, [pozastavte ho](#windows-and-bitlocker) najprv.
2. Reštartujte do vašich nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, nabootujte do Windows a [zapnite ho znova](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína DKMS moduly | DKMS moduly sú ovládače, ktoré si váš počítač sám zostavil, a Secure Boot ich nemôže načítať. Odstráňte balík `-dkms`, ktorý menuje, a jeho zvyšný priečinok v `/var/lib/dkms` alebo ho nahraďte podpísanou verziou Omarchy, ako `linux-omarchy-nvidia-open` pre `nvidia-open-dkms`. Pre Xbox ovládače spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bol vaším jediným kernelom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) vo vašich nastaveniach UEFI. Ak existuje nastavenie PCR bank, vyberte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** vo vašich nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas zápisu | Váš firmvér možno vymazal len jeden kľúč. Ak nastavujete s novými kľúčmi, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| Nastavenie stále žiada vymazať kľúče alebo UEFI ponúka len **Audit Mode** | Na postihnutom firmvéri Dell vymažte všetky kľúče Secure Boot a vyberte **Audit Mode** v UEFI. Na firmvéri XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a akceptujte potvrdzovací kód zobrazený pri reboote. Vynucovanie Secure Boot zostáva vypnuté, kým je firmvér v Audit Mode. Nabootujte Omarchy a otvorte _Setup > Security > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, ak je ponúknuté, potom potvrďte **Enable Secure Boot now?** a riaďte sa pokynmi sprievodcu k rebootu. |
| `SecureBoot=0` po reboote | Zapnite **Secure Boot** vo vašich nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, ako `sbctl sign`, znova podpísal bootovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba menuje kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak menuje loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Factory reset alebo obnovenie snapshotu odmieta bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
