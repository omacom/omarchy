# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie disku v Linuxe. Vaše heslo k disku chráni vaše súbory, ak sa počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Brána firewall je zapnutá.** Všetka prichádzajúca prevádzka je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [bránu firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavené, je priebežne aktualizovaná distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Informácie o prihlasovaní odtlačkom prsta a FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Nastavenie ich vytvorí rovnaké a položka _Aktualizácia > Heslo_ v ponuke Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Najprv si vypýta aktuálne heslo k disku, potom nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Aktualizácia > Heslo_ znova. Vypýta si heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví podľa neho vaše prihlasovacie heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás agent AI vykonáva dlhý úsek systémovej práce. Položka _Nastavenie > Bezpečnosť > sudo bez hesla_ to zapne a zostane to zapnuté, aj po reštarte, kým to nevypnete. Po celý čas je vedľa ostatných indikátorov v hornom paneli červená výstražná ikona. Kliknite na ňu alebo znova spustite príkaz a sudo bez hesla vypnete. V termináli je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, než to skúsite znova: chyba neznamená, že sudo bez hesla je vypnuté.

Pri tomto si treba zachovať triezvy pohľad: kým je to zapnuté, čokoľvek spustené pod vaším používateľom môže bez opýtania robiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Uzamknutie disku

Na počítači s bezpečnostným čipom TPM 2.0 viaže položka _Nastavenie > Bezpečnosť > Uzamknutie disku_ váš šifrovaný disk na tento počítač. Pri spustení stále zadávate rovnaké heslo k disku, ale funguje len spolu s čipom, takže niekto, kto disk vyberie alebo skopíruje, ho nemôže otvoriť len pomocou hesla. Nová inštalácia to zvyčajne zapne sama, keď to počítač podporuje, ale pri šifrovanom disku, ktorý ste si pripravili sami, to nechá vypnuté.

Zapnutím získate kľúč na obnovenie, ak ho disk ešte nemá. Uložte si ho do správcu hesiel: otvorí disk, ak sa čip niekedy resetuje alebo vymení. Opätovnou voľbou položky Uzamknutie disku ho vypnete, čo by ste mali urobiť pred presunom disku do iného počítača alebo výmenou základnej dosky. V termináli robí to isté `omarchy security tpm`.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby niekto zadal heslo k disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. Položka _Nastavenie > Bezpečnosť > Prihlásenie bez hesla_ vloží do zavádzacieho obrazu kľúč, ktorý odomyká disk, takže počítač sa zavedie priamo na vašu pracovnú plochu. Aj prebudenie z režimu spánku prestane pýtať vaše heslo. Zostane zapnuté, s červenou výstražnou ikonou v hornom paneli, kým na túto ikonu nekliknete alebo to znova nespustíte a nevypnete, čím sa kľúč z disku odstráni.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto ho vezme: kľúč cestuje spolu s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Informácie o inštaláciách takýchto počítačov bez obsluhy nájdete v časti [inštalácie bez obsluhy](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny notebookov od roku 2016, môže mať vlastný kľúč SSH viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key` a zobrazí sa verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže sa nedá skopírovať a použiť inde. Program spustený pod vaším používateľom na tomto počítači ho však počas svojho behu stále môže používať. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v ponuke SSH zobrazili položky Zverejniť a Zrušiť.

1. Na každom počítači vyberte _Nastavenie > Bezpečnosť > SSH > Zverejniť kľúč na GitHub_ alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte neexistuje, skopíruje ho a otvorí stránku GitHub na jeho pridanie. Nazvite ho menom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožní `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Nastavenie > Bezpečnosť > SSH > Povoliť prihlásenia_ a zvoľte získanie vašich kľúčov z GitHub.
3. Keď pridáte alebo vyradíte počítač, vyberte na počítačoch, na ktoré sa prihlasujete, _Nastavenie > Bezpečnosť > SSH > Synchronizovať kľúče z GitHub_ (alebo spustite `omarchy security ssh sync`). Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHub odstránili. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k ID svojho účtu GitHub, takže ak niekto iný niekedy prevezme vaše používateľské meno, synchronizácia to odmietne, namiesto aby vpustila jeho kľúče. Po premenovaní vlastného účtu zosynchronizujte nové meno.

Ak chcete počítač vyradiť alebo odrezať počítač, ktorý ste stratili, vyberte _Nastavenie > Bezpečnosť > SSH > Zrušiť kľúč na GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHub s vašimi kľúčmi a zobrazí odtlačok tohto počítača, aby ste mohli odstrániť ten správny, a potom vykonajte synchronizáciu ako v kroku 3. Ak odstránite posledný kľúč na svojom účte GitHub, synchronizácia to odmietne, aby vás nezamkla vonku, takže riadok `github:` z `~/.ssh/authorized_keys` odstráňte ručne.

Ak už má každý kľúč na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená ID jeho účtu GitHub do komentára `# omarchy-ssh-sync` v `~/.ssh/authorized_keys`. Odstránením tohto komentára zastavíte synchronizáciu a zároveň si ponecháte svoje obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré s ním neboli použité rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto vypadne a ďalšia synchronizácia mu odstráni prístup.

## Agent SSH

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii agenta SSH: agenta TPM, ktorý uchováva kľúč tohto počítača. Ostatné kľúče, ktoré pridáte pomocou `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oba a prístupovú frázu kľúča zadávate raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechalo na pokoji. Prechod vykonáte voľbou _Nastavenie > Bezpečnosť > SSH > Prepnúť na TPM_, potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača, a ak `~/.ssh/config` posiela ssh do gcr, nasmeruje tento riadok na agenta TPM a starý súbor zachová ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key` a odomknite kľúč, ktorý gcr odomykalo z vašej sady kľúčov.

Ak na SSH používate 1Password, jeho riadok `IdentityAgent` v `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` to oznámi. Odstráňte tento riadok, ak chcete používať kľúč TPM, alebo si ponechajte oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dosiahnuť aj na kľúče 1Password.

## Brána firewall

Brána firewall je predvolene zapnutá a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dovnútra | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj názov vášho počítača. |
| Ping, DHCP a zisťovanie UPnP | Štandardné povolenia UFW vrátane získania adresy od vášho routera |
| Dotazy DNS z kontajnerov Docker | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom prekladači počítača, zo súkromných rozsahov adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Nastavenie > Bezpečnosť > SSH > Povoliť prihlásenia_, čo autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). Položka _Zastaviť prihlásenia_ v tej istej ponuke ho znova vypne.
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené von.

