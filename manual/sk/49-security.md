# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_, kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné linuxové šifrovanie disku. Vaše heslo k disku chráni vaše súbory, ak sa počítač stratí alebo vám ho ukradnú. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca komunikácia je blokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je k dispozícii hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač pýta, ako počítač odovzdať ďalej a Secure Boot. Prihlasovanie odtlačkom prsta a pomocou FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri štarte, druhé slúži na prihlásenie a `sudo`. Nastavenie ich nastaví na rovnakú hodnotu a _Update > Password_ v ponuke Omarchy (`Super + Space`) mení obe naraz, takže zostanú rovnaké. Najprv si vypýta aktuálne heslo k disku, potom nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Vypýta si heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví vaše prihlasovacie heslo naň.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás AI agent robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa pýta, na ako dlho chcete povoliť prístup: **15 minutes**, **1 Hour**, **1 Day** alebo **Permanently**. Kým je prístup aktívny, vedľa ostatných indikátorov v hornom paneli sa zobrazuje červená výstražná ikona. Kliknite na ňu alebo znova spustite príkaz a prístup vypnete. Pomocou `omarchy sudo passwordless 30` môžete zadať aj vlastný počet minút (od 1 do 1440) alebo použiť `omarchy sudo passwordless permanent`.

Časovo obmedzený prístup vyprší automaticky, a to aj ihneď po prebudení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup prežije reštarty a zostáva zapnutý, kým ho nevypnete.

Aktualizácia Omarchy môže časovo obmedzený prístup ukončiť predčasne. A ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, ako to skúsite znova: chyba neznamená, že prístup bez hesla je vypnutý.

Pri tomto majte oči otvorené: kým je zapnutý, čokoľvek spustené pod vaším používateľom môže bez opýtania robiť čokoľvek ako root. To je celý jeho zmysel a zároveň celé jeho riziko.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo k disku: vzdialený počítač, domáci server alebo taký, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží do zavádzacieho obrazu kľúč, ktorý odomyká disk, takže počítač naštartuje rovno na vašu pracovnú plochu, a to pre **Next boot**, **Next 3 boots** alebo **Always**. Prebúdzanie zo spánku prestane pýtať vaše heslo tiež. Spustite ho znova a vypnete ho, čím sa kľúč odstráni z disku.

Kým je zapnuté, šifrovanie už počítač nechráni pred niekým, kto sa ho zmocní: kľúč cestuje spolu s ním. Zapínajte ho len na tak dlho, ako ho potrebujete. (Bezdotykové inštalácie takýchto počítačov nájdete v časti [inštalácie bez dozoru](06-unattended-installs.md).)

## SSH agent

Ak má váš SSH kľúč prístupovú frázu, pýta si ju zakaždým, keď použijete `ssh` alebo `git push`. SSH agent za vás drží odomknutý kľúč, takže prístupovú frázu zadáte raz. Omarchy žiadneho hneď po inštalácii nespúšťa, ale zapnutie je otázkou jedného kroku:

1. V ponuke Omarchy vyberte _Setup > Security > SSH Agent_.
2. Odhláste sa a znova prihláste, aby sa o ňom dozvedela každá aplikácia.

Pri prvom použití kľúča s prístupovou frázou si ju vypýta dialógové okno s možnosťou zapamätať si ju vo vašej kľúčenke, aby sa vás už nepýtalo znova.

Ak ho chcete vypnúť, vyberte _Remove > Services > SSH Agent_ a odhláste sa a znova prihláste.

Ak pre svoje SSH kľúče používate 1Password, toto nepotrebujete. 1Password má vlastného agenta.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu komunikáciu, s niekoľkými výnimkami:

| Povolené dovnútra | Dôvod |
| --- | --- |
| Port 53317 | Zdieľanie súborov cez [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti, aby sa navzájom našli. Zároveň tam oznamuje názov vášho počítača. |
| Ping, DHCP a vyhľadávanie UPnP | Štandardné povolenia UFW vrátane získania adresy z vášho routera |
| DNS dotazy z kontajnerov Docker | Prijímané len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom |

Ďalšie dve veci sú zamknuté, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSHD_, čo autorizuje váš SSH kľúč, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou).
- **Docker nemôže náhodou otvoriť porty do sveta.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené von.

## Odkiaľ pochádza váš softvér

Omarchy sa predvolene spolieha len na balíky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a z vlastného Omarchy Package Repository. Softvér môžete inštalovať z AUR, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra Omarchy (ISO, balíky Omarchy, mirror Arch) je hostovaná na CDN Cloudflare za jej ochranou proti DDoS, vďaka čomu zostáva dostupná. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v ponuke Omarchy, na potvrdenie napíšte `reset`, ak sa vás spýta, zadajte heslo šifrovania disku a reštartujte.

Tým sa vymažú všetky používateľské účty a všetko v `/home`, zahodia sa všetky balíky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže sa identita počítača: sieťové pripojenia, hostiteľské kľúče a všetko. Po reštarte sa spustí sprievodca nastavením z prvého spustenia, pripravený na to, aby nový majiteľ zadal svoje meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Najprv tri veci, ktoré treba vedieť:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je k dispozícii len na počítačoch nainštalovaných z ISO Omarchy.
- Obnovenie do výrobných nastavení nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného zašifrovania toho, čo na ňom bolo. Ak boli údaje citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, pred obnovením ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému zavádzaču, takže jeho ďalší majiteľ si Secure Boot nastaví od začiatku.

