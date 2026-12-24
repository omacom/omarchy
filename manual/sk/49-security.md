# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO systému Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné šifrovanie diskov v systéme Linux. Heslo k disku chráni vaše súbory, ak sa počítač stratí alebo ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca komunikácia je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavený, je priebežne aktualizovaná distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Informácie o prihlasovaní odtlačkom prsta a pomocou FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Nastavenie ich vytvorí rovnaké a položka _Aktualizácia > Heslo_ v ponuke Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Pýta si aktuálne heslo k disku, potom nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Aktualizácia > Heslo_ znova. Spýta sa na heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví k nemu vaše prihlasovacie heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás agent AI vykonáva dlhý úsek systémovej práce. Položka _Nastavenie > Zabezpečenie > Sudo bez hesla_ to zapne a zostane to zapnuté, aj po reštartoch, kým to nevypnete. Po celý čas je vedľa ostatných indikátorov v hornom paneli červená výstražná ikona. Kliknutím na ňu, alebo opätovným spustením príkazu, sudo bez hesla vypnete. Z terminálu je to `omarchy security passwordless sudo`.

Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju predtým, než to skúsite znova: chyba neznamená, že sudo bez hesla je vypnuté.

Pri tomto si treba zachovať triezvy pohľad: kým je to zapnuté, čokoľvek spustené pod vaším používateľom môže bez pýtania urobiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Zámok disku

Na počítači s bezpečnostným čipom TPM 2.0 položka _Nastavenie > Zabezpečenie > Zámok disku_ viaže váš šifrovaný disk na tento počítač. Pri štarte stále zadávate rovnaké heslo k disku, ale funguje len spolu s čipom, takže niekto, kto disk vyberie alebo skopíruje, ho nemôže otvoriť len pomocou hesla. Nová inštalácia to zvyčajne zapne sama, keď to počítač podporuje, ale na šifrovanom disku, ktorý ste si pripravili sami, to nechá vypnuté.

Zapnutím získate obnovovací kľúč, pokiaľ ho disk už nemá. Uložte si ho do správcu hesiel: otvorí disk, ak sa čip niekedy resetuje alebo vymení. Opätovným výberom položky Zámok disku ho vypnete, čo by ste mali urobiť pred presunom disku do iného počítača alebo výmenou základnej dosky. V termináli robí to isté `omarchy security tpm`.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo k disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. Položka _Nastavenie > Zabezpečenie > Prihlásenie bez hesla_ vloží do zavádzacieho obrazu kľúč, ktorý odomyká disk, takže počítač sa zavedie priamo na vašu pracovnú plochu. Aj prebudenie zo spánku prestane pýtať vaše heslo. Zostane zapnuté, s červenou výstražnou ikonou v hornom paneli, kým na tú ikonu nekliknete alebo to nespustíte znova na vypnutie, čo odstráni kľúč z disku.

Kým je to zapnuté, šifrovanie už nechráni počítač pred niekým, kto ho vezme: kľúč cestuje spolu s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Informácie o inštaláciách takýchto počítačov bez obsluhy nájdete v časti [inštalácie bez obsluhy](06-unattended-installs.md).)

## Kľúče SSH

Každý počítač s TPM, bezpečnostným čipom zabudovaným do väčšiny notebookov od roku 2016, môže mať vlastný kľúč SSH viazaný na tento čip. Medzi vašimi počítačmi sa nikdy nekopíruje nič tajné a strata notebooku znamená odstránenie jedného kľúča. Spustite `omarchy security ssh key`, aby ste videli verejný kľúč tohto počítača. Pri prvom spustení jeden vytvorí.

Kľúč funguje bez prístupovej frázy alebo výzvy a jeho súbor je na akomkoľvek inom počítači nepoužiteľný, takže ho nemožno skopírovať preč a použiť inde. Program spustený pod vaším používateľom na tomto počítači ho však počas svojho behu stále môže používať. Kľúče TPM sú ECDSA, nie Ed25519, čo GitHub aj OpenSSH akceptujú.

