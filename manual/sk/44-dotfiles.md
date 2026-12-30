# Konfiguračné súbory (Dotfiles)

Takmer všetko v Omarchy je nastavené v obyčajných textových súboroch a zmena vášho nastavenia znamená úpravu jedného z nich. V Linuxe sa nazývajú dotfiles, pretože sa nachádzajú v skrytých priečinkoch, ktorých názvy začínajú bodkou. Poznať treba dve miesta:

- `~/.config` obsahuje vaše súbory, pre vaše zmeny. Aktualizácie ich nechávajú na pokoji, s výnimkou zriedkavého prípadu, keď aktualizácia musí obnoviť konfiguráciu do pôvodného stavu, a vtedy sa vaša verzia zachová vedľa nej ako súbor `.bak.<timestamp>`.
- `/usr/share/omarchy` obsahuje vlastné predvolené nastavenia Omarchy. Tieto neupravujte: patria balíku Omarchy, takže vaše zmeny sa pri ďalšej aktualizácii jednoducho prepíšu. Ak chcete zmeniť predvolenú hodnotu, prepíšte ju namiesto toho v `~/.config`.

Najjednoduchší vstup je menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ a _Setup > Config > [file]_ otvoria kľúčové konfigurácie vo vašom editore (Plain na nových inštaláciách, Neovim na počítačoch nainštalovaných pred verziou 4.6; zmeníte ho v _Setup > Defaults > Editor_). Keď súbor upravujete týmto spôsobom, všetko, čo potrebuje reštart, sa za vás reštartuje, keď editor zatvoríte.

### Kľúčové súbory

