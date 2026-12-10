# Konfigurační soubory (Dotfiles)

Téměř vše v Omarchy se nastavuje v obyčejných textových souborech a změna vašeho nastavení znamená upravit některý z nich. V Linuxu se jim říká dotfiles, protože žijí ve skrytých složkách, jejichž názvy začínají tečkou. Je dobré znát dvě místa:

- `~/.config` obsahuje vaše soubory, pro vaše změny. Aktualizace je nechávají na pokoji, s výjimkou vzácných případů, kdy aktualizace musí obnovit konfiguraci do původní podoby, a tehdy je vaše verze zachována vedle ní jako soubor `.bak.<timestamp>`.
- `/usr/share/omarchy` obsahuje vlastní výchozí nastavení Omarchy. Ty neupravujte: patří k balíčku Omarchy, takže vaše změny budou při příští aktualizaci jednoduše přepsány. Chcete-li změnit výchozí hodnotu, přepište její hodnotu místo toho v `~/.config`.

Nejjednodušší cestou dovnitř je nabídka Omarchy (`Super + Space`): _Nastavení > Klávesnice > Klávesové zkratky_, _Nastavení > Vstup_ a _Nastavení > Konfigurace > [file]_ otevřou klíčové konfigurace ve vašem editoru (Plain na nových instalacích, Neovim na počítačích nainstalovaných před verzí 4.6; změníte to v _Nastavení > Výchozí > Editor_). Když soubor upravíte tímto způsobem, vše, co potřebuje restart, se za vás restartuje, jakmile editor zavřete.

### Klíčové soubory

