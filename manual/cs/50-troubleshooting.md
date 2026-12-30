# Řešení problémů

Tato kapitola je pro případ, že je něco rozbité. Svůj příznak najdete níže. S otázkami typu „jak mám…“ se obraťte na [časté dotazy](51-faq.md).

Pokud tu váš problém není, spusťte v terminálu `omarchy debug`. Zvolte _Nahrát protokol_ a odkaz sdílejte v #omarchy-help na [Discordu](https://omarchy.org/discord). Pokud jste offline, zvolte _Uložit do aktuálního adresáře_ a protokol sdílejte, až budete zase online.

## Instalace a spouštění

### Z USB flash disku nejde spustit systém

Před spuštěním z disku vypněte v nastavení UEFI (obrazovka nastavení firmwaru, nazývaná také BIOS) **Secure Boot**, ale **TPM 2.0** nechte zapnuté. S zapnutým Secure Boot se instalační program nespustí. Až bude Omarchy nainstalované, [Secure Boot si znovu nastavíte](49-security.md#secure-boot). Viz [Instalace Omarchy](02-getting-started.md).

### Při spuštění nemůžu zadat heslo k disku

Pravděpodobně máte Bluetooth klávesnici. Heslo k disku z ní při spuštění zadat nejde, stejně jako na PC nemůžete Bluetooth klávesnici použít k vstupu do BIOSu. Použijte klávesnici s kabelem nebo s 2.4GHz dongle. Viz [Instalace Omarchy](02-getting-started.md).

### Windows zmizelo z bootovací nabídky

Spuštěním `omarchy boot backend` zjistíte, jaký máte bootloader. U `systemd-boot` podržte během spouštění počítače `Space`, aby se nabídka zobrazila, a pokud Windows v seznamu není, vyberte místo toho Windows Boot Manager z vlastní bootovací nabídky počítače. U `limine` spusťte `limine-scan`, aby se Windows přidalo. Viz [duální spouštění](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows požaduje obnovovací klíč BitLockeru

To se stává, když se Windows s BitLockerem spouští z bootovací nabídky Omarchy. Spouštějte je místo toho z vlastní bootovací nabídky počítače. Viz [duální spouštění](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavení Secure Boot selže nebo hlásí chybu

Viz [tabulka řešení problémů se Secure Boot](49-security.md#troubleshooting).

## Aktualizace

### Aktualizace mi rozbila systém

Vraťte se ke snímku pořízenému těsně před aktualizací: viz [snímky systému](48-system-snapshots.md). Pokud to nepomůže, spusťte `omarchy debug`, zvolte _Nahrát protokol_ a odkaz sdílejte v #omarchy-help na [Discordu](https://omarchy.org/discord). V krajním případě `omarchy reinstall` vrátí všechny výchozí balíčky a konfigurace a přepíše vaše vlastní změny konfigurace. Viz [resetování do výchozího stavu](44-dotfiles.md#resetting-to-the-defaults).

## Přihlašování

### Moje heslo je při přihlášení nebo u sudo odmítnuto

Pravděpodobně jste ho desetkrát zadali špatně a účet se vám zamkl. Zamknutí se samo zruší po dvou minutách.

Pokud máte jiný administrátorský účet, stiskněte `Ctrl + Alt + F2`, přihlaste se k němu v textové konzoli a spusťte `sudo faillock --reset --user <your-username>`. Jinak počkejte, až zamknutí vyprší, a zkuste to znovu.

### Moje heslo je přijato, ale vrátím se na přihlašovací obrazovku

Rozbitý soubor prostředí relace může zabránit spuštění desktopu, i když je vaše heslo správné. To stojí za kontrolu zejména po úpravách `~/.config/uwsm/env.d/`.

Stiskněte `Ctrl + Alt + F2`, přihlaste se svým běžným uživatelským jménem a heslem a prohlédněte si uživatelský žurnál aktuálního spuštění:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Hledejte chybu, která jmenuje některý z vašich souborů prostředí, a tento soubor před dalším pokusem o přihlášení přesuňte z `env.d` pryč. Pokud například chyba jmenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Fatální chyba při spuštění přepsání může zabránit spuštění desktopu. Vrácení ke snímku systému nechává tyto soubory v `/home` tak, jak jsou.

Jakmile se můžete přihlásit, uloženou kopii před přesunutím zpět opravte. `bash -n` zachytí syntaktické chyby, aniž soubor spustí. Při testování změn mějte otevřený funkční terminál.

### Desktop se nespustí, nebo má stroj na něj příliš málo paměti

Tiny je Omarchy, ze kterého je odebráno vše kromě správce oken. Získáte Hyprland se svými klávesovými zkratkami a skutečnými okny, malý stavový řádek s pracovními plochami, hodinami a baterií a malý spouštěč na `Super + Space`, který otevírá aplikace a restartuje nebo vypíná systém. Horní lišta, panely, oznámení a animace zůstávají vypnuté.

Budete ho chtít ve dvou případech: jako cestu zpět, když se plný desktop nespustí, nebo pro provoz stroje s velmi malou pamětí (2 GB laptop, Raspberry Pi) nebo stroje, který má veškerou paměť věnovat jednomu úkolu, třeba lokálnímu modelu.

Jak se dostat dovnitř na jedno spuštění, když je desktop rozbitý:

1. Při spouštění počítače vyvolejte bootovací nabídku. U systemd-boot podržte `Space`. U Limine stiskněte jakoukoli klávesu, jakmile se objeví. (`omarchy boot backend` vám řeklo, který máte, ještě když vše fungovalo; pokud nevíte, zkuste oba.)
2. U systemd-boot vyberte _Tiny Omarchy_. U Limine stiskněte `e` u položky Omarchy a na konec příkazového řádku jádra přidejte `omarchy.tiny`.
3. Přihlaste se, otevřete terminál a opravte, co je rozbité. Další spuštění už bude zase plný desktop.

Jak zůstat v Tiny, dokud neřeknete jinak:

1. Otevřete nabídku Systém (`Super + Escape`), podržte `Ctrl` a _Restartovat_ se změní na _Restartovat do Tiny_. Nebo spusťte `omarchy system tiny on`.
2. Pro návrat spusťte `omarchy system tiny off`, což restartuje do plného desktopu.

`omarchy system tiny status` vám řekne, ve kterém režimu jste a který bude při příštím spuštění.

Několik věcí v Tiny funguje jinak, protože části, které je normálně dělají, neběží:

- Zamknutí pomocí `Super + Ctrl + L`, zavření víka nebo uspání vás odhlásí na přihlašovací obrazovku. Když stroj nečinně stojí, nic se nezamyká, ale na laptopu se obrazovka po deseti minutách bez psaní nebo pohybu ukazatele vypne (samotné posouvání, klikání nebo dotyk se nepočítá) a jakákoli klávesa ji znovu zapne. Videa a hry ji nechávají zapnutou.
- Nejsou žádná oznámení.
- Wi-Fi a Bluetooth se nastavují z terminálu: `nmtui` pro Wi-Fi a `omarchy bluetooth start` pro zapnutí Bluetooth před použitím `omarchy bluetooth`.
- Cokoli, co by normálně vyvolalo výzvu k zadání hesla, místo toho potřebuje `sudo` v terminálu.
- Motivy se mění pomocí `omarchy theme set`.

## Klávesnice a displej

### Všechny moje klávesové zkratky se Super přestaly fungovat

Na některých laptopech ASUS ROG a TUF je `Fn + Super` snadno přehlédnutelná kombinace, která přepíná firmwarový zámek klávesy Windows (určený pro hraní, abyste omylem neodešli ze hry). Nic na obrazovce vám neřekne, že se to stalo. Dokud je zámek zapnutý, Super nevydává vůbec nic, takže každá klávesová zkratka Omarchy, která Super používá, prostě přestane fungovat a vypadá to, jako by se rozbil Hyprland.

Stiskněte jednou `Fn + Super`, než se začnete hrabat v `~/.config/hypr/`, a pokud to Super nevrátí, stiskněte kombinaci znovu, abyste zámek nenechali zapnutý. Nejde o Fn-lock, který mění jen to, co dělá řada kláves F.

### Některé aplikace jsou na mém displeji příliš velké nebo příliš malé

GTK a X11 aplikace sdílejí jedno měřítko napříč všemi displeji. S více připojenými obrazovkami mohou aplikace na té hustší vypadat malé. Pokud jsou aplikace příliš velké, zkontrolujte přepsání `GDK_SCALE` v `~/.config/hypr/monitors.lua`. V panelu displeje (`Super + Ctrl + D`) vyberte měřítko pro svůj displej a dotčené aplikace restartujte. Viz [monitory](34-monitors.md#when-some-apps-come-out-oversized).

U Spotify můžete použít `Ctrl + Minus` ke zmenšení UI (a `Ctrl + Plus` k jeho zvětšení).

## Hardware

### Funguje mi všechen hardware?

V terminálu spusťte `omarchy rollcall`. Zkontroluje věci, které na novém nebo neobvyklém hardwaru obvykle chybějí, a u každé řekne, zda prošla, neprošla, nebo byla přeskočena, i s důvodem:

| Kontrola | Úspěch, když |
| --- | --- |
| `wifi` | Adaptér Wi-Fi má ovladač a NetworkManager ho dokáže používat |
| `bluetooth` | Řadič Bluetooth má ovladač a je zapnutý |
| `audio-output` | Reproduktory nebo sluchátka jsou dosažitelné pro zvukový systém |
| `audio-input` | Vestavěný mikrofon také (laptopy) |
| `panel` | Vestavěná obrazovka je připojená (laptopy) |
| `backlight` | Lze nastavit jas vestavěné obrazovky (laptopy) |
| `touchpad` | Vestavěný touchpad je detekován (laptopy) |
| `graphics` | Desktop vykresluje GPU, ne CPU |
| `battery` | Lze číst nabití a stav baterie |
| `services` | Žádná systémová služba neselhala |

Hardware, který váš stroj nemá, se přeskočí, stejně jako rádio, které jste sami vypnuli. Hardware, který je přítomen, ale nemá funkční ovladač, je selhání.

Názvy kontrol zadejte, chcete-li spustit jen některé, například `omarchy rollcall wifi bluetooth`. Nic to nemění a nevyžaduje heslo.

Zpráva vynechává vše osobní, jako jsou názvy sítí, sériová čísla a vaše uživatelské jméno, takže ji můžete vložit přímo do [hlášení na GitHubu](https://github.com/omacom/omarchy/issues) nebo do #omarchy-help na Discordu.

### Wi-Fi, Bluetooth, zvuk nebo trackpad právě přestaly fungovat

Než restartujete celý systém, zkuste problematickou část restartovat samostatně. _Aktualizace > Hardware_ v nabídce Omarchy (`Super + Space`) obsahuje Wi-Fi, Bluetooth, Zvuk a Trackpad a opětovné načtení jedné z těchto položek vyřeší většinu situací typu „před pěti minutami to fungovalo“: Bluetooth sluchátka, která se nechtějí znovu připojit, trackpad, který po uspání přestal fungovat, zvuk, který zmizel, když jste odpojili monitor.

### Moje externí reproduktory nehrají

Pravděpodobně proto, že nejsou nastavené jako primární výstup. Klikněte na ikonu reproduktoru na pravé straně horní lišty a otevře se panel hlasitosti, kde můžete vybrat výstupní zařízení (a také mixovat hlasitosti jednotlivých aplikací).

### Reproduktory mého laptopu znějí divně

Na některých laptopech Omarchy automaticky aplikuje ladění reproduktorů, které koriguje frekvenční odezvu vestavěných reproduktorů. `omarchy audio tuning status` vám řekne, zda je na vašem stroji nějaké aktivní, a `omarchy audio tuning off` ho vypne, pokud chcete reproduktory slyšet bez úprav.

### Uspání nebo hibernace nefunguje spolehlivě

Ne všechen hardware spí dobře. Uspání můžete skrýt pomocí `omarchy toggle suspend` a hibernaci odebrat pomocí `omarchy hibernation remove`. Viz [napájení, spánek a hibernace](37-system-sleep.md).

### Kamera na mém Intel Macu se nezobrazuje

Její firmware se stáhne, jakmile byl Mac online. Viz [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikace

### Autorizační výzvy 1Password pro SSH agenta nebo CLI se nezobrazují

Existují dva možné důvody:

1. Hardwarová akcelerace je vypnutá. Aby se zobrazila plnohodnotná výzva ke schválení, musí být v 1Password zapnuté _Nastavení > Pokročilé > Použít hardwarovou akceleraci_. Aby to začalo fungovat, je potřeba restart.
2. Od spuštění systému jste 1Password nespustili. Spusťte ho a výzvy se objeví.

![Pokročilá nastavení 1Password se zaškrtnutým Použít hardwarovou akceleraci](images/troubleshooting-1password.webp)
