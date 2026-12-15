# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Vaše heslo k disku chráni vaše súbory, ak sa počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca komunikácia je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozri [firewall](#the-firewall).
- **Opravy bezpečnostných chýb prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je dostupná hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozri [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Informácie o prihlasovaní odtlačkom prsta a FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Pri nastavení sa nastavia ako rovnaké a _Update > Password_ v menu Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Pýta si aktuálne heslo k disku, potom nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Spýta sa na heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví vaše prihlasovacie heslo naň.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď za vás AI agent robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa spýta, na ako dlho povoliť prístup: **15 minút**, **1 hodina**, **1 deň** alebo **Natrvalo**. Kým je prístup aktívny, vedľa ostatných indikátorov v hornom paneli sa zobrazuje červená výstražná ikona. Kliknite na ňu alebo znova spustite príkaz, ak chcete prístup vypnúť. Môžete tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy security passwordless sudo 30` alebo použiť `omarchy security passwordless sudo permanent`.

Časovo obmedzený prístup automaticky vyprší, a to aj ihneď po prebudení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup pretrváva aj po reštartoch a zostáva povolený, kým ho nevypnete.

Aktualizácia Omarchy môže časovo obmedzený prístup ukončiť predčasne. A ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju predtým, než to skúsite znova: chyba neznamená, že prístup bez hesla je vypnutý.

Buďte v tomto triezvi: kým je to zapnuté, čokoľvek spustené pod vaším používateľom môže bez pýtania urobiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo k disku: vzdialený počítač, domáci server alebo taký, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží kľúč, ktorý odomyká disk, do zavádzacieho obrazu, takže počítač naštartuje priamo na vašu pracovnú plochu, na **ďalšie spustenie**, **ďalšie 3 spustenia** alebo **vždy**. Prebúdzanie zo spánku tiež prestane pýtať vaše heslo. Spustite to znova, ak to chcete vypnúť, čím sa kľúč z disku odstráni.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto ho vezme: kľúč cestuje s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Informácie o bezobslužných inštaláciách takýchto počítačov nájdete v časti [bezobslužné inštalácie](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným vo väčšine notebookov od roku 2016, môže mať vlastný kľúč SSH viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key`, ak chcete zobraziť verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať preč a použiť inde. Program spustený pod vaším používateľom na tomto počítači ho však počas svojho behu stále môže používať. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v menu SSH zobrazili Publish a Revoke.

1. Na každom počítači vyberte _Setup > Security > SSH > Publish SSH Key to GitHub_ alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte žiadny neexistuje, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Pomenujte ho podľa názvu počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožní `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Setup > Security > SSH > Allow SSH Logins_ a zvoľte získanie kľúčov z GitHubu.
3. Keď pridávate alebo vyraďujete počítač, vyberte _Setup > Security > SSH > Sync SSH Keys from GitHub_ (alebo spustite `omarchy security ssh sync`) na tých, na ktoré sa prihlasujete. Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHubu vymazali. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k svojmu ID účtu GitHub, takže ak niekto iný niekedy prevezme vaše používateľské meno, synchronizácia odmietne, namiesto toho, aby pustila dnu jeho kľúče. Po premenovaní vlastného účtu zosynchronizujte nové meno.

Ak chcete počítač vyradiť alebo odrezať taký, ktorý ste stratili, vyberte _Setup > Security > SSH > Revoke SSH Key on GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a zobrazí odtlačok tohto počítača, aby ste mohli vymazať ten správny, a potom zosynchronizujte podľa kroku 3. Ak vymažete posledný kľúč na svojom účte GitHub, synchronizácia odmietne, namiesto toho, aby vás uzamkla von, takže ručne odstráňte jeho riadok `github:` z `~/.ssh/authorized_keys`.

Ak už má každý kľúč na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená jeho ID účtu GitHub do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte tento komentár, ak chcete zastaviť synchronizáciu a zároveň si zachovať obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré sa s ním rok nepoužili. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto vypadne a ďalšia synchronizácia mu odstráni prístup.

## Agent SSH

Na počítači s TPM Omarchy hneď po inštalácii spúšťa agenta SSH: agenta TPM, ktorý drží kľúč tohto počítača. Ďalšie kľúče, ktoré pridáte pomocou `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oboch a prístupovú frázu kľúča zadávate raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechalo na pokoji. Vyberte _Setup > Security > SSH > Switch SSH to TPM_, ak sa chcete presunúť, a potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača, a ak `~/.ssh/config` posiela ssh do gcr, namieri tento riadok na agenta TPM a ponechá starý súbor ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key`, ak chcete odomknúť kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak používate 1Password pre SSH, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` na to upozorní. Odstráňte tento riadok, ak chcete používať kľúč TPM, alebo si ponechajte oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dosiahnuť aj na kľúče 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu komunikáciu, s niekoľkými výnimkami:

| Povolené dnu | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj názov vášho počítača. |
| Ping, DHCP, and UPnP discovery | Štandardné povolenia UFW vrátane získania adresy z vášho routera |
| DNS queries from Docker containers | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, zo súkromných rozsahov adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSH > Allow SSH Logins_, ktoré autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). _Stop SSH Logins_ v tom istom menu ho znova vypne.
- **Docker nemôže omylom otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

