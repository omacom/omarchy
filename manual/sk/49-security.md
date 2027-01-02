# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej katastrofe. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO systému Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie diskov v Linuxe. Vaše heslo k disku chráni vaše súbory, ak sa počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavený, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si, [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Informácie o prihlasovaní odtlačkom prsta a FIDO2 nájdete v časti [hardvérové overovanie](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Pri nastavení sa nastavia rovnako a _Update > Password_ v ponuke Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Vyžiada si aktuálne heslo k disku, potom nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Vyžiada si heslo, ktoré disk odomyká teraz, dokončí zmenu a nastaví podľa neho vaše prihlasovacie heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## Zdieľanie počítača

_Setup > Users > Add_ poskytne inej osobe účet na vašom počítači. Každý si zvolí vlastné heslo a práve toto heslo stačí na to, aby ste povedali, kto ste: zadajte svoje, keď sa počítač spustí, a otvorí sa vaša pracovná plocha, zadajte to ich a otvorí sa tá ich. Prihlasovacia obrazovka funguje rovnako.

Ak chcete prepnúť osobu, zamknite obrazovku a nechajte ju zadať jej heslo. Vaša pracovná plocha zostane otvorená za tou jej a keď tú jej zamknete a zadáte svoje, vráti sa tak, ako ste ju nechali. Ikona ľudí na pravom konci horného panela ukazuje, kto je prihlásený a koľko miesta zaberajú súbory jednotlivých osôb; výberom niekoho tam za vás zamknete obrazovku. Vypnutie alebo reštart vás varuje, keď je ešte prihlásený niekto iný.

- **Administrátori** môžu meniť systém a pridávať alebo odstraňovať ľudí. **Štandardní** používatelia to nemôžu.
- Každé heslo musí byť odlišné od hesiel všetkých ostatných. Administrátor môže komukoľvek nastaviť nové v časti _Setup > Users_. Štandardní používatelia si svoje menia v časti _Update > Password_, pokiaľ počítač nie je šifrovaný; vtedy to robí administrátor.
- Na šifrovanom počítači heslo každej osoby otvára disk, takže disk je len taký bezpečný ako najslabšie z nich. Účty v bežnom používaní bránia ľuďom navzájom v prístupe k súborom ostatných, ale niekto, kto dokáže otvoriť disk a vie, ako na to, môže prečítať všetko na ňom, takže počítač zdieľajte s ľuďmi, ktorým dôverujete.
- Disk Lock (nižšie) funguje pre jednu osobu. Pridanie druhej osoby ho vypne spolu s jeho kľúčom na obnovenie.
- Keď niekoho odstránite, jeho heslo prestane otvárať disk. Môžete si ponechať jeho súbory, ktoré sa potom stanú vašimi.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás AI agent vykonáva dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ to zapne a zostane to zapnuté, aj po reštartoch, kým to nevypnete. Po celý čas vedľa ostatných indikátorov v hornom paneli sedí výstražná ikona, vo väčšine tém červená. Kliknite na ňu alebo znova spustite príkaz a sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, než to skúsite znova: chyba neznamená, že sudo bez hesla je vypnuté.

Buďte si pri tomto vedomí reality: kým je to zapnuté, čokoľvek spustené pod vaším používateľom môže bez opýtania robiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Zámok disku

Na počítači s bezpečnostným čipom TPM 2.0 viaže _Setup > Security > Disk Lock_ váš šifrovaný disk na tento počítač. Heslo k disku pri spustení stále zadávate rovnaké, ale funguje len spolu s čipom, takže niekto, kto disk vyberie alebo skopíruje, ho nemôže otvoriť len pomocou hesla. Nová inštalácia to zvyčajne zapne sama, keď to počítač podporuje, ale na šifrovanom disku, ktorý ste si pripravili sami, to nechá vypnuté.

