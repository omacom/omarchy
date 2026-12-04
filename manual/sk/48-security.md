# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_. Kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Takže tu je, čo robíme:

1. *Šifrovanie celého disku je vždy zapnuté*: Toto je najdôležitejší krok k zabezpečeniu fyzickej ochrany vašich údajov. Ak sa váš počítač stratí alebo vám ho ukradnú, údaje sú úplne zašifrované pomocou štandardného LUKS (Linux Unified Key Setup).
2. *Firewall je predvolene zapnutý*: Všetka prichádzajúca prevádzka je predvolene blokovaná, s niekoľkými výnimkami: port 53317 pre [LocalSend](https://localsend.org/); dotazy DNS na vlastný resolver počítača na adrese Docker bridge (172.17.0.1), prijímané zo súkromných rozsahov adries, ktoré Docker prideľuje svojim kontajnerom; a multicast DNS (port 5353), ktorý umožňuje tlačiarňam a iným zariadeniam vo vašej sieti, aby sa navzájom našli, a zároveň tam ohlasuje názov vášho počítača. Okrem nich si firewall zachováva štandardné povolenia UFW pre ping, získanie adresy z vášho routera (DHCP) a zisťovanie UPnP. Dokonca aj ssh je vypnuté, kým ho nezapnete cez _Setup > Security > SSHD_, čo autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). Dokonca uzamykame aj prístup k Dockeru pomocou nastavenia [ufw-docker](https://github.com/chaifeng/ufw-docker), aby sme zabránili náhodnému vystaveniu vašich kontajnerov svetu.
3. *Arch má vždy najnovšie aktualizácie*: Arch, základná distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia. To znamená, že každá bezpečnostná zraniteľnosť, ktorá sa objaví a opraví v ktoromkoľvek balíku, je rýchlo k dispozícii na inštaláciu pomocou `omarchy-update`. Takto máte vždy spustené najnovšie, najbezpečnejšie verzie všetkého.
4. *Omarchy spravuje vlastné balíky a mirror*: Omarchy predvolene spolieha iba na balíky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a zo svojho vlastného Omarchy Package Repository. Softvér môžete inštalovať priamo z AUR, ale základná inštalácia to nerobí — z AUR čerpá len niekoľko voliteľných inštalácií, ako sú prehliadače tretích strán.
5. *Cloudflare nás chráni pred DDoS*: Distribučná infraštruktúra Omarchy — ISO súbory, balíky Omarchy, Arch mirror — je chránená za mohutným štítom Cloudflare proti DDoS a hostovaná na ich CDN. To poskytuje vynikajúcu dostupnosť.

## Zmena hesiel

Na šifrovanej inštalácii máte dve heslá: jedno, ktoré odomyká disk pri spustení, a jedno, ktorým sa prihlasujete a používate `sudo`. Nastavenie ich nastaví rovnaké. _Update > Password_ v ponuke Omarchy zmení obe naraz, takže zostanú rovnaké: požiada o aktuálne heslo disku, potom o nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo. Bez šifrovania disku zmení iba vaše prihlasovacie heslo. Ak sa zmena preruší, spustite _Update > Password_ znova: požiada o heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví naň vaše prihlasovacie heslo. Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy-drive-password`.

## Odovzdanie počítača, ktorý ste už používali

Ak odovzdávate svoj počítač niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v ponuke Omarchy, napíšte na potvrdenie `reset`, ak vás vyzve, zadajte heslo šifrovania disku a reštartujte. To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíky a systémové zmeny, ktoré ste od inštalácie vykonali, a vymaže identitu počítača — sieťové pripojenia, kľúče hostiteľa a všetko ostatné. Po reštarte sa zobrazí sprievodca nastavením z prvého spustenia, pripravený na to, aby nový vlastník zadal svoje vlastné meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Funguje to obnovením základného snapshotu, ktorý inštalátor vytvorí, takže je k dispozícii iba na počítačoch nainštalovaných z Omarchy ISO. A na disku nainštalovanom bez šifrovania, ako to umožňovali staršie inštalátory, je reset vymazaním, a nie bezpečným prepísaním, takže ak boli údaje citlivé, namiesto toho vykonajte čistú inštaláciu. Ak ste zapli Secure Boot, pred resetom ho [vypnite](#turn-off-secure-boot). Počítač, ktorý bol kvôli Secure Boot presunutý na systemd-boot, sa vráti k pôvodnému bootloaderu, takže jeho ďalší vlastník nastaví Secure Boot od začiatku.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď za vás AI agent vykonáva dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa spýta, na ako dlho povoliť prístup: **15 minút**, **1 Hour**, **1 Day** alebo **Permanently**. Kým je prístup aktívny, vedľa ostatných indikátorov na paneli ponúk sa zobrazuje červená varovná ikona. Kliknite na ňu alebo znova spustite príkaz, aby ste prístup vypli. Môžete tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy-sudo-passwordless 30`, alebo použiť `omarchy-sudo-passwordless permanent`.

Časovaný prístup vyprší automaticky, vrátane okamžite po obnovení z režimu spánku, ktorý prekročil termín. Reštartovanie počítača ho ukončí skôr. Trvalý prístup pretrvá reštarty a zostáva zapnutý, kým ho nevypnete.

Aktualizácia alebo odstránenie balíka nastavení Omarchy ukončí každé dočasné povolenie skôr, ako sa zmení jeho podpora vypršania. Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, ako sa pokúsite povoliť ďalšie povolenie; chyba neznamená, že prístup bez hesla je neaktívny.

Majte v tom jasno: kým je to zapnuté, čokoľvek spustené pod vaším používateľom môže ako root urobiť čokoľvek bez opýtania. To je celý zmysel a zároveň celé riziko.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo disku: vzdialený počítač, domáci server alebo taký, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží kľúč, ktorý odomyká disk, do bootovacieho obrazu, takže sa počítač spustí rovno na vašu pracovnú plochu, pre **Next boot**, **Next 3 boots** alebo **Always**. Prebudenie zo spánku tiež prestane pýtať vaše heslo. Spustite to znova, aby ste to vypli, čo odstráni kľúč z disku.

Kým je to zapnuté, šifrovanie už nechráni počítač pred niekým, kto ho vezme: kľúč cestuje s ním. Zapínajte to iba na tak dlho, ako to potrebujete.

## Secure Boot

Secure Boot zabezpečí, že počítač pred spustením bootloadera a kernelu skontroluje, či sú podpísané. Niektoré hry ho potrebujú, ako napríklad [Fortnite](26-gaming.md#fortnite). Funguje na väčšine počítačov Intel a AMD. Nie je k dispozícii na počítačoch ARM (notebooky RTX Spark, DGX Spark, notebooky Snapdragon, Raspberry Pi), počítačoch Mac, Steam Decku ani HP ZBook Ultra G3a 16. ZBook potrebuje riešenie pre spánok, ktoré je v konflikte so Secure Boot.

### Skôr než začnete

- Ak používate aj Windows s BitLockerom, pred zmenou čohokoľvek v nastaveniach UEFI [pozastavte BitLocker](#windows-and-bitlocker).
- Spustite `omarchy update` a ak vás k tomu vyzve, reštartujte.
- V nastaveniach UEFI zapnite **TPM 2.0** (často nazývané Intel PTT alebo AMD fTPM) a **IOMMU** (Intel VT-d alebo AMD-Vi).
- Vaše nastavenia UEFI vám musia umožniť vymazať kľúče Secure Boot. Niektoré notebooky, ako mnohé Razer Blades, to neumožňujú a Secure Boot zatiaľ nemôžu používať.
- Najjednoduchší spôsob je _Setup > Security > Secure Boot_ v ponuke Omarchy (`Super + Space`), ktorý vás prevedie všetkým uvedeným nižšie a po každom reštarte sa znova otvorí. Ak tam táto položka ponuky nie je, Secure Boot nie je na tejto inštalácii k dispozícii.
- Najprv spustite `omarchy-boot-backend`. Ak povie `limine`, musíte použiť ponuku, pretože najprv presunie váš počítač na systemd-boot, bootloader, ktorý Secure Boot potrebuje. To vyžaduje dva reštarty a nedá sa to vrátiť späť. Tento presun vymaže vaše staršie snapshoty a Windows môže zmiznúť z bootovacej ponuky, takže skôr, ako začnete, sa uistite, že vlastná bootovacia ponuka vášho počítača dokáže spustiť Windows.
- Hibernácia nefunguje, kým je Secure Boot zapnutý, a niektoré staršie snapshoty sa nedajú obnoviť.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nič nevypíše, ste pripravení. Ak nahlási problém, opravte ho (pozrite si [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali ste si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť spusteniu iného operačného systému. Inak reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapnite Secure Boot a reštartujte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Väčšina počítačov po tomto kroku zapne Secure Boot sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**.

5. Skontrolujte, či to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy ponúk sa medzi modelmi líšia, takže ak ju nemôžete nájsť, skontrolujte príručku k počítaču.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: zapnite **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Ak potom na stolnom počítači s grafickou kartou zostane obrazovka pri spustení čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Ak ponúkne **Reset without saving**, odpovedzte nie. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, potom pri reštarte potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

Ak používate aj Windows s BitLockerom, uložte si svoj 48-miestny obnovovací kľúč niekde inde než na tomto počítači. Pred zmenou akýchkoľvek nastavení UEFI otvorte vo Windowse terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení znova zapnúť BitLocker, spustite Windows z vlastnej bootovacej ponuky počítača a spustite toto v termináli správcu.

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

4. Ak ste pozastavili BitLocker, spustite Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Secure Boot nemôže načítať ovládače, ktoré si váš počítač zostavil sám. Odstráňte balík `-dkms`, ktorý uvádza, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, ako napríklad `linux-omarchy-nvidia-open` za `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače vyžadujú, aby bol `linux-omarchy` vaším jediným kernelom a nebol zadržiavaný pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy-boot-rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas registrácie | Vaše firmware možno vymazalo iba jeden kľúč. Ak nastavujete nové kľúče, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, ako napríklad `sbctl sign`, znova podpísal bootovacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba uvádza kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak uvádza loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy-boot-rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnovenie snapshotu odmietne bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |

## Podpisové kľúče

Verejný kľúč pre všetky podpisy ISO a balík repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balík `omarchy/omarchy-keyring` ho obsahuje tiež a bude použitý na bezproblémové zavedenie prípadných aktualizácií.

Podpis pre každé vydanie ISO nájdete pridaním `.sig` k jeho URL, ako napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO súbory čínskej edície začínajú namiesto toho `omarchy-cn`, ako napríklad `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
