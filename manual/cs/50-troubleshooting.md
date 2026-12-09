# Řešení problémů

Tato kapitola je pro případ, kdy je něco rozbité. Níže najděte svůj příznak. Otázky typu „jak mám...“ najdete v [častých dotazech](51-faq.md).

Pokud tu váš problém není, spusťte v terminálu `omarchy debug`. Zvolte _Upload log_ a sdílejte odkaz v #omarchy-help na [Discordu](https://omarchy.org/discord). Pokud jste offline, zvolte _Save in current directory_ a log sdílejte, až budete zase online.

## Instalace a spouštění

### USB flash disk se nespouští

Než flash disk spustíte, vypněte **Secure Boot** v nastavení UEFI (obrazovka nastavení firmwaru, nazývaná také BIOS), ale **TPM 2.0** nechte zapnuté. Instalátor se se zapnutým Secure Boot nespustí. Jakmile je Omarchy nainstalované, [Secure Boot si znovu nastavíte](49-security.md#secure-boot). Viz [Instalace Omarchy](02-getting-started.md).

### Při spuštění nemůžu zadat heslo k disku

Pravděpodobně máte Bluetooth klávesnici. Heslo k disku z ní při spuštění zadat nejde, stejně jako na PC nemůžete Bluetooth klávesnici použít ke vstupu do BIOSu. Použijte klávesnici s kabelem nebo s 2.4GHz donglem. Viz [Instalace Omarchy](02-getting-started.md).

### Windows zmizelo z bootovací nabídky

Spusťte `omarchy boot backend`, abyste zjistili, jaký máte bootloader. U `systemd-boot` podržte při startu počítače `Space`, aby se nabídka zobrazila, a pokud Windows v seznamu není, vyberte místo toho Windows Boot Manager z vlastní bootovací nabídky počítače. U `limine` spusťte `limine-scan`, čímž Windows přidáte. Viz [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows chce obnovovací klíč BitLockeru

To se stane, když Windows s BitLockerem spustíte z bootovací nabídky Omarchy. Spusťte je místo toho z vlastní bootovací nabídky počítače. Viz [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Nastavení Secure Boot selže nebo hlásí chybu

Viz [tabulka řešení potíží se Secure Boot](49-security.md#troubleshooting).

## Aktualizace

### Aktualizace mi rozbila systém

Vraťte se ke snímku pořízenému těsně před aktualizací: viz [snímky systému](48-system-snapshots.md). Pokud to nepomůže, spusťte `omarchy debug`, zvolte _Upload log_ a sdílejte odkaz v #omarchy-help na [Discordu](https://omarchy.org/discord). Jako poslední možnost `omarchy reinstall` vrátí všechny výchozí balíčky a konfigurace a přepíše vaše vlastní změny konfigurace. Viz [obnovení výchozího nastavení](44-dotfiles.md#resetting-to-the-defaults).

## Přihlašování

### Heslo mi při přihlášení nebo u sudo zamítá

Pravděpodobně jste ho desetkrát zadali špatně a účet se zamkl. Zámek se sám uvolní po dvou minutách.

Pokud máte jiný administrátorský účet, stiskněte `Ctrl + Alt + F2`, přihlaste se k němu v textové konzoli a spusťte `sudo faillock --reset --user <your-username>`. Jinak počkejte, až se zámek uvolní, než to zkusíte znovu.

### Heslo je přijato, ale vrátím se na přihlašovací obrazovku

Rozbitý soubor prostředí relace může zabránit spuštění plochy, i když je heslo správné. To stojí za kontrolu zejména po úpravách `~/.config/uwsm/env.d/`.

Stiskněte `Ctrl + Alt + F2`, přihlaste se svým běžným uživatelským jménem a heslem a prohlédněte si uživatelský žurnál aktuálního spuštění:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Hledejte chybu, která jmenuje některý z vašich souborů prostředí, například `bad substitution`, těsně před zprávou, že značka výstupu prostředí nebyla nalezena. Než se zkusíte znovu přihlásit, přesuňte tento soubor z `env.d` pryč. Pokud například chyba jmenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, správce relace, který spouští plochu, soubor s syntaktickou chybou přeskočí, ale fatální chyba, která se projeví až při běhu souboru, jako `bad substitution`, může spuštění plochy stále zabránit. Vrácení snímku systému tyto soubory neopraví, protože `/home` se nevrací.

Jakmile se můžete přihlásit, uloženou kopii opravte, než ji přesunete zpět. `sh -n` zachytí syntaktické chyby, aniž by soubor spustil, ale nedokáže zachytit každou chybu, která nastane při jeho načtení. Při testování změn mějte otevřený funkční terminál.

### Plocha se nespustí, nebo má stroj na ni příliš málo paměti

Tiny je Omarchy, ze které je odebráno vše kromě správce oken. Získáte Hyprland s vašimi klávesovými zkratkami a skutečnými okny, malý stavový panel s pracovními plochami, hodinami a baterií a malý spouštěč na `Super + Space`, který otevírá aplikace a restartuje nebo vypíná. Horní panel, panely, oznámení a animace zůstávají vypnuté.

Chtít ho budete ve dvou případech: jako cestu zpět, když se plná plocha nespustí, nebo pro provoz stroje s velmi malou pamětí (2 GB laptop, Raspberry Pi) nebo stroje, který má veškerou paměť věnovat jedné úloze, například lokálnímu modelu.

Jak se dostat dovnitř pro jedno spuštění, když je plocha rozbitá:

1. Při startu počítače vyvolejte bootovací nabídku. U systemd-boot podržte `Space`. U Limine stiskněte libovolnou klávesu, jakmile se objeví. (`omarchy boot backend` vám řekl, který máte, ještě když vše fungovalo; pokud nevíte, zkuste obojí.)
2. U systemd-boot vyberte _Tiny Omarchy_. U Limine stiskněte `e` u položky Omarchy a na konec příkazového řádku jádra přidejte `omarchy.tiny`.
3. Přihlaste se, otevřete terminál a opravte, co je rozbité. Při příštím spuštění se opět vrátí plná plocha.

Jak zůstat v Tiny, dokud neřeknete jinak:

1. Otevřete nabídku System (`Super + Escape`), podržte `Ctrl` a _Reboot_ se změní na _Reboot into Tiny_. Nebo spusťte `omarchy system tiny on`.
2. Pro návrat spusťte `omarchy system tiny off`, což restartuje do plné plochy.

`omarchy system tiny status` vám řekne, ve kterém režimu jste a který bude při příštím spuštění.

Několik věcí v Tiny funguje jinak, protože části, které je normálně dělají, neběží:

- Zamknutí pomocí `Super + Ctrl + L`, zavření víka nebo uspání vás odhlásí na přihlašovací obrazovku. Když stroj nečinně stojí, nic se nezamkne, ale na laptopu se obrazovka po deseti minutách bez psaní nebo pohybu ukazatele vypne (samotné posouvání, klikání nebo dotyk se nepočítá) a libovolná klávesa ji znovu zapne. Videa a hry ji nechávají zapnutou.
- Nejsou žádná oznámení.
- Wi-Fi a Bluetooth se nastavují z terminálu: `nmtui` pro Wi-Fi a `omarchy bluetooth start` pro zapnutí Bluetooth, než použijete `omarchy bluetooth`.
- Cokoli, co by vyvolalo výzvu k zadání hesla, místo toho potřebuje `sudo` v terminálu.
- Motivy se mění pomocí `omarchy theme set`.

## Klávesnice a displej

### Všechny moje klávesové zkratky se Super přestaly fungovat

Na některých laptopech ASUS ROG a TUF je `Fn + Super` snadno přehlédnutelný akord, který přepíná firmwarový zámek klávesy Windows (určený pro hraní, abyste omylem neopustili hru). Nic na obrazovce vám neřekne, že se to stalo. Dokud je zámek zapnutý, Super nevydává vůbec nic, takže každá zkratka Omarchy, která Super používá, prostě přestane fungovat a vypadá to, že se rozbil Hyprland.

Stiskněte jednou `Fn + Super`, než se začnete hrabat v `~/.config/hypr/`, a pokud to Super nevrátí, stiskněte to znovu, abyste zámek nenechali zapnutý. Nejde o Fn-lock, který mění jen to, co dělá řada kláves F.

### Některé aplikace jsou na mém displeji obrovské

Aplikace GTK a X11 se zpočátku kreslí pro displej 2x. Pokud máte displej 1x, vyberte pro něj 1x v panelu displeje (`Super + Ctrl + D`) a poté restartujte každou aplikaci, která je příliš velká. Viz [monitory](34-monitors.md#when-some-apps-come-out-oversized).

U Spotify můžete použít `Ctrl + Minus` ke zmenšení uživatelského rozhraní (a `Ctrl + Plus` k jeho zvětšení).

## Hardware

### Funguje všechen můj hardware?

Spusťte v terminálu `omarchy rollcall`. Zkontroluje věci, které na novém nebo neobvyklém hardwaru obvykle chybí, a u každé řekne pass, fail nebo skip, s důvodem:

| Kontrola | Splněno, když |
| --- | --- |
| `wifi` | Adaptér Wi-Fi má ovladač a NetworkManager ho může používat |
| `bluetooth` | Řadič Bluetooth má ovladač a je zapnutý |
| `audio-output` | Reproduktory nebo sluchátka jsou dostupné zvukovému systému |
| `audio-input` | Vestavěný mikrofon také (laptopy) |
| `panel` | Vestavěná obrazovka je připojená (laptopy) |
| `backlight` | Jas vestavěné obrazovky lze nastavit (laptopy) |
| `touchpad` | Vestavěný touchpad je detekován (laptopy) |
| `graphics` | Plochu kreslí GPU, ne CPU |
| `battery` | Lze číst nabití a stav baterie |
| `services` | Žádná systémová služba neselhala |

Hardware, který váš stroj nemá, se přeskočí, stejně jako rádio, které jste sami vypnuli. Hardware, který tam je bez funkčního ovladače, je selhání.

Uveďte kontroly, které se mají spustit jen některé, například `omarchy rollcall wifi bluetooth`. Nic nemění a nevyžaduje heslo.

Hlášení vynechává cokoli osobního, jako názvy sítí, sériová čísla a vaše uživatelské jméno, takže ho můžete vložit přímo do [GitHub issue](https://github.com/omacom/omarchy/issues) nebo do #omarchy-help na Discordu.

### Wi-Fi, Bluetooth, zvuk nebo trackpad právě přestaly fungovat

Než restartujete, zkuste restartovat dotčenou část samotnou. _Update > Hardware_ v nabídce Omarchy (`Super + Space`) obsahuje Wi-Fi, Bluetooth, Audio a Trackpad a opětovné načtení jedné z nich vyřeší většinu situací typu „před pěti minutami to fungovalo“: Bluetooth headset, který se nechce znovu připojit, trackpad, který po uspání přestal fungovat, zvuk, který zmizel, když jste odpojili monitor.

### Moje externí reproduktory nehrají

Pravděpodobně proto, že nejsou nastaveny jako primární výstup. Klikněte na ikonu reproduktoru na pravé straně horního panelu, čímž se otevře panel hlasitosti, kde si můžete vybrat výstupní zařízení (a také mixovat hlasitosti jednotlivých aplikací).

### Reproduktory mého laptopu znějí divně

Na některých laptopech Omarchy automaticky použije ladění reproduktorů, které koriguje frekvenční odezvu vestavěných reproduktorů. `omarchy audio tuning status` vám řekne, zda je na vašem stroji nějaké aktivní, a `omarchy audio tuning off` ho vypne, pokud raději chcete slyšet reproduktory bez úprav.

### Uspání nebo hibernace nefunguje spolehlivě

Ne všechen hardware spí dobře. Uspání můžete skrýt pomocí `omarchy toggle suspend` a hibernaci odstranit pomocí `omarchy hibernation remove`. Viz [napájení, spánek a hibernace](37-system-sleep.md).

### Kamera na mém Intel Macu se nezobrazuje

Její firmware se stáhne, jakmile bude Mac online. Viz [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikace

### Výzvy k autorizaci 1Password pro SSH agenta nebo CLI se nezobrazují

Jsou dva možné důvody:

1. Hardwarová akcelerace je vypnutá. Aby se zobrazila bohatá výzva ke schválení, musí být v 1Password zapnuto _Settings > Advanced > Use Hardware Acceleration_. Aby začalo fungovat, je nutný restart.
2. Od spuštění jste 1Password nespustili. Spusťte ho a výzvy se objeví.

![Pokročilá nastavení 1Password se zaškrtnutým Use Hardware Acceleration](images/troubleshooting-1password.webp)
