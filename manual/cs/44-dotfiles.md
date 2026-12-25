# Konfigurační soubory (Dotfiles)

Téměř vše v Omarchy je nastaveno v prostých textových souborech a změna vašeho nastavení znamená upravit jeden z nich. V Linuxu se jim říká dotfiles, protože se nacházejí ve skrytých složkách, jejichž názvy začínají tečkou. Je třeba znát dvě místa:

- `~/.config` obsahuje vaše soubory, pro vaše změny. Aktualizace je nechávají na pokoji, s výjimkou vzácných případů, kdy aktualizace musí obnovit konfiguraci do původní podoby, a tehdy se vaše verze uchová vedle ní jako soubor `.bak.<timestamp>`.
- `/usr/share/omarchy` obsahuje vlastní výchozí nastavení Omarchy. Ty neupravujte: patří balíčku Omarchy, takže vaše změny jednoduše přepíše příští aktualizace. Pokud chcete změnit výchozí hodnotu, přepište místo toho její hodnotu v `~/.config`.

Nejsnazší cesta vede přes nabídku Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ a _Setup > Config > [file]_ otevřou klíčové konfigurace ve vašem editoru (Plain na nových instalacích, Neovim na počítačích nainstalovaných před verzí 4.6; změníte to v _Setup > Defaults > Editor_). Když soubor upravujete tímto způsobem, vše, co potřebuje restart, se za vás restartuje, jakmile editor zavřete.

### Klíčové soubory

