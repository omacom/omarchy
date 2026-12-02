# Bezpečnosť

Omarchy berie bezpečnosť mimoriadne vážne. Toto má byť operačný systém, ktorý môžete používať na _skutočnú prácu_ v _skutočnom svete_. Kde strata notebooku nemôže viesť k bezpečnostnej núdzi. Takže tu je, čo robíme:

1. *Šifrovanie celého disku je vždy zapnuté*: Toto je najdôležitejší krok na zabezpečenie fyzickej ochrany vašich údajov. Ak sa váš počítač stratí alebo vám ho ukradnú, údaje sú úplne šifrované pomocou štandardného LUKS (Linux Unified Key Setup).
2. *Firewall je predvolene zapnutý*: Všetka prichádzajúca komunikácia je predvolene blokovaná, s niekoľkými výnimkami: port 53317 pre [LocalSend](https://localsend.org/); dotazy DNS na vlastný resolver počítača na adrese Docker bridge (172.17.0.1), prijímané z rozsahov súkromných adries, ktoré Docker dáva svojim kontajnerom; a multicast DNS (port 5353), ktorý umožňuje tlačiarňam a iným zariadeniam vo vašej sieti nájsť sa navzájom a zároveň tam oznamuje názov vášho počítača. Okrem toho firewall zachováva štandardné povolenia UFW pre ping, získavanie adresy z vášho routera (DHCP) a zisťovanie UPnP. Dokonca aj ssh je vypnuté, kým ho nezapnete cez _Setup > Security > SSHD_, čo autorizuje váš SSH kľúč, vypne prihlasovanie heslom a až potom otvorí port 22 (s obmedzením rýchlosti proti útoku hrubou silou). Prístup Dockeru dokonca uzamykáme pomocou nastavenia [ufw-docker](https://github.com/chaifeng/ufw-docker), aby sme zabránili náhodnému vystaveniu vašich kontajnerov svetu.
3. *Arch má vždy najnovšie aktualizácie*: Arch, základná distribúcia, na ktorej je Omarchy postavené, je rolling distribúcia. To znamená, že každá bezpečnostná zraniteľnosť, ktorá sa objaví a opraví v ktoromkoľvek balíčku, je rýchlo k dispozícii na inštaláciu pomocou `omarchy-update`. Takto máte vždy spustené najnovšie, najbezpečnejšie verzie všetkého.
4. *Omarchy spravuje vlastné balíčky a mirror*: Omarchy sa predvolene spolieha len na balíčky z vlastných repozitárov Arch core/extra/multilib (na počítačoch ARM z repozitárov Arch Linux ARM) a z vlastného Omarchy Package Repository. Softvér môžete inštalovať priamo z AUR, ale základná inštalácia to nerobí — len niekoľko voliteľných inštalácií, napríklad prehliadače tretích strán, čerpá z AUR.
5. *Cloudflare nás chráni pred DDoS*: Distribučná infraštruktúra Omarchy — ISO súbory, balíčky Omarchy, Arch mirror — je chránená za mohutným DDoS štítom Cloudflare a hostovaná na ich CDN. To poskytuje vynikajúcu dostupnosť.

## Zmena hesiel

Na šifrovanej inštalácii máte dve heslá: jedno, ktoré pri spustení odomyká disk, a druhé, ktorým sa prihlasujete a používate `sudo`. Nastavenie ich urobí rovnakými. _Update > Password_ v ponuke Omarchy zmení obe naraz, takže zostanú rovnaké: požiada o aktuálne heslo k disku, potom o nové, zmení heslo disku a potom nastaví vaše prihlasovacie heslo tak, aby sa zhodovalo. Bez šifrovania disku zmení len vaše prihlasovacie heslo. Ak sa zmena preruší, spustite _Update > Password_ znova: požiada o heslo, ktoré teraz odomyká disk, dokončí zmenu a nastaví naň vaše prihlasovacie heslo. Ak chcete zmeniť heslo iného šifrovaného disku, spustite v termináli `omarchy-drive-password`.

## Odovzdanie počítača, ktorý ste už používali

Ak svoj počítač odovzdávate niekomu inému, nemusíte ho preinštalovať. Spustite _Remove > Factory Reset_ v ponuke Omarchy, napíšte `reset` na potvrdenie, zadajte heslo na šifrovanie disku, ak budete požiadaní, a reštartujte. Tým sa vymažú všetky používateľské účty a všetko v `/home`, zahodia sa všetky balíčky a systémové zmeny, ktoré ste od inštalácie urobili, a vymaže sa identita počítača — sieťové pripojenia, hostiteľské kľúče a všetko. Po spustení sa vráti sprievodca nastavením z prvého spustenia, pripravený pre nového vlastníka, aby zadal svoje vlastné meno a heslo, ktoré zároveň odomkne disk, ak je šifrovaný.

Funguje to obnovením základného snapshotu, ktorý vytvorí inštalátor, takže je dostupné len na počítačoch nainštalovaných z ISO Omarchy. A na disku nainštalovanom bez šifrovania, ako to umožňovali staršie inštalátory, je reset vymazaním, nie bezpečným prepísaním, takže ak boli údaje citlivé, namiesto toho urobte čerstvú inštaláciu.

## Sudo bez hesla

Niekedy chcete, aby `sudo` prestalo pýtať heslo, najčastejšie vtedy, keď za vás AI agent robí dlhý úsek systémovej práce. _Setup > Security > Passwordless Sudo_ sa opýta, na ako dlho povoliť prístup: **15 minút**, **1 hodina**, **1 deň** alebo **Natrvalo**. Kým je prístup aktívny, vedľa ostatných indikátorov na paneli ponúk sa zobrazuje červená varovná ikona. Kliknite na ňu alebo znova spustite príkaz, aby ste prístup vypli. Môžete tiež zadať vlastný počet minút (od 1 do 1440) pomocou `omarchy-sudo-passwordless 30` alebo použiť `omarchy-sudo-passwordless permanent`.

Časovaný prístup vyprší automaticky, vrátane okamžite po prebudení z režimu spánku, počas ktorého uplynul termín. Reštartovanie počítača ho ukončí predčasne. Trvalý prístup prežije reštarty a zostane zapnutý, kým ho nevypnete.

Aktualizácia alebo odstránenie balíčka s nastaveniami Omarchy ukončí každé dočasné udelenie pred zmenou podpory jeho vypršania. Ak príkaz nahlási chybu autorizácie alebo čistenia, vyriešte ju skôr, ako sa pokúsite povoliť ďalšie udelenie; chyba neznamená, že prístup bez hesla je neaktívny.

Pri tomto majte oči otvorené: kým je zapnutý, čokoľvek bežiace pod vaším používateľom môže bez opýtania robiť čokoľvek ako root. To je celý zmysel a zároveň celé riziko.

## Prihlásenie bez hesla

Niektoré počítače sa musia spustiť bez toho, aby tam niekto zadával heslo k disku: vzdialený počítač, domáci server alebo taký, ktorý ste odovzdali agentovi. _Setup > Security > Passwordless Login_ vloží do bootovacieho obrazu kľúč, ktorý odomkne disk, takže počítač sa spustí priamo na vašu pracovnú plochu, pre **najbližšie spustenie**, **najbližšie 3 spustenia** alebo **Vždy**. Prebudenie zo spánku tiež prestane pýtať vaše heslo. Spustite ho znova, aby ste ho vypli, čo odstráni kľúč z disku.

Kým je zapnuté, šifrovanie už nechráni počítač pred niekým, kto vám ho vezme: kľúč cestuje s ním. Zapínajte ho len na tak dlho, ako ho potrebujete.

## Secure Boot

Omarchy ponúka voliteľný UEFI Secure Boot na x86_64 s bootloaderom a jadrami podpísanými Omarchy. Na svojom počítači negenerujete, neukladáte ani nerotujete podpisové kľúče jadra: Omarchy podpisuje bootloader a jadro centrálne a `omarchy-boot-secure` zapíše verejnú koreňovú CA Omarchy spolu s kľúčmi Microsoftu.

Pred zapnutím Secure Boot potvrďte, že váš počítač spĺňa tieto požiadavky:

- **Firmvér UEFI x86_64** s **TPM 2.0** a **hardvérovým IOMMU** (Intel VT-d alebo AMD-Vi) zapnutým v nastaveniach UEFI. BIOS/legacy boot, počítače Mac s Intelom a T2, Steam Deck, HP ZBook Ultra G3a 16 a ARM (`aarch64`) dnes nie sú podporované.
- **Aktívny `systemd-boot`:** skontrolujte pomocou `omarchy-boot-backend`. Ak váš počítač používa Limine, najprv prepnite pomocou _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), čo na dokončenie vyžaduje dve úspešné spustenia, a potvrďte `Switch: active` pomocou `omarchy-boot-switch status`. Prepnutie odstráni snapshoty Limine a môže z bootovacej ponuky odstrániť položky iných OS.
- **Žiadne aktívne moduly DKMS:** pri lockdown jadra sa lokálne zostavené nepodpísané moduly DKMS nemôžu načítať. Odstráňte všetky balíčky `*-dkms` a zvyšné stromy pod `/var/lib/dkms` alebo prepnite na predzostavené ovládačové balíčky Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (alebo existujúce kľúče `sbctl`):** váš firmvér vám musí umožniť vymazať kľúče Secure Boot do režimu Setup Mode, aby `omarchy-boot-secure` mohol zapísať koreňovú CA Omarchy. Notebooky, ktorých firmvér skrýva správu kľúčov Secure Boot (napríklad mnohé modely Razer Blade), nemôžu zapísať vlastné CA, kým Omarchy nedodá shim podpísaný Microsoftom.
- **Kompromis s hibernáciou:** lockdown jadra blokuje obnovenie neoverených obrazov hibernácie, takže hibernácia nie je dostupná, keď je Secure Boot zapnutý.

