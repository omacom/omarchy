# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _Real Work_ v _Real World_, kde strata notebooku nemôže viesť k bezpečnostnej havárii. Hneď po inštalácii, bez toho, aby ste museli čokoľvek nastavovať:

- **Aktuálne ISO systému Omarchy šifruje váš systém a súbory.** Používa LUKS, štandardné linuxové šifrovanie disku. Ak sa váš počítač stratí alebo vám ho ukradnú, heslo k disku chráni vaše súbory. Staršie inštalácie mohli byť nastavené bez šifrovania.
- **Firewall je zapnutý.** Všetka prichádzajúca prevádzka je zablokovaná okrem toho mála, ktoré domáca sieť potrebuje. Pozrite si [firewall](#the-firewall).
- **Bezpečnostné opravy prichádzajú rýchlo.** Arch, distribúcia, na ktorej je Omarchy postavený, je rolling distribúcia, takže oprava akejkoľvek zraniteľnosti je dostupná hneď, ako je zabalená. Spustite `omarchy update` a máte ju.
- **Váš softvér pochádza z krátkeho zoznamu zdrojov.** Pozrite si [odkiaľ pochádza váš softvér](#where-your-software-comes-from).

Zvyšok tejto kapitoly je o tom, čo môžete zmeniť: vaše heslá, kedy si ich počítač vyžiada, ako odovzdať počítač ďalej a Secure Boot. Prihlásenie odtlačkom prsta a pomocou FIDO2 nájdete v časti [hardvérová autentifikácia](38-hardware-authentication.md).

## Zmena vašich hesiel

Šifrovaná inštalácia má dve heslá: jedno odomyká disk pri spustení, druhé slúži na prihlásenie a `sudo`. Inštalácia ich nastaví ako rovnaké a _Update > Password_ v menu Omarchy (`Super + Space`) mení obe naraz, takže rovnaké aj zostanú. Vyžiada si aktuálne heslo k disku, potom to nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo.

- Na počítači bez šifrovania disku zmení len vaše prihlasovacie heslo.
- Ak sa zmena preruší, spustite _Update > Password_ znova. Vyžiada si heslo, ktoré teraz disk odomyká, dokončí zmenu a nastaví podľa neho vaše prihlasovacie heslo.
- Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy drive password`.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás AI agent robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa opýta, na ako dlho chcete prístup povoliť: **15 minút**, **1 hodina**, **1 deň** alebo **natrvalo**. Kým je prístup aktívny, vedľa ostatných indikátorov v hornom paneli sa zobrazuje červená výstražná ikona. Kliknite na ňu alebo znova spustite tento príkaz a prístup vypnete. Pomocou `omarchy sudo passwordless 30` môžete zadať aj vlastný počet minút (od 1 do 1440) alebo použiť `omarchy sudo passwordless permanent`.

Časovaný prístup vyprší automaticky, a to aj okamžite po prebudení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup prežije reštarty a zostáva zapnutý, kým ho nevypnete.

Aktualizácia systému Omarchy môže časovaný prístup ukončiť predčasne. A ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, než to skúsite znova: chyba neznamená, že prístup bez hesla je vypnutý.

Pri tomto majte otvorené oči: kým je to zapnuté, čokoľvek bežiace pod vaším používateľom môže bez opýtania robiť čokoľvek ako root. To je celý zmysel, a zároveň aj celé riziko.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadal heslo k disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží do zavádzacieho obrazu kľúč, ktorý odomyká disk, takže sa počítač spustí priamo na vašu pracovnú plochu, a to pre **nasledujúce spustenie**, **nasledujúce 3 spustenia** alebo **vždy**. Prebúdzanie zo spánku tiež prestane pýtať vaše heslo. Spustite to znova a vypnete to, čím sa kľúč z disku odstráni.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto sa ho zmocní: kľúč cestuje spolu s ním. Zapínajte to len na tak dlho, ako to potrebujete. (Bezdotykové inštalácie takýchto počítačov nájdete v časti [inštalácie bez dozoru](06-unattended-installs.md).)

## SSH agent

Ak má váš kľúč SSH prístupovú frázu, pýta si ju od vás zakaždým, keď použijete `ssh` alebo `git push`. SSH agent za vás drží odomknutý kľúč, takže prístupovú frázu zadáte raz. Omarchy ho hneď po inštalácii nespúšťa, ale zapnúť ho je otázkou jedného kroku:

1. V menu Omarchy vyberte _Setup > Security > SSH Agent_.
2. Odhláste sa a znova sa prihláste, aby o ňom vedela každá aplikácia.

Pri prvom použití kľúča s prístupovou frázou si ju vyžiada dialógové okno s možnosťou zapamätať si ju vo vašej kľúčenke, aby sa vás na ňu už nepýtalo.

Ak ho chcete vypnúť, vyberte _Remove > Services > SSH Agent_ a odhláste sa a znova sa prihláste.

Ak pre svoje kľúče SSH používate 1Password, toto nepotrebujete. 1Password má vlastného agenta.

## Firewall

Firewall je predvolene zapnutý a blokuje všetku prichádzajúcu prevádzku, s niekoľkými výnimkami:

| Povolené dnu | Prečo |
| --- | --- |
| Port 53317 | Zdieľanie súborov cez [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Umožňuje tlačiarňam a iným zariadeniam vo vašej sieti, aby sa navzájom našli. Takisto tam oznamuje názov vášho počítača. |
| Ping, DHCP a vyhľadávanie UPnP | Štandardné povolenia UFW vrátane získania adresy od vášho routera |
| DNS dotazy z kontajnerov Docker | Prijímané len na adrese mosta Docker (172.17.0.1), vlastnom resolveri počítača, z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom |

Uzamknuté sú ešte dve ďalšie veci, pri ktorých by ste možno čakali, že budú otvorené:

- **SSH je vypnuté**, kým ho nezapnete cez _Setup > Security > SSHD_, čo autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou).
- **Docker nemôže náhodou otvoriť porty svetu.** Omarchy používa nastavenie [ufw-docker](https://github.com/chaifeng/ufw-docker), aby vaše kontajnery neboli vystavené von.

## Odkiaľ pochádza váš softvér

Omarchy sa predvolene spolieha len na balíky z vlastných repozitárov Archu core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a z vlastného repozitára Omarchy Package Repository. Softvér z AUR si nainštalovať môžete, ale základná inštalácia to nerobí. Len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.

Distribučná infraštruktúra systému Omarchy (ISO obrazy, balíky Omarchy, mirror Archu) je hostovaná na CDN služby Cloudflare, za jej ochranou proti DDoS, ktorá ju udržiava dostupnú. Všetko je podpísané, pozrite si [podpisové kľúče](#signing-keys).

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. V menu Omarchy spustite _Remove > Factory Reset_, na potvrdenie napíšte `reset`, ak sa vás opýta, zadajte heslo šifrovania disku a reštartujte.

Tým sa vymažú všetky používateľské účty a všetko v `/home`, zahodia sa všetky balíky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže sa identita počítača: sieťové pripojenia, host kľúče a všetko ostatné. Po spustení sa objaví sprievodca nastavením z prvého spustenia, pripravený na to, aby nový vlastník zadal svoje vlastné meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Najprv tri veci, ktoré treba vedieť:

- Funguje to obnovením základnej [snímky](48-system-snapshots.md), ktorú inštalátor vytvorí, takže je to dostupné len na počítačoch nainštalovaných z ISO systému Omarchy.
- Obnovenie do továrenského nastavenia nie je bezpečné vymazanie. Na nešifrovanom disku vymaže vaše súbory a na šifrovanom zmení heslo bez opätovného šifrovania toho, čo na ňom bolo. Ak boli dáta citlivé, pred preinštalovaním a odovzdaním počítača použite postup bezpečného vymazania od výrobcu disku.
- Ak ste zapli Secure Boot, pred resetom ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému bootloaderu, takže si jeho ďalší vlastník nastaví Secure Boot od začiatku.

## Podpisové kľúče

Každé ISO a každý balík systému Omarchy je podpísaný, takže si môžete overiť, že to, čo ste si stiahli, je to, čo Omarchy zverejnil. Verejný kľúč pre všetky podpisy ISO a balíky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overte na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Obsahuje ho aj balík `omarchy/omarchy-keyring` a práve cez neho sa k vášmu počítaču dostane každá budúca zmena kľúča.

Podpis ktorejkoľvek vydanej verzie ISO nájdete pridaním `.sig` k jej URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO obrazy čínskej edície namiesto toho začínajú na `omarchy-cn`, napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot zabezpečuje, že váš počítač pred spustením skontroluje, či sú bootloader (malý program, ktorý spúšťa Omarchy) a kernel podpísané, takže sa pri spustení nemôže načítať nič, s čím bolo manipulované. Na každodenné používanie ho nepotrebujete, ale niektoré hry ho potrebujú, napríklad [Fortnite](23-gaming.md#fortnite).

Funguje na väčšine PC s procesormi Intel a AMD. Nie je dostupný na počítačoch ARM (notebooky RTX Spark, DGX Spark, notebooky Snapdragon, Raspberry Pi), na Macoch, Steam Decku ani na HP ZBook Ultra G3a 16. ZBook potrebuje workaround pre spánok, ktorý je v konflikte so Secure Boot.

Najľahšie sa nastavuje cez _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`), ktoré vás prevedie všetkým uvedeným nižšie a po každom reštarte sa znova otvorí. Ak tam táto položka menu nie je, Secure Boot nie je na tejto inštalácii dostupný. Nižšie uvedené kroky sú to isté urobené ručne.

Niekoľko krokov prebieha v nastaveniach UEFI, na obrazovke nastavenia firmvéru, ktorá sa kedysi volala BIOS. `systemctl reboot --firmware-setup` reštartuje priamo do nej.

### Skôr než začnete

Vedzte, o čo prídete:

- Hibernácia nefunguje, kým je Secure Boot zapnutý.
- Niektoré staršie snímky sa nedajú obnoviť.

Potom skontrolujte každú z týchto vecí:

- **Windows s nástrojom BitLocker?** Skôr než čokoľvek zmeníte v nastaveniach UEFI, [pozastavte BitLocker](#windows-and-bitlocker).
- **Máte aktuálny systém?** Spustite `omarchy update` a ak vás o to požiada, reštartujte.
- **Sú TPM 2.0 a IOMMU zapnuté?** V nastaveniach UEFI zapnite **TPM 2.0**, bezpečnostný čip vo vašom počítači (často nazývaný Intel PTT alebo AMD fTPM), a **IOMMU**, ktoré ohradzuje, kam môžu zariadenia siahať v pamäti (Intel VT-d alebo AMD-Vi).
- **Môžete vymazať kľúče Secure Boot?** Vaše nastavenia UEFI vám to musia umožniť. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ používať nemôžu.
- **Aký bootloader?** Spustite `omarchy boot backend`. Ak povie `limine`, musíte použiť menu namiesto krokov nižšie, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. To si vyžaduje dva reštarty a nedá sa to vrátiť späť. Tento presun vymaže vaše staršie snímky a Windows môže vypadnúť zo zavádzacieho menu, takže sa pred začatím uistite, že vlastné zavádzacie menu vášho počítača dokáže Windows spustiť.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a kontrolu spustite znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali ste si jeho kľúče, alebo svoje kľúče spravujete pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, tu zastavte a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť spusteniu iného operačného systému. V opačnom prípade sa pomocou `systemctl reboot --firmware-setup` reštartujte do nastavení UEFI, vymažte všetky kľúče Secure Boot tak, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapnite Secure Boot a reštartujte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Väčšina počítačov po tomto kroku zapne Secure Boot sama. Ak ten váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**.

5. Skontrolujte, či to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy v menu sa medzi modelmi líšia, takže ak to neviete nájsť, pozrite si príručku k vášmu počítaču.

| Značka | Kde to nájdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Custom Mode nechajte zapnutý. Ak potom na stolnom počítači s grafickou kartou zostane pri spustení čierna obrazovka, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Ak ponúkne **Reset without saving**, odpovedzte nie. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, potom pri reštarte potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** nechajte zapnuté. |

### Windows a BitLocker

BitLocker je šifrovanie disku vo Windowse a keď sa zmení nastavenie spúšťania, môže vyžadovať svoj obnovovací kľúč. Takže ak používate aj Windows s nástrojom BitLocker, počas nastavovania Secure Boot ho pozastavte. (Tu stačí pozastavenie. Inštalácia Omarchy vedľa Windowsu je iná: na tú musí byť BitLocker [úplne vypnutý](04-dual-boot-install.md#bitlocker).)

Najprv si svoj 48-miestny obnovovací kľúč uložte niekam inam než do tohto počítača. Potom, skôr než zmeníte akékoľvek nastavenia UEFI, otvorte vo Windowse terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď budete pripravení BitLocker znova zapnúť, spustite Windows z vlastného zavádzacieho menu vášho počítača a toto spustite v termináli správcu.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s nástrojom BitLocker, najprv ho [pozastavte](#windows-and-bitlocker).
2. Pomocou `systemctl reboot --firmware-setup` sa reštartujte do nastavení UEFI a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Moduly DKMS sú ovládače, ktoré si váš počítač zostavil sám, a Secure Boot ich nemôže načítať. Odstráňte balík `-dkms`, ktorý pomenuje, a jeho zvyšný priečinok vo `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou od Omarchy, napríklad `linux-omarchy-nvidia-open` namiesto `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bol vaším jediným kernelom a aby nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | V nastaveniach UEFI zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM). Ak je tam nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je dostupné | V nastaveniach UEFI zapnite **Intel VT-d** alebo **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy boot rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas zápisu | Váš firmvér mohol vymazať len jeden kľúč. Ak nastavujete nové kľúče, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| `SecureBoot=0` po reštarte | V nastaveniach UEFI zapnite **Secure Boot**. Na doskách ASUS nastavte aj **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal zavádzacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a pre každú cestu uvedenú v riadku `sbctl tracking` použite `sudo sbctl remove-file <path>`. Ak chyba pomenuje kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak pomenuje loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy boot rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenského nastavenia alebo obnovenie snímky odmieta bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |
