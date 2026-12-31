# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _Skutočnú prácu_ v _Skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej pohotovosti. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Vaše heslo k disku chráni vaše súbory, ak sa počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavené, je priebežne aktualizovaná distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Informácie o prihlásení odtlačkom prsta a FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Nastavenie ich vytvorí rovnaké a _Update > Password_ v menu Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Pýta si aktuálne heslo k disku, potom nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Spýta sa na heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví podľa neho vaše prihlasovacie heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás AI agent robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ to zapne a zostane to zapnuté, aj po reštartoch, kým to nevypnete. Po celý čas sedí vedľa ostatných indikátorov v hornej lište varovná ikona, vo väčšine tém červená. Kliknite na ňu alebo znova spustite príkaz a sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, než to skúsite znova: chyba neznamená, že sudo bez hesla je vypnuté.

Buďte v tom úplne jasní: kým je to zapnuté, čokoľvek spustené pod vaším používateľom môže bez opýtania urobiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Zámok disku

Na počítači s bezpečnostným čipom TPM 2.0 viaže _Setup > Security > Disk Lock_ váš šifrovaný disk na tento počítač. Pri spustení stále zadávate rovnaké heslo k disku, ale funguje len spolu s čipom, takže niekto, kto disk vyberie alebo skopíruje, ho nemôže otvoriť len pomocou hesla. Nová inštalácia to zvyčajne zapne sama, keď to počítač podporuje, ale na šifrovanom disku, ktorý ste si pripravili sami, to nechá vypnuté.

Zapnutím získate kľúč na obnovenie, pokiaľ disk už jeden nemá. Uložte si ho do správcu hesiel: otvorí disk, ak sa čip niekedy resetuje alebo vymení. Ak to chcete vypnúť, vyberte Disk Lock znova; mali by ste to urobiť pred presunutím disku do iného počítača alebo výmenou základnej dosky. V termináli robí to isté `omarchy security tpm`.

## Prihlásenie bez hesla

Niektoré počítače musia štartovať bez toho, aby tam niekto zadával heslo k disku: vzdialený počítač, domáci server alebo taký, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží do zavádzacieho obrazu kľúč, ktorý odomyká disk, takže počítač naštartuje rovno na vašu pracovnú plochu. Prebudenie zo spánku tiež prestane pýtať vaše heslo. Zostane zapnuté, s varovnou ikonou v hornej lište, kým na tú ikonu nekliknete alebo to nespustíte znova a nevypnete, čím sa kľúč z disku odstráni.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto ho vezme: kľúč cestuje s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Informácie o inštaláciách takýchto počítačov bez obsluhy nájdete v časti [inštalácie bez obsluhy](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny notebookov od roku 2016, môže mať vlastný kľúč SSH viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key` a zobrazí sa verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať preč a použiť inde. Program spustený pod vaším používateľom na tomto počítači ho však počas svojho behu stále môže používať. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, nedostane od Omarchy žiadny kľúč. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v menu SSH zobrazili možnosti Publish a Revoke.

1. Vyberte _Setup > Security > SSH > Publish Key to GitHub_ na každom počítači alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte žiadny neexistuje, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Nazvite ho menom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožní `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Setup > Security > SSH > Allow Logins_ a zvoľte získanie vašich kľúčov z GitHubu.
3. Keď pridáte alebo vyradíte počítač, vyberte _Setup > Security > SSH > Sync Keys from GitHub_ (alebo spustite `omarchy security ssh sync`) na tých, na ktoré sa prihlasujete. Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHubu vymazali. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k svojmu ID účtu GitHub, takže ak niekto iný niekedy prevezme vaše používateľské meno, synchronizácia odmietne pustiť dnu jeho kľúče, namiesto toho, aby ich pustila. Po premenovaní vlastného účtu synchronizujte nové meno.

Ak chcete počítač vyradiť alebo odrezať taký, ktorý ste stratili, vyberte _Setup > Security > SSH > Revoke Key on GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a zobrazí odtlačok tohto počítača, aby ste mohli vymazať ten správny, a potom synchronizujte podľa kroku 3. Ak vymažete posledný kľúč na svojom účte GitHub, synchronizácia odmietne, namiesto toho, aby vás uzamkla von, takže ručne odstráňte jeho riadok `github:` z `~/.ssh/authorized_keys`.

Ak už má každý kľúč na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená jeho ID účtu GitHub do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte tento komentár, ak chcete prestať synchronizovať a zároveň si ponechať obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré s ním neboli použité rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto vypadne a ďalšia synchronizácia mu odstráni prístup.

## Agent SSH

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii agenta SSH: agenta TPM, ktorý drží kľúč tohto počítača. Ďalšie kľúče, ktoré pridáte pomocou `ssh-add`, idú do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oba a prístupovú frázu kľúča zadáte raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechalo na pokoji. Vyberte _Setup > Security > SSH > Switch to TPM_ na prechod, potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača a ak `~/.ssh/config` posiela ssh do gcr, namieri tento riadok na agenta TPM a ponechá starý súbor ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key`, aby ste odomkli kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak používate 1Password pre SSH, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` to povie. Odstráňte tento riadok, ak chcete používať kľúč TPM, alebo si ponechajte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dostať sa aj ku kľúčom 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Dôvod |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj meno vášho počítača. |
| Ping, DHCP a zisťovanie UPnP | Štandardné povolenia UFW vrátane získania adresy od vášho routera |
| Dotazy DNS z kontajnerov Docker | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSH > Allow Logins_, čo autorizuje váš kľúč SSH, vypne prihlásenia heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). _Stop Logins_ v tom istom menu ho znova vypne.
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

