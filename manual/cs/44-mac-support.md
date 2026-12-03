# Podpora Maců

## Omarchy pro Apple Silicon

Omarchy pro Apple Silicon je oficiální řešení od Omacomu, poprvé vydané s Omarchy 4.5. Instaluje se vedle macOS a při spuštění Macu si mezi oběma vyberete.

Zobrazila se vám zpráva o Omarchy Mac? Přejděte na [Přechod z Omarchy Mac](#coming-from-omarchy-mac).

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

Macy s čipem M4 a novější zatím nejsou podporovány. Podpora M4 se testuje v kanálu edge a přijde jako další. Instalátor váš Mac zkontroluje, než cokoli změní.

Na jakémkoli Macu s Apple Silicon, včetně M4 a novějších, můžete Omarchy spustit ve virtuálním stroji pomocí [Try Omarchy](https://github.com/omacom/try-omarchy).

### Co potřebujete

- macOS 15 Sequoia nebo novější a účet správce
- Volné místo na disku pro Omarchy. Instalátor navrhne velikost a nechá vás ji změnit.
- Zálohu svého Macu, napájení a připojení k internetu. Instalace stahuje několik gigabajtů.

### Instalace

Instalujete z macOS. Nainstalujte si Omarchy Installer pomocí [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Nebo si stáhněte Omarchy Installer z [omarchy.org](https://omarchy.org/#install) a otevřete ho.

Instalátor zkontroluje váš Mac, ukáže vám plán a udělá místo pro Omarchy zmenšením oddílu macOS. macOS na disku zůstává a žádná USB jednotka není potřeba. Když je první fáze hotová, provede vás dokončením nastavení v macOS Recovery: vypněte Mac, držte vypínací tlačítko, dokud se neobjeví „Loading startup options“, zvolte Omarchy a postupujte podle kroků.

Při prvním spuštění po vás Omarchy bude chtít heslo, které zašifruje její disk. Žádný obnovovací klíč neexistuje: pokud heslo zapomenete, vaše soubory v Omarchy nepůjde obnovit.

Pokud chcete později přepnout mezi Omarchy a macOS, vypněte Mac, poté držte vypínací tlačítko, dokud se neobjeví možnosti spuštění, a jeden systém zvolte.

### Přechod z Omarchy Mac

Omarchy Mac je nyní součástí Omarchy pro Apple Silicon a každý Mac, na kterém běžela, je podporovaný. Vaše stávající instalace dál běží a její systémové balíčky se stále aktualizují, ale už nedostane žádné další aktualizace Omarchy. Žádná lhůta ani upgrade na místě neexistují: zálohujete, odstraníte starou instalaci, nainstalujete načisto a obnovíte. Kroky 2 až 5 probíhají v macOS, takže si tuto stránku otevřete v telefonu ještě před restartem.

1. **Zálohujte z Omarchy, mimo Mac.** Odstranění staré instalace ji smaže a macOS disk Omarchy nepřečte. Zkopírujte svou domovskou složku na externí disk nebo jiný počítač, včetně klíčů SSH a GPG, profilů prohlížeče a práce, kterou jste ještě nepushli. Seznam balíčků si uložte příkazem `pacman -Qqe > ~/packages.txt`. Zálohujte i macOS, protože jak odstraňování, tak instalace mění velikost jeho disku.
2. **Spusťte svůj Mac v macOS.** Vypněte ho, držte vypínací tlačítko, dokud se neobjeví možnosti spuštění, a zvolte macOS.
3. **Nainstalujte Omarchy Installer** podle části [Instalace](#installing).
4. **Odstraňte starou instalaci.** Otevřete Omarchy Installer a zvolte Installation > Remove Omarchy. Ukáže vám, co smaže, a vrátí místo macOS. Pokud vaši instalaci nerozpozná, zastaví se, aniž by na disku cokoli změnil. Požádejte o pomoc na [Discordu](https://discord.gg/tXFUdasqhY), místo abyste oddíly mazali ručně, což může smazat macOS.
5. **Nainstalujte Omarchy pro Apple Silicon** pomocí instalátoru.
6. **Obnovte své soubory.** Svá nastavení vracejte zpět po kouscích, místo abyste přes nová výchozí nastavení zkopírovali celé `~/.config`, protože stará nastavení je mohou přepsat.

### Dobré vědět

- Na MacBoocích s M1 a M2 se z režimu spánku probudíte otevřením víka nebo stisknutím vypínacího tlačítka.
- Dotazy nebo problémy: ptejte se na našem [Discordu](https://discord.gg/tXFUdasqhY).

[README instalátoru](https://github.com/omacom/omarchy-mac-installer#readme) popisuje kanály vydání, aktualizaci instalátoru a odstranění Omarchy.

## Macy s Intelem

V jednoduchém testu se nám jen instalací Omarchy podařilo dosáhnout 36% nárůstu výkonu na MacBooku Pro z roku 2019.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Instalace Omarchy na Mac

Omarchy zatím podporuje jen to, že je **jediným** nainstalovaným OS. Během instalace bude disk vymazán a MacOS už nepůjde spustit.

Později ho stále můžete obnovit přes Internet Recovery, pokud budete chtít.

V této části budeme předpokládat, že jste si už prošli [Začínáme](02-getting-started.md) a máte připravenou svou USB jednotku. Pokud ne, běžte a udělejte to hned.

#### Vypnutí Secure Boot

Pro spuštění bootovatelné USB jednotky i OS je nutné vypnout Secure Boot od Applu. Vypnete ho takto:

1. Vypněte svůj Mac
2. Zapněte ho a _okamžitě_ stiskněte a držte Command-R, dokud neuvidíte načítací obrazovku
3. Vyberte svého uživatele a na výzvu zadejte své heslo
4. Jakmile budete na obrazovce obnovy, zvolte v liště nabídek **Utilities > Startup Security Utility**
5. Na výzvu se ověřte zadáním svého hesla
6. Z možností Secure Boot zvolte „No Security“
7. Z možností External Boot zvolte „Allow booting from external or removable media“

#### Zahájení instalace

1. Vložte USB jednotku
2. Restartujte svůj Mac a _okamžitě_ stiskněte a držte Option, dokud neuvidíte obrazovku se spouštěcími zařízeními
3. Vyberte oranžové zařízení EFI Boot
4. Pokračujte v [instalaci jako obvykle](02-getting-started.md)

Instalátor rozpozná hardware Macu a automaticky použije potřebné opravy: ovladače a firmware pro Broadcom Wi-Fi, ovladač kamery FaceTime HD na strojích s Broadcom 1570 (její firmware se stáhne od Applu, jakmile je Mac online, protože instalátor funguje offline), ovladač klávesnice SPI na modelech MacBooku, které ho potřebují, a opravu uspávání NVMe pro tytéž modely.

### Známá omezení

Komunita na řešeních těchto problémů neustále pracuje, takže pokud jsou pro vás problematické, připojte se k #omarchy-on-other na našem [Discordu](https://discord.gg/tXFUdasqhY) a podívejte se, jestli neexistují nějaké aktuální způsoby, jak je vyřešit.

#### Kamera FaceTime HD

Ovladač kamery při načtení během hibernace Macu zasekne stroj, takže se nejdřív odpojí. Nelze ho odpojit, dokud má nějaká aplikace kameru otevřenou, takže hibernace se zruší s oznámením, ve kterém je aplikace pojmenována: zavřete ji a hibernujte znovu. To zahrnuje i automatickou hibernaci při kritickém stavu baterie a suspend-then-hibernate, která je odmítnuta ještě před uspáním. Běžné uspání při otevřené kameře odmítne sám ovladač, a to bez oznámení.

Firmware kamery se stahuje od Applu, takže kamera funguje až poté, co byl Mac online. Stahování začíná při spuštění a opakuje se každých 15 minut, dokud je problémem síť; pokud se soubor Applu změnil, zastaví se a čeká na aktualizaci Omarchy. Pokud se kamera neobjeví, `journalctl -u facetimehd-firmware-fetcher` říká proč, `sudo systemctl restart facetimehd-firmware-fetcher` to zkusí znovu a restart načte ovladač, pokud stahování skončilo, ale kamera tam stále není.

#### Zařízení s čipem T1

Čip Apple T1 byl uveden na konci roku 2016 a používal se výhradně v první generaci modelů MacBook Pro s Touch Barem.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### Známé problémy

- Touch Bar nefunguje
- Zvuk nefunguje

#### Zařízení s čipem T2

Čip Apple T2 Security Chip byl uveden v roce 2017. Čip T2 byl ukončen s přechodem na Apple silicon (čipy řady M) počínaje rokem 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

Na těchto modelech instalátor automaticky nastaví opravené jádro `linux-t2`, konfiguraci zvuku pro T2, firmware Applu pro Broadcom Wi-Fi/Bluetooth a ovládání ventilátorů přes `t2fanrd`. Touch Bar běží na vestavěné podpoře ve stylu Boot Camp v jádru.

#### iMac Retina 5K (2017)

27palcový iMac z roku 2017 nemá čip T2, takže ho instalátor nastaví jako ostatní Macy s Intelem.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### Známé problémy

- Displej neběží ve svém nativním rozlišení 5120×2880: panel tvoří dvě dlaždice a standardní ovladač rozsvítí jen jednu
- Zvuk nefunguje
- Ovládání jasu nemá žádný účinek
- Režim spánku zasekne stroj; obnoví ho jen vypnutí a zapnutí napájení

Komunitní patcher pro tento model opravuje displej, zvuk a jas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
