# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Vaše heslo disku chráni vaše súbory, ak sa váš počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je zablokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavený, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako odovzdať počítač ďalej a Secure Boot. Pre prihlásenie odtlačkom prsta a FIDO2 pozrite si [hardvérovú autentifikáciu](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Pri inštalácii sa nastavia ako rovnaké a _Aktualizácia > Heslo_ v menu Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Spýta sa na aktuálne heslo disku, potom na nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Aktualizácia > Heslo_ znova. Spýta sa na heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví podľa neho vaše prihlasovacie heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď AI agent za vás vykonáva dlhý úsek systémovej práce. _Nastavenie > Zabezpečenie > Sudo bez hesla_ sa spýta, ako dlho má byť prístup povolený: **15 minút**, **1 hodina**, **1 deň** alebo **natrvalo**. Kým je prístup aktívny, vedľa ostatných indikátorov v hornom paneli sa zobrazuje červená výstražná ikona. Kliknite na ňu alebo znova spustite príkaz, ak chcete prístup vypnúť. Môžete tiež zadať vlastný počet minút (od 1 do 1440) príkazom `omarchy security passwordless sudo 30` alebo použiť `omarchy security passwordless sudo permanent`.

Časovo obmedzený prístup vyprší automaticky, vrátane okamžite po obnovení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup pretrváva aj po reštartoch a zostáva zapnutý, kým ho nevypnete.

Aktualizácia Omarchy môže časovo obmedzený prístup ukončiť predčasne. A ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, ako to skúsite znova: chyba neznamená, že prístup bez hesla je vypnutý.

Majte v tom jasno: kým je zapnutý, čokoľvek bežiace pod vaším používateľom môže ako root urobiť čokoľvek bez opýtania. To je celý zmysel a zároveň celé riziko.

## Prihlásenie bez hesla

Niektoré počítače musia štartovať bez toho, aby tam bol niekto, kto zadá heslo disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. _Nastavenie > Zabezpečenie > Prihlásenie bez hesla_ vloží do bootovacieho obrazu kľúč, ktorý odomyká disk, takže počítač nabootuje priamo na vašu pracovnú plochu, pre **ďalší štart**, **ďalšie 3 štarty** alebo **vždy**. Prebudenie zo spánku tiež prestane pýtať vaše heslo. Spustite to znova, ak to chcete vypnúť, čím sa kľúč z disku odstráni.

