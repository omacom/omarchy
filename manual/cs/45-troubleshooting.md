# Řešení potíží

### Rozbil jsem si systém aktualizací!

Nejprve zkuste [vrátit systém zpět](47-system-snapshots.md) na verzi před poslední aktualizací. Pokud to nepomůže, použijte `omarchy-debug` a podělte se o svůj problém na #omarchy-help na Discordu. A pokud selže i to, můžete přeinstalovat výchozí konfigurace a balíčky pomocí `omarchy-reinstall`.

### Proč jsou některé aplikace na mém displeji tak velké?

Omarchy u aplikací GTK a X11 předpokládá displej s vysokým rozlišením a měřítkem 2x, takže nastavuje `GDK_SCALE` na 2, dokud si v panelu displeje (`Super + Ctrl + D`) nezvolíte měřítko sami. Pokud máte displej s měřítkem 1x a aplikace GTK nebo X11 vycházejí příliš velké, vyberte pro něj v panelu displeje 1x, nebo přidejte `hl.env("GDK_SCALE", "1")` do `~/.config/hypr/monitors.lua` (a pak restartujte každou aplikaci, která je příliš velká). Viz [manuál k monitorům](33-monitors.md).

U Spotify můžete uživatelské rozhraní zmenšit pomocí `Ctrl + Minus` (a zvětšit pomocí `Ctrl + Plus`).

### Proč mi přestaly fungovat všechny klávesové zkratky se Super?

Na některých noteboocích ASUS ROG a TUF je `Fn + Super` snadno přehlédnutelná kombinace, která přepíná zámek klávesy Windows ve firmwaru (určený pro hraní, abyste omylem neopustili hru). Na obrazovce se nijak nedozvíte, že se to stalo. Dokud je zámek zapnutý, Super nevysílá vůbec nic — takže každá zkratka Omarchy, která Super používá, prostě přestane fungovat a vypadá to, jako by se rozbil Hyprland.

Než se začnete hrabat v `~/.config/hypr/`, stiskněte jednou `Fn + Super`, a pokud to Super nevrátí zpět, stiskněte to znovu, abyste zámek nenechali zapnutý. Nejde o Fn-lock, který mění jen to, co dělá řada kláves F.

### Prostě mi přestaly fungovat Wi-Fi, Bluetooth, zvuk nebo trackpad

Než budete restartovat počítač, zkuste restartovat samostatně jen daný nefunkční subsystém. _Update > Hardware_ v nabídce Omarchy obsahuje Wi-Fi, Bluetooth, Audio a Trackpad a opětovné načtení jednoho z nich vyřeší většinu situací typu „před pěti minutami to ještě fungovalo“ — Bluetooth sluchátka, která se nechtějí znovu připojit, trackpad, který přestal fungovat po uspání, nebo zvuk, který zmizel, když jste odpojili monitor.

### Proč mi nehrají externí reproduktory?

Pravděpodobně proto, že nejsou nastavené jako primární výstup. Klikněte na ikonu reproduktoru na pravé straně lišty a otevře se vám vyskakovací okno hlasitosti, kde si můžete vybrat výstupní zařízení (a taky míchat hlasitosti jednotlivých aplikací).

### Reproduktory mého notebooku znějí divně

Na některých noteboocích Omarchy automaticky používá vyladění reproduktorů, které koriguje frekvenční odezvu vestavěných reproduktorů. `omarchy audio tuning status` vám řekne, jestli je nějaké na vašem počítači aktivní, a `omarchy audio tuning off` ho vypne, pokud chcete reproduktory raději slyšet bez úprav.

### Proč se nemůžu přihlásit ani použít sudo svým heslem?

Pravděpodobně jste ho desetkrát zadali špatně a systém vás zablokoval. Zablokování samo po dvou minutách vyprší. Pokud se vám nechce čekat a děje se to na zamykací obrazovce, můžete stisknout `CTRL + ALT + F2`, čímž spustíte novou TTY, kde se můžete přihlásit jako root, a pak spustit `faillock --reset --user [your-username]`. Tím zablokování resetujete a můžete pokračovat.

### Heslo mi to přijme, ale vrátím se na přihlašovací obrazovku

Rozbitý soubor prostředí relace může zabránit spuštění plochy, i když je vaše heslo správné. Tohle se zvlášť vyplatí zkontrolovat po úpravách `~/.config/uwsm/env.d/`.

Stiskněte `Ctrl + Alt + F2`, přihlaste se svým běžným uživatelským jménem a heslem a prohlédněte si uživatelský žurnál aktuálního spuštění:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Hledejte chybu, která jmenuje jeden z vašich souborů prostředí, například `bad substitution`, těsně před zprávou, že značka výstupu env nebyla nalezena. Než se zkusíte znovu přihlásit, přesuňte ten soubor z `env.d` pryč. Pokud například chyba jmenuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM soubor s chybou syntaxe přeskočí, ale závažná chyba, která se projeví až za běhu souboru, jako třeba `bad substitution`, může spuštění plochy stále zabránit. Vrácení systému ze snímku tyto soubory neopraví, protože `/home` se nevrací zpět.

Až se budete moct přihlásit, opravte uloženou kopii, než ji přesunete zpět. `sh -n` zachytí chyby syntaxe, aniž by soubor spustilo, ale nedokáže zachytit každou chybu, která nastane při jeho načítání. Při testování změn mějte otevřený funkční terminál.

### Proč se mi nezobrazují výzvy k autorizaci 1Password pro 1Password SSH Agent / CLI?

To se může stát ze 2 důvodů:

Aby se zobrazila plnohodnotná výzva ke schválení, musí být zapnuté Settings > Advanced > Use Hardware Acceleration. _Poznámka: Aby to začalo fungovat, je potřeba restart._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Nebo pokud jste od spuštění počítače 1Password nespustili, výzva se nezobrazí.
