# Podpora Macov

## Omarchy pre Apple Silicon

Omarchy pre Apple Silicon je oficiálne riešenie od Omacom, prvýkrát vydané s Omarchy 4.5. Inštaluje sa popri macOS a pri spustení Macu si vyberiete medzi týmito dvoma systémami.

Dostali ste oznámenie o Omarchy Mac? Prejdite na [Prechod z Omarchy Mac](#coming-from-omarchy-mac).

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

Macy s čipom M4 a novšie zatiaľ nie sú podporované. Podpora M4 sa testuje na edge kanáli a príde ako ďalšia. Inštalátor skontroluje váš Mac skôr, než čokoľvek zmení.

Na akomkoľvek Macu s Apple Silicon, vrátane M4 a novších, môžete Omarchy spustiť vo virtuálnom počítači pomocou [Try Omarchy](https://github.com/omacom/try-omarchy).

### Čo potrebujete

- macOS 15 Sequoia alebo novší a účet správcu
- Voľné miesto na disku pre Omarchy. Inštalátor navrhne veľkosť a umožní vám ju zmeniť.
- Zálohu Macu, napájanie a internetové pripojenie. Inštalácia sťahuje niekoľko gigabajtov.

### Inštalácia

Inštalujete z macOS. Nainštalujte Omarchy Installer pomocou [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Alebo si stiahnite Omarchy Installer z [omarchy.org](https://omarchy.org/#install) a otvorte ho.

Inštalátor skontroluje váš Mac, ukáže vám plán a uvoľní miesto pre Omarchy zmenšením oddielu macOS. macOS zostane na disku a nie je potrebný žiadny USB disk. Po dokončení prvej fázy vás prevedie dokončením nastavenia v macOS Recovery: vypnite počítač, podržte tlačidlo napájania, kým sa nezobrazí „Loading startup options“, vyberte Omarchy a postupujte podľa krokov.

Pri prvom spustení vás Omarchy požiada o heslo, ktoré šifruje jeho disk. Neexistuje žiadny obnovovací kľúč: ak heslo zabudnete, vaše súbory v Omarchy sa nebudú dať obnoviť.

Ak chcete neskôr prepínať medzi Omarchy a macOS, vypnite počítač, potom podržte tlačidlo napájania, kým sa nezobrazia možnosti spustenia, a vyberte jeden systém.

### Prechod z Omarchy Mac

Omarchy Mac je teraz súčasťou Omarchy pre Apple Silicon a podporovaný je každý Mac, na ktorom bežalo. Vaša aktuálna inštalácia beží ďalej a jej systémové balíčky sa stále aktualizujú, ale už nedostáva žiadne aktualizácie Omarchy. Neexistuje žiadna lehota ani aktualizácia na mieste: zálohujete, odstránite starú inštaláciu, nainštalujete nanovo a obnovíte. Kroky 2 až 5 sa vykonávajú v macOS, takže si túto stránku otvorte v telefóne skôr, než reštartujete.

1. **Zálohujte z Omarchy mimo Mac.** Odstránenie starej inštalácie ju vymaže a macOS nedokáže čítať disk Omarchy. Skopírujte svoj domovský priečinok na externý disk alebo iný počítač vrátane SSH a GPG kľúčov, profilov prehliadača a práce, ktorá ešte nebola odoslaná. Uložte si zoznam balíčkov pomocou `pacman -Qqe > ~/packages.txt`. Zálohujte aj macOS, pretože odstránenie aj inštalácia menia veľkosť jeho disku.
2. **Spustite Mac v macOS.** Vypnite počítač, podržte tlačidlo napájania, kým sa nezobrazia možnosti spustenia, a vyberte macOS.
3. **Nainštalujte Omarchy Installer** ako je uvedené v časti [Inštalácia](#installing).
4. **Odstráňte starú inštaláciu.** Otvorte Omarchy Installer a vyberte Installation > Remove Omarchy. Ukáže, čo vymaže, a vráti miesto systému macOS. Ak vašu inštaláciu nerozpozná, zastaví sa bez zmeny disku. Požiadajte o pomoc na [Discord](https://discord.gg/tXFUdasqhY) namiesto ručného mazania oddielov, ktoré môže vymazať macOS.
5. **Nainštalujte Omarchy pre Apple Silicon** pomocou inštalátora.
6. **Obnovte svoje súbory.** Svoje nastavenia prinášajte späť po častiach namiesto kopírovania celého `~/.config` cez nové predvolené nastavenia, pretože staré nastavenia ich môžu prepísať.

### Dobré vedieť

- Na MacBookoch s M1 a M2 prebuďte počítač zo spánku otvorením veka alebo stlačením tlačidla napájania.
- Omarchy pre Apple Silicon má stabilný kanál ako každý iný počítač s Omarchy. Prepnite v ponuke Omarchy v časti _Update > Channel_.
- Otázky alebo problémy: pýtajte sa na našom [Discord](https://discord.gg/tXFUdasqhY).

[README inštalátora](https://github.com/omacom/omarchy-mac-installer#readme) opisuje kanály vydaní, aktualizáciu inštalátora a odstránenie Omarchy.

## Macy s procesormi Intel

V jednoduchom teste sa nám podarilo dosiahnuť 36% nárast výkonu na MacBooku Pro z roku 2019 len nainštalovaním Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Inštalácia Omarchy na Macu

Omarchy momentálne podporuje len to, že je **jediným** nainštalovaným OS. Počas inštalácie sa disk vymaže a macOS už nebude možné spustiť.

Neskôr ho stále môžete obnoviť cez Internet Recovery, ak budete chcieť.

Pre túto časť budeme predpokladať, že ste si už prečítali [Začíname](02-getting-started.md) a máte pripravený USB disk. Ak nie, urobte to teraz.

#### Vypnutie Secure Boot

Je potrebné vypnúť Apple Secure Boot, aby bolo možné spustiť bootovateľný USB disk, ako aj OS. Ak ho chcete vypnúť, postupujte takto:

1. Vypnite Mac
2. Zapnite ho a _okamžite_ stlačte a podržte Command-R, kým sa nezobrazí obrazovka načítania
3. Vyberte svojho používateľa a ak sa zobrazí výzva, zadajte heslo
4. Keď ste na obrazovke obnovy, z panela ponúk vyberte **Utilities > Startup Security Utility**
5. Po zobrazení výzvy zadajte heslo na overenie
6. Z možností Secure Boot vyberte „No Security“
7. Z možností External Boot vyberte „Allow booting from external or removable media“

#### Spustenie inštalácie

1. Vložte USB disk
2. Reštartujte Mac a _okamžite_ stlačte a podržte Option, kým sa nezobrazí obrazovka so spúšťacími zariadeniami
3. Vyberte oranžové zariadenie EFI Boot
4. Pokračujte v [inštalácii ako zvyčajne](02-getting-started.md)

Inštalátor rozpozná hardvér Macu a automaticky použije potrebné opravy: ovládače a firmvér Broadcom Wi-Fi, ovládač kamery FaceTime HD na počítačoch s Broadcom 1570 (jej firmvér sa stiahne od Apple, keď je Mac online, pretože inštalátor funguje offline), ovládač klávesnice SPI na modeloch MacBook, ktoré ho potrebujú, a opravu uspávania NVMe pre tie isté modely.

### Známe obmedzenia

Členovia komunity neustále pracujú na riešeniach týchto problémov, takže ak sú pre vás problematické, pripojte sa k #omarchy-on-other na našom [Discord](https://discord.gg/tXFUdasqhY) a zistite, či existujú nejaké aktuálne spôsoby ich riešenia.

#### Kamera FaceTime HD

Ovládač kamery spôsobí zamrznutie počítača, ak je načítaný v čase, keď Mac hibernuje, preto sa najprv uvoľní. Nemožno ho uvoľniť, kým má niektorá aplikácia otvorenú kameru, takže hibernácia sa zruší s oznámením, v ktorom je uvedená daná aplikácia: zatvorte ju a hibernujte znova. Platí to aj pre automatickú hibernáciu pri kritickej úrovni batérie a pre režim suspend-then-hibernate, ktorý je odmietnutý ešte pred uspaním. Bežné uspanie odmietne samotný ovládač, kým je kamera otvorená, bez oznámenia.

Firmvér kamery sa sťahuje od Apple, takže kamera funguje až vtedy, keď bol Mac online. Sťahovanie sa spustí pri štarte a opakuje sa každých 15 minút, kým je problémom sieť; ak sa súbor od Apple zmenil, zastaví sa a čaká na aktualizáciu Omarchy. Ak sa kamera nezobrazí, `journalctl -u facetimehd-firmware-fetcher` povie prečo, `sudo systemctl restart facetimehd-firmware-fetcher` to skúsi znova a reštart načíta ovládač, ak sa sťahovanie dokončilo, ale kamera tam stále nie je.

#### Zariadenia s čipom T1

Čip Apple T1 bol predstavený koncom roka 2016 a používal sa výhradne v modeloch MacBook Pro prvej generácie s Touch Bar.
- MacBook Pro 13-palcový (2016, dva porty Thunderbolt 3) – Model: A1706
- MacBook Pro 13-palcový (2016, štyri porty Thunderbolt 3) – Model: A1708
- MacBook Pro 15-palcový (2016) – Model: A1707

#### Známe problémy

- Touch Bar nefunguje
- Zvuk nefunguje

#### Zariadenia s čipom T2

Čip Apple T2 Security Chip bol predstavený v roku 2017. Čip T2 bol ukončený s prechodom na Apple silicon (čipy série M) od roku 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-palcový (2018, štyri porty Thunderbolt 3) – Model: A1989
- MacBook Pro 15-palcový (2018) – Model: A1990
- MacBook Air (Retina, 13-palcový, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-palcový (2019, dva porty Thunderbolt 3) – Model: A2159
- MacBook Pro 13-palcový (2019, štyri porty Thunderbolt 3) – Model: A2178
- MacBook Pro 15-palcový (2019) – Model: A1990
- iMac (Retina 5K, 27-palcový, 2020) – Model: A2115 (iMac20,1 a iMac20,2)
- MacBook Pro 13-palcový (2020, dva porty Thunderbolt 3) – Model: A2265
- MacBook Pro 15-palcový (2020) – Model: A1990

Na týchto modeloch inštalátor automaticky nastaví opravené jadro `linux-t2`, konfiguráciu zvuku T2, firmvér Apple Broadcom Wi-Fi/Bluetooth a ovládanie ventilátorov cez `t2fanrd`. Touch Bar beží na vstavanej podpore jadra v štýle Boot Camp.

#### iMac Retina 5K (2017)

27-palcový iMac z roku 2017 nemá čip T2, takže ho inštalátor nastaví ako ostatné Macy s procesormi Intel.

- iMac (Retina 5K, 27-palcový, 2017) – Model: A1419

#### Známe problémy

- Displej nebeží vo svojom natívnom rozlíšení 5120×2880: panel tvoria dve dlaždice a štandardný ovládač rozsvieti len jednu
- Zvuk nefunguje
- Ovládanie jasu nemá žiadny účinok
- Uspatie spôsobí zamrznutie počítača; obnoví ho len vypnutie a opätovné zapnutie

Komunitný patcher pre tento model opravuje displej, zvuk a jas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
