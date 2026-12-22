# Konfigurační soubory (Dotfiles)

Téměř vše v Omarchy je nastaveno v prostých textových souborech a změna vašeho nastavení znamená upravit jeden z nich. V Linuxu se jim říká dotfiles, protože sídlí ve skrytých složkách, jejichž názvy začínají tečkou. Jsou dvě místa, která musíte znát:

- `~/.config` obsahuje vaše soubory, pro vaše změny. Aktualizace je nechávají na pokoji, s výjimkou vzácné příležitosti, kdy aktualizace musí obnovit konfiguraci do původní podoby, a tehdy je vaše verze zachována vedle ní jako soubor `.bak.<timestamp>`.
- `/usr/share/omarchy` obsahuje vlastní výchozí nastavení Omarchy. Neupravujte je: patří k balíčku Omarchy, takže vaše změny budou při příští aktualizaci jednoduše přepsány. Chcete-li změnit výchozí hodnotu, přepište místo toho její hodnotu v `~/.config`.

Nejjednodušší cesta dovnitř vede přes nabídku Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ a _Setup > Config > [file]_ otevřou klíčové konfigurace ve vašem editoru (Plain na nových instalacích, Neovim na počítačích nainstalovaných před verzí 4.6; změňte to v _Setup > Defaults > Editor_). Když soubor upravíte tímto způsobem, vše, co potřebuje restart, se za vás restartuje, když editor zavřete.

### Klíčové soubory

