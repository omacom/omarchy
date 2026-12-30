# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete použiť na _Real Work_ v _Real World_, kde strata notebooku nemôže viesť k bezpečnostnej kríze. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO systému Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Vaše heslo disku chráni vaše súbory, ak sa váš počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je zablokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozri [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je dostupná hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozri [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako odovzdať počítač ďalej a Secure Boot. O prihlasovaní odtlačkom prsta a FIDO2 pozri [hardvérové overovanie](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Nastavenie ich nastaví rovnaké a _Update > Password_ v menu Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Opýta sa na aktuálne heslo disku, potom na nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Opýta sa na heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví vaše prihlasovacie heslo naň.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď za vás AI agent robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ to zapne a zostane to zapnuté, aj po reštartoch, kým to nevypnete. Varovná ikona, vo väčšine tém červená, sedí po celý čas vedľa ostatných indikátorov v hornom paneli. Kliknite na ňu alebo znova spustite príkaz, ak chcete sudo bez hesla vypnúť. Z terminálu je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju pred ďalším pokusom: chyba neznamená, že sudo bez hesla je vypnuté.

Majte v tom jasno: kým je to zapnuté, čokoľvek bežiace pod vaším používateľom môže bez opýtania urobiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Zámok disku

Na počítači s bezpečnostným čipom TPM 2.0 viaže _Setup > Security > Disk Lock_ váš šifrovaný disk na tento počítač. Pri štarte stále zadávate rovnaké heslo disku, ale funguje len spolu s čipom, takže niekto, kto disk vyberie alebo skopíruje, ho nemôže otvoriť len s heslom. Nová inštalácia to zvyčajne zapne sama, keď to počítač podporuje, ale na šifrovanom disku, ktorý ste si pripravili sami, to nechá vypnuté.

