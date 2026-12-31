# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _Skutočnú prácu_ v _Skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej havárii. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO systému Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Heslo k disku chráni vaše súbory, ak počítač stratíte alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Opravy bezpečnostných chýb prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavený, je priebežne aktualizovaná distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si, [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Prihlásenie odtlačkom prsta a kľúčom FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena hesiel

Zašifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Pri nastavení sa nastavia ako rovnaké a položka _Aktualizácia > Heslo_ v menu Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Najprv si vypýta aktuálne heslo k disku, potom nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Aktualizácia > Heslo_ znova. Vypýta si heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví vaše prihlasovacie heslo naň.
- Ak chcete zmeniť heslo iného zašifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď za vás agent AI vykonáva dlhý úsek systémovej práce. Položka _Nastavenie > Bezpečnosť > Sudo bez hesla_ to zapne a zostane to zapnuté, aj po reštarte, kým to nevypnete. Po celý čas je vedľa ostatných indikátorov v hornom paneli varovná ikona, vo väčšine tém červená. Kliknite na ňu alebo znova spustite príkaz a sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, než to skúsite znova: chyba neznamená, že sudo bez hesla je vypnuté.

Pri tomto buďte triezvi: keď je to zapnuté, čokoľvek spustené pod vaším používateľom môže bez opýtania robiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Zámok disku

Na počítači s bezpečnostným čipom TPM 2.0 položka _Nastavenie > Bezpečnosť > Zámok disku_ viaže váš zašifrovaný disk na tento počítač. Pri štarte stále zadávate rovnaké heslo k disku, ale funguje len spolu s čipom, takže niekto, kto disk vyberie alebo skopíruje, ho neotvorí len pomocou hesla. Nová inštalácia to zvyčajne zapne sama, keď to počítač podporuje, ale na zašifrovanom disku, ktorý ste si pripravili sami, to nechá vypnuté.

Zapnutím získate obnovovací kľúč, pokiaľ ho disk už nemá. Uložte si ho do správcu hesiel: otvorí disk, ak sa čip niekedy resetuje alebo vymení. Opätovnou voľbou položky Zámok disku to vypnete, čo by ste mali urobiť pred presunom disku do iného počítača alebo výmenou základnej dosky. V termináli robí to isté `omarchy security tpm`.

## Prihlásenie bez hesla

Niektoré počítače musia štartovať bez toho, aby bol niekto pri nich a zadal heslo k disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. Položka _Nastavenie > Bezpečnosť > Prihlásenie bez hesla_ vloží do bootovacieho obrazu kľúč, ktorý odomyká disk, takže počítač naštartuje priamo na vašu pracovnú plochu. Prebudenie zo spánku alebo z nečinnej obrazovky tiež prestane pýtať vaše heslo, takže sa pýta len vtedy, keď ste obrazovku zamkli sami. Zostane zapnuté, s varovnou ikonou v hornom paneli, kým na tú ikonu nekliknete alebo to nespustíte znova a nevypnete, čo odstráni kľúč z disku.