### Zapnutie Secure Boot

1. Spustite `omarchy update` a reštartujte, ak bolo nainštalované nové jadro.

2. Nainštalujte nástroj na nastavenie a skontrolujte svoj počítač skôr, ako sa dotknete nastavení UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Ak duálne spúšťate Windows s **BitLocker**, pozastavte BitLocker vo Windows PowerShell so zvýšenými oprávneniami **pred** zmenou akýchkoľvek kľúčov alebo nastavení Secure Boot (vrátane aktualizácií kľúčov v režime User Mode) a majte poruke svoj 48-miestny obnovovací kľúč BitLocker:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Vstúpte do UEFI Setup Mode (jednorazový krok v BIOSe).** Preskočte tento krok, ak už spravujete kľúče pomocou `sbctl` v režime User Mode alebo ak je koreňová CA Omarchy už zapísaná. Zálohujte všetky vlastné kľúče, ktoré si chcete ponechať, reštartujte do nastavení UEFI pomocou `systemctl reboot --firmware-setup` a vymažte **všetky** kľúče Secure Boot (nevyberajte _Restore Factory Keys_, _Reset All Keys_ od Dellu ani _Reset BIOS Defaults_):

   | Firmware / Vendor | Where to enter Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (nechajte _Enforce Secure Boot_ zapnuté). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Nechajte _Custom Mode_ zapnutý a vyhnite sa _Reset All Keys_. Na desktopoch Dell XPS so samostatnými GPU (napríklad XPS 8950/8960) prepnite monitor na integrovaný grafický výstup, ak POST po vymazaní kľúčov zostane prázdny. |
   | **ThinkPad / Lenovo** | Použite možnosť špecifickú pre model pod _Security > Secure Boot_, ktorá vymaže **všetky** kľúče Secure Boot. Vymazanie len `PK` môže spôsobiť, že `KEK` a `db` zostanú nemenné. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ alebo _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (alebo _Delete all Secure Boot variables_). |