Zapnutím získate kľúč na obnovenie, pokiaľ ho disk už nemá. Uložte si ho do správcu hesiel: otvorí disk, ak sa čip niekedy resetuje alebo vymení. Ak chcete Disk Lock vypnúť, vyberte Disk Lock znova, čo by ste mali urobiť pred presunutím disku do iného počítača alebo výmenou základnej dosky. V termináli robí to isté `omarchy security tpm`.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo k disku: vzdialený počítač, domáci server alebo taký, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží do zavádzacieho obrazu kľúč, ktorý odomyká disk, takže sa počítač zavedie priamo na vašu pracovnú plochu. Prebudenie zo spánku alebo z nečinnej obrazovky sa tiež prestane pýtať na vaše heslo, takže sa vás pýta len vtedy, keď ste obrazovku zamkli sami. Zostane zapnuté s výstražnou ikonou v hornom paneli, kým na tú ikonu nekliknete alebo to nespustíte znova a nevypnete, čo odstráni kľúč z disku.

Kým je zapnuté, šifrovanie už počítač nechráni pred niekým, kto vám ho vezme: kľúč cestuje spolu s ním. Zapínajte ho len na tak dlho, ako ho potrebujete. (Informácie o inštaláciách takýchto počítačov bez obsluhy nájdete v časti [inštalácie bez obsluhy](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny notebookov od roku 2016, môže mať vlastný kľúč SSH viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key`, aby ste videli verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať a použiť inde. Program spustený pod vami na tomto počítači ho však môže používať, kým beží. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v ponuke SSH zobrazili možnosti Publish a Revoke.

1. Vyberte _Setup > Security > SSH > Publish Key to GitHub_ na každom počítači alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte žiadny neexistuje, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Nazvite ho názvom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožňuje `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Setup > Security > SSH > Allow Logins_ a zvoľte získanie kľúčov z GitHubu.
3. Keď pridáte alebo vyradíte počítač, vyberte _Setup > Security > SSH > Sync Keys from GitHub_ (alebo spustite `omarchy security ssh sync`) na tých, na ktoré sa prihlasujete. Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste vymazali z GitHubu. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k ID svojho účtu GitHub, takže ak niekto iný niekedy prevezme vaše používateľské meno, synchronizácia to odmietne namiesto toho, aby pustila dnu jeho kľúče. Po premenovaní vlastného účtu synchronizujte nové meno.

Ak chcete vyradiť počítač alebo odrezať taký, ktorý ste stratili, vyberte _Setup > Security > SSH > Revoke Key on GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a ukáže odtlačok tohto počítača, aby ste mohli vymazať ten správny, a potom synchronizujte ako v kroku 3. Ak vymažete posledný kľúč na svojom účte GitHub, synchronizácia to odmietne namiesto toho, aby vás zablokovala, takže odstráňte jeho riadok `github:` z `~/.ssh/authorized_keys` ručne.

Ak už každý kľúč na synchronizovanom účte má lokálne obmedzenia SSH, synchronizácia zaznamená ID jeho účtu GitHub do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte tento komentár, ak chcete prestať synchronizovať a zároveň si ponechať obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré s ním neboli použité rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto odpadne a ďalšia synchronizácia mu odoberie prístup.

## Agent SSH

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii agenta SSH: agenta TPM, ktorý drží kľúč tohto počítača. Ďalšie kľúče, ktoré pridáte pomocou `ssh-add`, idú do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oboch a prístupovú frázu kľúča zadáte raz za prihlásenie.

Ak ste predtým nastavili staršieho agenta gcr, Omarchy ho nechal na pokoji. Vyberte _Setup > Security > SSH > Switch to TPM_, aby ste prešli na nového, a potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača a ak `~/.ssh/config` posiela ssh do gcr, namieri tento riadok na agenta TPM a ponechá starý súbor ako `~/.ssh/config.bak`. Spustite `ssh-add path/to/private-key` po každom prihlásení, aby ste odomkli kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak používate 1Password pre SSH, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúča tohto počítača a `omarchy security ssh key` to povie. Odstráňte tento riadok, aby ste používali kľúč TPM, alebo si ponechajte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dosiahnuť aj na kľúče 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku s niekoľkými výnimkami:

| Povolené dnu | Dôvod |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti navzájom sa nájsť. Oznamuje tam aj názov vášho počítača. |
| Ping, DHCP a vyhľadávanie UPnP | Štandardné povolenia UFW vrátane získavania adresy z vášho routera |
| Dotazy DNS z kontajnerov Docker | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSH > Allow Logins_, čo autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). _Stop Logins_ v tej istej ponuke ho znova vypne.
- **Docker nemôže náhodou otvoriť porty svetu.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

Omarchy sa predvolene spolieha len na balíky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a z vlastného repozitára balíkov Omarchy. Zabudované inštalátory prehliadača a editora tiež používajú tieto repozitáre. Softvér z AUR môžete stále inštalovať pomocou _Install > AUR_.

Distribučná infraštruktúra Omarchy (ISO, balíky Omarchy, zrkadlo Arch) je hostovaná na CDN Cloudflare za jej ochranou proti DDoS, čo ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v ponuke Omarchy, zadajte na potvrdenie `reset`, zadajte heslo šifrovania disku, ak sa vás naň spýta, a reštartujte.

To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíky a systémové zmeny, ktoré ste urobili od inštalácie, a vymaže identitu počítača: sieťové pripojenia, hostiteľské kľúče a všetko. To, čo sa znova spustí, je sprievodca nastavením z prvého spustenia, pripravený na to, aby nový majiteľ zadal svoje meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor urobí, takže je dostupné len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie výrobných nastavení nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, [vypnite ho](#turn-off-secure-boot) pred resetovaním. Počítač, ktorý bol pre Secure Boot presunutý na systemd-boot, sa vráti k svojmu pôvodnému bootloaderu, takže jeho ďalší majiteľ nastavuje Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a balík Omarchy sú podpísané, takže môžete skontrolovať, že to, čo ste stiahli, je to, čo Omarchy zverejnil. Verejný kľúč pre všetky podpisy ISO a balíky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balík `omarchy/omarchy-keyring` a práve cez neho sa k vášmu počítaču dostane každá budúca zmena kľúča.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície začínajú namiesto toho reťazcom `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a jadro podpísané, takže pri štarte sa nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine počítačov Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným jadrom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované notebooky Snapdragon). Nie je dostupný na počítačoch Mac, Raspberry Pi, Steam Deck ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot.

Najjednoduchší spôsob, ako ho nastaviť, je _Setup > Security > Secure Boot_ v ponuke Omarchy (`Super + Space`), ktorý vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka ponuky nie je, Secure Boot nie je na tejto inštalácii dostupný. Kroky nižšie sú to isté urobené ručne. Na doskách MSI skontrolujte aj predvoľbu firmvéru v kroku 4 časti [Zapnutie Secure Boot](#turn-on-secure-boot).

Niekoľko krokov prebieha v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemôžno obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLocker?** [Pozastavte BitLocker](#windows-and-bitlocker) predtým, než čokoľvek zmeníte v nastaveniach UEFI.
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, na čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Predtým, než Omarchy môže prejsť na systemd-boot pre Secure Boot, disk, na ktorom je vaša systémová partícia EFI, musí používať GPT. Prepnutie sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť ponuku namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. To trvá dva reštarty a nemôžno to vrátiť späť. Presun vymaže vaše staršie snímky a Windows môže vypadnúť z ponuky zavádzania, takže pred začatím sa uistite, že vlastná ponuka zavádzania vášho počítača dokáže spustiť Windows.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali si jeho kľúče alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich zmena môže zabrániť zavedeniu iného operačného systému. V opačnom prípade reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a podľa krokov pre váš firmvér nižšie vstúpte do režimu Setup Mode. Uložte konečné zmeny a zaveďte Omarchy.

3. Späť v Omarchy zaregistrujte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a pred zavedením Omarchy nastavte **Secure Boot** na **Enabled**. Pri prvom zavedení bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zaregistrované kľúče (aj keď vstúpite do UEFI priamo); ak UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zaregistrujte ich ešte raz a potom v UEFI povoľte **Secure Boot**. Na iných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto Secure Boot zapne sama. Ak ten váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak vaše nastavenia UEFI majú možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením BitLockera, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť zavádzacie komponenty, ktoré neprejdú kontrolami podpisov.

5. Skontrolujte, či funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Na vstup do režimu Setup Mode použite kroky pre váš firmvér. Pri iných značkách vyberte možnosť, ktorá vymaže **všetky** kľúče Secure Boot. **Restore Factory Keys** vyberte len vtedy, keď to tieto kroky vyžadujú. Vyhnite sa možnostiam **Reset All Keys** a **Reset BIOS Defaults**. Názvy ponúk sa medzi modelmi líšia, takže ak možnosť neviete nájsť, pozrite si príručku k počítaču.

| Značka | Kde to nájdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode** a potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s ponukou _Security_ InsydeH2O (napríklad XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ povoľte **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozrite si [Riešenie problémov](#troubleshooting). Ak potom obrazovka pri spustení zostane na stolnom počítači s grafickou kartou čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom pri reštarte potvrďte. |
| **Framework** | _Security > Secure Boot > PK Options_: vymažte len **Platform Key (PK)**. Pri odstraňovaní PK nechajte **Enforce Secure Boot** tak, ako je. Vyhnite sa možnosti **Erase all Secure Boot Settings**, ktorá môže na dotknutom firmvéri skryť stav Secure Boot pred Linuxom. Ak ste už kľúče vymazali, vypnite **Enforce Secure Boot**, vyberte **Restore Secure Boot to Factory Settings**, potom uložte a raz zaveďte Omarchy. Vráťte sa do firmvéru, aby ste vymazali PK, a nechajte **Enforce Secure Boot** vypnutý, kým Omarchy nezaregistruje svoje kľúče. Po zaregistrovaní a reštarte znova zapnite **Enforce Secure Boot** v UEFI, ak Secure Boot zostane vypnutý. |

### Windows a BitLocker

BitLocker je šifrovanie disku vo Windows a keď sa zmení nastavenie zavádzania, môže vyžadovať svoj kľúč na obnovenie. Takže ak používate aj Windows s BitLockerom, pozastavte ho, kým nastavujete Secure Boot. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na tú musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny kľúč na obnovenie niekde inde než na tomto počítači. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď budete pripravení znova zapnúť BitLocker, spustite Windows z vlastnej ponuky zavádzania svojho počítača a spustite toto v termináli správcu.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s BitLockerom, [najprv ho pozastavte](#windows-and-bitlocker).
2. Reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balík `-dkms`, ktorý uvádza, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, napríklad `linux-omarchy-nvidia-open` namiesto `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače vyžadujú, aby `linux-omarchy` bolo vaším jediným jadrom a aby nebolo zadržiavané pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je dostupné | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas registrácie | Existujúci kľúč firmvéru môže blokovať registráciu. Ak nastavujete s novými kľúčmi, podľa [pokynov pre váš firmvér](#clearing-secure-boot-keys) vstúpte do režimu Setup Mode. |
| Nastavenie vás stále žiada o vymazanie kľúčov alebo UEFI ponúka len **Audit Mode** | Na dotknutom firmvéri Dell vymažte všetky kľúče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmvéri XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vymáhanie Secure Boot zostáva vypnuté, kým je firmvér v režime Audit Mode. Zaveďte Omarchy a otvorte _Setup > Security > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, ak sa ponúka, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal zavádzacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a pre každú cestu uvedenú v riadku `sbctl tracking` použite `sudo sbctl remove-file <path>`. Ak chyba uvádza jadro, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak uvádza loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie výrobných nastavení alebo obnovenie snímky odmieta bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