Kým je to zapnuté, šifrovanie už nechráni počítač pred niekým, kto ho vezme: kľúč cestuje spolu s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Bezdotykové inštalácie takýchto počítačov nájdete v časti [inštalácie bez obsluhy](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny notebookov od roku 2016, môže mať vlastný kľúč SSH viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key` a uvidíte verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať a použiť inde. Program spustený pod vaším používateľom na tomto počítači ho však počas svojho behu stále môže používať. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v menu SSH zobrazili položky Publish a Revoke.

1. Vyberte _Nastavenie > Bezpečnosť > SSH > Zverejniť kľúč na GitHube_ na každom počítači alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte neexistuje, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Nazvite ho menom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožní `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Nastavenie > Bezpečnosť > SSH > Povoliť prihlásenia_ a zvoľte získanie kľúčov z GitHubu.
3. Keď pridáte alebo vyradíte počítač, vyberte na tých, na ktoré sa prihlasujete, _Nastavenie > Bezpečnosť > SSH > Synchronizovať kľúče z GitHubu_ (alebo spustite `omarchy security ssh sync`). Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste vymazali z GitHubu. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k ID svojho účtu na GitHube, takže ak vaše používateľské meno niekedy prevezme niekto iný, synchronizácia odmietne pustiť jeho kľúče dnu. Po premenovaní vlastného účtu synchronizujte nové meno.

Ak chcete počítač vyradiť alebo odrezať stratený, vyberte _Nastavenie > Bezpečnosť > SSH > Zrušiť kľúč na GitHube_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a ukáže odtlačok tohto počítača, aby ste mohli vymazať ten správny, a potom synchronizujte ako v kroku 3. Ak vymažete posledný kľúč na svojom účte GitHub, synchronizácia odmietne, aby vás nevymkla, takže odstráňte jeho riadok `github:` zo súboru `~/.ssh/authorized_keys` ručne.

Ak už majú všetky kľúče na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená ID jeho účtu na GitHube do komentára `# omarchy-ssh-sync` v súbore `~/.ssh/authorized_keys`. Odstráňte tento komentár, ak chcete prestať synchronizovať a ponechať si obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré s ním neboli použité rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto odpadne a nasledujúca synchronizácia mu odstráni prístup.

## Agent SSH

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii agenta SSH: agenta TPM, ktorý drží kľúč tohto počítača. Ďalšie kľúče, ktoré pridáte pomocou `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obslúži oba a prístupovú frázu kľúča zadáte raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechal na pokoji. Vyberte _Nastavenie > Bezpečnosť > SSH > Prepnúť na TPM_, aby ste prešli naň, a potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača a ak `~/.ssh/config` posiela ssh na gcr, namieri tento riadok na agenta TPM a ponechá starý súbor ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key` na odomknutie kľúča, ktorý gcr odomykal z vašej kľúčenky.

Ak používate 1Password pre SSH, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` to povie. Odstráňte tento riadok, ak chcete používať kľúč TPM, alebo si ponechajte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dostať sa aj ku kľúčom 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Dôvod |
| --- | --- |
| Port 53317 | Zdieľanie súborov cez [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj meno vášho počítača. |
| Ping, DHCP a zisťovanie UPnP | Štandardné povolenia UFW vrátane získania adresy od vášho routera |
| Dotazy DNS z kontajnerov Docker | Prijímané len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z privátnych rozsahov adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Nastavenie > Bezpečnosť > SSH > Povoliť prihlásenia_, čo autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). Položka _Zastaviť prihlásenia_ v tom istom menu ho znova vypne.
- **Docker nemôže náhodou otvoriť porty svetu.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené von.

## Odkiaľ pochádza váš softvér

Omarchy sa predvolene spolieha len na balíky z vlastných repozitárov Archu core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a na vlastný repozitár balíkov Omarchy Package Repository. Vstavané inštalátory prehliadača a editora tiež používajú tieto repozitáre. Softvér z AUR môžete naďalej inštalovať pomocou _Inštalovať > AUR_.

Distribučná infraštruktúra Omarchy (ISO súbory, balíky Omarchy, mirror Archu) je hostovaná na CDN Cloudflare, za jeho ochranou proti DDoS, ktorá ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Odstrániť > Obnovenie továrenských nastavení_ v menu Omarchy, na potvrdenie napíšte `reset`, ak budete vyzvaní, zadajte heslo šifrovania disku a reštartujte.

To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíky a systémové zmeny, ktoré ste urobili od inštalácie, a vymaže identitu počítača: sieťové pripojenia, hostiteľské kľúče a všetko. To, čo nabehne, je sprievodca nastavením z prvého spustenia, pripravený pre nového majiteľa, aby zadal vlastné meno a heslo, ktoré zároveň odomkne disk, ak je zašifrovaný.

Najprv vedzte tri veci:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je k dispozícii len na počítačoch nainštalovaných z ISO systému Omarchy.
- Obnovenie továrenských nastavení nie je bezpečné vymazanie. Na nezašifrovanom disku vymaže vaše súbory a na zašifrovanom zmení heslo bez opätovného zašifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, pred resetom ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol pre Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému zavádzaču, takže jeho ďalší majiteľ si Secure Boot nastavuje od začiatku.

## Podpisové kľúče

Každé ISO a balík Omarchy je podpísaný, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnil. Verejný kľúč pre všetky podpisy ISO a balíky z repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balík `omarchy/omarchy-keyring` a práve cez neho sa k vášmu počítaču dostane akákoľvek budúca zmena kľúča.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO súbory čínskej edície namiesto toho začínajú na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú zavádzač (malý program, ktorý spúšťa Omarchy) a jadro podpísané, takže pri štarte sa nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine počítačov Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným jadrom ARM64 (`linux-omarchy-efi-signed`, ako sú podporované notebooky Snapdragon). Nie je k dispozícii na Macoch, Raspberry Pi, Steam Decku ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot.

Najjednoduchšie sa nastavuje cez _Nastavenie > Bezpečnosť > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot nie je na tejto inštalácii k dispozícii. Kroky nižšie sú to isté urobené ručne. Na doskách MSI skontrolujte aj predvoľbu firmvéru v kroku 4 časti [Zapnutie Secure Bootu](#turn-on-secure-boot).

Niekoľko krokov sa odohráva v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi nazývala BIOS. Príkaz `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, čoho sa vzdávate:

- Hibernácia nefunguje, keď je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLockerom?** Pred zmenou čohokoľvek v nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, kam môžu zariadenia siahať v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Bootu?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Skôr než Omarchy môže prepnúť na systemd-boot pre Secure Boot, disk, na ktorom je vaša systémová partícia EFI, musí používať GPT. Prepnutie sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý zavádzač?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, zavádzač, ktorý Secure Boot potrebuje. Trvá to dva reštarty a nemožno to vrátiť späť. Presun vymaže vaše staršie snímky a Windows môže vypadnúť z bootovacieho menu, takže pred začatím sa uistite, že vlastné bootovacie menu počítača dokáže spustiť Windows.

### Zapnutie Secure Bootu

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nič nevypíše, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali ste si jeho kľúče alebo spravujete kľúče pomocou `sbctl`, prejdite na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Bootu, tu zastavte a poraďte sa s tým, kto tieto kľúče spravuje. Ich zmena môže zabrániť spusteniu iného operačného systému. Inak reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a postupujte podľa krokov pre váš firmvér nižšie, aby ste vstúpili do režimu Setup Mode. Uložte finálne zmeny a spustite Omarchy.

3. Späť v Omarchy zapíšte kľúče Secure Bootu:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a pred spustením Omarchy nastavte **Secure Boot** na **Enabled**. Pri prvom spustení hneď po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novozapísané kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zapíšte ich ešte raz a potom v UEFI zapnite **Secure Boot**. Na ostatných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto Secure Boot zapne sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak majú vaše nastavenia UEFI možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením BitLockera, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť bootovacie komponenty, ktoré neprejdú kontrolou podpisu.

5. Skontrolujte, či to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Bootu

Na vstup do režimu Setup Mode použite kroky pre váš firmvér. Pri iných značkách vyberte možnosť, ktorá vymaže **všetky** kľúče Secure Bootu. Položku **Restore Factory Keys** vyberte len vtedy, keď to tieto kroky vyžadujú. Vyhnite sa položkám **Reset All Keys** a **Reset BIOS Defaults**. Názvy menu sa medzi modelmi líšia, takže ak možnosť nemôžete nájsť, pozrite si príručku k počítaču.

| Značka | Kde to nájdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapnite **Custom Mode** a potom **Delete All Keys**. Custom Mode nechajte zapnutý. Na modeloch s menu _Security_ od InsydeH2O (napríklad XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ zapnite **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozrite si [Riešenie problémov](#troubleshooting). Ak obrazovka po štarte zostane čierna na stolnom počítači s grafickou kartou, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBooku): **Clear All Secure Boot Keys** a potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > PK Options_: vymažte len **Platform Key (PK)**. Pri vymazávaní PK nechajte **Enforce Secure Boot** tak, ako je. Vyhnite sa položke **Erase all Secure Boot Settings**, ktorá môže na dotknutom firmvéri skryť stav Secure Bootu pred Linuxom. Ak ste už kľúče vymazali, vypnite **Enforce Secure Boot**, vyberte **Restore Secure Boot to Factory Settings**, potom uložte a raz spustite Omarchy. Vráťte sa do firmvéru, vymažte PK a nechajte **Enforce Secure Boot** vypnutý, kým Omarchy nezapíše svoje kľúče. Po zapísaní a reštarte znova zapnite **Enforce Secure Boot** v UEFI, ak Secure Boot zostane vypnutý. |

### Windows a BitLocker

BitLocker je šifrovanie disku vo Windows a môže požadovať svoj obnovovací kľúč, keď sa zmení nastavenie štartu. Takže ak používate aj Windows s BitLockerom, počas nastavovania Secure Bootu ho pozastavte. (Tu stačí pozastavenie. Inštalácia Omarchy vedľa Windows je iná: na tú musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-ciferný obnovovací kľúč niekde inde než na tomto počítači. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windows terminál ako administrátor a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď budete pripravení znova zapnúť BitLocker, spustite Windows z vlastného bootovacieho menu počítača a spustite toto v termináli administrátora.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Bootu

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
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balík `-dkms`, ktorý menuje, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou od Omarchy, napríklad `linux-omarchy-nvidia-open` namiesto `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače vyžadujú, aby `linux-omarchy` bol vaším jediným jadrom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, zvoľte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas zapisovania | Existujúci kľúč vo firmvéri môže blokovať zapisovanie. Ak nastavujete s novými kľúčmi, postupujte podľa [pokynov pre váš firmvér](#clearing-secure-boot-keys) a prejdite do režimu Setup Mode. |
| Nastavenie stále žiada vymazanie kľúčov alebo UEFI ponúka len **Audit Mode** | Na dotknutom firmvéri Dell vymažte všetky kľúče Secure Bootu a v UEFI vyberte **Audit Mode**. Na firmvéri InsydeH2O počítača XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Bootu zostane vypnuté, kým je firmvér v režime Audit Mode. Spustite Omarchy a otvorte _Nastavenie > Bezpečnosť > Secure Boot_. Ak sa ponúkne, vyberte **Re-enroll Secure Boot keys**, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal bootovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba menuje jadro, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak menuje zavádzač, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie továrenských nastavení alebo obnova snímky odmietne bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
