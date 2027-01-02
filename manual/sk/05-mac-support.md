# Podpora pre Mac

Omarchy beží na oboch druhoch Macov, ale obe inštalácie majú len málo spoločného:

- **[Macy s Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 a MacBook Neo) sa inštalujú z macOS a Omarchy žije vedľa macOS.
- **[Macy s Intelom](#intel-macs)** sa inštalujú z USB kľúča ako PC a Omarchy nahrádza macOS.

Dostali ste oznámenie o Omarchy Mac? Prejdite na [Prechod z Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy pre Apple Silicon

Omarchy pre Apple Silicon je oficiálne riešenie Omacom. Inštaluje sa vedľa macOS a pri štarte Macu si vyberáte medzi týmito dvoma.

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

Macy M4 a novšie zatiaľ nie sú podporované. Podpora M4 sa testuje na edge kanáli a príde ako ďalšia. Inštalátor váš Mac skontroluje skôr, než čokoľvek zmení.

Na akomkoľvek Macu s Apple Silicon, vrátane M4 a novších, môžete Omarchy spustiť vo virtuálnom počítači pomocou [Try Omarchy](https://github.com/omacom/try-omarchy).

### Čo potrebujete

- macOS 15 Sequoia alebo novší a účet správcu
- Voľné miesto na disku pre Omarchy. Inštalátor navrhne veľkosť a dovolí vám ju zmeniť.
- Zálohu vášho Macu, napájanie a internetové pripojenie. Inštalácia sťahuje niekoľko gigabajtov.

### Inštalácia

Inštalujete z macOS. macOS zostáva na disku a nepotrebujete žiadny USB disk.

1. Získajte Omarchy Installer. Buď ho nainštalujte pomocou [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Alebo si ho stiahnite z [omarchy.org](https://omarchy.org/#install) a otvorte ho.

2. Spustite inštalátor. Skontroluje váš Mac, ukáže vám plán a uvoľní miesto pre Omarchy zmenšením oddielu macOS.
3. Keď skončí prvá fáza, dokončite nastavenie v macOS Recovery tak, ako vás inštalátor prevedie: vypnite, podržte tlačidlo napájania, kým sa nezobrazí "Loading startup options", vyberte Omarchy a postupujte podľa krokov.
4. Pri prvom spustení vyberte heslo, ktoré šifruje disk Omarchy. Neexistuje žiadny kľúč na obnovenie: ak heslo zabudnete, vaše súbory v Omarchy sa nedajú obnoviť.

### Prepínanie medzi Omarchy a macOS

Vypnite, potom podržte tlačidlo napájania, kým sa nezobrazia možnosti spustenia, a vyberte jednu z nich.

### Dobré vedieť

- Na MacBookoch M1 a M2 prebuďte zo spánku otvorením veka alebo stlačením tlačidla napájania.
- Nové inštalácie začínajú na edge [kanáli](47-updates.md#four-channels). Stabilný kanál existuje ako na každom inom počítači s Omarchy: prepnete ho v ponuke Omarchy pod _Update > Channel_.
- Hibernácia a Secure Boot nie sú na Macoch s Apple Silicon dostupné.
- Otázky alebo problémy: pýtajte sa na [Discorde](https://discord.gg/tXFUdasqhY).

[README inštalátora](https://github.com/omacom/omarchy-mac-installer#readme) popisuje kanály vydaní, aktualizáciu inštalátora a odstránenie Omarchy.

## Macy s Intelom

V jednoduchom teste získal MacBook Pro z roku 2019 len nainštalovaním Omarchy o 36 % vyšší výkon.

![Rovnaká testovacia sada končí za 396 sekúnd na macOS a 253 sekúnd na Omarchy](images/macbook-omarchy.webp)

Na Macu s Intelom musí byť Omarchy **jediným** nainštalovaným OS. Počas inštalácie sa disk vymaže a macOS už nebude možné spustiť. macOS si neskôr stále môžete obnoviť cez Internet Recovery, ak budete chcieť.

### Inštalácia na Macu s Intelom

Najprv si prečítajte [Inštalácia Omarchy](02-getting-started.md) a pripravte si USB kľúč s x86 ISO. Potom sú tu dve časti špecifické pre Mac: povolenie Macu spúšťať z USB a spustenie z kľúča.

#### 1. Vypnite Secure Boot

Secure Boot od Apple musí byť vypnutý, aby sa dal spustiť USB kľúč aj samotné Omarchy:

1. Vypnite svoj Mac.
2. Zapnite ho a _okamžite_ stlačte a podržte `Cmd + R`, kým neuvidíte obrazovku načítavania.
3. Vyberte svojho používateľa a na výzvu zadajte svoje heslo.
4. Na obrazovke obnovy vyberte z panela ponúk _Utilities > Startup Security Utility_.
5. Na výzvu na overenie zadajte svoje heslo.
6. Z možností Secure Boot vyberte **No Security**.
7. Z možností External Boot vyberte **Allow booting from external or removable media**.

#### 2. Spustite inštaláciu

1. Vložte USB kľúč.
2. Reštartujte svoj Mac a _okamžite_ stlačte a podržte `Option`, kým neuvidíte obrazovku so spúšťacími zariadeniami.
3. Vyberte oranžové zariadenie EFI Boot.
4. Pokračujte v [inštalácii ako zvyčajne](02-getting-started.md).

Inštalátor rozpozná hardvér Macu a automaticky použije potrebné opravy:

- Ovládače a firmvér pre Broadcom Wi-Fi.
- Ovládač kamery FaceTime HD na počítačoch s Broadcom 1570. Jej firmvér sa stiahne od Apple, keď je Mac online, pretože inštalátor funguje offline.
- Ovládač klávesnice SPI na modeloch MacBook, ktoré ho potrebujú, a opravu uspávania NVMe pre tie isté modely.

### Ktoré Macy s Intelom fungujú a ako dobre

Čo funguje, závisí najmä od toho, ktorý bezpečnostný čip Apple Mac má.

| Mac | Model | Čip | Čo očakávať |
| --- | --- | --- | --- |
| MacBook Pro 13-palcový (2011) | A1278 (MacBookPro8,1) | Žiadny | Nastaví sa automaticky |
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

Čip T1 sa používal iba v modeloch MacBook Pro prvej generácie s Touch Barom z konca roka 2016. Čip T2 nasledoval v roku 2017 a vydržal až do prechodu na Apple Silicon v roku 2020.

Na modeloch T2 inštalátor automaticky nastaví opravené jadro `linux-t2`, konfiguráciu zvuku T2, firmvér Apple pre Broadcom Wi-Fi/Bluetooth a ovládanie ventilátorov cez `t2fanrd`. Touch Bar beží na vstavanej podpore v štýle Boot Camp v jadre.

Komunita neustále pracuje na zostávajúcich medzerách, takže ak je pre vás niektorá problémom, pridajte sa do #omarchy-on-other na [Discorde](https://discord.gg/tXFUdasqhY) a pozrite sa, či existuje aktuálna oprava.

#### iMac Retina 5K (2017)

27-palcový iMac z roku 2017 nemá čip T2, takže ho inštalátor nastaví ako ostatné Macy s Intelom. Má tieto známe problémy:

- Displej nebeží v natívnom rozlíšení 5120×2880: panel tvoria dve dlaždice a štandardný ovládač rozsvieti iba jednu.
- Zvuk nefunguje.
- Ovládanie jasu nemá žiadny účinok.
- Spánok zasekne počítač a obnoví ho iba vypnutie a zapnutie napájania.

Komunitný patcher pre tento model opravuje displej, zvuk a jas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

Dve veci, ktoré treba vedieť o vstavanej kamere na Macoch s Intelom:

**Funguje až vtedy, keď bol Mac online.** Firmvér kamery sa sťahuje od Apple. Sťahovanie sa začína pri spustení a opakuje sa každých 15 minút, kým je problémom sieť; ak sa súbor od Apple zmenil, zastaví sa a čaká na aktualizáciu Omarchy. Ak sa kamera nezobrazuje:

| Príkaz | Čo robí |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Povie, prečo sťahovanie zlyhalo |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Skúsi sťahovanie znova |

Ak sťahovanie skončilo, ale kamera tam stále nie je, reštartujte, aby sa načítal ovládač.

**Pred hibernáciou zatvorte aplikácie kamery.** Ovládač kamery zasekne počítač, ak je načítaný, keď Mac hibernuje, takže ho Omarchy najprv odpojí a nedá sa odpojiť, kým má aplikácia kameru otvorenú. V takom prípade sa hibernácia zruší oznámením s názvom aplikácie: zatvorte ju a hibernujte znova. Platí to aj pre automatickú hibernáciu pri kritickej batérii a pre suspend-then-hibernate, ktorá sa odmietne ešte pred uspaním. Bežné uspanie odmietne samotný ovládač, kým je kamera otvorená, bez oznámenia.

## Prechod z Omarchy Mac

Omarchy Mac, skoršie Omarchy pre Macy s Apple Silicon, je teraz súčasťou Omarchy pre Apple Silicon a podporovaný je každý Mac, na ktorom bežalo. Vaša aktuálna inštalácia beží ďalej a jej systémové balíčky sa stále aktualizujú, ale už nedostáva žiadne aktualizácie Omarchy.

Neexistuje žiadny termín ani inovácia na mieste: zálohujete, odstránite starú inštaláciu, nainštalujete čerstvo a obnovíte. Kroky 2 až 5 prebiehajú v macOS, takže si túto stránku otvorte na telefóne skôr, než reštartujete.

1. **Zálohujte z Omarchy mimo Mac.** Odstránenie starej inštalácie ju vymaže a macOS nevie čítať disk Omarchy. Skopírujte svoj domovský priečinok na externý disk alebo iný počítač vrátane kľúčov SSH a GPG, profilov prehliadača a neodoslanej práce. Uložte si zoznam balíčkov pomocou `pacman -Qqe > ~/packages.txt`. Zálohujte aj macOS, pretože odstránenie aj inštalácia menia veľkosť jeho disku.
2. **Spustite svoj Mac v macOS.** Vypnite, podržte tlačidlo napájania, kým sa nezobrazia možnosti spustenia, a vyberte macOS.
3. **Nainštalujte Omarchy Installer** ako je uvedené v časti [Inštalácia](#installing).
4. **Odstráňte starú inštaláciu.** Otvorte Omarchy Installer a vyberte _Installation > Remove Omarchy_. Ukáže vám, čo vymaže, a vráti miesto macOS. Ak vašu inštaláciu nerozpozná, zastaví sa bez zmeny disku. Požiadajte o pomoc na [Discorde](https://discord.gg/tXFUdasqhY), namiesto ručného mazania oddielov, ktoré môže vymazať macOS.
5. **Nainštalujte Omarchy pre Apple Silicon** pomocou inštalátora.
6. **Obnovte svoje súbory.** Nastavenia prinášajte späť po častiach, namiesto kopírovania celého `~/.config` cez nové predvolené nastavenia, pretože staré nastavenia ich môžu prepísať.