Zapnutie vám dá kľúč na obnovenie, pokiaľ ho disk už nemá. Uložte si ho do správcu hesiel: otvorí disk, ak sa čip niekedy resetuje alebo vymení. Ak to chcete vypnúť, znova vyberte Disk Lock, čo by ste mali urobiť pred presunom disku do iného počítača alebo výmenou základnej dosky. V termináli robí to isté `omarchy security tpm`.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo disku: vzdialený počítač, domáci server alebo taký, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží do bootovacieho obrazu kľúč, ktorý odomyká disk, takže počítač nabootuje rovno na vašu pracovnú plochu. Prebudenie zo spánku tiež prestane pýtať vaše heslo. Zostane zapnuté, s varovnou ikonou v hornom paneli, kým na tú ikonu nekliknete alebo to nespustíte znova na vypnutie, čím sa kľúč z disku odstráni.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto si ho vezme: kľúč cestuje spolu s ním. Zapínajte to len na čas, na ktorý to potrebujete. (O bezobslužných inštaláciách takýchto počítačov pozri [bezobslužné inštalácie](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny notebookov od roku 2016, môže mať vlastný kľúč SSH viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key`, ak chcete vidieť verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať a použiť inde. Program bežiaci pod vami na tomto počítači ho stále môže používať, kým beží. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, ako napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v menu SSH zobrazili možnosti Publish a Revoke.

1. Vyberte _Setup > Security > SSH > Publish Key to GitHub_ na každom počítači alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte neexistuje, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Ako názov použite názov počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožní `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Setup > Security > SSH > Allow Logins_ a zvoľte získanie vašich kľúčov z GitHubu.
3. Keď pridáte alebo vyradíte počítač, vyberte _Setup > Security > SSH > Sync Keys from GitHub_ (alebo spustite `omarchy security ssh sync`) na tých, na ktoré sa prihlasujete. Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHubu vymazali. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k ID svojho účtu GitHub, takže ak niekto iný niekedy prevezme vaše používateľské meno, synchronizácia odmietne, namiesto aby pustila dnu jeho kľúče. Po premenovaní vlastného účtu zosynchronizujte nové meno.

Ak chcete počítač vyradit, alebo odpojiť stratený, vyberte _Setup > Security > SSH > Revoke Key on GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a ukáže odtlačok tohto počítača, aby ste mohli vymazať ten správny, a potom synchronizujte podľa kroku 3. Ak vymažete posledný kľúč na svojom účte GitHub, synchronizácia odmietne, namiesto aby vás zamkla vonku, takže riadok `github:` z `~/.ssh/authorized_keys` odstráňte ručne.

Ak už má každý kľúč na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená ID jeho účtu GitHub do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte tento komentár, ak chcete zastaviť synchronizáciu a ponechať si obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré sa s ním nepoužili rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto odpadne a pri ďalšej synchronizácii stratí prístup.

## Agent SSH

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii agenta SSH: agenta TPM, ktorý drží kľúč tohto počítača. Ostatné kľúče, ktoré pridáte pomocou `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obslúži oboch a prístupovú frázu kľúča zadávate raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechal na pokoji. Vyberte _Setup > Security > SSH > Switch to TPM_, aby ste prešli naň, potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača, a ak `~/.ssh/config` posiela ssh do gcr, namieri tento riadok na agenta TPM a starý súbor zachová ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key`, ak chcete odomknúť kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak používate na SSH 1Password, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` vám to povie. Odstráňte tento riadok, ak chcete používať kľúč TPM, alebo si ponechajte oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dosiahnuť aj na kľúče 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Dôvod |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) zdieľanie súborov |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj názov vášho počítača. |
| Ping, DHCP, and UPnP discovery | Štandardné povolenia UFW, vrátane získavania adresy z vášho routera |
| DNS queries from Docker containers | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z privátnych rozsahov adries, ktoré Docker dáva svojim kontajnerom |

Ešte dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSH > Allow Logins_, čo autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). _Stop Logins_ v rovnakom menu ho znova vypne.
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené von.

## Odkiaľ pochádza váš softvér

Omarchy predvolene spolieha len na balíčky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a zo svojho vlastného Omarchy Package Repository. Softvér z AUR si môžete nainštalovať, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, ako prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíčky Omarchy, zrkadlo Arch) je hostovaná na CDN Cloudflare, za jej ochranou proti DDoS, ktorá ju udržiava dostupnú. Všetko je podpísané, pozri [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v menu Omarchy, zadajte `reset` na potvrdenie, zadajte heslo šifrovania disku, ak vás o to požiada, a reštartujte.

Tým sa vymaže každý používateľský účet a všetko v `/home`, zahodia sa všetky balíčky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže sa identita počítača: sieťové pripojenia, host kľúče a všetko. Čo sa vráti, je sprievodca nastavením z prvého spustenia, pripravený, aby nový majiteľ zadal svoje meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje to obnovou základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z ISO Omarchy.
- Factory reset nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, [vypnite ho](#turn-off-secure-boot) pred resetom. Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému bootloaderu, takže jeho ďalší majiteľ si Secure Boot nastavuje od začiatku.

## Podpisové kľúče

Každé ISO a balíček Omarchy je podpísané, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnilo. Verejný kľúč pre všetky podpisy ISO a balíčky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho tiež obsahuje a je spôsobom, ako sa prípadná budúca zmena kľúča dostane na váš počítač.

Podpis pre každé vydanie ISO nájdete pridaním `.sig` k jeho URL, ako `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície začínajú namiesto toho `omarchy-cn`, ako `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečí, že váš počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a kernel podpísané, takže pri štarte sa nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, ako [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine počítačov Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným kernelom ARM64 (`linux-omarchy-efi-signed`, ako napríklad podporované notebooky Snapdragon). Nie je dostupný na počítačoch Mac, Raspberry Pi, Steam Deck ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot.

Najjednoduchší spôsob nastavenia je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot nie je na tejto inštalácii dostupný. Kroky nižšie sú to isté urobené ručne. Na doskách MSI skontrolujte tiež predvoľbu firmvéru v kroku 4 časti [Zapnutie Secure Boot](#turn-on-secure-boot).

Niekoľko krokov sa vykonáva v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každé z tohto:

- **Windows s BitLockerom?** [Pozastavte BitLocker](#windows-and-bitlocker) pred zmenou čohokoľvek v nastaveniach UEFI.
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, na čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, ako mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Skôr než môže Omarchy prejsť na systemd-boot pre Secure Boot, disk, na ktorom je vaša systémová partícia EFI, musí používať GPT. Prechod sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. To vyžaduje dva reštarty a nemožno to vrátiť späť. Presun vymaže vaše staršie snímky a Windows môže vypadnúť z ponuky štartu, takže sa pred začatím uistite, že vlastná ponuka štartu vášho počítača dokáže spustiť Windows.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozri [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich zmena môže zabrániť inému operačnému systému v bootovaní. Inak reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a podľa krokov pre váš firmvér nižšie prejdite do Setup Mode. Uložte svoje konečné zmeny a nabootujte Omarchy.

3. Späť v Omarchy zaregistrujte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Enabled** pred nabootovaním Omarchy. Pri prvom štarte bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zaregistrované kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zaregistrujte kľúče ešte raz a potom v UEFI povoľte **Secure Boot**. Na iných modeloch reštartujte normálne.

4. Väčšina počítačov si po tomto Secure Boot zapne sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak majú vaše nastavenia UEFI možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením BitLockera, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť komponenty štartu, ktoré neprejdú kontrolou podpisu.

5. Skontrolujte, že to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Použite kroky pre váš firmvér na vstup do Setup Mode. Pri iných značkách vyberte možnosť, ktorá vymaže **všetky** kľúče Secure Boot. **Restore Factory Keys** vyberte len vtedy, keď to tieto kroky vyžadujú. Vyhnite sa **Reset All Keys** a **Reset BIOS Defaults**. Názvy v menu sa líšia medzi modelmi, takže ak možnosť neviete nájsť, pozrite si príručku k svojmu počítaču.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s menu _Security_ InsydeH2O (ako XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ povoľte **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozri [Riešenie problémov](#troubleshooting). Ak potom obrazovka zostane pri spustení čierna na stolnom počítači s grafickou kartou, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > PK Options_: vymažte len **Platform Key (PK)**. Pri mazaní PK nechajte **Enforce Secure Boot** tak, ako je. Vyhnite sa **Erase all Secure Boot Settings**, ktoré môže na dotknutom firmvéri skryť stav Secure Boot pred Linuxom. Ak ste už kľúče vymazali, vypnite **Enforce Secure Boot**, vyberte **Restore Secure Boot to Factory Settings**, potom uložte a raz nabootujte Omarchy. Vráťte sa do firmvéru, aby ste vymazali PK, a nechajte **Enforce Secure Boot** vypnuté, kým Omarchy nezaregistruje svoje kľúče. Po zaregistrovaní a reštarte znova zapnite **Enforce Secure Boot** v UEFI, ak Secure Boot zostane vypnutý. |

### Windows a BitLocker

BitLocker je šifrovanie disku Windows a keď sa zmení nastavenie štartu, môže požadovať svoj kľúč na obnovenie. Ak teda používate aj Windows s BitLockerom, pozastavte ho, kým nastavujete Secure Boot. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na to musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny kľúč na obnovenie niekde inde než na tomto počítači. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení znova zapnúť BitLocker, spustite Windows z vlastnej ponuky štartu vášho počítača a spustite toto v termináli správcu.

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
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balíček `-dkms`, ktorý menuje, a jeho zvyšnú zložku v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, ako `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače vyžadujú, aby bol `linux-omarchy` vaším jediným kernelom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je dostupné | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas registrácie | Existujúci kľúč firmvéru môže blokovať registráciu. Ak nastavujete s novými kľúčmi, postupujte podľa [pokynov pre váš firmvér](#clearing-secure-boot-keys) na vstup do Setup Mode. |
| Nastavenie vás stále žiada o vymazanie kľúčov alebo UEFI ponúka len **Audit Mode** | Na dotknutom firmvéri Dell vymažte všetky kľúče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmvéri XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Boot zostáva vypnuté, kým je firmvér v Audit Mode. Nabootujte Omarchy a otvorte _Setup > Security > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, ak sa ponúka, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, ako `sbctl sign`, znova podpísal štartovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba menuje kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak menuje loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnova snímky sa odmieta spustiť | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
