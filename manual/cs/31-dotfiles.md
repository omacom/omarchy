# Dotfiles

Omarchy se primárně konfiguruje prostřednictvím takzvaných dotfiles, které se nacházejí v `~/.config`. Ty jsou považovány za vaše soubory pro vaše změny. Soubory, které se nacházejí v `/usr/share/omarchy`, patří samotnému Omarchy a do těch byste neměli zasahovat. Pokud potřebujete změnit cokoli v `/usr/share/omarchy`, měli byste místo toho přepsat hodnotu v `~/.config`.

Klíčové konfigurace lze upravovat přímo z nabídky Omarchy (`Super + Space`), například _Setup > Keyboard > Keybindings_, _Setup > Input_ a _Setup > Config > [file]_. Když to uděláte tímto způsobem, každý proces, který je po úpravách konfigurace potřeba restartovat, bude automaticky restartován poté, co zavřete editor (Plain na nových instalacích, Neovim na počítačích nainstalovaných před verzí 4.6; změníte jej přes _Setup > Defaults > Editor_).

Zde je seznam klíčových souborů v `~/.config` a toho, co ovládají:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hlavní konfigurace Hyprland. Načítá výchozí nastavení Omarchy plus vaše přepisující soubory uvedené níže. [Další informace o konfiguracích Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše vlastní klávesové zkratky a přepisy výchozích nastavení. |
| `~/.config/hypr/monitors.lua` | Nastavení monitoru, která panel monitoru nepokryvá, jako je rotace, další režimy nebo ponechání monitoru vypnutého. |
| `~/.config/hypr/input.lua` | Ovládá rozložení klávesnice, nastavení myši a trackpadu. |
| `~/.config/hypr/looknfeel.lua` | Ovládá mezery, okraje, animace a zbytek vzhledu. |
| `~/.config/hypr/autostart.lua` | Ovládá další procesy spouštěné spolu se relací. |
| `~/.config/omarchy/shell.json` | Ovládá shell Omarchy: pozici panelu, rozložení a widgety, plus časování spořiče obrazovky, zamykání a nečinnosti. |
| `~/.config/foot/foot.ini` | Ovládá váš terminál (foot je výchozí). |
| `~/.XCompose` | Definuje vaše emoji pro rychlý přístup a automatické doplňování jména/e-mailu. Po provedení změn nezapomeňte spustit `omarchy-restart-xcompose`. |

Pokud nakonec provedete spoustu změn pro úpravu vlastního nastavení, je dobré si všechny tyto dotfiles zálohovat. [Stow je skvělý způsob, jak to udělat](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Spouštění vlastních aplikací spolu se relací

Pokud chcete, aby se něco spouštělo při každém přihlášení — synchronizační daemon, chatovací aplikace, váš vlastní skript — vložte to do `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tím se příkaz spustí jako součást relace, takže bude řádně uklizen, až se znovu odhlásíte.

### Spouštění skriptů při systémových událostech

Omarchy v několika okamžicích spouští hooky a můžete na ně navěsit vlastní skripty. Nacházejí se v `~/.config/omarchy/hooks/<event>.d/`, jeden adresář pro každou událost, a každý soubor v něm, který nekončí na `.sample`, se při nastání události spustí pomocí bash:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Hned po spuštění plochy |
| `post-update` | Ke konci `omarchy update`, po balíčcích, migracích a restartech služeb, před aktualizací nástrojů mise |
| `pre-refresh-pacman` | Poté, co `omarchy refresh pacman` znovu synchronizuje konfiguraci balíčků, před aktualizací balíčků; přepnutí kanálu jej spouští během téhož kroku obnovení |
| `theme-set` | Po změně motivu (název motivu v `$1`) |
| `font-set` | Po změně písma (název písma v `$1`) |
| `battery-low` | Když je baterie téměř vybitá (procento v `$1`) |

Hook `pre-refresh-pacman` je místem, kam patří vlastní repozitáře nebo řádky `IgnorePkg`, protože se spouští před transakcí balíčků. Oba běží pod vaším uživatelem. `post-update` běží, dokud je autorizace sudo z `omarchy update` ještě čerstvá, takže hook, který používá `sudo`, po vás nebude znovu chtít heslo; `pre-refresh-pacman` běží hned poté, co `omarchy refresh pacman` sám použil sudo.

Každý z těchto adresářů už obsahuje soubor `.sample`, který ukazuje tvar hooku — odstraňte z názvu `.sample`, aby začal fungovat. Chcete-li nainstalovat skript, který jste napsali jinde, použijte `omarchy hook install post-boot ~/my-hook`, který jej zkopíruje dovnitř a nastaví jej jako spustitelný.

### Přidávání vlastních položek nabídky

Nabídku Omarchy (`Super + Space`) lze rozšířit o vlastní řádky úpravou `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Položky jsou klíčovány tečkovaným id a právě id je umisťuje do stromu, takže `personal` se zobrazí v kořenové nabídce a `personal.notes` se zobrazí uvnitř ní:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Opětovným použitím existujícího id přepíšete daný řádek místo přidání nového. Soubor se dodává se všemi dostupnými poli zdokumentovanými jako komentáře.

### Přidávání vlastních exportů, funkcí a aliasů shellu

Omarchy se dodává s řadou ergonomických aliasů a užitečných funkcí, ale je velmi běžné chtít přidat vlastní. Aliasy, funkce i exporty byste měli přidávat do `~/.bashrc`. Tento soubor nebude při aktualizacích přepsán. Pokud chcete změnit některé z výchozích nastavení Omarchy, můžete je také bezpečně přidat sem.

### Nastavování proměnných prostředí pro plochu

Exporty relace plochy patří do `~/.config/uwsm/env.d/`. Tyto soubory se spouštějí před spuštěním plochy, takže chyba shellu vás může poslat zpět na přihlašovací obrazovku. Při jejich úpravách mějte otevřený fungující terminál. Chcete-li přepis deaktivovat, přesuňte jej z `env.d` pryč. Pokud změna zabrání přihlášení, podívejte se na [obnovení přihlášení](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Změna interních souborů Omarchy

Podívejte, je to váš počítač. Můžete si s ním dělat, co chcete, ale doporučuji nedělat změny přímo v souborech v `/usr/share/omarchy`. Patří balíčku pacman Omarchy, takže vaše změny budou při další aktualizaci jednoduše přepsány. Místo toho uděláte lépe, když všechny výchozí hodnoty, které se vám nelíbí, přepíšete ve složce `~/.config/*`.

Tímto způsobem můžete změnit téměř vše, například výchozí klávesové zkratky. Stačí upravit `~/.config/hypr/bindings.lua`, abyste například nahradili [Obsidian](https://obsidian.md/) aplikací [Joplin](https://joplinapp.org/) (nainstalujete pomocí `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstraní existující vazbu před přidáním její náhrady. Přijímá stejné argumenty jako `o.bind`, včetně pomocných funkcí pro spouštění a možností vazby. Pro přidání vazby použijte `o.bind`, nebo pro odstranění vazby bez její náhrady použijte `hl.unbind`.

Pokud trváte na úpravách interních souborů Omarchy, přepněte na vývojový kanál přes _Update > Channel > Dev_. Tím se Omarchy propojí s git checkoutem zdrojového kódu v `~/omarchy`, který můžete měnit dle libosti. Nikdo tu není, aby vám říkal, co máte dělat!

### Resetování všech změn

Pokud v konfiguracích nakonec uděláte nepořádek, můžete je vždy vrátit do výchozího stavu přes _Update > Config_ v nabídce Omarchy. Nebo spuštěním `omarchy reinstall configs` pro resetování všeho.
