# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_. Kde strata notebooku nemôže viesť k bezpečnostnej núdzovej situácii. Takže tu je, čo robíme:

1. *Šifrovanie celého disku je vždy zapnuté*: Toto je najdôležitejší krok na zabezpečenie fyzickej ochrany vašich údajov. Ak sa váš počítač stratí alebo ho ukradnú, údaje sú úplne zašifrované pomocou štandardného LUKS (Linux Unified Key Setup).
2. *Firewall je predvolene povolený*: Všetka prichádzajúca prevádzka je predvolene blokovaná, s niekoľkými výnimkami: port 53317 pre [LocalSend](https://localsend.org/); dotazy DNS na vlastný prekladač počítača na adrese mosta Docker (172.17.0.1), prijímané zo súkromných rozsahov adries, ktoré Docker prideľuje svojim kontajnerom; a multicast DNS (port 5353), ktorý umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom a zároveň tam oznamuje meno vášho počítača. Okrem toho si firewall zachováva štandardné povolenia UFW pre ping, získanie adresy z vášho smerovača (DHCP) a zisťovanie UPnP. Dokonca aj ssh je vypnuté, kým ho nezapnete cez _Nastavenie > Zabezpečenie > SSHD_, čo autorizuje váš kľúč SSH, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). Dokonca aj prístup k Dockeru uzamykame pomocou nastavenia [ufw-docker](https://github.com/chaifeng/ufw-docker), aby sme zabránili náhodnému vystaveniu vašich kontajnerov svetu.
3. *Arch má vždy najnovšie aktualizácie*: Arch, základná distribúcia, na ktorej je Omarchy postavené, je priebežne aktualizovaná distribúcia. To znamená, že každá bezpečnostná zraniteľnosť, ktorá sa objaví a opraví v ktoromkoľvek balíku, je rýchlo k dispozícii na inštaláciu pomocou `omarchy-update`. Takto vždy používate najnovšie, najbezpečnejšie verzie všetkého.
4. *Omarchy spravuje vlastné balíky a zrkadlo*: Omarchy sa predvolene spolieha iba na balíky z vlastných repozitárov Archu core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a na svoj vlastný Omarchy Package Repository. Softvér môžete inštalovať priamo z AUR, ale základná inštalácia to nerobí — z AUR čerpá iba niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán.
5. *Cloudflare nás chráni pred DDoS*: Distribučná infraštruktúra Omarchy — ISO súbory, balíky Omarchy, zrkadlo Archu — je chránená za mohutným DDoS štítom Cloudflare a hostovaná na ich CDN. To poskytuje vynikajúcu dostupnosť.

## Zmena vašich hesiel

Pri šifrovanej inštalácii máte dve heslá: jedno, ktoré odomyká disk pri zavádzaní systému, a druhé, ktorým sa prihlasujete a používate `sudo`. Nastavenie ich nastaví ako rovnaké. Položka _Aktualizácia > Heslo_ v ponuke Omarchy zmení obe naraz, takže zostanú rovnaké: požiada o aktuálne heslo disku, potom o nové, zmení heslo disku a následne nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo. Bez šifrovania disku zmení iba vaše prihlasovacie heslo. Ak sa zmena preruší, znova spustite _Aktualizácia > Heslo_: požiada o heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví naň vaše prihlasovacie heslo. Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy-drive-password`.

## Odovzdanie počítača, ktorý ste už používali

Ak odovzdávate svoj počítač niekomu inému, nemusíte ho preinštalovať. Spustite _Odstrániť > Obnovenie do továrenských nastavení_ v ponuke Omarchy, zadajte `reset` na potvrdenie, v prípade výzvy zadajte heslo šifrovania disku a reštartujte počítač. Tým sa vymažú všetky používateľské kontá a všetko v `/home`, zahodia sa všetky balíky a systémové zmeny, ktoré ste vykonali od inštalácie, a vymaže sa identita počítača — sieťové pripojenia, kľúče hostiteľa a všetko ostatné. Po reštarte sa zobrazí sprievodca nastavením z prvého spustenia, pripravený na to, aby nový vlastník zadal svoje vlastné meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Funguje to obnovením základného snímku, ktorý inštalátor vytvorí, takže je k dispozícii iba na počítačoch nainštalovaných z Omarchy ISO. A na disku nainštalovanom bez šifrovania, ako to umožňovali staršie inštalátory, je obnovenie vymazaním, a nie bezpečným vymazaním, takže ak boli údaje citlivé, namiesto toho vykonajte čistú inštaláciu.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď za vás AI agent vykonáva dlhý úsek systémovej práce. Položka _Nastavenie > Zabezpečenie > Sudo bez hesla_ sa opýta, na ako dlho povoliť prístup: **15 minút**, **1 hodina**, **1 deň** alebo **natrvalo**. Kým je prístup aktívny, vedľa ostatných indikátorov na paneli ponuky sa zobrazí červená varovná ikona. Kliknite na ňu alebo znova spustite príkaz, aby ste prístup vypli. Môžete tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy-sudo-passwordless 30` alebo použiť `omarchy-sudo-passwordless permanent`.

Časovo obmedzený prístup automaticky vyprší, a to aj bezprostredne po obnovení z režimu spánku, počas ktorého uplynula lehota. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup pretrvá aj po reštartoch a zostáva povolený, kým ho nevypnete.

Aktualizácia alebo odstránenie balíka nastavení Omarchy ukončí každé dočasné udelenie prístupu predtým, než sa zmení podpora jeho vypršania. Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju pred pokusom o povolenie ďalšieho udelenia; chyba neznamená, že prístup bez hesla je neaktívny.

Pozerajte sa na to triezvo: kým je to zapnuté, čokoľvek bežiace pod vaším používateľom môže vykonať čokoľvek ako root bez toho, aby bolo požiadané o potvrdenie. To je celý zmysel, a zároveň aj celé riziko.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam bol niekto, kto zadá heslo disku: vzdialený počítač, domáci server alebo počítač, ktorý ste odovzdali agentovi. Položka _Nastavenie > Zabezpečenie > Prihlásenie bez hesla_ vloží kľúč, ktorý odomyká disk, do zavádzacieho obrazu, takže sa počítač zavedie priamo na vašu pracovnú plochu, pre **najbližšie spustenie**, **najbližšie 3 spustenia** alebo **vždy**. Prebudenie z režimu spánku tiež prestane pýtať vaše heslo. Spustite to znova, aby ste to vypli, čím sa kľúč odstráni z disku.

Kým je to zapnuté, šifrovanie už počítač nechráni pred niekým, kto ho vezme: kľúč cestuje spolu s ním. Zapnite to len na tak dlho, ako to potrebujete.

## Secure Boot

Secure Boot zabezpečuje, že váš počítač skontroluje, či sú bootloader a jadro podpísané, skôr než ich spustí. Niektoré hry to vyžadujú, napríklad [Fortnite](26-gaming.md#fortnite). Funguje na väčšine počítačov Intel a AMD. Počítače Mac, Steam Deck a HP ZBook Ultra G3a 16 sú vylúčené. ZBook potrebuje náhradné riešenie pre režim spánku, ktoré je v konflikte so Secure Boot.

### Skôr než začnete

- Ak používate aj Windows s BitLocker, [pozastavte BitLocker](#windows-and-bitlocker) predtým, než čokoľvek zmeníte v nastaveniach UEFI.
- Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- V nastaveniach UEFI zapnite **TPM 2.0** (často nazývané Intel PTT alebo AMD fTPM) a **IOMMU** (Intel VT-d alebo AMD-Vi).
- Spustite `omarchy-boot-backend`. Ak vypíše `limine`, najskôr prepnite na systemd-boot pomocou _Aktualizácia > Bezpečný bootloader_ v ponuke Omarchy (`Super + Space`) a na výzvu reštartujte dvakrát. Prepnutím sa vymažú vaše staršie snímky a Windows môže zmiznúť zo zavádzacej ponuky (stále ho môžete spustiť z vlastnej zavádzacej ponuky vášho počítača). Ak tam táto položka ponuky nie je, Secure Boot nie je na tejto inštalácii k dispozícii.
- Vaše nastavenia UEFI vám musia umožniť vymazať kľúče Secure Boot. Niektoré notebooky, napríklad mnohé Razer Blades, to neumožňujú a zatiaľ nemôžu používať Secure Boot.
- Hibernácia nefunguje, kým je Secure Boot zapnutý, a niektoré staršie snímky sa nedajú obnoviť.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nič nevypíše, ste pripravení. Ak nahlási problém, opravte ho (pozrite [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali ste si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, prejdite na krok 3. Ak sa spoliehate na iné vlastné kľúče Secure Boot, zastavte sa tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť zavedeniu iného operačného systému. V opačnom prípade reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup`, vymažte všetky kľúče Secure Boot, ako je uvedené v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapnite Secure Boot a reštartujte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Väčšina počítačov po tomto kroku zapne Secure Boot sama. Ak váš nie, zapnite ho v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**.

5. Skontrolujte, či to funguje. Každý riadok by mal uvádzať `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Vymazanie kľúčov Secure Boot

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Názvy ponúk sa medzi modelmi líšia, takže ak ju nemôžete nájsť, pozrite si príručku k vášmu počítaču.

| Značka | Kde to nájdete |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Ak potom na stolnom počítači s grafickou kartou zostane obrazovka pri spustení čierna, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, potom po reštarte potvrďte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

Ak používate aj Windows s BitLocker, uložte si svoj 48-miestny obnovovací kľúč niekde inde než na tomto počítači. Pred zmenou akýchkoľvek nastavení UEFI otvorte vo Windows terminál ako správca a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď budete pripravení znova zapnúť BitLocker, spustite Windows z vlastnej zavádzacej ponuky vášho počítača a spustite toto v termináli správcu.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s BitLocker, [najskôr ho pozastavte](#windows-and-bitlocker).
2. Reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, zaveďte Windows a [znova ho zapnite](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína moduly DKMS | Secure Boot nemôže načítať ovládače, ktoré si váš počítač zostavil sám. Odstráňte balík `-dkms`, ktorý uvádza, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou od Omarchy, napríklad `linux-omarchy-nvidia-open` namiesto `nvidia-open-dkms`. Pre ovládače Xbox spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače vyžadujú, aby `linux-omarchy` bolo vaším jediným jadrom a aby nebolo zadržiavané pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) v nastaveniach UEFI. Ak existuje nastavenie banky PCR, vyberte **SHA-256**. |
| IOMMU nie je k dispozícii | Zapnite **Intel VT-d** alebo **AMD-Vi** v nastaveniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy-boot-rebuild` a reštartujte. |
| Chyba `immutable` kľúča počas registrácie | Váš firmvér možno vymazal iba jeden kľúč. Ak nastavujete nové kľúče, použite možnosť, ktorá vymaže **všetky** kľúče Secure Boot. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** v nastaveniach UEFI. Na doskách ASUS tiež nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, napríklad `sbctl sign`, znova podpísal zavádzacie súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú v riadku `sbctl tracking`. Ak chyba uvádza jadro, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak uvádza zavádzač, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy-boot-rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Obnovenie do továrenských nastavení alebo obnovenie snímku sa odmieta spustiť | Najskôr [vypnite Secure Boot](#turn-off-secure-boot). |

## Podpisové kľúče

Verejný kľúč pre všetky podpisy ISO a balík repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balík `omarchy/omarchy-keyring` ho tiež obsahuje a bude použitý na bezproblémové zavedenie prípadných aktualizácií.

Podpis pre ktorékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