Predvolene sa Omarchy spolieha len na balíčky z vlastných repozitárov Archu core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a na vlastný Omarchy Package Repository. Vstavané inštalátory prehliadača a editora tiež používajú tieto repozitáre. Softvér z AUR môžete stále inštalovať pomocou _Install > AUR_.

Distribučná infraštruktúra Omarchy (ISO, balíčky Omarchy, zrkadlo Archu) je hostovaná na CDN Cloudflare, za jej ochranou proti DDoS, ktorá ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v menu Omarchy, na potvrdenie zadajte `reset`, ak budete vyzvaní, zadajte heslo šifrovania disku a reštartujte.

To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíčky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže identitu počítača: sieťové pripojenia, hostiteľské kľúče a všetko. To, čo naskočí späť, je sprievodca nastavením z prvého spustenia, pripravený pre nového vlastníka, aby zadal svoje vlastné meno a heslo, ktoré odomkne aj disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor urobí, takže je to k dispozícii len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do továrenských nastavení nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, pred resetom ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému zavádzaču, takže jeho ďalší vlastník nastaví Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a balíček Omarchy je podpísané, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnilo. Verejný kľúč pre všetky podpisy ISO a balíčky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balíček `omarchy/omarchy-keyring` a práve cez neho sa k vášmu počítaču dostane akákoľvek budúca zmena kľúča.

Podpis pre ktorékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície namiesto toho začínajú na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot núti váš počítač skontrolovať, či sú zavádzač (malý program, ktorý spúšťa Omarchy) a kernel podpísané, skôr než ich spustí, takže sa pri štarte nemôže načítať nič, s čím bolo manipulované. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine počítačov Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným kernelom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované notebooky Snapdragon). Nie je k dispozícii na Macoch, Raspberry Pi, Steam Decku ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot.

Najjednoduchší spôsob, ako ho nastaviť, je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot nie je na tejto inštalácii k dispozícii. Kroky nižšie sú to isté urobené ručne. Na doskách MSI skontrolujte aj predvoľbu firmvéru v kroku 4 časti [Zapnutie Secure Boot](#turn-on-secure-boot).

Niekoľko krokov sa odohráva vo vašich nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLockerom?** Pred zmenou čohokoľvek vo vašich nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuálne?** Spustite `omarchy update` a ak vás o to požiada, reštartujte.
- **Zapnuté TPM 2.0 a IOMMU?** Vo svojich nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, kam môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Skôr než môže Omarchy prejsť na systemd-boot pre Secure Boot, disk, ktorý drží vašu systémovú partíciu EFI, musí používať GPT. Prechod sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Aký zavádzač?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, zavádzač, ktorý Secure Boot potrebuje. To trvá dva reštarty a nedá sa to vrátiť späť. Presun vymaže vaše staršie snímky a Windows môže vypadnúť z menu zavádzania, takže sa pred začatím uistite, že vlastné menu zavádzania vášho počítača dokáže spustiť Windows.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nič nevypíše, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali ste si jeho kľúče, alebo svoje kľúče spravujete pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, tu zastavte a poraďte sa s tým, kto tieto kľúče spravuje. Ich zmena môže zabrániť inému operačnému systému v zavedení. Inak sa reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a podľa krokov pre váš firmvér nižšie prejdite do Setup Mode. Uložte svoje finálne zmeny a spustite Omarchy.

3. Späť v Omarchy zapíšte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 sa reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Enabled** pred zavedením Omarchy. Pri prvom zavedení bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zapísané kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zapíšte ich ešte raz a potom v UEFI zapnite **Secure Boot**. Na ostatných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto zapne Secure Boot sama. Ak váš nie, zapnite ho vo svojich nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak majú vaše nastavenia UEFI možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením BitLockera, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť komponenty zavádzania, ktoré neprejdú kontrolami podpisu.

5. Skontrolujte, že funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Použite kroky pre váš firmvér na vstup do Setup Mode. Na iných značkách vyberte možnosť, ktorá vymaže **všetky** kľúče Secure Boot. **Restore Factory Keys** vyberte len vtedy, keď to tieto kroky vyžadujú. Vyhnite sa **Reset All Keys** a **Reset BIOS Defaults**. Názvy v menu sa medzi modelmi líšia, takže ak možnosť nemôžete nájsť, pozrite si príručku k vášmu počítaču.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapnite **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s menu _Security_ InsydeH2O (napríklad XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ zapnite **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozrite si [Riešenie problémov](#troubleshooting). Ak potom obrazovka zostane pri spustení čierna na stolnom počítači s grafickou kartou, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** ich všetky nevymaže. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom pri reštarte potvrďte. |
| **Framework** | _Security > Secure Boot > PK Options_: vymažte len **Platform Key (PK)**. Pri mazaní PK nechajte **Enforce Secure Boot** tak, ako je. Vyhnite sa **Erase all Secure Boot Settings**, čo môže na postihnutom firmvéri skryť stav Secure Boot pred Linuxom. Ak ste už kľúče vymazali, vypnite **Enforce Secure Boot**, vyberte **Restore Secure Boot to Factory Settings**, potom uložte a raz zaveďte Omarchy. Vráťte sa do firmvéru, vymažte PK a nechajte **Enforce Secure Boot** vypnuté, kým Omarchy nezapíše svoje kľúče. Po zapísaní a reštarte znova zapnite **Enforce Secure Boot** v UEFI, ak Secure Boot zostane vypnutý. |

### Windows a BitLocker

BitLocker je šifrovanie disku Windowsu a môže požadovať svoj kľúč na obnovenie, keď sa zmení nastavenie zavádzania. Takže ak používate aj Windows s BitLockerom, pozastavte ho, kým nastavujete Secure Boot. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windowsu je iná: na to musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny kľúč na obnovenie niekam inam než do tohto počítača. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte terminál ako správca vo Windowse a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď budete pripravení BitLocker znova zapnúť, spustite Windows z vlastného menu zavádzania vášho počítača a spustite toto v termináli správcu.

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

4. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balíček `-dkms`, ktorý menuje, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, napríklad `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače vyžadujú, aby `linux-omarchy` bol vaším jediným kernelom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) vo svojich nastaveniach UEFI. Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** vo svojich nastaveniach UEFI. |
| Chýba `iommu.passthrough=0` alebo je prepísaný | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas zápisu | Existujúci kľúč firmvéru môže blokovať zápis. Ak nastavujete s novými kľúčmi, postupujte podľa [pokynov pre váš firmvér](#clearing-secure-boot-keys) na vstup do Setup Mode. |
| Nastavenie vás stále žiada o vymazanie kľúčov alebo UEFI ponúka len **Audit Mode** | Na postihnutom firmvéri Dell vymažte všetky kľúče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmvéri XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom pod _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Boot zostane vypnuté, kým je firmvér v Audit Mode. Zaveďte Omarchy a otvorte _Setup > Security > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, ak sa ponúka, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** vo svojich nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal zavádzacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú na riadku `sbctl tracking`. Ak chyba menuje kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak menuje zavádzač, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnovenie snímky odmietne bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