5. Spustite späť Omarchy a zapnite Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reštartujte. Mnohé dosky po zapísaní zapnú Secure Boot automaticky; ak vaša ho nechá vypnutý, otvorte nastavenia UEFI a nastavte **Secure Boot** na **Enabled**. Po spustení späť do Omarchy overte, že všetkých 14 kontrol prejde:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Ak duálne spúšťate Windows, spustite Windows cez bootovaciu ponuku firmvéru, aby ste potvrdili, že sa spustí čisto. Ak bol BitLocker v kroku 3 pozastavený, overte, že `Confirm-SecureBootUEFI` vráti `True` v PowerShell so zvýšenými oprávneniami, a obnovte BitLocker, aby sa znova zapečatil voči aktualizovanej databáze Secure Boot:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nikdy nespúšťajte `sbctl sign` na jadre Omarchy ani na `systemd-boot` — obe prichádzajú predpodpísané Omarchy a `omarchy-boot-secure` odmieta lokálne prepísané kópie.

### Vypnutie Secure Boot

1. Ak duálne spúšťate Windows s BitLocker, pozastavte BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) pred zmenou nastavení UEFI Secure Boot alebo obnovením továrenských kľúčov.
2. Reštartujte do nastavení firmvéru UEFI a nastavte **Secure Boot** na **Disabled**.
3. Spustite späť Omarchy a spustite:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` odmietne, kým firmvér stále hlási zapnutý Secure Boot, aby ste náhodou nenechali svoj počítač nespustiteľný. Po vypnutí môžete voliteľne obnoviť továrenské kľúče v BIOSe a potom spustiť Windows, aby ste obnovili BitLocker.

### Riešenie problémov

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Odstráňte uvedený balíček `*-dkms` a zvyšný adresár pod `/var/lib/dkms` alebo prepnite na predzostavený podpísaný balíček, napríklad `linux-omarchy-nvidia-open` alebo `linux-omarchy-nvidia-580xx`, potom znova spustite `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` alebo `db-...`:** Vymazané bolo len `PK`. Použite možnosť firmvéru, ktorá vymaže **všetky** kľúče Secure Boot, reštartujte a znova skúste `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` alebo `Signed systemd-boot loader has an extra signature`:** Ukončite sledovanie uvedenej cesty pomocou `sudo sbctl remove-file <path>`, preinštalujte `linux-omarchy` alebo `systemd-boot-omarchy-signed`, spustite `sudo omarchy-boot-rebuild` a skúste znova.
- **`Omarchy Secure Boot is enabled` počas továrenského resetu alebo obnovenia starého snapshotu:** Najprv vypnite Secure Boot vo firmvéri a spustite `sudo omarchy-boot-secure disable`.

## Podpisové kľúče

Verejný kľúč pre všetky podpisy ISO a balíčky repozitára Omarchy je `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([overiť na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Balíček `omarchy/omarchy-keyring` ho tiež obsahuje a použije sa na bezproblémové zavedenie všetkých prípadných aktualizácií.

Podpis pre každé vydanie ISO nájdete pridaním `.sig` k jeho URL, napríklad `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` alebo `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