| Súbor                  | Účel              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hlavná konfigurácia Hyprland. Načítava predvolené nastavenia Omarchy plus vaše súbory s prepísaniami nižšie. [Viac o konfiguráciách Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše vlastné klávesové skratky a prepísania predvolených. |
| `~/.config/hypr/monitors.lua` | Nastavenia monitora, ktoré panel monitora nepokrýva, ako otočenie, ďalšie režimy alebo ponechanie monitora vypnutého. |
| `~/.config/hypr/input.lua` | Ovláda rozloženie klávesnice, myš a nastavenia trackpadu. |
| `~/.config/hypr/looknfeel.lua` | Ovláda medzery, okraje, animácie a zvyšok vzhľadu. |
| `~/.config/hypr/autostart.lua` | Ovláda ďalšie procesy spúšťané so reláciou. |
| `~/.config/omarchy/shell.json` | Ovláda shell Omarchy: pozíciu panela, rozloženie a widgety, plus šetrič obrazovky, zámok a časy nečinnosti. |
| `~/.config/foot/foot.ini` | Ovláda váš terminál (foot je predvolený). |
| `~/.XCompose` | Definuje vaše rýchlo prístupné emoji a automatické dopĺňanie mena/e-mailu. Po vykonaní zmien nezabudnite spustiť `omarchy restart xcompose`. |

Ak nakoniec urobíte veľa zmien, aby ste si prispôsobili vlastné nastavenie, je dobré zálohovať si všetky tieto dotfiles. [Stow je na to skvelý spôsob](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Obnovenie predvolených nastavení

Ak si v konfigurácii narobíte neporiadok, existujú tri úrovne vrátenia, od miernej po drastickú:

| Čo | Ako | Čo to urobí |
| --- | --- | --- |
| Jedna konfigurácia | _Update > Config_ v menu Omarchy | Obnoví vybranú konfiguráciu na predvolenú hodnotu Omarchy |
| Všetky konfigurácie | `omarchy reinstall configs` | Obnoví každú konfiguráciu na predvolenú hodnotu |
| Konfigurácie a balíky | `omarchy reinstall` | Preinštaluje všetky predvolené balíky Omarchy, prepne vás na stable kanál (edge na Apple Silicon), zníži verziu všetkých balíkov, ktoré sú príliš nové, a obnoví všetky konfiguračné súbory |

Všetky tri prepíšu vaše vlastné zmeny v konfiguráciách, ktoré obnovujú, takže si najprv skopírujte všetko, čo si chcete ponechať.

Ak problém spôsobila aktualizácia a nie vaše vlastné úpravy, [vráťte sa radšej k snapshotu](48-system-snapshots.md).

### Zmena klávesovej skratky

Z `~/.config` môžete zmeniť takmer každú predvolenú hodnotu, napríklad predvolené klávesové skratky. Upravte `~/.config/hypr/bindings.lua`, aby ste povedzme nahradili [Obsidian](https://obsidian.md/) programom [Joplin](https://joplinapp.org/) (nainštalujete ho príkazom `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstráni existujúcu väzbu pred pridaním jej náhrady. Berie rovnaké argumenty ako `o.bind`, vrátane pomocných funkcií na spúšťanie a možností väzby. Na pridanie väzby použite `o.bind`, alebo na odstránenie väzby bez náhrady použite `hl.unbind`.

### Spúšťanie vlastných aplikácií so reláciou

Ak chcete, aby sa niečo spúšťalo pri každom prihlásení, napríklad synchronizačný démon, chatovacia aplikácia alebo váš vlastný skript, vložte to do `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tým sa príkaz spustí ako súčasť relácie, takže sa pri odhlásení správne vyčistí.

### Pridávanie vlastných exportov shellu, funkcií a aliasov

Omarchy sa dodáva s kopou ergonomických aliasov a užitočných funkcií, ale je veľmi bežné chcieť pridať si vlastné. Aliasy, funkcie a exporty pridávajte do `~/.bashrc`. Tento súbor sa pri aktualizáciách neprepíše. Ak chcete zmeniť niektoré z predvolených nastavení Omarchy, môžete to bezpečne urobiť aj tu.

### Nastavenie premenných prostredia pre desktop

Premenné, ktoré má vidieť celý desktop vrátane grafických aplikácií, patria do súborov v `~/.config/uwsm/env.d/`. Pomocník relácie Omarchy načíta tieto súbory Bash pred spustením Hyprland. Počas ich úprav majte otvorený funkčný terminál. Ak chcete prepísanie deaktivovať, presuňte ho z `env.d`. Ak zmena zabráni prihláseniu, pozrite si [obnovu prihlásenia](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Pridávanie vlastných položiek do menu

Menu Omarchy (`Super + Space`) môžete rozšíriť o vlastné riadky úpravou `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Položky sú kľúčované bodkovaným id a práve id ich umiestňuje do stromu, takže `personal` sa zobrazí v koreňovom menu a `personal.notes` sa zobrazí vnútri neho:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ak znova použijete existujúce id, prepíšete daný riadok namiesto pridania nového. Súbor sa dodáva so všetkými dostupnými poľami zdokumentovanými ako komentáre.

### Spúšťanie skriptov pri systémových udalostiach

Omarchy spúšťa hooky v niekoľkých okamihoch a môžete na ne zavesiť vlastné skripty. Nachádzajú sa v `~/.config/omarchy/hooks/<event>.d/`, jeden priečinok na udalosť, a každý súbor tam, ktorý nekončí na `.sample`, sa pri výskyte udalosti spustí pomocou bash ako váš používateľ:

| Udalosť | Kedy sa spustí |
| ----- | ------------ |
| `post-boot` | Hneď po spustení desktopu |
| `post-update` | Ku koncu `omarchy update`, po balíkoch, migráciách a reštartoch služieb, pred aktualizáciou nástrojov mise |
| `pre-refresh-pacman` | Po tom, ako `omarchy refresh pacman` znova zosynchronizuje konfiguráciu balíkov, pred aktualizáciou balíkov; prepnutie kanála ho spustí počas toho istého kroku obnovy |
| `theme-set` | Po zmene témy (názov témy v `$1`) |
| `font-set` | Po zmene písma (názov písma v `$1`) |
| `battery-low` | Keď je batéria slabá (percento v `$1`) |

Každý z týchto priečinkov už obsahuje súbor `.sample`, ktorý ukazuje tvar hooku. Ak ho chcete uviesť do prevádzky, odstráňte z názvu `.sample`. Ak chcete nainštalovať skript, ktorý ste napísali inde, použite `omarchy hook install post-boot ~/my-hook`, ktorý ho skopíruje dnu a nastaví ako spustiteľný.

Dve poznámky k hookom balíkov:

- `pre-refresh-pacman` je miesto, kam patria vlastné repozitáre alebo riadky `IgnorePkg`, keďže sa spúšťa pred transakciou balíkov.
- Hook, ktorý používa `sudo`, od vás nebude znova žiadať heslo: `post-update` sa spúšťa, kým je autorizácia sudo z `omarchy update` ešte čerstvá, a `pre-refresh-pacman` sa spúšťa hneď po tom, ako `omarchy refresh pacman` samo použilo sudo.

### Hackovanie samotného Omarchy

Pozrite, toto je váš počítač. Môžete si s ním robiť, čo chcete. Ale ak trváte na zmene interných súborov Omarchy, neupravujte `/usr/share/omarchy`. Prepnite namiesto toho na dev kanál cez _Update > Channel > Dev_. Tým sa Omarchy prepojí s git checkoutom zdrojového kódu v `~/omarchy`, ktorý môžete meniť podľa ľubovôle. Nikto tu nie je, kto by vám hovoril, čo máte robiť!