| Soubor                  | Účel              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hlavní konfigurace Hyprland. Načítá výchozí nastavení Omarchy plus vaše přepisující soubory níže. [Další informace o konfiguracích Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše vlastní klávesové zkratky a přepisy výchozích. |
| `~/.config/hypr/monitors.lua` | Nastavení monitorů, která panel monitorů nepokrývá, jako je otočení, další režimy nebo ponechání monitoru vypnutého. |
| `~/.config/hypr/input.lua` | Ovládá rozložení klávesnice, myš a nastavení trackpadu. |
| `~/.config/hypr/looknfeel.lua` | Ovládá mezery, okraje, animace a zbytek vzhledu. |
| `~/.config/hypr/autostart.lua` | Ovládá další procesy spouštěné se relací. |
| `~/.config/omarchy/shell.json` | Ovládá shell Omarchy: pozici panelu, rozložení a widgety, plus spořič obrazovky, zámek a časy nečinnosti. |
| `~/.config/foot/foot.ini` | Ovládá váš terminál (foot je výchozí). |
| `~/.XCompose` | Definuje vaše emoji pro rychlý přístup a automatické doplňování jména/e-mailu. Po provedení změn nezapomeňte spustit `omarchy restart xcompose`. |

Pokud nakonec provedete spoustu změn, abyste si vyladili vlastní nastavení, je dobré si všechny tyto dotfiles zálohovat. [Stow je skvělý způsob, jak to udělat](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Obnovení výchozího nastavení

Pokud si v konfiguraci uděláte nepořádek, existují tři úrovně vrácení zpět, od mírné po drastickou:

| Co | Jak | Co to udělá |
| --- | --- | --- |
| Jedna konfigurace | _Aktualizace > Konfigurace_ v nabídce Omarchy | Obnoví konfiguraci, kterou vyberete, na výchozí nastavení Omarchy |
| Všechny konfigurace | `omarchy reinstall configs` | Obnoví každou konfiguraci na výchozí |
| Konfigurace a balíčky | `omarchy reinstall` | Přeinstaluje všechny výchozí balíčky Omarchy, přepne vás na stabilní kanál (edge na Apple Silicon), sníží verzi všech balíčků, které jsou příliš nové, a obnoví všechny konfigurační soubory |

Všechny tři přepíší vaše vlastní změny v konfiguracích, které obnovují, takže si nejprve zkopírujte vše, co si chcete ponechat.

Pokud problém způsobila aktualizace, a ne vaše vlastní úpravy, [vraťte se místo toho ke snímku](48-system-snapshots.md).

### Změna klávesové zkratky

Z `~/.config` můžete změnit téměř každé výchozí nastavení, například výchozí klávesové zkratky. Upravte `~/.config/hypr/bindings.lua`, abyste třeba nahradili [Obsidian](https://obsidian.md/) aplikací [Joplin](https://joplinapp.org/) (nainstalujte pomocí `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstraní stávající vazbu před přidáním její náhrady. Přijímá stejné argumenty jako `o.bind`, včetně pomocníků pro spouštění a možností vazby. Použijte `o.bind` k přidání vazby, nebo `hl.unbind` k odstranění vazby bez její náhrady.

### Spouštění vlastních aplikací se relací

Pokud chcete, aby se při každém přihlášení něco spouštělo, například synchronizační démon, chatovací aplikace nebo váš vlastní skript, vložte to do `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tím se příkaz spustí jako součást relace, takže se při odhlášení řádně uklidí.

### Přidávání vlastních exportů shellu, funkcí a aliasů

Omarchy se dodává se spoustou ergonomických aliasů a užitečných funkcí, ale je velmi běžné, že si chcete přidat vlastní. Aliasy, funkce a exporty přidávejte do `~/.bashrc`. Tento soubor nebude při aktualizacích přepsán. Pokud chcete změnit některé z výchozích nastavení Omarchy, můžete to bezpečně udělat i zde.

### Nastavení proměnných prostředí pro desktop

Proměnné, které má vidět celý desktop, nejen váš terminál, patří do souborů v `~/.config/uwsm/env.d/` (UWSM je správce relace, který spouští desktop). Tyto soubory se spouštějí před spuštěním desktopu, takže chyba shellu v jednom z nich vás může poslat zpět na přihlašovací obrazovku. Při jejich úpravách mějte otevřený fungující terminál. Chcete-li přepis deaktivovat, přesuňte ho z `env.d` pryč. Pokud změna brání přihlášení, podívejte se na [obnovu přihlášení](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Přidávání vlastních položek nabídky

Nabídku Omarchy (`Super + Space`) můžete rozšířit o vlastní řádky úpravou `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Položky jsou klíčovány tečkovaným id a právě id je umisťuje do stromu, takže `personal` se zobrazí v kořenové nabídce a `personal.notes` se zobrazí uvnitř ní:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Znovu použijte existující id a přepíšete daný řádek místo přidání nového. Soubor se dodává se všemi dostupnými poli zdokumentovanými jako komentáře.

### Spouštění skriptů při systémových událostech

Omarchy spouští hooky v několika okamžicích a můžete na ně zavěsit vlastní skripty. Žijí v `~/.config/omarchy/hooks/<event>.d/`, jeden adresář pro každou událost, a každý soubor v něm, který nekončí na `.sample`, se při nastání události spustí pomocí bash, jako váš uživatel:

| Událost | Kdy se spouští |
| ----- | ------------ |
| `post-boot` | Hned po spuštění desktopu |
| `post-update` | Ke konci `omarchy update`, po balíčcích, migracích a restartech služeb, před aktualizací nástrojů mise |
| `pre-refresh-pacman` | Po tom, co `omarchy refresh pacman` znovu synchronizuje konfiguraci balíčků, před tím, než balíčky aktualizuje; přepnutí kanálu ho spouští během téhož kroku obnovení |
| `theme-set` | Po změně motivu (název motivu v `$1`) |
| `font-set` | Po změně písma (název písma v `$1`) |
| `battery-low` | Když je baterie téměř vybitá (procento v `$1`) |

Každý z těchto adresářů již obsahuje soubor `.sample`, který ukazuje podobu hooku. Chcete-li ho uvést do provozu, odstraňte z názvu `.sample`. Chcete-li nainstalovat skript, který jste napsali jinde, použijte `omarchy hook install post-boot ~/my-hook`, který ho zkopíruje dovnitř a nastaví ho jako spustitelný.

Dvě poznámky k hookům balíčků:

- `pre-refresh-pacman` je místo, kam patří vlastní repozitáře nebo řádky `IgnorePkg`, protože se spouští před transakcí balíčků.
- Hook, který používá `sudo`, vás nebude znovu žádat o heslo: `post-update` se spouští, dokud je autorizace sudo z `omarchy update` ještě čerstvá, a `pre-refresh-pacman` se spouští hned poté, co `omarchy refresh pacman` sám použil sudo.

### Hackování samotné Omarchy

Podívejte, je to váš počítač. Můžete si s ním dělat, co chcete. Ale pokud trváte na tom, že budete měnit interní soubory Omarchy, neupravujte `/usr/share/omarchy`. Místo toho přepněte na vývojový kanál přes _Aktualizace > Kanál > Dev_. Tím se Omarchy propojí s git checkoutem zdrojového kódu v `~/omarchy`, který můžete libovolně měnit, jak se vám zlíbí. Nikdo vám tu nebude říkat, co máte dělat!
