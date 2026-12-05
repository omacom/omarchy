# Podpora Maců

## Omarchy pro Apple Silicon

Omarchy pro Apple Silicon je oficiální řešení od Omacom, poprvé vydané s Omarchy 4.5. Instaluje se vedle macOS a při spuštění Macu si vybíráte mezi těmito dvěma systémy.

Dostali jste oznámení o Omarchy Mac? Přejděte na [Přecházíte z Omarchy Mac](#coming-from-omarchy-mac).

Běží na těchto Macích:

| Mac | Čipy |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Macy s M4 a novější zatím nejsou podporované. Podpora M4 se testuje na kanálu edge a přijde jako další. Instalátor váš Mac zkontroluje, než cokoli změní.

Na jakémkoli Macu s Apple Silicon, včetně M4 a novějších, můžete Omarchy spustit ve virtuálním stroji pomocí [Try Omarchy](https://github.com/omacom/try-omarchy).

### Co potřebujete

- macOS 15 Sequoia nebo novější a účet správce
- Volné místo na disku pro Omarchy. Instalátor navrhne velikost a umožní vám ji změnit.
- Zálohu svého Macu, napájení a připojení k internetu. Instalace stahuje několik gigabajtů.

### Instalace

Instalujete z macOS. Omarchy Installer nainstalujte pomocí [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Nebo si stáhněte Omarchy Installer z [omarchy.org](https://omarchy.org/#install) a otevřete ho.

Instalátor zkontroluje váš Mac, ukáže vám plán a uvolní místo pro Omarchy zmenšením oddílu macOS. macOS zůstane na disku a není potřeba žádný USB disk. Po dokončení první fáze vás provede dokončením nastavení v macOS Recovery: vypněte Mac, podržte tlačítko napájení, dokud se neobjeví "Loading startup options", vyberte Omarchy a postupujte podle kroků.

Při prvním spuštění vás Omarchy požádá o heslo, které šifruje jeho disk. Neexistuje žádný klíč pro obnovení: pokud heslo zapomenete, vaše soubory v Omarchy nepůjde obnovit.

Pokud chcete později přepínat mezi Omarchy a macOS, vypněte Mac, pak podržte tlačítko napájení, dokud se neobjeví možnosti spuštění, a jeden systém vyberte.

### Přecházíte z Omarchy Mac

Omarchy Mac je nyní součástí Omarchy pro Apple Silicon a podporovaný je každý Mac, na kterém běžel. Vaše stávající instalace dál běží a její systémové balíčky se stále aktualizují, ale už nedostává žádné aktualizace Omarchy. Neexistuje žádný termín ani upgrade na místě: zálohujete, odstraníte starou instalaci, nainstalujete načisto a obnovíte data. Kroky 2 až 5 probíhají v macOS, takže si tuto stránku otevřete na telefonu, než se restartujete.

1. **Zálohujte z Omarchy, mimo Mac.** Odstranění staré instalace ji smaže a macOS nedokáže disk Omarchy přečíst. Zkopírujte svou domovskou složku na externí disk nebo jiný počítač, včetně klíčů SSH a GPG, profilů prohlížeče a nepushnuté práce. Uložte si seznam balíčků pomocí `pacman -Qqe > ~/packages.txt`. Zálohujte i macOS, protože odstranění i instalace mění velikost jeho disku.
2. **Spusťte svůj Mac v macOS.** Vypněte ho, podržte tlačítko napájení, dokud se neobjeví možnosti spuštění, a vyberte macOS.
3. **Nainstalujte Omarchy Installer** podle postupu v části [Instalace](#installing).
4. **Odstraňte starou instalaci.** Otevřete Omarchy Installer a zvolte Installation > Remove Omarchy. Ukáže, co smaže, a vrátí místo systému macOS. Pokud vaši instalaci nerozpozná, zastaví se, aniž by disk jakkoli změnil. Požádejte o pomoc na [Discordu](https://discord.gg/tXFUdasqhY) místo ručního mazání oddílů, které může smazat macOS.
5. **Nainstalujte Omarchy pro Apple Silicon** pomocí instalátoru.
6. **Obnovte své soubory.** Svá nastavení vracejte po částech místo kopírování celého `~/.config` přes nová výchozí nastavení, protože stará nastavení je mohou přepsat.

### Dobré vědět

- U MacBooků s M1 a M2 probudíte Mac z režimu spánku otevřením víka nebo stisknutím tlačítka napájení.
- Omarchy pro Apple Silicon má stabilní kanál jako každý jiný stroj s Omarchy. Přepnete ho v nabídce Omarchy pod _Update > Channel_.
- Otázky nebo problémy: ptejte se na našem [Discordu](https://discord.gg/tXFUdasqhY).

[README instalátoru](https://github.com/omacom/omarchy-mac-installer#readme) popisuje kanály vydání, aktualizaci instalátoru a odstranění Omarchy.

## Macy s Intelem

V jednoduchém testu se nám pouhou instalací Omarchy podařilo dosáhnout 36% nárůstu výkonu na MacBooku Pro z roku 2019.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Instalace Omarchy na Mac

Omarchy momentálně podporuje pouze to, že je **jediným** nainstalovaným OS. Během instalace bude disk vymazán a MacOS už nepůjde spustit.

Později ho stále můžete obnovit přes Internet Recovery, pokud budete chtít.

Pro účely této části budeme předpokládat, že jste si už prošli [Začínáme](02-getting-started.md) a máte připravený USB disk. Pokud ne, udělejte to teď.

#### Vypnutí Secure Boot

Aby šlo spustit spouštěcí USB i OS, je nutné vypnout Secure Boot od Applu. Vypnete ho takto:

1. Vypněte svůj Mac
2. Zapněte ho a _okamžitě_ stiskněte a podržte Command-R, dokud neuvidíte načítací obrazovku
3. Vyberte svého uživatele a na vyzvání zadejte své heslo
4. Jakmile jste na obrazovce obnovení, zvolte z panelu nabídek **Utilities > Startup Security Utility**
5. Na vyzvání k ověření zadejte své heslo
6. Z možností Secure Boot zvolte "No Security"
7. Z možností External Boot zvolte "Allow booting from external or removable media"

#### Spuštění instalace

1. Vložte USB disk
2. Restartujte svůj Mac a _okamžitě_ stiskněte a podržte Option, dokud neuvidíte obrazovku se spouštěcími zařízeními
3. Vyberte oranžové zařízení EFI Boot
4. Pokračujte v [instalaci jako obvykle](02-getting-started.md)

Instalátor rozpozná hardware Macu a automaticky použije potřebné opravy: ovladače a firmware pro Broadcom Wi-Fi, ovladač kamery FaceTime HD na strojích s Broadcom 1570 (její firmware se stáhne od Applu, jakmile je Mac online, protože instalátor funguje offline), ovladač klávesnice SPI na modelech MacBooku, které ho potřebují, a opravu uspávání NVMe pro tytéž modely.

### Známá omezení

Členové komunity neustále pracují na řešeních těchto problémů, takže pokud vám vadí, připojte se k #omarchy-on-other na našem [Discordu](https://discord.gg/tXFUdasqhY) a podívejte se, jestli neexistují nějaké aktuální způsoby, jak je vyřešit.

#### Kamera FaceTime HD

Ovladač kamery způsobí zatuhnutí stroje, pokud je načtený, když Mac přejde do hibernace, takže se předtím odpojí. Nelze ho odpojit, dokud má nějaká aplikace kameru otevřenou, takže hibernace se zruší s oznámením, které aplikaci pojmenuje: zavřete ji a hibernujte znovu. To zahrnuje automatickou hibernaci při kritickém stavu baterie a suspend-then-hibernate, která je odmítnuta ještě před uspáním. Běžné uspání odmítne sám ovladač, dokud je kamera otevřená, bez oznámení.

Firmware kamery se stahuje od Applu, takže kamera funguje až poté, co byl Mac online. Stahování začíná při spuštění a opakuje se každých 15 minut, dokud je problémem síť; pokud se soubor od Applu změnil, zastaví se a čeká na aktualizaci Omarchy. Pokud se kamera neobjeví, `journalctl -u facetimehd-firmware-fetcher` řekne proč, `sudo systemctl restart facetimehd-firmware-fetcher` to zkusí znovu a restart načte ovladač, pokud stahování skončilo, ale kamera tam stále není.

#### Zařízení s čipem T1

Čip Apple T1 byl představen koncem roku 2016 a používal se výhradně v modelech MacBooku Pro první generace s Touch Barem.
- MacBook Pro 13palcový (2016, dva porty Thunderbolt 3) – Model: A1706
- MacBook Pro 13palcový (2016, čtyři porty Thunderbolt 3) – Model: A1708
- MacBook Pro 15palcový (2016) – Model: A1707

#### Známé problémy

- Touch Bar nefunguje
- Zvuk nefunguje

#### Zařízení s čipem T2

Bezpečnostní čip Apple T2 byl představen v roce 2017. Čip T2 byl ukončen s přechodem na Apple silicon (čipy řady M) počínaje rokem 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13palcový (2018, čtyři porty Thunderbolt 3) – Model: A1989
- MacBook Pro 15palcový (2018) – Model: A1990
- MacBook Air (Retina, 13palcový, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13palcový (2019, dva porty Thunderbolt 3) – Model: A2159
- MacBook Pro 13palcový (2019, čtyři porty Thunderbolt 3) – Model: A2178
- MacBook Pro 15palcový (2019) – Model: A1990
- iMac (Retina 5K, 27palcový, 2020) – Model: A2115 (iMac20,1 a iMac20,2)
- MacBook Pro 13palcový (2020, dva porty Thunderbolt 3) – Model: A2265
- MacBook Pro 15palcový (2020) – Model: A1990

Na těchto modelech instalátor automaticky nastaví opravené jádro `linux-t2`, konfiguraci zvuku T2, firmware Applu pro Broadcom Wi-Fi/Bluetooth a ovládání ventilátorů přes `t2fanrd`. Touch Bar běží na vestavěné podpoře ve stylu Boot Camp v jádře.

#### iMac Retina 5K (2017)

27palcový iMac z roku 2017 nemá čip T2, takže ho instalátor nastaví jako ostatní Macy s Intelem.

- iMac (Retina 5K, 27palcový, 2017) – Model: A1419

#### Známé problémy

- Displej neběží ve svém nativním rozlišení 5120×2880: panel tvoří dvě dlaždice a standardní ovladač rozsvítí pouze jednu
- Zvuk nefunguje
- Ovládání jasu nemá žádný účinek
- Režim spánku způsobí zatuhnutí stroje; obnoví ho pouze vypnutí a zapnutí

Komunitní patcher pro tento model opravuje displej, zvuk a jas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