Kým je zapnuté, šifrovanie už počítač nechráni pred niekým, kto ho vezme: kľúč cestuje s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Pre bezobslužné inštalácie takýchto počítačov pozrite si [bezobslužné inštalácie](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny notebookov od roku 2016, môže mať vlastný kľúč SSH viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key`, ak chcete zobraziť verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať a použiť inde. Program bežiaci pod vaším používateľom na tomto počítači ho však počas svojho behu stále môže používať. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa príkazom `gh auth login`, aby sa v menu SSH zobrazili možnosti Publish a Revoke.

1. Vyberte _Nastavenie > Zabezpečenie > SSH > Zverejniť kľúč SSH na GitHub_ na každom počítači alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte žiadny neexistuje, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Pomenujte ho názvom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožňuje robiť `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Nastavenie > Zabezpečenie > SSH > Povoliť prihlásenia SSH_ a zvoľte získanie kľúčov z GitHubu.
3. Keď pridávate alebo vyraďujete počítač, vyberte _Nastavenie > Zabezpečenie > SSH > Synchronizovať kľúče SSH z GitHubu_ (alebo spustite `omarchy security ssh sync`) na tých, na ktoré sa prihlasujete. Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHubu vymazali. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k svojmu ID účtu GitHub, takže ak by niekto iný niekedy prevzal vaše používateľské meno, synchronizácia odmietne namiesto toho, aby pustila dnu ich kľúče. Po premenovaní vlastného účtu synchronizujte nový názov.

Ak chcete počítač vyradiť alebo odrezať ten, ktorý ste stratili, vyberte _Nastavenie > Zabezpečenie > SSH > Odvolať kľúč SSH na GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a zobrazí odtlačok tohto počítača, aby ste mohli vymazať ten správny, a potom synchronizujte ako v kroku 3. Ak vymažete posledný kľúč na svojom účte GitHub, synchronizácia odmietne namiesto toho, aby vás uzamkla von, takže jeho riadok `github:` z `~/.ssh/authorized_keys` odstráňte ručne.

Ak už má každý kľúč na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená jeho ID účtu GitHub do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte tento komentár, ak chcete prestať synchronizovať a zároveň si ponechať obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré s ním neboli použité rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto vypadne a ďalšia synchronizácia mu odstráni prístup.

## Agent SSH

Na počítači s TPM Omarchy hneď po inštalácii spúšťa agenta SSH: agenta TPM, ktorý drží kľúč tohto počítača. Ďalšie kľúče, ktoré pridáte príkazom `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oboch a prístupovú frázu kľúča zadávate raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechal na pokoji. Vyberte _Nastavenie > Zabezpečenie > SSH > Prepnúť SSH na TPM_, ak sa chcete presunúť, a potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača, a ak `~/.ssh/config` posiela ssh do gcr, nasmeruje tento riadok na agenta TPM a ponechá starý súbor ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key`, ak chcete odomknúť kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak používate 1Password pre SSH, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` to povie. Odstráňte tento riadok, ak chcete používať kľúč TPM, alebo si ponechajte oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dosiahnuť aj na kľúče 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj názov vášho počítača. |
| Ping, DHCP a vyhľadávanie UPnP | Štandardné povolenia UFW vrátane získania adresy z vášho routera |
| Dotazy DNS z kontajnerov Docker | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Nastavenie > Zabezpečenie > SSH > Povoliť prihlásenia SSH_, čo autorizuje váš kľúč SSH, vypne prihlásenia heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti brute force). _Zastaviť prihlásenia SSH_ v tom istom menu ho znova vypne.
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

Predvolene sa Omarchy spolieha len na balíčky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a z vlastného repozitára balíčkov Omarchy. Softvér môžete inštalovať z AUR, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíčky Omarchy, mirror Arch) je hostovaná na CDN Cloudflare, za jeho ochranou proti DDoS, ktorá ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak odovzdávate svoj počítač niekomu inému, nemusíte ho preinštalovávať. Spustite _Odstrániť > Obnovenie do továrenských nastavení_ v menu Omarchy, napíšte `reset` na potvrdenie, zadajte heslo šifrovania disku, ak budete vyzvaní, a reštartujte.

Tým sa vymažú všetky používateľské účty a všetko v `/home`, zahodia sa všetky balíčky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže sa identita počítača: sieťové pripojenia, hostiteľské kľúče a všetko. Čo sa vráti, je sprievodca nastavením z prvého štartu, pripravený pre nového majiteľa, aby zadal svoje vlastné meno a heslo, ktoré zároveň odomyká disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do továrenských nastavení nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, [vypnite ho](#turn-off-secure-boot) pred obnovením. Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému bootloaderu, takže jeho ďalší majiteľ si Secure Boot nastavuje od začiatku.

## Podpisové kľúče

Každé ISO a balíček Omarchy je podpísaný, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnil. Verejný kľúč pre všetky podpisy ISO a balíčky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho tiež obsahuje a je spôsobom, ako sa prípadná budúca zmena kľúča dostane na váš počítač.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície začínajú namiesto toho na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a kernel podpísané, takže pri štarte sa nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine PC s Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným kernelom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované notebooky Snapdragon). Nie je dostupný na Macoch, Raspberry Pi, Steam Decku, HP ZBook Ultra G3a 16 ani na počítačoch ARM bez TPM 2.0 alebo bez správy kľúčov UEFI Secure Boot. ZBook potrebuje riešenie pre spánok, ktoré je v konflikte so Secure Boot.

Najjednoduchší spôsob, ako ho nastaviť, je _Nastavenie > Zabezpečenie > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot nie je na tejto inštalácii dostupný. Kroky nižšie sú to isté urobené ručne. Na doskách MSI skontrolujte aj predvoľbu firmvéru v kroku 4 časti [Zapnúť Secure Boot](#turn-on-secure-boot).

Niekoľko krokov sa odohráva v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr, ako začnete

Vedzte, čoho sa vzdávate:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLocker?** [Pozastavte BitLocker](#windows-and-bitlocker) skôr, ako zmeníte čokoľvek v nastaveniach UEFI.
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blade, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Skôr, ako môže Omarchy prepnúť na systemd-boot kvôli Secure Boot, disk, na ktorom je vaša systémová partícia EFI, musí používať GPT. Prepnutie sa zastaví skôr, ako urobí zmeny, ak nájde MBR (`dos`).
- **Ktorý bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. To vyžaduje dva reštarty a nemožno to vrátiť späť. Presun vymaže vaše staršie snímky a Windows môže vypadnúť z bootovacieho menu, takže sa pred začatím uistite, že vlastné bootovacie menu vášho počítača dokáže spustiť Windows.

### Zapnúť Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste si už nastavili Omarchy Secure Boot a ponechali si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť inému operačnému systému v bootovaní. Inak reštartujte do nastavení UEFI príkazom `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zaregistrujte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI príkazom `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Enabled** skôr, ako nabootujete Omarchy. Pri prvom štarte bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zaregistrované kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zaregistrujte ešte raz a potom v UEFI zapnite **Secure Boot**. Na ostatných modeloch reštartujte normálne.

4. Väčšina počítačov si po tomto Secure Boot zapne sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak majú vaše nastavenia UEFI možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to skôr, ako obnovíte BitLocker, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť bootovacie komponenty, ktoré neprejdú kontrolami podpisu.

5. Skontrolujte, či to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy v menu sa medzi modelmi líšia, takže ak to nemôžete nájsť, pozrite si manuál k vášmu počítaču.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapnite **Custom Mode**, potom **Delete All Keys**. Ponechajte Custom Mode zapnutý. Na modeloch s menu _Security_ InsydeH2O (napríklad XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ zapnite **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozrite si [Riešenie problémov](#troubleshooting). Ak obrazovka po štarte zostane čierna na desktope s grafickou kartou, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Ponechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku Windows a môže vyžadovať svoj obnovovací kľúč, keď sa zmení nastavenie bootovania. Takže ak používate aj Windows s BitLocker, pozastavte ho, kým nastavujete Secure Boot. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na to musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny obnovovací kľúč niekde inde ako na tomto počítači. Potom, skôr ako zmeníte akékoľvek nastavenia UEFI, otvorte terminál ako správca vo Windows a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení BitLocker znova zapnúť, spustite Windows z vlastného bootovacieho menu vášho počítača a spustite toto v termináli správcu.

```powershell
manage-bde -protectors -enable C:
```

### Vypnúť Secure Boot

1. Ak používate Windows s BitLocker, [najprv ho pozastavte](#windows-and-bitlocker).
2. Reštartujte do nastavení UEFI príkazom `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balíček `-dkms`, ktorý menuje, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, napríklad `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bolo vaším jediným kernelom a nebolo zadržiavané pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je dostupné | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas registrácie | Váš firmvér možno vymazal len jeden kľúč. Ak nastavujete s novými kľúčmi, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| Nastavenie vás stále žiada o vymazanie kľúčov, alebo UEFI ponúka len **Audit Mode** | Na postihnutom firmvéri Dell vymažte všetky kľúče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmvéri XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Boot zostáva vypnuté, kým je firmvér v Audit Mode. Nabootujte Omarchy a otvorte _Nastavenie > Zabezpečenie > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, ak je ponúknuté, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal bootovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba menuje kernel, preinštalujte ho príkazom `sudo pacman -S linux-omarchy`. Ak menuje loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnovenie snímky odmieta bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
