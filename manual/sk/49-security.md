# Zabezpečenie

Omarchy berie zabezpečenie mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _Real Work_ v _Real World_, kde strata laptopu nemôže viesť k bezpečnostnej núdzovej situácii. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne Omarchy ISO šifruje váš systém aj súbory.** Používa LUKS, štandardné šifrovanie diskov v Linuxe. Vaše heslo k disku chráni vaše súbory, ak sa počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca komunikácia je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Opravy zabezpečenia prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si, [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Prihlásenie odtlačkom prsta a FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri spustení, druhé slúži na prihlásenie a `sudo`. Inštalácia ich nastaví rovnako a _Update > Password_ v menu Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Najprv si vypýta aktuálne heslo k disku, potom nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Vypýta si heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví podľa neho vaše prihlasovacie heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás AI agent vykonáva dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa opýta, na ako dlho chcete povoliť prístup: **15 minút**, **1 Hour**, **1 Day** alebo **Permanently**. Kým je prístup aktívny, vedľa ostatných indikátorov v hornom paneli sa zobrazuje červená výstražná ikona. Kliknite na ňu alebo znova spustite príkaz a prístup vypnete. Vlastný počet minút (od 1 do 1440) môžete zadať aj príkazom `omarchy security passwordless sudo 30`, prípadne použite `omarchy security passwordless sudo permanent`.

Časovaný prístup vyprší automaticky, vrátane okamžite po obnovení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup prežije reštarty a zostáva zapnutý, kým ho nevypnete.

Aktualizácia Omarchy môže časovaný prístup ukončiť predčasne. A ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, než to skúsite znova: chyba neznamená, že prístup bez hesla je vypnutý.

Pri tomto majte otvorené oči: kým je to zapnuté, čokoľvek bežiace pod vaším používateľom môže bez opýtania robiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo k disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží do bootovacieho obrazu kľúč, ktorý odomyká disk, takže počítač nabootuje rovno na vašu pracovnú plochu, a to pre **Next boot**, **Next 3 boots** alebo **Always**. Aj prebudenie zo spánku prestane pýtať vaše heslo. Spustite to znova, ak to chcete vypnúť, čím sa kľúč z disku odstráni.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto ho vezme: kľúč cestuje spolu s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Bezdotykové inštalácie takýchto počítačov nájdete v časti [unattended installs](06-unattended-installs.md).)

## SSH agent

Ak má váš SSH kľúč prístupovú frázu, pýta si ju zakaždým, keď použijete `ssh` alebo `git push`. SSH agent pre vás drží odomknutý kľúč, takže prístupovú frázu zadáte len raz. Omarchy ho hneď po inštalácii nespúšťa, ale zapnúť ho je otázkou jedného kroku:

1. V menu Omarchy vyberte _Setup > Security > SSH Agent_.
2. Odhláste sa a znova prihláste, aby o ňom vedela každá aplikácia.

Pri prvom použití kľúča s prístupovou frázou si ju vypýta dialógové okno, s možnosťou zapamätať si ju vo vašej kľúčenke, aby sa vás už nepýtalo znova.

Ak ho chcete vypnúť, vyberte _Remove > Services > SSH Agent_ a odhláste sa a znova prihláste.

Ak pre svoje SSH kľúče používate 1Password, toto nepotrebujete. 1Password má vlastného agenta.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu komunikáciu, s niekoľkými výnimkami:

| Povolené dnu | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom. Zároveň tam oznamuje názov vášho počítača. |
| Ping, DHCP a UPnP discovery | Štandardné povolenia UFW vrátane získania adresy od vášho routera |
| DNS dotazy z Docker kontajnerov | Prijímané len na adrese Docker bridge (172.17.0.1), vlastnom resolveri počítača, z rozsahov privátnych adries, ktoré Docker dáva svojim kontajnerom |

Ešte dve veci sú uzamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSHD_, čo autorizuje váš SSH kľúč, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti brute force).
- **Docker nemôže omylom otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené.

## Odkiaľ pochádza váš softvér

Omarchy sa predvolene spolieha len na balíčky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a na vlastný Omarchy Package Repository. Softvér môžete inštalovať z AUR, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO obrazy, balíčky Omarchy, mirror Arch) je hostovaná na CDN Cloudflare, za jej ochranou proti DDoS, ktorá ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovávať. V menu Omarchy spustite _Remove > Factory Reset_, na potvrdenie napíšte `reset`, ak sa vás opýta, zadajte heslo šifrovania disku a reštartujte.

Vymaže to každý používateľský účet a všetko v `/home`, zahodí všetky balíčky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže identitu počítača: sieťové pripojenia, host kľúče a všetko. Namiesto toho sa spustí sprievodca nastavením z prvého spustenia, pripravený, aby nový vlastník zadal svoje meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Tri veci, ktoré treba vedieť vopred:

- Funguje to obnovením základného [snapshotu](48-system-snapshots.md), ktorý inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z Omarchy ISO.
- Factory reset nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo tam bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite procedúru bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, pred resetom ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému bootloaderu, takže jeho ďalší vlastník nastavuje Secure Boot od začiatku.

## Podpisové kľúče

Každé Omarchy ISO a balíček je podpísané, takže si môžete overiť, že to, čo ste stiahli, je to, čo Omarchy zverejnilo. Verejný kľúč pre všetky podpisy ISO a balíčky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balíček `omarchy/omarchy-keyring` a práve cez neho sa k vášmu počítaču dostane akákoľvek budúca zmena kľúča.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO obrazy čínskej edície začínajú namiesto toho `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a kernel podpísané, takže sa pri spustení nemôže načítať nič, s čím bolo manipulované. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine PC s Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným kernelom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované laptopy Snapdragon). Nie je dostupný na počítačoch Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot. ZBook potrebuje workaround pre spánok, ktorý je v konflikte so Secure Boot.

Najjednoduchší spôsob nastavenia je _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie všetkým uvedeným nižšie a po každom reštarte sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot nie je na tejto inštalácii dostupný. Kroky nižšie sú to isté urobené ručne.

Niekoľko krokov sa odohráva v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, čoho sa vzdáte:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snapshoty sa nedajú obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLocker?** Pred zmenou čohokoľvek v nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, kam môžu zariadenia siahať v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Nastavenia UEFI vám to musia umožniť. Niektoré laptopy, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Stále na Limine s diskom MBR?** Skôr než Omarchy môže prejsť na systemd-boot kvôli Secure Boot, disk, na ktorom je vaša systémová partícia EFI, musí používať GPT. Prepnutie sa zastaví pred vykonaním zmien, ak nájde MBR (`dos`).
- **Ktorý bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. To vyžaduje dva reštarty a nedá sa to vrátiť späť. Presun vymaže vaše staršie snapshoty a Windows môže vypadnúť z bootovacieho menu, takže sa pred začatím uistite, že vlastné bootovacie menu vášho počítača dokáže spustiť Windows.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali si jeho kľúče, alebo svoje kľúče spravujete pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť spusteniu iného operačného systému. V opačnom prípade reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapíšte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a pred spustením Omarchy nastavte **Secure Boot** na **Enabled**. Pri prvom spustení bezprostredne po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zapísané kľúče (aj keď vstúpite priamo do UEFI); ak UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zapíšte kľúče ešte raz a potom v UEFI zapnite **Secure Boot**. Na iných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto Secure Boot zapne sama. Ak ten váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

5. Skontrolujte, či to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy v menu sa medzi modelmi líšia, takže ak to neviete nájsť, pozrite si manuál k svojmu počítaču.

| Značka | Kde to nájdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Custom Mode nechajte zapnutý. Ak obrazovka potom pri spustení na desktope s grafickou kartou zostane čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom pri reštarte potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** nechajte zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku vo Windows a keď sa zmení nastavenie spúšťania, môže vyžadovať svoj kľúč na obnovenie. Ak teda používate aj Windows s BitLocker, počas nastavovania Secure Boot ho pozastavte. (Pozastavenie tu stačí. Inštalácia Omarchy vedľa Windows je iná: na tú musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny kľúč na obnovenie niekde inde než na tomto počítači. Potom, pred zmenou akýchkoľvek nastavení UEFI, otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď budete pripravení BitLocker znova zapnúť, spustite Windows z vlastného bootovacieho menu vášho počítača a spustite toto v termináli správcu.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s BitLocker, najprv ho [pozastavte](#windows-and-bitlocker).
2. Reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, nabootujte do Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balíček `-dkms`, ktorý uvádza, a jeho zvyškový priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, napríklad `linux-omarchy-nvidia-open` namiesto `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače vyžadujú, aby `linux-omarchy` bol vaším jediným kernelom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | V nastaveniach UEFI zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM). Ak existuje nastavenie PCR bank, vyberte **SHA-256**. |
| IOMMU nie je dostupné | V nastaveniach UEFI zapnite **Intel VT-d** alebo **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas zápisu | Váš firmvér mohol vymazať len jeden kľúč. Ak nastavujete s novými kľúčmi, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| `SecureBoot=0` po reštarte | V nastaveniach UEFI zapnite **Secure Boot**. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal bootovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a pre každú cestu uvedenú v riadku `sbctl tracking` použite `sudo sbctl remove-file <path>`. Ak chyba uvádza kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak uvádza loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Factory reset alebo obnovenie snapshotu sa odmietne spustiť | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