Počítač bez TPM, napríklad Mac s Apple Silicon, od Omarchy žiadny kľúč nedostane. Prineste si vlastný, s prístupovou frázou.

Ak chcete kľúč používať medzi svojimi počítačmi, prihláste sa pomocou `gh auth login`, aby sa v ponuke SSH zobrazili možnosti Zverejniť a Odvolať.

1. Na každom počítači vyberte _Nastavenie > Zabezpečenie > SSH > Zverejniť kľúč SSH na GitHub_, alebo spustite `omarchy security ssh publish`. Vytvorí kľúč, ak ešte žiadny neexistuje, skopíruje ho a otvorí stránku GitHub na jeho pridanie. Nazvite ho názvom počítača, aby ste ich vedeli rozlíšiť. To vám tiež umožňuje robiť `git push` cez SSH.
2. Na počítači, na ktorý sa chcete prihlasovať, vyberte _Nastavenie > Zabezpečenie > SSH > Povoliť prihlásenia SSH_ a zvoľte získanie vašich kľúčov z GitHub.
3. Keď pridáte alebo vyradíte počítač, vyberte _Nastavenie > Zabezpečenie > SSH > Synchronizovať kľúče SSH z GitHub_ (alebo spustite `omarchy security ssh sync`) na tých, na ktoré sa prihlasujete. Pridá kľúče zverejnené odvtedy a odstráni tie, ktoré ste z GitHub odstránili. Kľúče, ktoré ste pridali ručne, nechá na pokoji. Každý účet je pripnutý k svojmu ID účtu GitHub, takže ak niekedy vaše používateľské meno prevezme niekto iný, synchronizácia odmietne namiesto toho, aby pustila dnu jeho kľúče. Po premenovaní vlastného účtu synchronizujte nové meno.

Ak chcete počítač vyradiť alebo odrezať ten, ktorý ste stratili, vyberte _Nastavenie > Zabezpečenie > SSH > Odvolať kľúč SSH na GitHub_ (alebo spustite `omarchy security ssh revoke`). Otvorí stránku GitHub s vašimi kľúčmi a ukáže odtlačok tohto počítača, aby ste mohli odstrániť ten správny, a potom synchronizujte ako v kroku 3. Ak odstránite posledný kľúč vo svojom účte GitHub, synchronizácia odmietne, namiesto toho, aby vás uzamkla von, takže ručne odstráňte jeho riadok `github:` zo súboru `~/.ssh/authorized_keys`.

Ak už má každý kľúč na synchronizovanom účte lokálne obmedzenia SSH, synchronizácia zaznamená jeho ID účtu GitHub v komentári `# omarchy-ssh-sync` v súbore `~/.ssh/authorized_keys`. Odstráňte tento komentár, aby ste zastavili synchronizáciu a zároveň si ponechali obmedzené kľúče.

GitHub odstraňuje kľúče, ktoré sa s ním nepoužívali rok. Počítač, ktorý sa prihlasuje len na vaše ostatné počítače, takto vypadne a ďalšia synchronizácia odstráni jeho prístup.

## Agent SSH

Na počítači s TPM prevádzkuje Omarchy hneď po inštalácii agenta SSH: agenta TPM, ktorý drží kľúč tohto počítača. Ďalšie kľúče, ktoré pridáte pomocou `ssh-add`, idú ďalej do vlastného agenta OpenSSH za ním, takže jeden agent obsluhuje oboje a prístupovú frázu kľúča zadávate raz za prihlásenie.

Ak ste si predtým nastavili staršieho agenta gcr, Omarchy ho nechal na pokoji. Vyberte _Nastavenie > Zabezpečenie > SSH > Prepnúť SSH na TPM_, aby ste prešli, a potom sa odhláste a znova prihláste. Vytvorí kľúč tohto počítača a ak `~/.ssh/config` posiela ssh do gcr, nasmeruje tento riadok na agenta TPM a ponechá starý súbor ako `~/.ssh/config.bak`. Po každom prihlásení spustite `ssh-add path/to/private-key`, aby ste odomkli kľúč, ktorý gcr odomykal z vašej kľúčenky.

