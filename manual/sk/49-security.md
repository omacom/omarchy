# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete použiť na _Skutočnú prácu_ v _Skutočnom svete_, kde strata laptopu nemôže viesť k bezpečnostnej havárii. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO systému Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné linuxové šifrovanie disku. Vaše heslo k disku chráni vaše súbory, ak sa počítač stratí alebo ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozri [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavený, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je dostupná hneď, ako ju zabalia. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozri [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Prihlásenie odtlačkom prsta a pomocou FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena vašich hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri zavádzaní systému, druhé slúži na prihlásenie a `sudo`. Pri nastavení sa nastavia rovnako a položka _Aktualizácia > Heslo_ v ponuke Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Pýta si aktuálne heslo k disku, potom nové heslo, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Aktualizácia > Heslo_ znova. Spýta sa na heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví vaše prihlasovacie heslo na toto heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás agent AI vykonáva dlhý úsek systémovej práce. Položka _Nastavenie > Zabezpečenie > Sudo bez hesla_ to zapne a zostane to zapnuté, aj po reštartoch, kým to nevypnete. Po celý čas je vedľa ostatných indikátorov v hornom paneli varovná ikona, vo väčšine tém červená. Kliknite na ňu alebo znova spustite príkaz a sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, než to skúsite znova: chyba neznamená, že sudo bez hesla je vypnuté.

Pozerajte sa na to triezvo: kým je zapnuté, čokoľvek bežiace pod vaším používateľom môže bez opýtania urobiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Uzamknutie disku

Na počítači s bezpečnostným čipom TPM 2.0 viaže položka _Nastavenie > Zabezpečenie > Uzamknutie disku_ váš šifrovaný disk na tento počítač. Pri spustení stále zadávate rovnaké heslo k disku, ale funguje len spolu s čipom, takže niekto, kto disk vyberie alebo skopíruje, ho nedokáže otvoriť len pomocou hesla. Nová inštalácia toto bežne zapne sama, keď to počítač podporuje, ale na šifrovanom disku, ktorý ste si pripravili sami, to nechá vypnuté.

Zapnutím získate obnovovací kľúč, pokiaľ ho disk už nemá. Uložte si ho do správcu hesiel: otvorí disk, ak čip niekedy resetujú alebo vymenia. Opätovným zvolením položky Uzamknutie disku ho vypnete, čo by ste mali urobiť pred presunutím disku do iného počítača alebo výmenou základnej dosky. V termináli robí to isté `omarchy security tpm`.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadal heslo k disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. Položka _Nastavenie > Zabezpečenie > Prihlásenie bez hesla_ vloží do zavádzacieho obrazu kľúč, ktorý odomyká disk, takže sa počítač zavedie rovno na vašu pracovnú plochu. Aj prebudenie zo spánku prestane pýtať vaše heslo. Zostane zapnuté, s varovnou ikonou v hornom paneli, kým na tú ikonu nekliknete alebo to znova nespustíte, aby ste to vypli, čím sa kľúč z disku odstráni.

Kým je zapnuté, šifrovanie už počítač nechráni pred niekým, kto ho vezme: kľúč cestuje s ním. Zapínajte ho len na tak dlho, ako ho potrebujete. (Bezobslužné inštalácie takýchto počítačov nájdete v časti [bezobslužné inštalácie](06-unattended-installs.md).)

## SSH kľúče

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny laptopov od roku 2016, môže mať vlastný SSH kľúč viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata laptopu znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key`, aby ste videli verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať preč a použiť inde. Program bežiaci na tomto počítači pod vaším používateľom ho však počas svojho behu stále môže používať. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v ponuke SSH zobrazili položky Publish a Revoke.

1. Na každom počítači zvoľte _Nastavenie > Zabezpečenie > SSH > Publish Key to GitHub_ alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte neexistuje, skopíruje ho a otvorí stránku GitHubu na jeho pridanie. Pomenujte ho názvom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožní `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, zvoľte _Nastavenie > Zabezpečenie > SSH > Allow Logins_ a vyberte, že svoje kľúče získate z GitHubu.
3. Keď pridáte alebo vyradíte počítač, zvoľte na tých, na ktoré sa prihlasujete, _Nastavenie > Zabezpečenie > SSH > Sync Keys from GitHub_ (alebo spustite `omarchy security ssh sync`). Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHubu vymazali. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý na svoje ID účtu GitHub, takže ak niekto iný niekedy prevezme vaše používateľské meno, synchronizácia odmietne pustiť dnu jeho kľúče, namiesto toho, aby ich pustila. Po premenovaní vlastného účtu synchronizujte nové meno.

