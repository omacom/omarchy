# Řešení problémů

Tato kapitola je pro chvíle, kdy je něco rozbité. Níže najděte svůj příznak. Pro otázky typu „jak provedu...“ se podívejte do [FAQ](51-faq.md).

Pokud tu váš problém není, spusťte v terminálu `omarchy debug`. Zvolte _Upload log_ a sdílejte odkaz v #omarchy-help na [Discordu](https://omarchy.org/discord). Pokud jste offline, zvolte _Save in current directory_ a log sdílejte, až budete zase online.

## Instalace a spouštění

### USB flash disk se nespustí

Před spuštěním z flash disku vypněte v nastavení UEFI (na obrazovce nastavení firmwaru, které se také říká BIOS) **Secure Boot**, ale **TPM 2.0** nechte zapnuté. S zapnutým Secure Bootem se instalátor nespustí. Jakmile bude Omarchy nainstalovaný, [Secure Boot si znovu nastavíte](49-security.md#secure-boot). Viz [Instalace Omarchy](02-getting-started.md).

### Při spuštění nemůžu zadat heslo k disku

Pravděpodobně používáte Bluetooth klávesnici. Heslo k disku z ní při spuštění zadat nejde, stejně jako na PC nemůžete Bluetooth klávesnicí vstoupit do BIOSu. Použijte klávesnici s kabelem nebo s 2,4GHz donglem. Viz [Instalace Omarchy](02-getting-started.md).

### Windows zmizel z nabídky při spuštění

Spuštěním `omarchy boot backend` zjistíte, který zavaděč máte. U `systemd-boot` podržte při startu počítače `Space`, aby se zobrazila nabídka, a pokud Windows není v seznamu, vyberte místo toho Windows Boot Manager z vlastní spouštěcí nabídky počítače. U `limine` spusťte `limine-scan`, aby se Windows přidal. Viz [duální spuštění](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows požaduje obnovovací klíč BitLockeru

K tomu dochází, když se Windows s BitLockerem spustí ze spouštěcí nabídky Omarchy. Spouštějte jej místo toho z vlastní spouštěcí nabídky počítače. Viz [duální spuštění](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavení Secure Bootu selže nebo hlásí chybu

Viz [tabulka řešení problémů se Secure Bootem](49-security.md#troubleshooting).

## Aktualizace

### Aktualizace mi rozbila systém

Vraťte se ke snímku pořízenému těsně před aktualizací: viz [snímky systému](48-system-snapshots.md). Pokud to nepomůže, spusťte `omarchy debug`, zvolte _Upload log_ a sdílejte odkaz v #omarchy-help na [Discordu](https://omarchy.org/discord). Jako poslední možnost `omarchy reinstall` vrátí všechny výchozí balíčky a konfigurace a přepíše vaše vlastní změny konfigurace. Viz [obnovení výchozího nastavení](44-dotfiles.md#resetting-to-the-defaults).

## Přihlašování

### Heslo je při přihlášení nebo u sudo odmítnuto

Pravděpodobně jste ho desetkrát zadali špatně a byli jste uzamčeni. Uzamčení samo zmizí po dvou minutách.

Pokud máte další účet správce, stiskněte `Ctrl + Alt + F2`, přihlaste se k němu v textové konzoli a spusťte `sudo faillock --reset --user <your-username>`. Jinak před dalšími pokusy počkejte, až uzamčení zmizí.

### Heslo projde, ale vrátím se na přihlašovací obrazovku

Rozbitý soubor prostředí relace může zabránit spuštění plochy, i když je vaše heslo správné. Vyplatí se to zkontrolovat hlavně po úpravách `~/.config/uwsm/env.d/`.

Stiskněte `Ctrl + Alt + F2`, přihlaste se svým běžným uživatelským jménem a heslem a prohlédněte si uživatelský žurnál aktuálního spuštění:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Hledejte chybu, která jmenuje některý z vašich souborů prostředí, například `bad substitution`, těsně před zprávou, že se nenašla značka výstupu prostředí. Než se zkusíte znovu přihlásit, přesuňte daný soubor z `env.d` pryč. Pokud například chyba jmenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, správce relace, který spouští plochu, soubor s chybou syntaxe přeskočí, ale fatální chyba, která se projeví až za běhu souboru, například `bad substitution`, může spuštění plochy stále zabránit. Obnovení snímku systému tyto soubory neopraví, protože se `/home` neobnovuje.

Až se budete moci přihlásit, opravte uloženou kopii, než ji přesunete zpět. `sh -n` zachytí chyby syntaxe, aniž soubor spustí, ale nedokáže zachytit všechny chyby, které nastanou při jeho načtení. Při testování změn mějte otevřený funkční terminál.

### Plocha se nespustí nebo na ni má počítač příliš málo paměti

Tiny je Omarchy, ze kterého bylo odebráno vše kromě správce oken. Získáte Hyprland se svými klávesovými zkratkami a skutečnými okny, malý stavový řádek s pracovními plochami, hodinami a baterií a malý spouštěč na `Super + Space`, který otevírá aplikace a restartuje nebo vypíná počítač. Horní lišta, panely, oznámení a animace zůstávají vypnuté.

Hodí se ve dvou případech: jako cesta zpět, když se celá plocha nespustí, nebo pro provoz počítače s velmi malou pamětí (notebook s 2 GB, Raspberry Pi) či počítače, který má veškerou paměť věnovat jedné úloze, například lokálnímu modelu.

Jak se dostat dovnitř pro jedno spuštění, když je plocha rozbitá:

1. Při startu počítače vyvolejte spouštěcí nabídku. U systemd-boot podržte `Space`. U Limine stiskněte libovolnou klávesu hned, jak se objeví. (`omarchy boot backend` vám řekl, který máte, ještě když věci fungovaly; pokud to nevíte, vyzkoušejte oba.)
2. U systemd-boot vyberte _Tiny Omarchy_. U Limine stiskněte na položce Omarchy `e` a na konec příkazového řádku jádra přidejte `omarchy.tiny`.
3. Přihlaste se, otevřete terminál a opravte, co je rozbité. Při příštím spuštění se znovu načte celá plocha.

Jak zůstat v Tiny, dokud neřeknete jinak:

1. Otevřete nabídku Systém (`Super + Escape`), podržte `Ctrl` a _Reboot_ se změní na _Reboot into Tiny_. Nebo spusťte `omarchy system tiny on`.
2. Pro návrat spusťte `omarchy system tiny off`, což restartuje počítač do celé plochy.

`omarchy system tiny status` vám řekne, ve kterém režimu jste a ve kterém se počítač příště spustí.

Několik věcí funguje v Tiny jinak, protože části, které je běžně zajišťují, neběží:

- Uzamčení pomocí `Super + Ctrl + L`, zavření víka nebo uspání vás odhlásí na přihlašovací obrazovku. Když počítač nečinně sedí, nic se neuzamkne.
- Nejsou žádná oznámení.
- Wi-Fi a Bluetooth se nastavují z terminálu: `nmtui` pro Wi-Fi a `omarchy bluetooth start` pro zapnutí Bluetoothu před použitím `omarchy bluetooth`.
- Cokoli, co by běžně vyvolalo výzvu k zadání hesla, místo toho potřebuje `sudo` v terminálu.
- Motivy se mění pomocí `omarchy theme set`.

## Klávesnice a displej

### Všechny moje klávesové zkratky se Super přestaly fungovat

Na některých noteboocích ASUS ROG a TUF je `Fn + Super` snadno přehlédnutelná kombinace, která přepíná firmwarový zámek klávesy Windows (určený pro hraní, abyste omylem neodešli ze hry). Nic na obrazovce vám neřekne, že se to stalo. Dokud je zámek zapnutý, Super nevydává vůbec nic, takže každá zkratka Omarchy, která Super používá, prostě přestane fungovat, a vypadá to, jako by se rozbil Hyprland.

Než se pustíte do prohrabávání `~/.config/hypr/`, stiskněte jednou `Fn + Super`, a pokud to Super nevrátí, stiskněte je znovu, abyste zámek nenechali zapnutý. Není to Fn-lock, který mění pouze chování řady F-kláves.

### Některé aplikace jsou na mém displeji obrovské

Aplikace GTK a X11 se zpočátku kreslí pro displej 2x. Pokud máte displej 1x, vyberte pro něj v panelu displeje (`Super + Ctrl + D`) 1x a poté restartujte každou aplikaci, která je příliš velká. Viz [monitory](34-monitors.md#when-some-apps-come-out-oversized).

U Spotify můžete použít `Ctrl + Minus` pro zmenšení uživatelského rozhraní (a `Ctrl + Plus` pro jeho zvětšení).

## Hardware

### Funguje mi všechen hardware?

Spusťte v terminálu `omarchy rollcall`. Zkontroluje věci, které na novém nebo neobvyklém hardwaru rády chybí, a u každé řekne, zda prošla, selhala nebo byla přeskočena, i s důvodem:

| Kontrola | Projde, když |
| --- | --- |
| `wifi` | Wi-Fi adaptér má ovladač a NetworkManager ho může používat |
| `bluetooth` | Bluetooth řadič má ovladač a je napájený |
| `audio-output` | Reproduktory nebo sluchátka dosáhnou na zvukový systém |
| `audio-input` | Vestavěný mikrofon také (notebooky) |
| `panel` | Vestavěná obrazovka je připojená (notebooky) |
| `backlight` | Jas vestavěné obrazovky lze nastavit (notebooky) |
| `touchpad` | Vestavěný touchpad je detekován (notebooky) |
| `graphics` | Plochu kreslí GPU, ne CPU |
| `battery` | Lze číst nabití a stav baterie |
| `services` | Neselhala žádná systémová služba |

Hardware, který váš počítač nemá, se přeskočí, stejně jako rádio, které jste sami vypnuli. Hardware, který je přítomen, ale nemá funkční ovladač, je selhání.

Uveďte názvy kontrol, pokud chcete spustit jen některé, například `omarchy rollcall wifi bluetooth`. Nic to nemění a nevyžaduje to heslo.

Zpráva vynechává vše osobní, jako jsou názvy sítí, sériová čísla a vaše uživatelské jméno, takže ji můžete vložit přímo do [issue na GitHubu](https://github.com/omacom/omarchy/issues) nebo do #omarchy-help na Discordu.

### Wi-Fi, Bluetooth, zvuk nebo touchpad právě přestaly fungovat

Než počítač restartujete, zkuste problematickou součást restartovat samostatně. _Update > Hardware_ v nabídce Omarchy (`Super + Space`) obsahuje Wi-Fi, Bluetooth, Audio a Trackpad a opětovné načtení jednoho z nich vyřeší většinu situací typu „před pěti minutami to fungovalo“: Bluetooth headset, který se nechce znovu připojit, touchpad, který přestal reagovat po uspání, zvuk, který zmizel po odpojení monitoru.

### Externí reproduktory mi nehrají

Pravděpodobně proto, že nejsou nastavené jako hlavní výstup. Klikněte na ikonu reproduktoru na pravé straně horní lišty a otevře se panel hlasitosti, kde si můžete vybrat výstupní zařízení (a také míchat hlasitosti jednotlivých aplikací).

### Reproduktory notebooku mi znějí divně

Na některých noteboocích Omarchy automaticky použije ladění reproduktorů, které koriguje frekvenční odezvu vestavěných reproduktorů. `omarchy audio tuning status` vám řekne, zda je na vašem počítači nějaké aktivní, a `omarchy audio tuning off` ho vypne, pokud raději uslyšíte reproduktory bez úprav.

### Uspání nebo hibernace nefungují spolehlivě

Ne všechen hardware dobře spí. Uspání můžete skrýt pomocí `omarchy toggle suspend` a hibernaci odstranit pomocí `omarchy hibernation remove`. Viz [napájení, spánek a hibernace](37-system-sleep.md).

### Kamera na mém Intel Macu se nezobrazuje

Její firmware se stáhne, jakmile bude Mac online. Viz [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikace

### Autorizační výzvy 1Passwordu pro SSH agenta nebo CLI se nezobrazují

Jsou dva možné důvody:

1. Je vypnutá hardwarová akcelerace. Aby se mohla zobrazit plnohodnotná výzva ke schválení, musí být v 1Passwordu zapnutá volba _Settings > Advanced > Use Hardware Acceleration_. Aby začala fungovat, je potřeba restart.
2. Od spuštění počítače jste 1Password nespustili. Spusťte ho a výzvy se objeví.

![Pokročilá nastavení 1Passwordu se zaškrtnutou volbou Use Hardware Acceleration](images/troubleshooting-1password.webp)
