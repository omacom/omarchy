# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete použiť na _Skutočnú Prácu_ v _Skutočnom Svete_. Kde strata laptopu nemôže viesť k bezpečnostnej núdzi. Takže tu je, čo robíme:

1. *Šifrovanie celého disku je vždy zapnuté*: Toto je najdôležitejší krok na zabezpečenie fyzickej ochrany vašich dát. Ak sa váš počítač stratí alebo vám ho ukradnú, dáta sú plne šifrované pomocou štandardného LUKS (Linux Unified Key Setup).
2. *Firewall je predvolene povolený*: Všetka prichádzajúca prevádzka je predvolene blokovaná, s niekoľkými výnimkami: port 53317 pre [LocalSend](https://localsend.org/); DNS dotazy na vlastný resolver počítača na adrese Docker bridge (172.17.0.1), prijímané zo súkromných rozsahov adries, ktoré Docker dáva svojim kontajnerom; a multicast DNS (port 5353), ktorý umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom a tiež tam oznamuje meno vášho počítača. Okrem toho firewall zachováva štandardné povolenia UFW pre ping, získanie adresy z vášho routera (DHCP) a UPnP discovery. Dokonca aj ssh je vypnuté, kým ho nezapnete cez _Setup > Security > SSHD_, čo autorizuje váš SSH kľúč, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti brute force). Dokonca uzamykame prístup k Dockeru pomocou nastavenia [ufw-docker](https://github.com/chaifeng/ufw-docker), aby sme zabránili tomu, aby vaše kontajnery boli náhodou vystavené svetu.
3. *Arch má vždy najnovšie aktualizácie*: Arch, základná distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia. To znamená, že akákoľvek bezpečnostná zraniteľnosť, ktorá je objavená a opravená v akomkoľvek balíku, je rýchlo dostupná na inštaláciu pomocou `omarchy-update`. Týmto spôsobom vždy používate najnovšie, najbezpečnejšie verzie všetkého.
4. *Omarchy udržiava svoje vlastné balíky a mirror*: Omarchy sa predvolene spolieha len na balíky z vlastných repozitárov Arch core/extra/multilib (na ARM počítačoch Arch Linux ARM) a svojho vlastného Omarchy Package Repository. Softvér môžete inštalovať priamo z AUR, ale základná inštalácia to nerobí — len niekoľko voliteľných inštalácií, ako prehliadače tretích strán, čerpá z AUR.
5. *Cloudflare nás chráni pred DDoS*: Distribučná infraštruktúra Omarchy — ISO, balíky Omarchy, Arch mirror — je chránená za impozantným DDoS štítom Cloudflare a hostovaná na ich CDN. To poskytuje vynikajúcu dostupnosť.

## Zmena vašich hesiel

Na šifrovanej inštalácii máte dve heslá: jedno, ktoré odomyká disk pri štarte, a druhé, ktorým sa prihlasujete a používate `sudo`. Setup ich nastaví rovnaké. _Update > Password_ v menu Omarchy zmení obe naraz, takže zostanú rovnaké: požiada o aktuálne heslo disku, potom o nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo. Bez šifrovania disku zmení len vaše prihlasovacie heslo. Ak sa zmena preruší, spustite _Update > Password_ znova: požiada o heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví vaše prihlasovacie heslo naň. Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy-drive-password`.

## Odovzdanie počítača, ktorý ste už používali

Ak odovzdávate svoj počítač niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v menu Omarchy, napíšte `reset` na potvrdenie, zadajte heslo šifrovania disku, ak budete požiadaní, a reštartujte. To vymaže každý používateľský účet a všetko v `/home`, zahodí všetky balíky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže identitu počítača — sieťové pripojenia, host keys a všetko. Čo sa vráti, je sprievodca nastavením z prvého štartu, pripravený pre nového vlastníka, aby zadal svoje vlastné meno a heslo, ktoré tiež odomkne disk, ak je šifrovaný.

Funguje to obnovením základného snapshotu, ktorý inštalátor vytvorí, takže je dostupné len na počítačoch nainštalovaných z Omarchy ISO. A na disku nainštalovanom bez šifrovania, ako to umožňovali staršie inštalátory, je reset vymazaním, nie bezpečným vymazaním, takže ak boli dáta citlivé, namiesto toho urobte čerstvú inštaláciu.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie keď AI agent pre vás robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa spýta, ako dlho povoliť prístup: **15 minút**, **1 hodina**, **1 deň** alebo **Natrvalo**. Červená varovná ikona sa objaví vedľa ostatných indikátorov menu baru, kým je prístup aktívny. Kliknite na ňu alebo spustite príkaz znova, aby ste prístup vypli. Môžete tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy-sudo-passwordless 30` alebo použiť `omarchy-sudo-passwordless permanent`.

Časovaný prístup automaticky vyprší, vrátane ihneď po obnovení z režimu spánku, ktorý prekročil termín. Reštart počítača ho ukončí skôr. Trvalý prístup prežije reštarty a zostane povolený, kým ho nezakážete.

Aktualizácia alebo odstránenie balíka nastavení Omarchy ukončí akékoľvek dočasné povolenie predtým, než sa zmení jeho podpora exspirácie. Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju predtým, než sa pokúsite povoliť ďalšie povolenie; chyba neznamená, že prístup bez hesla je neaktívny.

Buďte v tomto jasní: kým je to zapnuté, čokoľvek bežiace pod vaším používateľom môže robiť čokoľvek ako root bez opýtania. To je celý zmysel a je to aj celé riziko.

## Prihlásenie bez hesla

Niektoré počítače musia štartovať bez toho, aby tam niekto zadával heslo disku: vzdialený počítač, domáci server alebo jeden, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží kľúč, ktorý odomyká disk, do boot image, takže počítač naštartuje priamo na vašu plochu, pre **Ďalší štart**, **Ďalšie 3 štarty** alebo **Vždy**. Prebudenie zo spánku tiež prestane pýtať vaše heslo. Spustite to znova, aby ste to vypli, čo odstráni kľúč z disku.

Kým je to zapnuté, šifrovanie už nechráni počítač pred niekým, kto ho vezme: kľúč cestuje s ním. Zapnite to len na tak dlho, ako to potrebujete.

## Secure Boot

Secure Boot spôsobí, že váš počítač skontroluje, či sú bootloader a kernel podpísané, predtým než ich spustí. Niektoré hry to potrebujú, ako [Fortnite](26-gaming.md#fortnite). Funguje na väčšine Intel a AMD PC. Macs, Steam Deck a HP ZBook Ultra G3a 16 sú vylúčené. ZBook potrebuje workaround pre spánok, ktorý koliduje so Secure Boot.

### Predtým než začnete

- Ak používate aj Windows s BitLocker, [pozastavte BitLocker](#windows-and-bitlocker) pred zmenou čohokoľvek vo vašich UEFI nastaveniach.
- Spustite `omarchy update` a reštartujte, ak vás o to požiada.
- Vo vašich UEFI nastaveniach zapnite **TPM 2.0** (často nazývané Intel PTT alebo AMD fTPM) a **IOMMU** (Intel VT-d alebo AMD-Vi).
- Vaše UEFI nastavenia vám musia umožniť vymazať Secure Boot kľúče. Niektoré laptopy, ako mnohé Razer Blades, to neumožňujú a zatiaľ nemôžu používať Secure Boot.
- Spustite `omarchy-boot-backend`. Ak povie `limine`, použite _Setup > Security > Secure Boot_ v menu Omarchy (`Super + Space`) namiesto krokov nižšie. Najprv presunie váš počítač na systemd-boot, boot loader, ktorý Secure Boot potrebuje, čo trvá dva reštarty a nedá sa vrátiť späť, potom vás prevedie zapnutím Secure Boot. Presun vymaže vaše staršie snapshoty a Windows môže zmiznúť z boot menu, takže sa uistite, že vlastné boot menu vášho počítača dokáže spustiť Windows predtým, než začnete. Ak tá položka menu tam nie je, Secure Boot nie je na tejto inštalácii dostupný.
- Hibernácia nefunguje, kým je Secure Boot zapnutý, a niektoré staršie snapshoty sa nedajú obnoviť.

### Zapnutie Secure Boot

1. Skontrolujte, či je váš počítač pripravený.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ak nevypíše nič, ste pripravení. Ak nahlási problém, opravte ho (pozrite [Riešenie problémov](#troubleshooting)) a spustite kontrolu znova.

2. Ak ste už nastavili Omarchy Secure Boot a ponechali ste si jeho kľúče, alebo spravujete svoje kľúče pomocou `sbctl`, preskočte na krok 3. Ak sa spoliehate na iné vlastné Secure Boot kľúče, zastavte tu a poraďte sa s tým, kto tieto kľúče spravuje. Ich vymazanie môže zabrániť inému operačnému systému v štarte. Inak reštartujte do vašich UEFI nastavení pomocou `systemctl reboot --firmware-setup`, vymažte všetky Secure Boot kľúče, ako je ukázané v tabuľke nižšie, potom uložte a ukončite.

3. Späť v Omarchy zapnite Secure Boot a reštartujte:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Väčšina počítačov zapne Secure Boot sama po tomto. Ak váš nie, zapnite ho vo vašich UEFI nastaveniach. Na ASUS doskách tiež nastavte **OS Type** na **Windows UEFI Mode**.

5. Skontrolujte, že to funguje. Každý riadok by mal hovoriť `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ak ste pozastavili BitLocker, naštartujte do Windows a [zapnite ho späť](#windows-and-bitlocker).

### Vymazanie Secure Boot kľúčov

Vyberte možnosť, ktorá vymaže **všetky** kľúče. Nevyberajte **Restore Factory Keys**, **Reset All Keys** alebo **Reset BIOS Defaults**. Názvy menu sa líšia medzi modelmi, takže skontrolujte manuál vášho počítača, ak to nemôžete nájsť.

| Značka | Kde to nájsť |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: povoľte **Custom Mode**, potom **Delete All Keys**. Nechajte Custom Mode zapnutý. Ak obrazovka zostane čierna pri štarte potom na desktope s grafickou kartou, zapojte monitor namiesto toho do základnej dosky. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektorých modeloch **Reset to Setup Mode** nevymaže všetky. |
| **ASUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, vypnite **Provision Factory Default Keys**, potom _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Reset to Setup Mode_. Odpovedzte nie, ak ponúkne **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nastavte **Secure Boot Mode** na **Custom**, potom _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, potom potvrďte pri reštarte. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Nechajte **Enforce Secure Boot** zapnuté. |

### Windows a BitLocker

Ak používate aj Windows s BitLocker, uložte si svoj 48-miestny recovery key niekde inde než na tomto počítači. Pred zmenou akýchkoľvek UEFI nastavení otvorte terminál ako administrátor vo Windows a spustite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Keď ste pripravení zapnúť BitLocker späť, spustite Windows z vlastného boot menu vášho počítača a spustite toto v administrátorskom termináli.

```powershell
manage-bde -protectors -enable C:
```

### Vypnutie Secure Boot

1. Ak používate Windows s BitLocker, [najprv ho pozastavte](#windows-and-bitlocker).
2. Reštartujte do vašich UEFI nastavení pomocou `systemctl reboot --firmware-setup` a nastavte **Secure Boot** na **Disabled**.
3. Späť v Omarchy spustite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ak ste pozastavili BitLocker, naštartujte do Windows a [zapnite ho späť](#windows-and-bitlocker).

### Riešenie problémov

| Problém | Oprava |
|---|---|
| Kontrola spomína DKMS moduly | Secure Boot nemôže načítať ovládače, ktoré si váš počítač sám zostavil. Odstráňte balík `-dkms`, ktorý menuje, a jeho zvyšný priečinok v `/var/lib/dkms`, alebo ho nahraďte podpísanou verziou Omarchy, ako napríklad `linux-omarchy-nvidia-open` pre `nvidia-open-dkms`. Pre Xbox ovládače spustite `omarchy install gaming xbox-controllers`. Podpísané ovládače potrebujú, aby `linux-omarchy` bolo vašim jediným kernelom a nebolo zadržiavané pred aktualizáciami. |
| Chýba TPM 2.0 | Zapnite **TPM 2.0** (Intel PTT alebo AMD fTPM) vo vašich UEFI nastaveniach. Ak existuje nastavenie PCR bank, vyberte **SHA-256**. |
| IOMMU je nedostupné | Zapnite **Intel VT-d** alebo **AMD-Vi** vo vašich UEFI nastaveniach. |
| `iommu.passthrough=0 missing or overridden` | Spustite `sudo omarchy-boot-rebuild` a reštartujte. |
| Chyba `immutable` key počas enrollment | Vaše firmware možno vymazalo len jeden kľúč. Ak nastavujete s novými kľúčmi, použite možnosť, ktorá vymaže **všetky** Secure Boot kľúče. |
| `SecureBoot=0` po reštarte | Zapnite **Secure Boot** vo vašich UEFI nastaveniach. Na ASUS doskách tiež nastavte **OS Type** na **Windows UEFI Mode**. |
| Chyba `extra signature` | Iný nástroj, ako napríklad `sbctl sign`, prepodpísal boot súbory Omarchy. Spustite `sudo omarchy boot secure status` a použite `sudo sbctl remove-file <path>` pre každú cestu uvedenú na riadku `sbctl tracking`. Ak chyba menuje kernel, preinštalujte ho pomocou `sudo pacman -S linux-omarchy`. Ak menuje loader, spustite `sudo pacman -S systemd-boot-omarchy-signed`. Potom spustite `sudo omarchy-boot-rebuild`. Nepoužívajte `sbctl sign` na súbory Omarchy. |
| Factory reset alebo obnova snapshotu odmieta bežať | Najprv [vypnite Secure Boot](#turn-off-secure-boot). |

## Podpisové kľúče

Verejný kľúč pre všetky podpisy ISO a balík repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overte na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balík `omarchy/omarchy-keyring` toto tiež obsahuje a bude použitý na plynulé zavedenie akýchkoľvek potenciálnych aktualizácií.

Podpis pre akékoľvek vydanie ISO nájdete pridaním `.sig` k jeho URL, ako `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
