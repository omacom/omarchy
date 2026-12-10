# Podpora Maců

Omarchy běží na obou typech Maců, ale obě instalace mají jen málo společného:

- **[Macy s Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 a MacBook Neo) se instalují z macOS a Omarchy žije vedle macOS.
- **[Macy s Intelem](#intel-macs)** se instalují z USB disku jako PC a Omarchy nahradí macOS.

Dostali jste upozornění ohledně Omarchy Mac? Přejděte na [Přechod z Omarchy Mac](#coming-from-omarchy-mac).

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

Na jakémkoli Macu s Apple Silicon, včetně M4 a novějších, můžete Omarchy spustit ve virtuálním stroji pomocí [Try Omarchy](https://github.com/omacom/try-omarchy).

### Co potřebujete

- macOS 15 Sequoia nebo novější a účet správce
- Volné místo na disku pro Omarchy. Instalátor navrhne velikost a nechá vás ji změnit.
- Zálohu Macu, napájení a připojení k internetu. Instalace stahuje několik gigabajtů.

### Instalace

Instalujete z macOS. macOS na disku zůstává a žádný USB disk není potřeba.

1. Získejte Omarchy Installer. Buď ho nainstalujte pomocí [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Nebo si ho stáhněte z [omarchy.org](https://omarchy.org/#install) a otevřete ho.

2. Spusťte instalátor. Zkontroluje váš Mac, ukáže vám plán a uvolní místo pro Omarchy zmenšením oddílu macOS.
3. Když je první fáze hotová, dokončete nastavení v macOS Recovery podle pokynů instalátoru: vypněte počítač, držte tlačítko napájení, dokud se neobjeví „Loading startup options“, vyberte Omarchy a postupujte podle kroků.
4. Při prvním spuštění zvolte heslo, které šifruje disk Omarchy. Žádný klíč pro obnovení neexistuje: pokud heslo zapomenete, vaše soubory v Omarchy nepůjde obnovit.

### Přepínání mezi Omarchy a macOS

Vypněte počítač, pak držte tlačítko napájení, dokud se neobjeví možnosti spuštění, a jednu vyberte.

### Dobré vědět

- Na MacBoocích s M1 a M2 probudíte počítač z režimu spánku otevřením víka nebo stisknutím tlačítka napájení.
- Nové instalace začínají na [kanálu](47-updates.md#four-channels) edge. K dispozici je stabilní kanál jako na každém jiném počítači s Omarchy: přepnete ho v nabídce Omarchy pod _Update > Channel_.
- Hibernace a Secure Boot nejsou na Macích s Apple Silicon k dispozici.
- Dotazy nebo problémy: ptejte se na [Discordu](https://discord.gg/tXFUdasqhY).

[README instalátoru](https://github.com/omacom/omarchy-mac-installer#readme) pokrývá kanály vydání, aktualizaci instalátoru a odstranění Omarchy.

## Macy s Intelem

V jednoduchém testu získal MacBook Pro z roku 2019 instalací Omarchy o 36 % vyšší výkon.

![Stejná sada testů končící za 396 sekund na macOS a za 253 sekund na Omarchy](images/macbook-omarchy.webp)

Na Macu s Intelem musí být Omarchy **jediným** nainstalovaným OS. Během instalace se disk smaže a macOS už nepůjde spustit. macOS si později stále můžete obnovit přes Internet Recovery, pokud budete chtít.

### Instalace na Macu s Intelem

Nejprve si přečtěte [Instalace Omarchy](02-getting-started.md) a připravte si USB disk s ISO pro x86. Pak zbývají dvě části specifické pro Mac: dovolit Macu spouštění z USB a spustit ho z disku.

#### 1. Vypněte Secure Boot

Secure Boot od Applu musí být vypnutý, aby šlo spustit jak USB disk, tak samotné Omarchy:

1. Vypněte Mac.
2. Zapněte ho a _okamžitě_ stiskněte a držte `Cmd + R`, dokud se neobjeví načítací obrazovka.
3. Vyberte svého uživatele a na vyzvání zadejte heslo.
4. Jakmile jste na obrazovce obnovení, vyberte z panelu nabídek _Utilities > Startup Security Utility_.
5. Na vyzvání zadejte heslo pro ověření.
6. Z možností Secure Boot vyberte **No Security**.
7. Z možností External Boot vyberte **Allow booting from external or removable media**.

#### 2. Spusťte instalaci

1. Vložte USB disk.
2. Restartujte Mac a _okamžitě_ stiskněte a držte `Option`, dokud se neobjeví obrazovka spouštěcích zařízení.
3. Vyberte oranžové zařízení EFI Boot.
4. Pokračujte v [instalaci jako obvykle](02-getting-started.md).

Instalátor rozpozná hardware Macu a potřebné opravy použije automaticky:

- Ovladače a firmware pro Broadcom Wi-Fi.
- Ovladač kamery FaceTime HD na počítačích s Broadcom 1570. Její firmware se stáhne od Applu, jakmile je Mac online, protože instalátor funguje offline.
- Ovladač klávesnice SPI na modelech MacBooků, které ho potřebují, a opravu uspávání NVMe pro tytéž modely.

### Které Macy s Intelem fungují a jak dobře

To, co funguje, závisí hlavně na tom, který bezpečnostní čip od Applu Mac má.

| Mac | Model | Čip | Co čekat |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar a zvuk nefungují |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar a zvuk nefungují |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar a zvuk nefungují |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Žádný | Viz [níže](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Nastaví se automaticky |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Nastaví se automaticky |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Nastaví se automaticky |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Nastaví se automaticky |
| Mac mini (2018) | A1998 | T2 | Nastaví se automaticky |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Nastaví se automaticky |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Nastaví se automaticky |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Nastaví se automaticky |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Nastaví se automaticky |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Nastaví se automaticky |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Nastaví se automaticky |

Čip T1 byl použitý jen v první generaci modelů MacBook Pro s Touch Barem z konce roku 2016. Čip T2 následoval v roce 2017 a vydržel až do přechodu na Apple Silicon v roce 2020.

Na modelech s T2 instalátor automaticky nastaví opravené jádro `linux-t2`, konfiguraci zvuku pro T2, firmware Applu pro Broadcom Wi-Fi/Bluetooth a řízení ventilátorů přes `t2fanrd`. Touch Bar běží na vestavěné podpoře ve stylu Boot Camp v jádře.

Komunita neustále pracuje na zbývajících nedostatcích, takže pokud vám některý vadí, připojte se k #omarchy-on-other na [Discordu](https://discord.gg/tXFUdasqhY) a podívejte se, jestli neexistuje aktuální oprava.

#### iMac Retina 5K (2017)

27palcový iMac z roku 2017 nemá čip T2, takže ho instalátor nastaví jako ostatní Macy s Intelem. Má tyto známé problémy:

- Displej neběží ve svém nativním rozlišení 5120×2880: panel tvoří dvě dlaždice a standardní ovladač rozsvítí jen jednu.
- Zvuk nefunguje.
- Ovládání jasu nemá žádný účinek.
- Režim spánku počítač zasekne a obnoví ho jen vypnutí a zapnutí napájení.

Komunitní nástroj pro opravu tohoto modelu řeší displej, zvuk a jas: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

O vestavěné kameře na Macích s Intelem je dobré vědět dvě věci:

**Funguje až poté, co byl Mac online.** Firmware kamery se stahuje od Applu. Stahování začíná při spuštění a opakuje se každých 15 minut, dokud je problémem síť; pokud se soubor od Applu změnil, zastaví se a čeká na aktualizaci Omarchy. Pokud se kamera neobjeví:

| Příkaz | Co dělá |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Řekne, proč stahování selhalo |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Zkusí stahování znovu |

Pokud stahování skončilo, ale kamera tam stále není, restartujte počítač, aby se ovladač načetl.

**Před hibernací zavřete aplikace používající kameru.** Ovladač kamery zasekne počítač, pokud je načtený, když Mac přechází do hibernace, takže ho Omarchy nejprve odpojí, a odpojit ho nejde, dokud má nějaká aplikace kameru otevřenou. V tom případě se hibernace zruší s upozorněním, které aplikaci jmenuje: zavřete ji a hibernujte znovu. Platí to i pro automatickou hibernaci při kritickém stavu baterie a pro suspend-then-hibernate, které je odmítnuto ještě před uspáním. Běžné uspání odmítne samotný ovladač, dokud je kamera otevřená, bez upozornění.

## Přechod z Omarchy Mac

Omarchy Mac, dřívější Omarchy pro Macy s Apple Silicon, je nyní součástí Omarchy pro Apple Silicon a každý Mac, na kterém běželo, je podporovaný. Vaše současná instalace běží dál a její systémové balíčky se stále aktualizují, ale žádné další aktualizace Omarchy už nedostane.

Není žádný termín ani upgrade na místě: zálohujete, odstraníte starou instalaci, nainstalujete čerstvou a obnovíte. Kroky 2 až 5 probíhají v macOS, takže si tuto stránku před restartem otevřete na telefonu.

1. **Zálohujte z Omarchy, mimo Mac.** Odstranění staré instalace ji smaže a macOS disk Omarchy nepřečte. Zkopírujte svou domovskou složku na externí disk nebo jiný počítač, včetně klíčů SSH a GPG, profilů prohlížeče a neodeslané práce. Seznam balíčků si uložte pomocí `pacman -Qqe > ~/packages.txt`. Zálohujte i macOS, protože jak odstranění, tak instalace mění velikost jeho disku.
2. **Spusťte Mac v macOS.** Vypněte počítač, držte tlačítko napájení, dokud se neobjeví možnosti spuštění, a vyberte macOS.
3. **Nainstalujte Omarchy Installer** podle části [Instalace](#installing).
4. **Odstraňte starou instalaci.** Otevřete Omarchy Installer a vyberte _Installation > Remove Omarchy_. Ukáže vám, co smaže, a vrátí místo macOS. Pokud vaši instalaci nerozpozná, zastaví se, aniž by disk změnil. Požádejte o pomoc na [Discordu](https://discord.gg/tXFUdasqhY), místo abyste oddíly mazali ručně, což může smazat macOS.
5. **Nainstalujte Omarchy pro Apple Silicon** pomocí instalátoru.
6. **Obnovte své soubory.** Nastavení vracejte po částech, místo abyste přes nové výchozí hodnoty kopírovali celé `~/.config`, protože stará nastavení je mohou přepsat.