Ak používate 1Password pre SSH, jeho riadok `IdentityAgent` v súbore `~/.ssh/config` posiela ssh mimo kľúč tohto počítača a `omarchy security ssh key` to povie. Odstráňte tento riadok, aby ste použili kľúč TPM, alebo si ponechajte oboje: súbor `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` ukazuje, ako umožniť agentovi TPM dosiahnuť aj na kľúče 1Password.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu komunikáciu, s niekoľkými výnimkami:

| Povolené dovnútra | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Oznamuje tam aj názov vášho počítača. |
| Ping, DHCP a zisťovanie UPnP | Štandardné povolenia UFW vrátane získania adresy z vášho smerovača |
| Dotazy DNS z kontajnerov Docker | Akceptované len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Nastavenie > Zabezpečenie > SSH > Povoliť prihlásenia SSH_, čo autorizuje váš kľúč SSH, vypne prihlásenia heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti hrubej sile). Položka _Zastaviť prihlásenia SSH_ v tej istej ponuke ho znova vypne.
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

Predvolene sa Omarchy spolieha len na balíky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a z vlastného repozitára balíkov Omarchy Package Repository. Softvér si môžete nainštalovať z AUR, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíky Omarchy, zrkadlo Arch) je hostovaná na CDN spoločnosti Cloudflare, za jej ochranou proti DDoS, čo ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Odstrániť > Obnovenie do továrenských nastavení_ v ponuke Omarchy, zadajte `reset` na potvrdenie, ak sa pýta, zadajte heslo šifrovania disku a reštartujte.