Ak chcete počítač vyradiť alebo odrezať počítač, ktorý ste stratili, zvoľte _Nastavenie > Zabezpečenie > SSH > Revoke Key on GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHubu s vašimi kľúčmi a zobrazí odtlačok tohto počítača, aby ste mohli vymazať ten správny, a potom synchronizujte podľa kroku 3. Ak vymažete posledný kľúč na svojom účte GitHub, synchronizácia odmietne, namiesto toho, aby vás uzamkla vonku, takže jeho riadok `github:` odstráňte z `~/.ssh/authorized_keys` ručne.

Ak už má každý kľúč na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená jeho ID účtu GitHub do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstráňte tento komentár, aby ste zastavili synchronizáciu a zároveň si ponechali obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré sa s ním nepoužili rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto odpadne a ďalšia synchronizácia mu odstráni prístup.

## SSH agent

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii SSH agenta: agenta TPM, ktorý drží kľúč tohto počítača. Ostatné kľúče, ktoré pridáte pomocou `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oboch a prístupovú frázu kľúča zadáte raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechal na pokoji. Zvoľte _Nastavenie > Zabezpečenie > SSH > Switch to TPM_, aby ste prešli na nového agenta, a potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača a ak `~/.ssh/config` posiela ssh do gcr, nasmeruje tento riadok na agenta TPM a ponechá starý súbor ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key`, aby ste odomkli kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak pre SSH používate 1Password, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúča tohto počítača a `omarchy security ssh key` to povie. Odstráňte tento riadok, ak chcete používať kľúč TPM, alebo si ponechajte oboje: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dosiahnuť aj na kľúče 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj názov vášho počítača. |
| Ping, DHCP a vyhľadávanie UPnP | Štandardné povolenia UFW vrátane získania adresy z vášho routera |
| DNS dopyty z kontajnerov Docker | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste mohli očakávať, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Nastavenie > Zabezpečenie > SSH > Allow Logins_, čo autorizuje váš SSH kľúč, vypne prihlásenia heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti hrubej sile). Položka _Stop Logins_ v tej istej ponuke ho znova vypne.
- **Docker nemôže náhodou otvoriť porty svetu.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