## Odkiaľ pochádza váš softvér

Omarchy sa predvolene spolieha len na balíky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a na vlastný repozitár balíkov Omarchy. Softvér z AUR si môžete nainštalovať, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíky Omarchy, zrkadlo Arch) je hostovaná na CDN Cloudflare, za jeho ochranou proti DDoS, ktorá ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Odstrániť > Obnovenie do továrenského stavu_ v ponuke Omarchy, na potvrdenie zadajte `reset`, v prípade výzvy zadajte heslo šifrovania disku a reštartujte.

Tým sa vymažú všetky používateľské účty a všetko v `/home`, zahodia sa všetky balíky a systémové zmeny, ktoré ste urobili od inštalácie, a vymaže sa identita počítača: sieťové pripojenia, kľúče hostiteľa a všetko ostatné. Po reštarte sa zobrazí sprievodca nastavením z prvého spustenia, pripravený pre nového vlastníka, aby zadal svoje meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Najprv by ste mali vedieť tri veci:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú vytvorí inštalátor, takže je k dispozícii len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do továrenského stavu nie je bezpečné vymazanie. Na nešifrovanom disku odstráni vaše súbory a na šifrovanom zmení heslo bez opätovného zašifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, pred resetovaním ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému zavádzaču, takže jeho ďalší vlastník nastaví Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a balík Omarchy je podpísané, takže si môžete overiť, že to, čo ste si stiahli, je to, čo Omarchy zverejnilo. Verejný kľúč pre všetky podpisy ISO a balíky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balík `omarchy/omarchy-keyring`, ktorý je spôsobom, ako sa akákoľvek budúca zmena kľúča dostane do vášho počítača.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície začínajú namiesto toho reťazcom `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú zavádzač (malý program, ktorý spúšťa Omarchy) a jadro podpísané, takže pri štarte sa nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine počítačov Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným jadrom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované notebooky Snapdragon). Nie je k dispozícii na počítačoch Mac, Raspberry Pi, Steam Deck ani na počítačoch ARM bez TPM 2.0 alebo bez správy kľúčov UEFI Secure Boot.

Najjednoduchší spôsob nastavenia je _Nastavenie > Bezpečnosť > Secure Boot_ v ponuke Omarchy (`Super + Space`), ktoré vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka ponuky nie je, Secure Boot nie je v tejto inštalácii k dispozícii. Kroky nižšie sú to isté vykonané ručne. Na doskách MSI skontrolujte aj predvoľbu firmvéru v kroku 4 časti [Zapnutie funkcie Secure Boot](#turn-on-secure-boot).

Niekoľko krokov sa odohráva v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi nazývala BIOS. Príkaz `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky sa nedajú obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLocker?** Pred zmenou čohokoľvek v nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte aktuálny systém?** Spustite `omarchy update` a ak vás o to požiada, reštartujte.
- **Sú TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, na čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blade, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále používate Limine s diskom MBR?** Skôr než Omarchy môže prejsť na systemd-boot kvôli Secure Boot, disk, ktorý obsahuje vašu systémovú partíciu EFI, musí používať GPT. Prechod sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý zavádzač?** Spustite `omarchy boot backend`. Ak vypíše `limine`, musíte použiť ponuku namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, zavádzač, ktorý Secure Boot potrebuje. To si vyžaduje dva reštarty a nedá sa to vrátiť späť. Presun odstráni vaše staršie snímky a Windows môže vypadnúť zo zavádzacej ponuky, takže sa pred začatím uistite, že vlastná zavádzacia ponuka vášho počítača dokáže spustiť Windows.