To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíky a systémové zmeny, ktoré ste urobili od inštalácie, a vymaže identitu počítača: sieťové pripojenia, hostiteľské kľúče a všetko. Čo sa vráti, je sprievodca nastavením z prvého spustenia, pripravený na to, aby nový vlastník zadal svoje vlastné meno a heslo, ktoré tiež odomkne disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je k dispozícii len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do továrenských nastavení nie je bezpečné vymazanie. Na nešifrovanom disku odstráni vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite procedúru bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, [vypnite ho](#turn-off-secure-boot) pred obnovením. Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému zavádzaču, takže jeho ďalší vlastník nastavuje Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a balík Omarchy je podpísané, takže si môžete skontrolovať, že to, čo ste si stiahli, je to, čo Omarchy zverejnil. Verejný kľúč pre všetky podpisy ISO a balíky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balík `omarchy/omarchy-keyring`, ktorý je spôsobom, ako sa k vášmu počítaču dostane akákoľvek budúca zmena kľúča.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície začínajú namiesto toho na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú zavádzač (malý program, ktorý spúšťa Omarchy) a jadro podpísané, takže pri štarte sa nemôže načítať nič pozmenené. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine počítačov Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným jadrom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované notebooky Snapdragon). Nie je k dispozícii na počítačoch Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot. ZBook potrebuje riešenie pre spánok, ktoré je v konflikte so Secure Boot.

Najjednoduchší spôsob nastavenia je _Nastavenie > Zabezpečenie > Secure Boot_ v ponuke Omarchy (`Super + Space`), ktorá vás prevedie nastavením a po každom reštarte sa znova otvorí. Ak tam táto položka ponuky nie je, Secure Boot nie je na tejto inštalácii k dispozícii. Kroky nižšie sú to isté urobené ručne. Na doskách MSI skontrolujte aj predvoľbu firmvéru v kroku 4 časti [Zapnutie funkcie Secure Boot](#turn-on-secure-boot).

Niekoľko krokov sa vykonáva v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi nazývala BIOS. Príkaz `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky nemožno obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLocker?** Pred zmenou čohokoľvek v nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **Zapnuté TPM 2.0 a IOMMU?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, na čo môžu zariadenia dosiahnuť v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Skôr než môže Omarchy prejsť na systemd-boot kvôli Secure Boot, disk, na ktorom je vaša systémová partícia EFI, musí používať GPT. Prepnutie sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý zavádzač?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť ponuku namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, zavádzač, ktorý Secure Boot potrebuje. To vyžaduje dva reštarty a nemožno to vrátiť späť. Presun odstráni vaše staršie snímky a Windows môže vypadnúť z ponuky zavádzania, takže sa pred začatím uistite, že vlastná ponuka zavádzania vášho počítača dokáže spustiť Windows.

### Zapnutie funkcie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Secure Boot systému Omarchy a ponechali si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zastaviť zavádzanie iného operačného systému. V opačnom prípade reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zaregistrujte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na modeli Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Enabled** pred zavedením Omarchy. Pri prvom spustení bezprostredne po vykonaní **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zaregistrované kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále ukazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zaregistrujte ešte raz a potom v UEFI povoľte **Secure Boot**. Na ostatných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto Secure Boot zapne sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

   Na doskách MSI, ak majú vaše nastavenia UEFI možnosť **Secure Boot Preset**, uistite sa, že je nastavená na **Maximum Security**, aj keď sa Secure Boot zapol automaticky. Urobte to pred obnovením BitLocker, ak ste ho pozastavili. Predvoľba **Hardware/OS Compatibility** môže povoliť komponenty zavádzania, ktoré neprejdú kontrolami podpisu.

5. Skontrolujte, že to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy v ponukách sa medzi modelmi líšia, takže ak ju nemôžete nájsť, pozrite si príručku k vášmu počítaču.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Na modeloch s ponukou _Security_ InsydeH2O (napríklad XPS 13 DX13260) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ povoľte **Custom Mode** a nastavte **Delete all Keys** na **YES**; prijmite akýkoľvek potvrdzovací kód zobrazený pri reštarte. Pozrite si [Riešenie problémov](#troubleshooting). Ak potom obrazovka na počítači s grafickou kartou zostane pri štarte čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch možnosť **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku systému Windows a keď sa nastavenie zavádzania zmení, môže požadovať svoj obnovovací kľúč. Takže ak používate aj Windows s BitLocker, pozastavte ho, kým nastavujete Secure Boot. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na to musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny obnovovací kľúč niekde inde než na tomto počítači. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení BitLocker znova zapnúť, spustite Windows z vlastnej ponuky zavádzania vášho počítača a spustite toto v termináli správcu.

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

4. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balík `-dkms`, ktorý menuje, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, napríklad `linux-omarchy-nvidia-open` namiesto `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bolo vaším jediným jadrom a nebolo zadržiavané pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, zvoľte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba kľúča `immutable` počas registrácie | Váš firmvér mohol vymazať len jeden kľúč. Ak nastavujete s novými kľúčmi, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| Nastavenie vás stále žiada o vymazanie kľúčov, alebo UEFI ponúka len **Audit Mode** | Na postihnutom firmvéri Dell vymažte všetky kľúče Secure Boot a v UEFI vyberte **Audit Mode**. Na firmvéri InsydeH2O modelu XPS 13 DX13260 (karta _Security_) nastavte **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potom v časti _Expert Key Management_ nastavte **Custom Mode** na **Enabled** a **Delete all Keys** na **YES** a prijmite potvrdzovací kód zobrazený pri reštarte. Vynucovanie Secure Boot zostáva vypnuté, kým je firmvér v režime Audit Mode. Spustite Omarchy a otvorte _Nastavenie > Zabezpečenie > Secure Boot_. Vyberte **Re-enroll Secure Boot keys**, ak sa ponúka, potom potvrďte **Enable Secure Boot now?** a postupujte podľa pokynov sprievodcu na reštart. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal zavádzacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba menuje jadro, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak menuje zavádzač, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnovenie snímky odmietne bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