Omarchy sa predvolene spolieha len na balíčky z vlastných repozitárov Archu core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a na svoj vlastný Omarchy Package Repository. Softvér môžete inštalovať z AUR, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíčky Omarchy, zrkadlo Archu) je hostovaná na CDN Cloudflare, za jeho ochranou proti DDoS, čo ju udržiava dostupnú. Všetko je podpísané, pozri [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Odstrániť > Obnovenie do továrenských nastavení_ v ponuke Omarchy, zadajte `reset` na potvrdenie, ak vás vyzve, zadajte svoje heslo na šifrovanie disku a reštartujte počítač.

Tým sa vymažú všetky používateľské účty a všetko v `/home`, zahodia sa všetky balíčky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže sa identita počítača: sieťové pripojenia, kľúče hostiteľa a všetko ostatné. Po reštarte sa zobrazí sprievodca nastavením z prvého spustenia, pripravený na to, aby nový vlastník zadal svoje vlastné meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Najprv vedzte tri veci:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do továrenských nastavení nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, [vypnite ho](#turn-off-secure-boot) pred obnovením. Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k svojmu pôvodnému bootloaderu, takže jeho ďalší vlastník nastaví Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a balíček Omarchy je podpísaný, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnil. Verejný kľúč pre všetky podpisy ISO a balíčky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balíček `omarchy/omarchy-keyring`, ktorý je spôsobom, ako sa prípadná budúca zmena kľúča dostane na váš počítač.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície namiesto toho začínajú na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a jadro podpísané, takže sa pri zavádzaní nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine počítačov Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným jadrom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované laptopy Snapdragon). Nie je dostupný na počítačoch Mac, Raspberry Pi, Steam Deck ani na počítačoch ARM bez TPM 2.0 alebo bez správy kľúčov UEFI Secure Boot.

Najjednoduchší spôsob nastavenia je _Nastavenie > Zabezpečenie > Secure Boot_ v ponuke Omarchy (`Super + Space`), ktorá vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka ponuky nie je, Secure Boot nie je na tejto inštalácii dostupný. Kroky nižšie sú to isté urobené ručne. Na doskách MSI tiež skontrolujte predvoľbu firmvéru v kroku 4 časti [Zapnutie funkcie Secure Boot](#turn-on-secure-boot).

Niekoľko krokov sa vykonáva v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi nazývala BIOS. Príkaz `systemctl reboot --firmware-setup` reštartuje počítač rovno do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s nástrojom BitLocker?** [Pozastavte BitLocker](#windows-and-bitlocker) pred zmenou čohokoľvek v nastaveniach UEFI.
- **Aktuálne?** Spustite `omarchy update` a reštartujte počítač, ak vás o to požiada.
- **Sú zapnuté TPM 2.0 a IOMMU?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, na čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Dokážete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré laptopy, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále používate Limine s diskom MBR?** Skôr než Omarchy môže prejsť na systemd-boot kvôli Secure Boot, disk, ktorý obsahuje vašu systémovú partíciu EFI, musí používať GPT. Prepnutie sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Aký bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť ponuku namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. To trvá dva reštarty a nemožno to vrátiť späť. Presun vymaže vaše staršie snímky a Windows môže vypadnúť zo zavádzacej ponuky, takže sa pred začatím uistite, že vlastná zavádzacia ponuka vášho počítača dokáže spustiť Windows.

### Zapnutie funkcie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nič nevypíše, ste pripravení. Ak nahlási problém, opravte ho (pozri [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali ste si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, prejdite na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť zavedeniu iného operačného systému. Inak reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, a potom uložte zmeny a ukončite nastavenia.

3. Späť v Omarchy zaregistrujte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na modeli Snapdragon X2 HP OmniBook Ultra 14 reštartujte rovno do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a pred zavedením Omarchy nastavte **Secure Boot** na **Enabled**. Pri prvom zavedení bezprostredne po vykonaní **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zaregistrované kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončite nastavenia bez uloženia, zaregistrujte kľúče ešte raz a potom v UEFI zapnite **Secure Boot**. Na ostatných modeloch reštartujte bežným spôsobom.

4. Väčšina počítačov po tomto kroku zapne Secure Boot sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak majú vaše nastavenia UEFI možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením nástroja BitLocker, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť zavádzacie komponenty, ktoré neprejdú kontrolami podpisu.

5. Skontrolujte, že funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Zvoľte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy ponúk sa medzi modelmi líšia, takže ak ju neviete nájsť, pozrite si príručku k svojmu počítaču.

| Značka | Kde to nájdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s ponukou _Security_ od InsydeH2O (napríklad XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ povoľte **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozri [Riešenie problémov](#troubleshooting). Ak obrazovka na desktope s grafickou kartou potom pri spustení zostane čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch možnosť **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku vo Windows a môže vyžadovať svoj obnovovací kľúč, keď sa zmení nastavenie zavádzania. Takže ak používate aj Windows s nástrojom BitLocker, pozastavte ho počas nastavovania Secure Boot. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na tú musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny obnovovací kľúč niekam inam než na tento počítač. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení znova zapnúť BitLocker, spustite Windows z vlastnej zavádzacej ponuky počítača a spustite toto v termináli správcu.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie funkcie Secure Boot

1. Ak používate Windows s nástrojom BitLocker, [najprv ho pozastavte](#windows-and-bitlocker).
2. Reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balíček `-dkms`, ktorý pomenúva, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou od Omarchy, napríklad `linux-omarchy-nvidia-open` namiesto `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bolo vaším jediným jadrom a aby nebolo zadržiavané pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, zvoľte **SHA-256**. |
| IOMMU nie je dostupné | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte počítač. |
| Chyba `immutable` kľúča počas registrácie | Váš firmvér možno vymazal len jeden kľúč. Ak nastavujete nové kľúče, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| Nastavenie vás stále žiada o vymazanie kľúčov alebo UEFI ponúka len **Audit Mode** | Na postihnutom firmvéri Dell vymažte všetky kľúče Secure Boot a vyberte v UEFI **Audit Mode**. Na firmvéri InsydeH2O pre XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Boot zostáva vypnuté, kým je firmvér v režime Audit Mode. Zaveďte Omarchy a otvorte _Nastavenie > Zabezpečenie > Secure Boot_. Ak sa ponúkne, zvoľte **Re-enroll Secure Boot keys**, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal zavádzacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba pomenúva jadro, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak pomenúva zavádzač, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnovenie snímky odmietne bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
