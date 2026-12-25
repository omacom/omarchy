# Odstraňování problémů

Tato kapitola je pro chvíle, kdy je něco rozbité. Najděte níže svůj příznak. Na otázky typu „jak mám...“ se podívejte do [častých dotazů](51-faq.md).

Pokud tu váš problém není, spusťte v terminálu `omarchy debug`. Zvolte _Nahrát protokol_ a sdílejte odkaz v #omarchy-help na [Discordu](https://omarchy.org/discord). Pokud jste offline, zvolte _Uložit do aktuálního adresáře_ a protokol sdílejte, až budete zase online.

## Instalace a spouštění

### USB flash disk se nespustí

Před spuštěním z flash disku vypněte **Secure Boot** v nastavení UEFI (obrazovka nastavení firmwaru, nazývaná také BIOS), ale **TPM 2.0** nechte zapnuté. Instalátor se se zapnutým Secure Boot nespustí. Po instalaci Omarchy si Secure Boot [znovu nastavíte](49-security.md#secure-boot). Viz [Instalace Omarchy](02-getting-started.md).

### Při spuštění nemůžu zadat heslo k disku

Pravděpodobně používáte klávesnici přes Bluetooth. Heslo k disku z ní při spuštění zadat nelze, stejně jako na PC nelze klávesnici přes Bluetooth použít pro vstup do BIOS. Použijte klávesnici s kabelem nebo s donglem pro 2.4GHz. Viz [Instalace Omarchy](02-getting-started.md).

### Windows zmizelo z nabídky spouštění

Spuštěním `omarchy boot backend` zjistíte, který zavaděč máte. U `systemd-boot` podržte během spouštění počítače `Space`, aby se nabídka zobrazila, a pokud Windows v seznamu není, vyberte místo toho Windows Boot Manager z vlastní nabídky spouštění vašeho počítače. U `limine` spusťte `limine-scan`, aby se Windows přidalo. Viz [duální spouštění](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows žádá obnovovací klíč BitLocker

K tomu dochází, když se Windows s BitLocker spustí z nabídky spouštění Omarchy. Spusťte je místo toho z vlastní nabídky spouštění vašeho počítače. Viz [duální spouštění](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavení Secure Boot selže nebo hlásí chybu

Viz [tabulka pro řešení problémů se Secure Boot](49-security.md#troubleshooting).

## Aktualizace

### Aktualizace mi rozbila systém

Vraťte se ke snímku pořízenému těsně před aktualizací: viz [snímky systému](48-system-snapshots.md). Pokud to nepomůže, spusťte `omarchy debug`, zvolte _Nahrát protokol_ a sdílejte odkaz v #omarchy-help na [Discordu](https://omarchy.org/discord). Jako poslední možnost `omarchy reinstall` vrátí všechny výchozí balíčky a konfigurace a přepíše vaše vlastní změny konfigurace. Viz [resetování na výchozí hodnoty](44-dotfiles.md#resetting-to-the-defaults).

## Přihlašování

### Moje heslo je při přihlášení nebo u sudo odmítnuto

Pravděpodobně jste ho desetkrát zadali špatně a byli jste uzamčeni. Uzamčení samo po dvou minutách zmizí.

Pokud máte jiný účet správce, stiskněte `Ctrl + Alt + F2`, přihlaste se k němu v textové konzoli a spusťte `sudo faillock --reset --user <your-username>`. Jinak před dalším pokusem počkejte, až uzamčení zmizí.

### Moje heslo je přijato, ale vrátím se na přihlašovací obrazovku

Rozbitý soubor prostředí relace může zabránit spuštění plochy, i když je vaše heslo správné. To se vyplatí zkontrolovat zejména po úpravách `~/.config/uwsm/env.d/`.

Stiskněte `Ctrl + Alt + F2`, přihlaste se svým běžným uživatelským jménem a heslem a prohlédněte si uživatelský žurnál aktuálního spuštění:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Hledejte chybu, která jmenuje některý z vašich souborů prostředí, a tento soubor před dalším pokusem o přihlášení přesuňte z `env.d` pryč. Pokud chyba jmenuje například `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Fatální chyba během běhu přepisu může zabránit spuštění plochy. Vrácení se ke snímku systému tyto soubory v `/home` nechá tak, jak jsou.

Až se budete moct přihlásit, uloženou kopii před přesunutím zpět opravte. `bash -n` zachytí syntaktické chyby, aniž by soubor spustil. Při testování změn mějte otevřený fungující terminál.

### Plocha se nespustí, nebo má stroj na ni příliš málo paměti

Tiny je Omarchy, ze které je odebráno vše kromě správce oken. Dostanete Hyprland s vašimi klávesovými zkratkami a skutečnými okny, malý stavový řádek s pracovními plochami, hodinami a baterií a malý spouštěč na `Super + Space`, který otevírá aplikace a restartuje nebo vypíná počítač. Horní lišta, panely, oznámení a animace zůstanou vypnuté.

Hodí se ve dvou případech: jako cesta zpět, když se plná plocha nespustí, nebo pro provoz stroje s velmi malou pamětí (laptop s 2 GB, Raspberry Pi) či stroje, který má veškerou paměť věnovat jednomu úkolu, třeba lokálnímu modelu.

Jak se dostat dovnitř pro jedno spuštění, když je plocha rozbitá:

1. Během spouštění počítače vyvolejte nabídku spouštění. U systemd-boot podržte `Space`. U Limine stiskněte libovolnou klávesu, jakmile se objeví. (`omarchy boot backend` vám řeklo, který máte, ještě když věci fungovaly; pokud to nevíte, zkuste oba způsoby.)
2. U systemd-boot vyberte _Tiny Omarchy_. U Limine stiskněte na položce Omarchy `e` a na konec příkazového řádku jádra přidejte `omarchy.tiny`.
3. Přihlaste se, otevřete terminál a opravte, co je rozbité. Při příštím spuštění bude opět plná plocha.

Jak zůstat v Tiny, dokud neřeknete jinak:

1. Otevřete nabídku Systém (`Super + Escape`), podržte `Ctrl` a _Restartovat_ se změní na _Restartovat do Tiny_. Nebo spusťte `omarchy system tiny on`.
2. Pro návrat spusťte `omarchy system tiny off`, čímž se restartujete do plné plochy.

`omarchy system tiny status` vám řekne, ve kterém režimu jste a který bude při příštím spuštění.

Několik věcí v Tiny funguje jinak, protože části, které je normálně dělají, neběží:

- Uzamčení pomocí `Super + Ctrl + L`, zavření víka nebo uspání vás odhlásí na přihlašovací obrazovku. Když stroj sedí nečinně, nic se neuzamkne, ale na laptopu se obrazovka po deseti minutách bez psaní nebo pohybu ukazatele vypne (samotné posouvání, klikání nebo dotyky se nepočítají) a libovolná klávesa ji zase zapne. Videa a hry ji nechávají zapnutou.
- Nejsou žádná oznámení.
- Wi-Fi a Bluetooth se nastavují z terminálu: `nmtui` pro Wi-Fi a `omarchy bluetooth start` pro zapnutí Bluetooth před použitím `omarchy bluetooth`.
- Cokoli, co by normálně vyvolalo výzvu k zadání hesla, místo toho potřebuje `sudo` v terminálu.
- Motivy se mění pomocí `omarchy theme set`.

## Klávesnice a displej

### Všechny moje klávesové zkratky se Super přestaly fungovat

Na některých laptopech ASUS ROG a TUF je `Fn + Super` snadno přehlédnutelná kombinace, která přepíná zámek klávesy Windows ve firmwaru (určený pro hraní, abyste náhodou neopustili hru). Nic na obrazovce vám neřekne, že k tomu došlo. Dokud je zámek zapnutý, Super nevydává vůbec nic, takže každá klávesová zkratka Omarchy, která Super používá, prostě přestane fungovat a vypadá to, že se rozbil Hyprland.

Než se začnete hrabat v `~/.config/hypr/`, stiskněte jednou `Fn + Super`, a pokud to Super nevrátí, stiskněte je znovu, abyste zámek nenechali zapnutý. Nejedná se o Fn-lock, který mění pouze chování řady kláves F.

### Některé aplikace jsou na mém displeji obrovské

Aplikace GTK a X11 se na začátku vykreslují pro displej 2x. Pokud máte displej 1x, vyberte pro něj 1x v panelu displeje (`Super + Ctrl + D`) a poté restartujte každou aplikaci, která je příliš velká. Viz [monitory](34-monitors.md#when-some-apps-come-out-oversized).

U Spotify můžete použít `Ctrl + Minus` pro zmenšení uživatelského rozhraní (a `Ctrl + Plus` pro jeho zvětšení).

## Hardware

### Funguje všechen můj hardware?

Spusťte v terminálu `omarchy rollcall`. Zkontroluje věci, které na novém nebo neobvyklém hardwaru obvykle chybí, a u každé řekne, zda prošla, selhala, nebo byla přeskočena, i s důvodem:

| Kontrola | Projde, když |
| --- | --- |
| `wifi` | Adaptér Wi-Fi má ovladač a NetworkManager ho může používat |
| `bluetooth` | Řadič Bluetooth má ovladač a je napájený |
| `audio-output` | Reproduktory nebo sluchátka dosáhnou do zvukového systému |
| `audio-input` | Vestavěný mikrofon také (laptopy) |
| `panel` | Vestavěná obrazovka je připojená (laptopy) |
| `backlight` | Jas vestavěné obrazovky lze nastavit (laptopy) |
| `touchpad` | Vestavěný touchpad je detekován (laptopy) |
| `graphics` | Plochu vykresluje GPU, ne CPU |
| `battery` | Lze číst nabití a stav baterie |
| `services` | Žádná systémová služba neselhala |

Hardware, který váš stroj nemá, se přeskočí, stejně jako rádio, které jste si sami vypnuli. Hardware, který je přítomen bez fungujícího ovladače, je selhání.

Pokud chcete spustit jen některé kontroly, jmenujte je, třeba `omarchy rollcall wifi bluetooth`. Nic to nemění a nevyžaduje to heslo.

Zpráva vynechává cokoli osobního, jako jsou názvy sítí, sériová čísla a vaše uživatelské jméno, takže ji můžete vložit rovnou do [hlášení na GitHubu](https://github.com/omacom/omarchy/issues) nebo do #omarchy-help na Discordu.

### Wi-Fi, Bluetooth, zvuk nebo trackpad právě přestaly fungovat

Než budete restartovat, zkuste vadnou součást restartovat samostatně. _Aktualizace > Hardware_ v nabídce Omarchy (`Super + Space`) obsahuje Wi-Fi, Bluetooth, Audio a Trackpad a opětovné načtení jedné z těchto položek vyřeší většinu situací typu „před pěti minutami to fungovalo“: headset Bluetooth, který se nechce znovu připojit, trackpad, který po uspání přestal fungovat, zvuk, který zmizel, když jste odpojili monitor.

### Moje externí reproduktory nehrají

Pravděpodobně proto, že nejsou nastaveny jako primární výstup. Klikněte na ikonu reproduktoru na pravé straně horní lišty a otevře se panel hlasitosti, kde si můžete vybrat výstupní zařízení (a také míchat hlasitosti jednotlivých aplikací).

### Reproduktory mého laptopu zní divně

Na některých laptopech Omarchy automaticky použije ladění reproduktorů, které opravuje frekvenční odezvu vestavěných reproduktorů. `omarchy audio tuning status` vám řekne, zda je na vašem stroji nějaké aktivní, a `omarchy audio tuning off` ho vypne, pokud raději chcete slyšet reproduktory bez úprav.

### Uspání nebo hibernace nefunguje spolehlivě

Ne všechen hardware spí dobře. Uspání můžete skrýt pomocí `omarchy toggle suspend` a hibernaci odstranit pomocí `omarchy hibernation remove`. Viz [napájení, spánek a hibernace](37-system-sleep.md).

### Kamera na mém Intel Macu se nezobrazuje

Její firmware se stáhne, jakmile bude Mac online. Viz [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikace

### Výzvy k autorizaci 1Password pro SSH agenta nebo CLI se nezobrazují

Jsou dva možné důvody:

1. Hardwarová akcelerace je vypnutá. Aby se zobrazila bohatá výzva ke schválení, musí být v 1Password zapnutá volba _Nastavení > Pokročilé > Použít hardwarovou akceleraci_. Aby začala fungovat, je nutný restart.
2. Od spuštění počítače jste 1Password nespustili. Spusťte ho a výzvy se objeví.

![Pokročilá nastavení 1Password se zaškrtnutou možností Use Hardware Acceleration](images/troubleshooting-1password.webp)
