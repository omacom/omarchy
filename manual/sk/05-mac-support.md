# Podpora Macov

Omarchy beží na oboch druhoch Macov, ale obe inštalácie majú len málo spoločného:

- **[Macy s Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 a MacBook Neo) sa inštalujú z macOS a Omarchy žije vedľa macOS.
- **[Macy s Intelom](#intel-macs)** sa inštalujú z USB kľúča ako PC a Omarchy nahrádza macOS.

Dostali ste upozornenie o Omarchy Mac? Prejdite na [Prechod z Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy pre Apple Silicon

Omarchy pre Apple Silicon je oficiálne riešenie od Omacom. Inštaluje sa vedľa macOS a pri spustení Macu si vyberáte medzi nimi.

Beží na týchto Macoch:

| Mac | Čipy |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Macy s M4 a novšie zatiaľ nie sú podporované. Podpora M4 sa testuje na kanáli edge a príde ako ďalšia. Inštalátor váš Mac skontroluje skôr, než čokoľvek zmení.

Na ktoromkoľvek Macu s Apple Silicon, vrátane M4 a novších, môžete Omarchy spustiť vo virtuálnom počítači pomocou [Try Omarchy](https://github.com/omacom/try-omarchy).

### Čo potrebujete

- macOS 15 Sequoia alebo novší a účet správcu
- Voľné miesto na disku pre Omarchy. Inštalátor navrhne veľkosť a umožní vám ju zmeniť.
- Zálohu Macu, napájanie a internetové pripojenie. Inštalácia sťahuje niekoľko gigabajtov.

### Inštalácia

Inštalujete z macOS. macOS zostáva na disku a nie je potrebný žiadny USB disk.

1. Získajte Omarchy Installer. Buď si ho nainštalujte pomocou [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Alebo si ho stiahnite z [omarchy.org](https://omarchy.org/#install) a otvorte ho.

2. Spustite inštalátor. Skontroluje váš Mac, ukáže vám plán a zmenšením oddielu macOS vytvorí miesto pre Omarchy.
3. Keď sa dokončí prvá fáza, dokončite nastavenie v macOS Recovery tak, ako vás inštalátor prevedie: vypnite počítač, podržte tlačidlo napájania, kým sa nezobrazí "Loading startup options", vyberte Omarchy a postupujte podľa krokov.
4. Pri prvom spustení si vyberte heslo, ktoré šifruje disk Omarchy. Neexistuje žiadny obnovovací kľúč: ak heslo zabudnete, vaše súbory v Omarchy sa nebudú dať obnoviť.

### Prepínanie medzi Omarchy a macOS

Vypnite počítač, potom podržte tlačidlo napájania, kým sa nezobrazia možnosti spustenia, a jednu vyberte.

### Dobré vedieť

- Na MacBookoch s M1 a M2 prebudíte počítač zo spánku otvorením veka alebo stlačením tlačidla napájania.
- Nové inštalácie začínajú na [kanáli](47-updates.md#four-channels) edge. Stabilný kanál existuje ako na každom inom počítači s Omarchy: prepnite ho v ponuke Omarchy v časti _Update > Channel_.
- Hibernácia a Secure Boot nie sú na Macoch s Apple Silicon k dispozícii.
- Otázky alebo problémy: pýtajte sa v službe [Discord](https://discord.gg/tXFUdasqhY).

[README inštalátora](https://github.com/omacom/omarchy-mac-installer#readme) popisuje kanály vydaní, aktualizáciu inštalátora a odstránenie Omarchy.

## Macy s Intelom

V jednoduchom teste získal MacBook Pro z roku 2019 len nainštalovaním Omarchy 36 % výkonu navyše.

![Tá istá sada testov dokončená za 396 sekúnd na macOS a 253 sekúnd na Omarchy](images/macbook-omarchy.webp)

Na Macu s Intelom musí byť Omarchy **jediný** nainštalovaný OS. Počas inštalácie sa disk vymaže a macOS už nebude možné spustiť. Ak budete chcieť, macOS si neskôr stále môžete obnoviť cez Internet Recovery.

### Inštalácia na Macu s Intelom

Najprv si prečítajte [Inštalácia Omarchy](02-getting-started.md) a pripravte si USB kľúč s x86 ISO. Potom nasledujú dve časti špecifické pre Mac: povolenie Macu spustiť sa z USB a spustenie z kľúča.

#### 1. Vypnite Secure Boot

Secure Boot od Apple musí byť vypnutý, aby sa dal spustiť USB kľúč aj samotné Omarchy:

1. Vypnite Mac.
2. Zapnite ho a _okamžite_ stlačte a podržte `Cmd + R`, kým sa nezobrazí obrazovka načítavania.
3. Vyberte svojho používateľa a po vyzvaní zadajte heslo.
4. Keď budete na obrazovke obnovy, vyberte na paneli ponúk _Utilities > Startup Security Utility_.
5. Po vyzvaní na overenie zadajte heslo.
6. Vyberte **No Security** z možností Secure Boot.
7. Vyberte **Allow booting from external or removable media** z možností External Boot.

#### 2. Spustite inštaláciu

1. Vložte USB kľúč.
2. Reštartujte Mac a _okamžite_ stlačte a podržte `Option`, kým sa nezobrazí obrazovka so spúšťacími zariadeniami.
3. Vyberte oranžové zariadenie EFI Boot.
4. Pokračujte v [inštalácii ako zvyčajne](02-getting-started.md).

Inštalátor rozpozná hardvér Macu a potrebné opravy použije automaticky:

- Ovládače a firmvér Broadcom Wi-Fi.
- Ovládač kamery FaceTime HD na počítačoch s Broadcom 1570. Jej firmvér sa stiahne od Apple, keď je Mac online, pretože inštalátor pracuje offline.
- Ovládač klávesnice SPI na modeloch MacBook, ktoré ho potrebujú, a oprava uspávania NVMe pre tie isté modely.

### Ktoré Macy s Intelom fungujú a ako dobre

To, čo funguje, závisí najmä od toho, ktorý bezpečnostný čip Apple Mac má.

| Mac | Model | Čip | Čo očakávať |
| --- | --- | --- | --- |
| MacBook Pro 13-palcový (2016, dva porty Thunderbolt 3) | A1706 | T1 | Touch Bar a zvuk nefungujú |
| MacBook Pro 13-palcový (2016, štyri porty Thunderbolt 3) | A1708 | T1 | Touch Bar a zvuk nefungujú |
| MacBook Pro 15-palcový (2016) | A1707 | T1 | Touch Bar a zvuk nefungujú |
| iMac (Retina 5K, 27-palcový, 2017) | A1419 | Žiadny | Pozri [nižšie](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Nastaví sa automaticky |
| MacBook Pro 13-palcový (2018, štyri porty Thunderbolt 3) | A1989 | T2 | Nastaví sa automaticky |
| MacBook Pro 15-palcový (2018) | A1990 | T2 | Nastaví sa automaticky |
| MacBook Air (Retina, 13-palcový, 2018) | A1932 | T2 | Nastaví sa automaticky |
| Mac mini (2018) | A1998 | T2 | Nastaví sa automaticky |
| MacBook Pro 13-palcový (2019, dva porty Thunderbolt 3) | A2159 | T2 | Nastaví sa automaticky |
| MacBook Pro 13-palcový (2019, štyri porty Thunderbolt 3) | A2178 | T2 | Nastaví sa automaticky |
| MacBook Pro 15-palcový (2019) | A1990 | T2 | Nastaví sa automaticky |
| iMac (Retina 5K, 27-palcový, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Nastaví sa automaticky |
| MacBook Pro 13-palcový (2020, dva porty Thunderbolt 3) | A2265 | T2 | Nastaví sa automaticky |
| MacBook Pro 15-palcový (2020) | A1990 | T2 | Nastaví sa automaticky |

Čip T1 sa používal len v prvej generácii modelov MacBook Pro s Touch Barom z konca roka 2016. Čip T2 nasledoval v roku 2017 a vydržal až do prechodu na Apple Silicon v roku 2020.

Na modeloch s T2 inštalátor automaticky nastaví opravené jadro `linux-t2`, konfiguráciu zvuku T2, firmvér Broadcom Wi-Fi/Bluetooth od Apple a ovládanie ventilátorov cez `t2fanrd`. Touch Bar beží na vstavanej podpore v štýle Boot Camp v jadre.

Komunita neustále pracuje na zvyšných nedostatkoch, takže ak vás niektorý trápi, pripojte sa k #omarchy-on-other v službe [Discord](https://discord.gg/tXFUdasqhY) a zistite, či existuje aktuálna oprava.

#### iMac Retina 5K (2017)

27-palcový iMac z roku 2017 nemá čip T2, takže ho inštalátor nastavuje ako ostatné Macy s Intelom. Má tieto známe problémy:

- Displej nebeží v natívnom rozlíšení 5120×2880: panel tvoria dve dlaždice a štandardný ovládač rozsvieti len jednu.
- Zvuk nefunguje.
- Ovládanie jasu nemá žiadny účinok.
- Spánok počítač zasekne a obnoví ho len vypnutie a zapnutie napájania.

Komunitný patcher pre tento model opravuje displej, zvuk a jas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

O vstavanej kamere na Macoch s Intelom treba vedieť dve veci:

**Funguje až vtedy, keď bol Mac online.** Firmvér kamery sa sťahuje od Apple. Sťahovanie sa spustí pri štarte a opakuje sa každých 15 minút, kým je problémom sieť; ak sa súbor od Apple zmenil, zastaví sa a čaká na aktualizáciu Omarchy. Ak sa kamera nezobrazí:

| Príkaz | Čo robí |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Povie, prečo sťahovanie zlyhalo |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Znova skúsi stiahnuť |

Ak sa sťahovanie dokončilo, ale kamera tam stále nie je, reštartujte počítač, aby sa ovládač načítal.

**Pred hibernáciou zatvorte aplikácie používajúce kameru.** Ovládač kamery zasekne počítač, ak je načítaný, keď Mac hibernuje, takže ho Omarchy najprv odpojí, a nedá sa odpojiť, kým má niektorá aplikácia kameru otvorenú. V takom prípade sa hibernácia zruší s upozornením, ktoré pomenuje aplikáciu: zatvorte ju a hibernujte znova. To zahŕňa aj automatickú hibernáciu pri kritickej úrovni batérie a suspend-then-hibernate, ktoré sa odmietne ešte pred uspávaním. Bežné uspávanie odmietne samotný ovládač, kým je kamera otvorená, bez upozornenia.

## Prechod z Omarchy Mac

Omarchy Mac, skoršie Omarchy pre Macy s Apple Silicon, je teraz súčasťou Omarchy pre Apple Silicon a podporovaný je každý Mac, na ktorom bežalo. Vaša súčasná inštalácia beží ďalej a jej systémové balíčky sa stále aktualizujú, ale už nedostáva aktualizácie Omarchy.

Neexistuje žiadny termín ani aktualizácia na mieste: zálohujete, odstránite starú inštaláciu, nainštalujete čerstvú a obnovíte. Kroky 2 až 5 sa odohrávajú v macOS, takže si túto stránku otvorte na telefóne skôr, než reštartujete.

1. **Zálohujte z Omarchy mimo Macu.** Odstránenie starej inštalácie ju vymaže a macOS nedokáže čítať disk Omarchy. Skopírujte svoj domovský priečinok na externý disk alebo iný počítač, vrátane kľúčov SSH a GPG, profilov prehliadača a neodoslanej práce. Uložte si zoznam balíčkov pomocou `pacman -Qqe > ~/packages.txt`. Zálohujte aj macOS, pretože odstránenie aj inštalácia menia veľkosť jeho disku.
2. **Spustite Mac do macOS.** Vypnite ho, podržte tlačidlo napájania, kým sa nezobrazia možnosti spustenia, a vyberte macOS.
3. **Nainštalujte Omarchy Installer** podľa časti [Inštalácia](#installing).
4. **Odstráňte starú inštaláciu.** Otvorte Omarchy Installer a vyberte _Installation > Remove Omarchy_. Ukáže vám, čo vymaže, a miesto vráti macOS. Ak vašu inštaláciu nerozpozná, zastaví sa bez zmeny disku. Požiadajte o pomoc v službe [Discord](https://discord.gg/tXFUdasqhY) namiesto ručného mazania oddielov, ktoré môže vymazať macOS.
5. **Nainštalujte Omarchy pre Apple Silicon** pomocou inštalátora.
6. **Obnovte svoje súbory.** Nastavenia vracajte po jednom kuse namiesto kopírovania celého `~/.config` cez nové predvolené hodnoty, pretože staré nastavenia ich môžu prepísať.
