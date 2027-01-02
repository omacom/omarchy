# Podpora Maců

Omarchy běží na obou typech Maců, ale obě instalace mají jen málo společného:

- **[Macy s Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 a MacBook Neo) se instalují z macOS a Omarchy žije vedle macOS.
- **[Macy s Intelem](#intel-macs)** se instalují z USB disku jako PC a Omarchy nahradí macOS.

Přišlo vám oznámení ohledně Omarchy Mac? Přejděte na [Přechod z Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy pro Apple Silicon

Omarchy pro Apple Silicon je oficiální řešení Omacom. Instaluje se vedle macOS a při spuštění Macu si mezi nimi vybíráte.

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

Na libovolném Macu s Apple Silicon, včetně M4 a novějších, můžete Omarchy spustit ve virtuálním stroji pomocí [Try Omarchy](https://github.com/omacom/try-omarchy).

### Co potřebujete

- macOS 15 Sequoia nebo novější a účet správce
- Volné místo na disku pro Omarchy. Instalátor navrhne velikost a umožní vám ji změnit.
- Zálohu svého Macu, napájení a připojení k internetu. Instalace stahuje několik gigabajtů.

### Instalace

Instalujete z macOS. macOS na disku zůstává a žádný USB disk není potřeba.

1. Získejte Omarchy Installer. Buď ho nainstalujte pomocí [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Nebo si ho stáhněte z [omarchy.org](https://omarchy.org/#install) a otevřete ho.

2. Spusťte instalátor. Zkontroluje váš Mac, ukáže vám plán a uvolní místo pro Omarchy zmenšením oddílu macOS.
3. Po dokončení první fáze dokončete nastavení v macOS Recovery, jak vás instalátor provede: vypněte Mac, držte tlačítko napájení, dokud se neobjeví „Loading startup options“, zvolte Omarchy a postupujte podle kroků.
4. Při prvním spuštění zvolte heslo, které šifruje disk Omarchy. Neexistuje žádný klíč pro obnovení: pokud heslo zapomenete, vaše soubory v Omarchy nepůjde obnovit.

### Přepínání mezi Omarchy a macOS

Vypněte Mac, poté držte tlačítko napájení, dokud se neobjeví možnosti spuštění, a jednu zvolte.

### Dobré vědět

- Na MacBoocích s M1 a M2 probudíte Mac z režimu spánku otevřením víka nebo stisknutím tlačítka napájení.
- Nové instalace začínají na [kanálu](47-updates.md#four-channels) edge. Stejně jako na každém jiném stroji s Omarchy existuje stabilní kanál: přepnete ho v nabídce Omarchy v části _Update > Channel_.
- Hibernace a Secure Boot nejsou na Macích s Apple Silicon k dispozici.
- Dotazy nebo problémy: ptejte se na [Discordu](https://discord.gg/tXFUdasqhY).

[README instalátoru](https://github.com/omacom/omarchy-mac-installer#readme) pokrývá kanály vydání, aktualizaci instalátoru a odstranění Omarchy.

## Macy s Intelem

V jednoduchém testu získal MacBook Pro z roku 2019 jen instalací Omarchy 36 % výkonu navíc.

![Stejná sada testů končící za 396 sekund na macOS a za 253 sekund na Omarchy](images/macbook-omarchy.webp)

Na Macu s Intelem musí být Omarchy **jediným** nainstalovaným OS. Během instalace se disk smaže a macOS už nepůjde spustit. Pokud budete chtít, stále můžete macOS později obnovit přes Internet Recovery.

### Instalace na Macu s Intelem

Nejprve si přečtěte [Instalace Omarchy](02-getting-started.md) a mějte připravený USB disk s x86 ISO. Pak následují dvě části specifické pro Mac: umožnit Macu spuštění z USB a spuštění z disku.

#### 1. Vypněte Secure Boot

Secure Boot od Applu musí být vypnutý, aby šlo spustit jak USB disk, tak samotné Omarchy:

1. Vypněte Mac.
2. Zapněte ho a _okamžitě_ stiskněte a držte `Cmd + R`, dokud se neobjeví načítací obrazovka.
3. Vyberte svého uživatele a na výzvu zadejte heslo.
4. Jakmile budete na obrazovce obnovení, zvolte z řádku nabídek _Utilities > Startup Security Utility_.
5. Na výzvu k ověření zadejte heslo.
6. Z možností Secure Boot zvolte **No Security**.
7. Z možností External Boot zvolte **Allow booting from external or removable media**.

#### 2. Spusťte instalaci

1. Vložte USB disk.
2. Restartujte Mac a _okamžitě_ stiskněte a držte `Option`, dokud se neobjeví obrazovka se spouštěcími zařízeními.
3. Vyberte oranžové zařízení EFI Boot.
4. Pokračujte [běžnou instalací](02-getting-started.md).

Instalátor rozpozná hardware Macu a potřebné opravy použije automaticky:

- Ovladače a firmware pro Broadcom Wi-Fi.
- Ovladač kamery FaceTime HD na strojích s Broadcom 1570. Její firmware se stáhne od Applu, jakmile je Mac online, protože instalátor funguje offline.
- Ovladač klávesnice SPI na modelech MacBooku, které ho potřebují, a opravu uspávání NVMe pro tytéž modely.

### Které Macy s Intelem fungují a jak dobře

Co funguje, závisí hlavně na tom, který bezpečnostní čip Apple Mac má.

| Mac | Model | Čip | Co čekat |
| --- | --- | --- | --- |
| MacBook Pro 13palcový (2011) | A1278 (MacBookPro8,1) | Žádný | Nastaví se automaticky |
| MacBook Pro 13palcový (2016, dva porty Thunderbolt 3) | A1706 | T1 | Touch Bar a zvuk nefungují |
| MacBook Pro 13palcový (2016, čtyři porty Thunderbolt 3) | A1708 | T1 | Touch Bar a zvuk nefungují |
| MacBook Pro 15palcový (2016) | A1707 | T1 | Touch Bar a zvuk nefungují |
| iMac (Retina 5K, 27palcový, 2017) | A1419 | Žádný | Viz [níže](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Nastaví se automaticky |
| MacBook Pro 13palcový (2018, čtyři porty Thunderbolt 3) | A1989 | T2 | Nastaví se automaticky |
| MacBook Pro 15palcový (2018) | A1990 | T2 | Nastaví se automaticky |
| MacBook Air (Retina, 13palcový, 2018) | A1932 | T2 | Nastaví se automaticky |
| Mac mini (2018) | A1998 | T2 | Nastaví se automaticky |
| MacBook Pro 13palcový (2019, dva porty Thunderbolt 3) | A2159 | T2 | Nastaví se automaticky |
| MacBook Pro 13palcový (2019, čtyři porty Thunderbolt 3) | A2178 | T2 | Nastaví se automaticky |
| MacBook Pro 15palcový (2019) | A1990 | T2 | Nastaví se automaticky |
| iMac (Retina 5K, 27palcový, 2020) | A2115 (iMac20,1 a iMac20,2) | T2 | Nastaví se automaticky |
| MacBook Pro 13palcový (2020, dva porty Thunderbolt 3) | A2265 | T2 | Nastaví se automaticky |
| MacBook Pro 15palcový (2020) | A1990 | T2 | Nastaví se automaticky |

Čip T1 se používal jen v modelech MacBook Pro první generace s Touch Barem, od konce roku 2016. Čip T2 následoval v roce 2017 a vydržel až do přechodu na Apple Silicon v roce 2020.

Na modelech s T2 instalátor automaticky nastaví opravené jádro `linux-t2`, konfiguraci zvuku T2, firmware Applu pro Broadcom Wi-Fi/Bluetooth a ovládání ventilátorů přes `t2fanrd`. Touch Bar běží na vestavěné podpoře ve stylu Boot Camp v jádru.

Komunita na zbývajících nedostatcích neustále pracuje, takže pokud je pro vás některý z nich problém, přidejte se do #omarchy-on-other na [Discordu](https://discord.gg/tXFUdasqhY) a zjistěte, jestli neexistuje aktuální oprava.

#### iMac Retina 5K (2017)

27palcový iMac z roku 2017 nemá čip T2, takže ho instalátor nastaví jako ostatní Macy s Intelem. Má tyto známé problémy:

- Displej neběží v nativním rozlišení 5120×2880: panel tvoří dvě dlaždice a výchozí ovladač rozsvítí jen jednu.
- Zvuk nefunguje.
- Ovládání jasu nemá žádný účinek.
- Režim spánku stroj zasekne a obnoví ho jen vypnutí a zapnutí.

Komunitní nástroj pro úpravu tohoto modelu opravuje displej, zvuk a jas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

O vestavěné kameře na Macích s Intelem je dobré vědět dvě věci:

**Funguje až poté, co byl Mac online.** Firmware kamery se stahuje od Applu. Stahování začíná při spuštění a každých 15 minut se opakuje, dokud je problémem síť; pokud se soubor od Applu změnil, zastaví se a čeká na aktualizaci Omarchy. Pokud se kamera neobjeví:

| Příkaz | Co dělá |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Řekne, proč se stahování nezdařilo |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Zkusí stahování znovu |

Pokud stahování skončilo, ale kamera tu stále není, restartujte Mac, aby se načetl ovladač.

**Před hibernací zavřete aplikace používající kameru.** Ovladač kamery stroj zasekne, pokud je načtený, když Mac přechází do hibernace, takže ho Omarchy nejprve uvolní, a uvolnit ho nejde, dokud má nějaká aplikace kameru otevřenou. V takovém případě se hibernace zruší s oznámením, které aplikaci pojmenuje: zavřete ji a hibernujte znovu. To zahrnuje automatickou hibernaci při kritickém stavu baterie i uspání s následnou hibernací, které se odmítne ještě před uspáním. Běžné uspání odmítne samotný ovladač, dokud je kamera otevřená, bez oznámení.

## Přechod z Omarchy Mac

Omarchy Mac, dřívější Omarchy pro Macy s Apple Silicon, je nyní součástí Omarchy pro Apple Silicon a podporovaný je každý Mac, na kterém běželo. Vaše stávající instalace běží dál a její systémové balíčky se stále aktualizují, ale už nedostává žádné aktualizace Omarchy.

Neexistuje žádná lhůta ani upgrade na místě: zálohujete, odstraníte starou instalaci, nainstalujete načisto a obnovíte. Kroky 2 až 5 probíhají v macOS, takže si tuto stránku před restartem otevřete na telefonu.

1. **Zálohujte z Omarchy, mimo Mac.** Odstranění staré instalace ji smaže a macOS disk Omarchy nepřečte. Zkopírujte svou domovskou složku na externí disk nebo jiný počítač, včetně klíčů SSH a GPG, profilů prohlížeče a neodeslané práce. Seznam balíčků uložte pomocí `pacman -Qqe > ~/packages.txt`. Zálohujte i macOS, protože odstranění i instalace mění velikost jeho disku.
2. **Spusťte Mac v macOS.** Vypněte Mac, držte tlačítko napájení, dokud se neobjeví možnosti spuštění, a zvolte macOS.
3. **Nainstalujte Omarchy Installer**, jak je uvedeno v části [Instalace](#installing).
4. **Odstraňte starou instalaci.** Otevřete Omarchy Installer a zvolte _Installation > Remove Omarchy_. Ukáže, co smaže, a vrátí místo macOS. Pokud vaši instalaci nerozpozná, zastaví se bez změny disku. Požádejte o pomoc na [Discordu](https://discord.gg/tXFUdasqhY), místo abyste oddíly mazali ručně, což může smazat macOS.
5. **Nainstalujte Omarchy pro Apple Silicon** pomocí instalátoru.
6. **Obnovte své soubory.** Nastavení vracejte po částech, místo abyste přes nová výchozí nastavení kopírovali celé `~/.config`, protože stará nastavení je mohou přepsat.