### Zapnutie funkcie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a kontrolu spustite znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali ste si jeho kľúče, alebo svoje kľúče spravujete pomocou `sbctl`, prejdite na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť zavedeniu iného operačného systému. V opačnom prípade reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zaregistrujte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a pred zavedením Omarchy nastavte **Secure Boot** na **Enabled**. Pri prvom zavedení bezprostredne po vykonaní **Clear All Secure Boot Keys** môže firmvér HP novo zaregistrované kľúče raz vymazať (aj pri priamom vstupe do UEFI); ak UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zaregistrujte kľúče ešte raz a potom v UEFI povoľte **Secure Boot**. Na ostatných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto kroku zapne Secure Boot sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak majú vaše nastavenia UEFI možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením BitLocker, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť zavádzacie komponenty, ktoré neprejdú kontrolou podpisu.

5. Skontrolujte, že to funguje. Každý riadok by mal uvádzať `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy ponúk sa medzi modelmi líšia, takže ak to nemôžete nájsť, pozrite si príručku k počítaču.

| Značka | Kde to nájdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s ponukou _Security_ InsydeH2O (napríklad XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ povoľte **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozrite si [Riešenie problémov](#troubleshooting). Ak potom pri spúšťaní na stolnom počítači s grafickou kartou zostane obrazovka čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch ich možnosť **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Ak ponúkne možnosť **Reset without saving**, odpovedzte nie. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom pri reštarte potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku vo Windows a pri zmene nastavenia zavádzania môže vyžadovať svoj kľúč na obnovenie. Ak teda používate aj Windows s BitLocker, počas nastavovania Secure Boot ho pozastavte. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na tú musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si 48-miestny kľúč na obnovenie uložte niekde inde než na tomto počítači. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení BitLocker znova zapnúť, spustite Windows z vlastnej zavádzacej ponuky počítača a v termináli správcu spustite toto.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie funkcie Secure Boot

1. Ak používate Windows s BitLocker, najprv ho [pozastavte](#windows-and-bitlocker).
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
| Chýba TPM 2.0 | V nastaveniach UEFI zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM). Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je k dispozícii | V nastaveniach UEFI zapnite **Intel VT-d** alebo **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba kľúča `immutable` počas registrácie | Váš firmvér možno vymazal len jeden kľúč. Ak nastavujete nové kľúče, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| Nastavenie stále žiada vymazanie kľúčov alebo UEFI ponúka len **Audit Mode** | Na dotknutom firmvéri Dell vymažte všetky kľúče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmvéri XPS 13 DX13260 InsydeH2O (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Boot zostáva vypnuté, kým je firmvér v režime Audit Mode. Zaveďte Omarchy a otvorte _Nastavenie > Bezpečnosť > Secure Boot_. Ak sa ponúka, vyberte **Znovu zaregistrovať kľúče Secure Boot**, potom potvrďte **Povoliť Secure Boot teraz?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | V nastaveniach UEFI zapnite **Secure Boot**. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal zavádzacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a pre každú cestu uvedenú v riadku `sbctl tracking` použite `sudo sbctl remove-file <path>`. Ak chyba uvádza jadro, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak uvádza zavádzač, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Na súbory Omarchy nepoužívajte `sbctl sign`. |
| Obnovenie do továrenského stavu alebo obnovenie snímky sa odmietne spustiť | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