## Podpisové kľúče

Každé ISO a balík Omarchy je podpísané, takže si môžete overiť, že to, čo ste si stiahli, je to, čo Omarchy zverejnilo. Verejný kľúč pre všetky podpisy ISO a balíky z repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balík `omarchy/omarchy-keyring` a práve cez neho sa k vášmu počítaču dostane akákoľvek budúca zmena kľúča.

Podpis ktorejkoľvek verzie ISO nájdete pridaním `.sig` k jej URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO čínskej edície začínajú namiesto toho na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že počítač pred spustením skontroluje, či sú zavádzač (malý program, ktorý spúšťa Omarchy) a kernel podpísané, takže pri štarte sa nemôže načítať nič, s čím bolo manipulované. Na každodenné používanie ho nepotrebujete, ale niektoré hry áno, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine počítačov Intel a AMD a na počítačoch UEFI ARM64 s TPM 2.0, ARM SMMU a podpísaným kernelom ARM64 (`linux-omarchy-efi-signed`, napríklad podporované notebooky Snapdragon). Nie je k dispozícii na počítačoch Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na počítačoch ARM bez TPM 2.0 alebo správy kľúčov UEFI Secure Boot. ZBook potrebuje obchádzku pre režim spánku, ktorá je v konflikte so Secure Boot.

Najjednoduchšie sa nastavuje cez _Setup > Security > Secure Boot_ v ponuke Omarchy (`Super + Space`), ktorá vás prevedie všetkým uvedeným nižšie a po každom reštarte sa znova otvorí. Ak tam táto položka ponuky nie je, Secure Boot nie je v tejto inštalácii k dispozícii. Kroky uvedené nižšie sú to isté, urobené ručne.

Niekoľko krokov prebieha v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. Príkaz `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr ako začnete

Vedzte, čoho sa vzdávate:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky sa nedajú obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s BitLocker?** Pred zmenou čohokoľvek v nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte všetko aktuálne?** Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- **Sú TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, kam môžu zariadenia v pamäti pristupovať (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- **Ktorý zavádzač?** Spustite `omarchy boot backend`. Ak vypíše `limine`, musíte použiť ponuku namiesto krokov uvedených nižšie, pretože najprv presunie váš počítač na systemd-boot, zavádzač, ktorý Secure Boot potrebuje. Trvá to dva reštarty a nedá sa to vrátiť späť. Presun vymaže vaše staršie snímky a Windows môže zmiznúť z ponuky zavádzania, takže skôr, ako začnete, overte, že vlastná ponuka zavádzania vášho počítača dokáže spustiť Windows.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nič nevypíše, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a kontrolu spustite znova.

2. Ak ste už Omarchy Secure Boot nastavili a ponechali si jeho kľúče alebo spravujete kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, tu zastavte a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže znemožniť spustenie iného operačného systému. V opačnom prípade reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je zobrazené v tabuľke nižšie, potom uložte nastavenia a ukončite.

3. Späť v Omarchy zapíšte kľúče Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 reštartujte priamo do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a pred spustením Omarchy nastavte **Secure Boot** na **Enabled**. Pri prvom spustení ihneď po **Clear All Secure Boot Keys** môže firmvér HP raz vymazať novo zapísané kľúče (aj pri priamom vstupe do UEFI); ak UEFI stále zobrazuje **Platform Key: Not Enrolled**, ukončite bez uloženia, zapíšte ich ešte raz a potom v UEFI povoľte **Secure Boot**. Na ostatných modeloch reštartujte normálne.

4. Väčšina počítačov po tomto kroku zapne Secure Boot sama. Ak ten váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

5. Skontrolujte, či funguje. Každý riadok by mal uvádzať `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy položiek ponuky sa medzi modelmi líšia, takže ak ju neviete nájsť, pozrite si príručku k vášmu počítaču.

| Značka | Kde to nájdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Custom Mode nechajte zapnutý. Ak potom na stolnom počítači s grafickou kartou zostane obrazovka pri spustení čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (alebo _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** nechajte zapnutý. |

### Windows a BitLocker

BitLocker je šifrovanie disku vo Windows a pri zmene nastavení zavádzania môže vyžadovať svoj kľúč na obnovenie. Ak teda používate aj Windows s BitLocker, počas nastavovania Secure Boot ho pozastavte. (Pozastavenie tu stačí. Inštalácia Omarchy popri Windows je iná: na tú musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si uložte svoj 48-miestny kľúč na obnovenie niekam inam než do tohto počítača. Potom pred zmenou akýchkoľvek nastavení UEFI otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď budete pripravení BitLocker znova zapnúť, spustite Windows z vlastnej ponuky zavádzania vášho počítača a v termináli správcu spustite toto.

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

4. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balík `-dkms`, ktorý uvádza, a jeho zvyšný priečinok v `/var/lib/dkms` alebo ho nahraďte podpísanou verziou od Omarchy, napríklad `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bol vaším jediným kernelom a aby nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba kľúča `immutable` počas zapisovania | Váš firmvér možno vymazal len jeden kľúč. Ak nastavujete nové kľúče, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal zavádzacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a pre každú cestu uvedenú v riadku `sbctl tracking` použite `sudo sbctl remove-file <path>`. Ak chyba uvádza kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak uvádza zavádzač, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Na súbory Omarchy nepoužívajte `sbctl sign`. |
| Obnovenie do výrobných nastavení alebo obnovenie snímky sa odmietne spustiť | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