| Soubor                  | Účel              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hlavní konfigurace Hyprland. Načítá výchozí nastavení Omarchy plus vaše níže uvedené soubory s přepisy. [Zjistěte více o konfiguracích Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše vlastní klávesové zkratky a přepisy výchozích. |
| `~/.config/hypr/monitors.lua` | Nastavení monitorů, která panel monitorů nepokrývá, jako je rotace, další režimy nebo ponechání monitoru vypnutého. |
| `~/.config/hypr/input.lua` | Ovládá rozložení klávesnice, nastavení myši a trackpadu. |
| `~/.config/hypr/looknfeel.lua` | Ovládá mezery, okraje, animace a zbytek vzhledu. |
| `~/.config/hypr/autostart.lua` | Ovládá další procesy spouštěné spolu se relací. |
| `~/.config/omarchy/shell.json` | Ovládá shell Omarchy: polohu lišty, rozložení a widgety, plus spořič obrazovky, zámek a časování nečinnosti. |
| `~/.config/foot/foot.ini` | Ovládá váš terminál (foot je výchozí). |
| `~/.XCompose` | Definuje vaše emoji pro rychlý přístup a automatické doplňování jména a e-mailu. Po provedení změn nezapomeňte spustit `omarchy restart xcompose`. |

Pokud nakonec provedete mnoho změn, abyste si vyladili vlastní nastavení, je dobrý nápad všechny tyto dotfiles zálohovat. [Stow je skvělý způsob, jak to udělat](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Obnovení výchozích nastavení

Pokud si v konfiguraci uděláte nepořádek, existují tři úrovně vrácení zpět, od mírné po drastickou:

| Co | Jak | Co to dělá |
| --- | --- | --- |
| Jedna konfigurace | _Update > Config_ v nabídce Omarchy | Obnoví vybranou konfiguraci na výchozí nastavení Omarchy |
| Všechny konfigurace | `omarchy reinstall configs` | Obnoví každou konfiguraci na výchozí |
| Konfigurace a balíčky | `omarchy reinstall` | Přeinstaluje všechny výchozí balíčky Omarchy, přepne vás na stabilní kanál (edge na Apple Silicon), sníží verzi všech balíčků, které jsou příliš nové, a obnoví všechny konfigurační soubory |

Všechny tři přepíší vaše vlastní změny v konfiguracích, které obnovují, takže si nejprve zkopírujte vše, co si chcete ponechat.

Pokud problém způsobila aktualizace, a ne vaše vlastní úpravy, [vraťte se místo toho ke snímku](48-system-snapshots.md).

### Změna klávesové zkratky

Z `~/.config` můžete změnit téměř každé výchozí nastavení, například výchozí klávesové zkratky. Upravte `~/.config/hypr/bindings.lua`, abyste třeba nahradili [Obsidian](https://obsidian.md/) aplikací [Joplin](https://joplinapp.org/) (nainstalujete pomocí `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstraní stávající vazbu, než přidá její náhradu. Přijímá stejné argumenty jako `o.bind`, včetně pomocníků pro spouštění a možností vazby. Použijte `o.bind` pro přidání vazby, nebo `hl.unbind` pro odstranění vazby bez její náhrady.

### Spouštění vlastních aplikací spolu se relací

Pokud chcete, aby se něco spouštělo při každém přihlášení, například synchronizační démon, chatovací aplikace nebo váš vlastní skript, vložte to do `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tím se příkaz spustí jako součást relace, takže se při odhlášení řádně uklidí.

### Přidávání vlastních exportů, funkcí a aliasů shellu

Omarchy dodává hromadu ergonomických aliasů a užitečných funkcí, ale je velmi běžné chtít přidat vlastní. Aliasy, funkce a exporty přidávejte do `~/.bashrc`. Tento soubor nebude při aktualizacích přepsán. Pokud chcete změnit některé z výchozích nastavení Omarchy, můžete to bezpečně udělat i zde.

### Nastavení proměnných prostředí pro desktop

Proměnné, které by měl vidět celý desktop, včetně grafických aplikací, patří do souborů pod `~/.config/uwsm/env.d/`. Pomocník relace Omarchy tyto soubory Bash přečte před spuštěním Hyprland. Při jejich úpravách mějte otevřený funkční terminál. Chcete-li přepis deaktivovat, přesuňte ho mimo `env.d`. Pokud změna brání přihlášení, viz [obnovení přihlášení](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Přidávání vlastních položek nabídky

Nabídku Omarchy (`Super + Space`) můžete rozšířit o vlastní řádky úpravou `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Položky jsou klíčovány tečkovaným id a právě id je umisťuje do stromu, takže `personal` se zobrazí v kořenové nabídce a `personal.notes` se zobrazí uvnitř ní:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Znovu použijte existující id a přepíšete tento řádek místo přidání nového. Soubor je dodáván se všemi dostupnými poli zdokumentovanými jako komentáře.

### Spouštění skriptů při systémových událostech

Omarchy spouští hooky v několika okamžicích a můžete na ně zavěsit vlastní skripty. Žijí v `~/.config/omarchy/hooks/<event>.d/`, jeden adresář pro každou událost, a každý soubor v něm, který nekončí na `.sample`, se při události spustí pomocí bash, jako váš uživatel:

| Událost | Kdy se spouští |
| ----- | ------------ |
| `post-boot` | Hned po spuštění desktopu |
| `post-update` | Ke konci `omarchy update`, po balíčcích, migracích a restartech služeb, před aktualizací nástrojů mise |
| `pre-refresh-pacman` | Poté, co `omarchy refresh pacman` znovu synchronizuje konfiguraci balíčků, před aktualizací balíčků; přepnutí kanálu ho spustí během téhož kroku obnovení |
| `theme-set` | Po změně motivu (název motivu v `$1`) |
| `font-set` | Po změně písma (název písma v `$1`) |
| `battery-low` | Když je baterie téměř vybitá (procento v `$1`) |

Každý z těchto adresářů už obsahuje soubor `.sample`, který ukazuje tvar hooku. Odstraňte `.sample` z názvu, abyste ho uvedli do provozu. Chcete-li nainstalovat skript, který jste napsali jinde, použijte `omarchy hook install post-boot ~/my-hook`, který ho zkopíruje dovnitř a nastaví ho jako spustitelný.

Dvě poznámky k hookům balíčků:

- `pre-refresh-pacman` je místo, kam patří vlastní repozitáře nebo řádky `IgnorePkg`, protože se spouští před transakcí balíčků.
- Hook, který používá `sudo`, vás znovu nevyzve k zadání hesla: `post-update` se spouští, dokud je autorizace sudo z `omarchy update` ještě čerstvá, a `pre-refresh-pacman` se spouští hned poté, co `omarchy refresh pacman` sám použil sudo.

### Hackování samotné Omarchy

Podívejte, tohle je váš počítač. Můžete si s ním dělat, co chcete. Ale pokud trváte na změně interních souborů Omarchy, neupravujte `/usr/share/omarchy`. Místo toho přepněte na dev kanál přes _Update > Channel > Dev_. Tím se Omarchy propojí s git checkoutem zdrojového kódu v `~/omarchy`, který můžete měnit podle libosti dosyta. Nikdo tady není, kdo by vám říkal, co máte dělat!
