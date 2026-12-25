# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej havárii. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Heslo k disku chráni vaše súbory, ak sa počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavený, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená do balíčka. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si, [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Informácie o prihlasovaní odtlačkom prsta a FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Inštalácia ich nastaví ako rovnaké a položka _Update > Password_ v menu Omarchy (`Super + Space`) mení obe naraz, takže rovnaké aj zostanú. Najprv si vypýta aktuálne heslo k disku, potom nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Vypýta si heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví podľa neho vaše prihlasovacie heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás AI agent vykonáva dlhý úsek systémovej práce. Položka _Setup > Security > Passwordless Sudo_ to zapne a zostane to zapnuté, aj po reštartoch, kým to nevypnete. Po celý čas sedí vedľa ostatných indikátorov v hornom paneli červená varovná ikona. Kliknite na ňu alebo znova spustite príkaz a sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju predtým, než to skúsite znova: chyba neznamená, že sudo bez hesla je vypnuté.

Pri tomto majte oči otvorené: kým je to zapnuté, čokoľvek bežiace pod vaším používateľom môže bez opýtania urobiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby pri nich niekto zadával heslo k disku: vzdialený počítač, domáci server alebo počítač, ktorý ste prenechali agentovi. Položka _Setup > Security > Passwordless Login_ vloží do bootovacieho obrazu kľúč, ktorý odomyká disk, takže počítač nabootuje rovno na vašu pracovnú plochu. Aj prebudenie zo spánku prestane pýtať vaše heslo. Zostane to zapnuté, s červenou varovnou ikonou v hornom paneli, kým na tú ikonu nekliknete alebo to nespustíte znova a nevypnete, čím sa kľúč z disku odstráni.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto sa ho zmocní: kľúč cestuje spolu s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Informácie o inštaláciách takýchto počítačov bez obsluhy nájdete v časti [unattended installs](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny notebookov od roku 2016, môže mať vlastný kľúč SSH naviazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key` a zobrazí sa verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať preč a použiť inde. Program bežiaci pod vaším používateľom na tomto počítači ho však počas svojho behu stále môže použiť. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa príkazom `gh auth login`, aby sa v menu SSH zobrazili položky Publish a Revoke.

1. Na každom počítači vyberte _Setup > Security > SSH > Publish SSH Key to GitHub_ alebo spustite `omarchy security ssh publish`. Ak ešte žiadny kľúč neexistuje, vytvorí ho, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Nazvite ho menom počítača, aby ste ich vedeli rozlíšiť. Práve to vám tiež umožní `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Setup > Security > SSH > Allow SSH Logins_ a zvoľte získanie kľúčov z GitHubu.
3. Keď pridáte alebo vyradíte počítač, vyberte _Setup > Security > SSH > Sync SSH Keys from GitHub_ (alebo spustite `omarchy security ssh sync`) na tých počítačoch, na ktoré sa prihlasujete. Pridá to kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHubu zmazali. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k svojmu ID účtu GitHub, takže ak vaše používateľské meno niekedy prevezme niekto iný, synchronizácia odmietne pustiť dnu jeho kľúče. Po premenovaní vlastného účtu synchronizujte nové meno.

Ak chcete počítač vyradiť alebo odrezať taký, ktorý ste stratili, vyberte _Setup > Security > SSH > Revoke SSH Key on GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí to stránku GitHubu s vašimi kľúčmi a zobrazí odtlačok tohto počítača, aby ste mohli zmazať ten správny, a potom urobte synchronizáciu ako v kroku 3. Ak zmažete posledný kľúč na svojom účte GitHub, synchronizácia odmietne, aby vás nevymkla von, takže jeho riadok `github:` odstráňte z `~/.ssh/authorized_keys` ručne.

Ak už má každý kľúč na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená jeho ID účtu GitHub do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte tento komentár, ak chcete synchronizáciu zastaviť a svoje obmedzené kľúče si ponechať.

GitHub odstraňuje kľúče, ktoré sa s ním nepoužili rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto vypadne a nasledujúca synchronizácia mu odstráni prístup.

## Agent SSH

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii agenta SSH: agenta TPM, ktorý drží kľúč tohto počítača. Ďalšie kľúče, ktoré pridáte príkazom `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oboch a prístupovú frázu kľúča zadávate raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechal na pokoji. Ak chcete prejsť na nového, vyberte _Setup > Security > SSH > Switch SSH to TPM_ a potom sa odhláste a znova prihláste. Vytvorí to kľúč tohto počítača a ak `~/.ssh/config` posiela ssh do gcr, namieri tento riadok na agenta TPM a starý súbor zachová ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key`, aby ste odomkli kľúč, ktorý gcr zvykol odomykať z vašej kľúčenky.

Ak pre SSH používate 1Password, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh pomimo kľúča tohto počítača a `omarchy security ssh key` to povie. Odstráňte tento riadok, ak chcete používať kľúč TPM, alebo si ponechajte oba: súbor `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dostať sa aj ku kľúčom 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj meno vášho počítača. |
| Ping, DHCP a vyhľadávanie UPnP | Štandardné povolenia UFW vrátane získania adresy z vášho routera |
| Dotazy DNS z kontajnerov Docker | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z privátnych rozsahov adries, ktoré Docker dáva svojim kontajnerom |

Dve ďalšie veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSH > Allow SSH Logins_, čo autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). Položka _Stop SSH Logins_ v tom istom menu ho znova vypne.
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené von.

## Odkiaľ pochádza váš softvér

Omarchy sa predvolene spolieha len na balíčky z vlastných repozitárov Archu core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a na svoj vlastný Omarchy Package Repository. Softvér si môžete nainštalovať z AUR, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíčky Omarchy, mirror Archu) je hostovaná na CDN Cloudflare, za jeho ochranou proti DDoS, ktorá ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v menu Omarchy, potvrďte zadaním `reset`, na požiadanie zadajte heslo šifrovania disku a reštartujte.

Vymaže to každý používateľský účet a všetko v `/home`, zahodí všetky balíčky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže identitu počítača: sieťové pripojenia, hostiteľské kľúče a všetko ostatné. Čo nabehne, je sprievodca nastavením z prvého spustenia, pripravený pre nového majiteľa, aby zadal vlastné meno a heslo, ktoré odomyká aj disk, ak je šifrovaný.

Najprv vedzte tri veci:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je to dostupné len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do továrenského nastavenia nie je bezpečné vymazanie. Na nešifrovanom disku vaše súbory zmaže a na šifrovanom zmení heslo bez opätovného zašifrovania toho, čo tam bolo. Ak boli dáta citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, pred resetom ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému bootloaderu, takže jeho ďalší majiteľ nastavuje Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a balíček Omarchy je podpísané, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnil. Verejný kľúč pre všetky podpisy ISO a balíčky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balíček `omarchy/omarchy-keyring` a práve cez neho sa k vášmu počítaču dostane akákoľvek budúca zmena kľúča.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície začínajú namiesto toho na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a kernel podpísané, takže sa pri štarte nemôže načítať nič, s čím bolo manipulované. Na každodenné používanie ho nepotrebujete, ale niektoré hry ho potrebujú, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine PC s Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným kernelom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované notebooky Snapdragon). Nie je dostupný na Macoch, Raspberry Pi, Steam Decku, HP ZBook Ultra G3a 16 ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot. ZBook potrebuje riešenie pre spánok, ktoré je v konflikte so Secure Boot.

Najjednoduchší spôsob nastavenia je položka _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), ktorá vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot na tejto inštalácii nie je dostupný. Kroky nižšie sú to isté urobené ručne. Na doskách MSI skontrolujte aj predvoľbu firmvéru v kroku 4 časti [Zapnutie Secure Boot](#turn-on-secure-boot).

Niekoľko krokov sa odohráva vo vašich nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. Príkaz `systemctl reboot --firmware-setup` reštartuje rovno do nich.

### Skôr než začnete

Vedzte, čoho sa vzdávate:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLockerom?** Pred zmenou čohokoľvek v nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Skôr než Omarchy môže prejsť na systemd-boot kvôli Secure Boot, disk, ktorý obsahuje vašu systémovú partíciu EFI, musí používať GPT. Ak prepínač nájde MBR (`dos`), zastaví sa skôr, než urobí zmeny.
- **Aký bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. Vyžaduje si to dva reštarty a nemožno to vrátiť späť. Presun zmaže vaše staršie snímky a Windows môže vypadnúť z bootovacieho menu, takže sa uistite, že vlastné bootovacie menu vášho počítača dokáže spustiť Windows, skôr než začnete.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Secure Boot Omarchy a ponechali si jeho kľúče, alebo svoje kľúče spravujete pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zastaviť bootovanie iného operačného systému. V opačnom prípade reštartujte do nastavení UEFI príkazom `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako ukazuje tabuľka nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapíšte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte rovno do nastavení UEFI príkazom `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Enabled** pred bootovaním Omarchy. Pri prvom boote bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP novo zapísané kľúče raz vymazať (aj pri priamom vstupe do UEFI); ak UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zapíšte kľúče ešte raz a potom v UEFI povoľte **Secure Boot**. Na ostatných modeloch reštartujte normálne.

4. Väčšina počítačov si po tomto Secure Boot zapne sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak majú vaše nastavenia UEFI možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením BitLockera, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť bootovacie komponenty, ktoré neprejdú kontrolou podpisu.

5. Skontrolujte, že to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Zvoľte možnosť, ktorá vymaže **všetky** kľúče. Nevoľte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy v menu sa medzi modelmi líšia, takže ak to neviete nájsť, pozrite si príručku k svojmu počítaču.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s menu _Security_ InsydeH2O (napríklad XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ povoľte **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozrite si [Riešenie problémov](#troubleshooting). Ak potom obrazovka pri štarte zostane čierna na desktope s grafickou kartou, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch ich **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Ak ponúkne **Reset without saving**, odpovedzte nie. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku vo Windows a môže vyžadovať svoj kľúč na obnovenie, keď sa zmení nastavenie bootovania. Ak teda používate aj Windows s BitLockerom, počas nastavovania Secure Boot ho pozastavte. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na tú musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si 48-miestny kľúč na obnovenie uložte niekam inam než na tento počítač. Potom, skôr než zmeníte akékoľvek nastavenia UEFI, otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď budete pripravení BitLocker znova zapnúť, spustite Windows z vlastného bootovacieho menu počítača a v termináli správcu spustite toto.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s BitLockerom, najprv ho [pozastavte](#windows-and-bitlocker).
2. Reštartujte do nastavení UEFI príkazom `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balíček `-dkms`, ktorý menuje, a jeho zvyšný priečinok vo `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou od Omarchy, napríklad `linux-omarchy-nvidia-open` namiesto `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bol vaším jediným kernelom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, zvoľte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba kľúča `immutable` počas zapisovania | Váš firmvér možno vymazal len jeden kľúč. Ak nastavujete s novými kľúčmi, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| Nastavenie vás stále žiada o vymazanie kľúčov alebo UEFI ponúka len **Audit Mode** | Na dotknutom firmvéri Dell vymažte všetky kľúče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmvéri InsydeH2O pre XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Boot zostáva vypnuté, kým je firmvér v režime Audit Mode. Nabootujte Omarchy a otvorte _Setup > Security > Secure Boot_. Ak sa ponúka možnosť **Re-enroll Secure Boot keys**, vyberte ju, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal bootovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba menuje kernel, preinštalujte ho príkazom `sudo pacman -S linux-omarchy`. Ak menuje loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenského nastavenia alebo obnovenie snímky odmietne bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