Predvolene sa Omarchy spolieha len na balíky z vlastných repozitárov Archu core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a z vlastného Omarchy Package Repository. Softvér môžete inštalovať z AUR, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíky Omarchy, zrkadlo Archu) je hostovaná na CDN Cloudflare, za jeho ochranou proti DDoS, ktorá ju udržuje dostupnú. Všetko je podpísané, pozri [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v menu Omarchy, na potvrdenie napíšte `reset`, ak budete vyzvaní, zadajte heslo šifrovania disku a reštartujte.

Tým sa vymažú všetky používateľské účty a všetko v `/home`, zahodia sa všetky balíky a systémové zmeny, ktoré ste urobili od inštalácie, a vymaže sa identita počítača: sieťové pripojenia, kľúče hostiteľa a všetko. Po spustení sa vráti sprievodca nastavením z prvého spustenia, pripravený na to, aby nový majiteľ zadal svoje vlastné meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do továrenských nastavení nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného zašifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite procedúru bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, pred obnovením ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému bootloaderu, takže jeho ďalší majiteľ si Secure Boot nastaví od začiatku.

## Podpisové kľúče

Každé ISO a balík Omarchy je podpísané, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnilo. Verejný kľúč pre všetky podpisy ISO a balíky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balík `omarchy/omarchy-keyring` ho tiež obsahuje a je spôsobom, ako sa prípadná budúca zmena kľúča dostane na váš počítač.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície namiesto toho začínajú na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a kernel podpísané, takže pri štarte sa nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine PC s Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným kernelom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované notebooky Snapdragon). Nie je dostupný na Macoch, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot. ZBook potrebuje riešenie pre spánok, ktoré je v konflikte so Secure Boot.

Najjednoduchší spôsob nastavenia je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie všetkým uvedeným nižšie a po každom reštarte sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot nie je na tejto inštalácii dostupný. Kroky nižšie sú to isté urobené ručne.

Niekoľko krokov sa odohráva v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi nazývala BIOS. `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLockerom?** Pred zmenou čohokoľvek v nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, na čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Predtým, než Omarchy môže prejsť na systemd-boot kvôli Secure Boot, disk obsahujúci vašu systémovú partíciu EFI musí používať GPT. Prepnutie sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. Trvá to dva reštarty a nedá sa to vrátiť späť. Presun vymaže vaše staršie snímky a Windows môže vypadnúť z bootovacieho menu, takže pred začatím sa uistite, že vlastné bootovacie menu vášho počítača dokáže spustiť Windows.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nič nevypíše, ste pripravení. Ak nahlási problém, opravte ho (pozri [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť spusteniu iného operačného systému. V opačnom prípade reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapíšte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a pred spustením Omarchy nastavte **Secure Boot** na **Enabled**. Pri prvom spustení bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zapísané kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zapíšte ich ešte raz a potom v UEFI povoľte **Secure Boot**. Na iných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto Secure Boot zapne sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**.

5. Skontrolujte, či to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy v menu sa líšia medzi modelmi, takže ak to nemôžete nájsť, pozrite si príručku k vášmu počítaču.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Ak potom na stolnom počítači s grafickou kartou zostane obrazovka pri spustení čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom pri reštarte potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku Windowsu a môže vyžadovať svoj kľúč na obnovenie, keď sa zmení nastavenie spúšťania. Takže ak používate aj Windows s BitLockerom, pozastavte ho, kým nastavujete Secure Boot. (Tu stačí pozastavenie. Inštalácia Omarchy vedľa Windowsu je iná: na to musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny kľúč na obnovenie niekde inde než na tomto počítači. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windowse terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení BitLocker znova zapnúť, spustite Windows z vlastného bootovacieho menu vášho počítača a spustite toto v termináli správcu.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s BitLockerom, najprv ho [pozastavte](#windows-and-bitlocker).
2. Reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balík `-dkms`, ktorý menuje, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, napríklad `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače vyžadujú, aby bol `linux-omarchy` vaším jediným kernelom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je dostupné | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas zápisu | Váš firmvér možno vymazal len jeden kľúč. Ak nastavujete s novými kľúčmi, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal bootovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba menuje kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak menuje loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnovenie snímky odmieta bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