| Soubor                  | Účel              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hlavní konfigurace Hyprlandu. Načítá výchozí nastavení Omarchy plus vaše níže uvedené soubory s přepsáními. [Další informace o konfiguracích Hyprlandu](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše vlastní klávesové zkratky a přepsání výchozích. |
| `~/.config/hypr/monitors.lua` | Nastavení monitorů, která nepokrývá panel monitorů, jako je otočení, další režimy nebo ponechání monitoru vypnutého. |
| `~/.config/hypr/input.lua` | Ovládá rozložení klávesnice, nastavení myši a trackpadu. |
| `~/.config/hypr/looknfeel.lua` | Ovládá mezery, okraje, animace a zbytek vzhledu. |
| `~/.config/hypr/autostart.lua` | Ovládá další procesy spouštěné se relací. |
| `~/.config/omarchy/shell.json` | Ovládá shell Omarchy: pozici lišty, rozvržení a widgety, plus časování spořiče obrazovky, zámku a nečinnosti. |
| `~/.config/foot/foot.ini` | Ovládá váš terminál (foot je výchozí). |
| `~/.XCompose` | Definuje vaše emoji pro rychlý přístup a automatické doplňování jména/e-mailu. Po provedení změn nezapomeňte spustit `omarchy restart xcompose`. |

Pokud nakonec provedete spoustu změn, abyste si vyladili vlastní nastavení, je dobrý nápad si všechny tyto dotfiles zálohovat. [Stow je skvělý způsob, jak to udělat](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Obnovení do výchozího nastavení

Pokud si konfiguraci rozbijete, existují tři úrovně vrácení zpět, od mírné po drastickou:

| Co | Jak | Co to udělá |
| --- | --- | --- |
| Jedna konfigurace | _Update > Config_ v nabídce Omarchy | Obnoví konfiguraci, kterou vyberete, na výchozí nastavení Omarchy |
| Všechny konfigurace | `omarchy reinstall configs` | Obnoví každou konfiguraci na výchozí |
| Konfigurace a balíčky | `omarchy reinstall` | Přeinstaluje všechny výchozí balíčky Omarchy, přepne vás na stabilní kanál (edge na Apple Silicon), sníží verzi všech balíčků, které jsou příliš nové, a obnoví všechny konfigurační soubory |

Všechny tři přepíšou vaše vlastní změny v konfiguracích, které obnovují, takže si nejprve zkopírujte vše, co si chcete ponechat.

Pokud problém způsobila aktualizace, a ne vaše vlastní úpravy, místo toho [se vraťte ke snímku](48-system-snapshots.md).

### Změna klávesové zkratky

Téměř každé výchozí nastavení můžete změnit z `~/.config`, například výchozí klávesové zkratky. Upravte `~/.config/hypr/bindings.lua` a třeba nahraďte [Obsidian](https://obsidian.md/) aplikací [Joplin](https://joplinapp.org/) (nainstalujete pomocí `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstraní stávající vazbu před přidáním její náhrady. Přijímá stejné argumenty jako `o.bind`, včetně pomocníků pro spouštění a možností vazby. Pomocí `o.bind` vazbu přidáte, nebo ji pomocí `hl.unbind` odeberete bez náhrady.

### Spouštění vlastních aplikací se relací

Pokud chcete, aby se při každém přihlášení něco spouštělo, například synchronizační démon, chatovací aplikace nebo váš vlastní skript, vložte to do `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tím se příkaz spustí jako součást relace, takže se při odhlášení opět řádně uklidí.

### Přidání vlastních exportů shellu, funkcí a aliasů

Omarchy se dodává se spoustou ergonomických aliasů a užitečných funkcí, ale je velmi běžné chtít přidat vlastní. Aliasy, funkce a exporty přidávejte do `~/.bashrc`. Tento soubor se při aktualizacích nepřepíše. Pokud chcete změnit některé z výchozích nastavení Omarchy, můžete to bezpečně udělat i zde.

### Nastavení proměnných prostředí pro desktop

Proměnné, které má vidět celý desktop, včetně grafických aplikací, patří do souborů v `~/.config/uwsm/env.d/`. Pomocník relace Omarchy tyto soubory Bash přečte před spuštěním Hyprlandu. Při jejich úpravách mějte otevřený fungující terminál. Pokud chcete přepsání zakázat, přesuňte je z `env.d`. Pokud změna zabrání přihlášení, viz [obnova přihlášení](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Přidání vlastních položek nabídky

Nabídku Omarchy (`Super + Space`) můžete rozšířit o vlastní řádky úpravou `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Položky jsou klíčovány tečkovaným id a právě id je umisťuje do stromu, takže `personal` se zobrazí v kořenové nabídce a `personal.notes` se zobrazí uvnitř ní:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Pokud znovu použijete existující id, přepíšete daný řádek místo přidání nového. Soubor se dodává se všemi dostupnými poli zdokumentovanými jako komentáře.

### Spouštění skriptů při systémových událostech

Omarchy spouští hooky v několika okamžicích a můžete na ně navěsit vlastní skripty. Nacházejí se v `~/.config/omarchy/hooks/<event>.d/`, jeden adresář pro každou událost, a každý soubor v něm, který nekončí na `.sample`, se při události spustí pomocí bash, jako váš uživatel:

| Událost | Kdy se spouští |
| ----- | ------------ |
| `post-boot` | Hned po spuštění desktopu |
| `post-update` | Ke konci `omarchy update`, po balíčcích, migracích a restartech služeb, před aktualizací nástrojů mise |
| `pre-refresh-pacman` | Po tom, co `omarchy refresh pacman` znovu synchronizuje konfiguraci balíčků, před aktualizací balíčků; přepnutí kanálu jej spustí během téhož kroku obnovení |
| `theme-set` | Po změně tématu (název tématu v `$1`) |
| `font-set` | Po změně písma (název písma v `$1`) |
| `battery-low` | Když je baterie vybitá (procento v `$1`) |

Každý z těchto adresářů již obsahuje soubor `.sample`, který ukazuje tvar hooku. Odstraňte ze názvu `.sample`, abyste jej uvedli do provozu. Pokud chcete nainstalovat skript, který jste napsali jinde, použijte `omarchy hook install post-boot ~/my-hook`, který jej zkopíruje a nastaví jako spustitelný.

Dvě poznámky k hookům balíčků:

- `pre-refresh-pacman` je místo, kam patří vlastní repozitáře nebo řádky `IgnorePkg`, protože se spouští před transakcí balíčků.
- Hook, který používá `sudo`, se nebude znovu ptát na vaše heslo: `post-update` se spouští, dokud je autorizace sudo z `omarchy update` ještě čerstvá, a `pre-refresh-pacman` se spouští hned poté, co `omarchy refresh pacman` sám použil sudo.

### Hackování samotného Omarchy

Podívejte, je to váš počítač. Můžete si s ním dělat, co chcete. Ale pokud trváte na změně interních souborů Omarchy, neupravujte `/usr/share/omarchy`. Přepněte místo toho na dev kanál přes _Update > Channel > Dev_. Tím se Omarchy propojí s git checkoutem zdrojového kódu v `~/omarchy`, který můžete libovolně měnit dle libosti. Nikdo vám tu nebude říkat, co máte dělat!
