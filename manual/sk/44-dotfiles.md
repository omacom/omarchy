# Konfiguračné súbory (Dotfiles)

Takmer všetko v Omarchy je nastavené v obyčajných textových súboroch a zmena tvojho nastavenia znamená upraviť jeden z nich. V Linuxe sa nazývajú dotfiles, pretože sa nachádzajú v skrytých priečinkoch, ktorých názvy začínajú bodkou. Je dobré poznať dve miesta:

- `~/.config` obsahuje tvoje súbory, pre tvoje zmeny. Aktualizácie ich nechávajú na pokoji, okrem zriedkavého prípadu, keď aktualizácia musí obnoviť konfiguráciu do pôvodného stavu, a vtedy tvoja verzia zostane vedľa nej uložená ako súbor `.bak.<timestamp>`.
- `/usr/share/omarchy` obsahuje vlastné predvolené nastavenia Omarchy. Tieto neupravuj: patria do balíka Omarchy, takže tvoje zmeny sa pri ďalšej aktualizácii jednoducho prepíšu. Ak chceš zmeniť predvolené nastavenie, namiesto toho prepíš jeho hodnotu v `~/.config`.

Najjednoduchšia cesta dovnútra je cez menu Omarchy (`Super + Space`): _Nastavenie > Klávesnica > Klávesové skratky_, _Nastavenie > Vstup_ a _Nastavenie > Konfigurácia > [file]_ otvoria kľúčové konfigurácie v tvojom editore (Plain pri nových inštaláciách, Neovim na počítačoch nainštalovaných pred verziou 4.6; zmeniť to môžeš v _Nastavenie > Predvolené > Editor_). Keď súbor upravíš týmto spôsobom, všetko, čo potrebuje reštart, sa za teba reštartuje, keď editor zatvoríš.

### Kľúčové súbory

| Súbor | Účel |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hlavná konfigurácia Hyprland. Načítava predvolené nastavenia Omarchy plus tvoje nižšie uvedené súbory s prepísanými nastaveniami. [Viac o konfiguráciách Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Tvoje vlastné klávesové skratky a prepísania predvolených skratiek. |
| `~/.config/hypr/monitors.lua` | Nastavenia monitorov, ktoré panel monitorov nepokrýva, napríklad otáčanie, ďalšie režimy alebo ponechanie monitora vypnutého. |
| `~/.config/hypr/input.lua` | Ovláda rozloženie tvojej klávesnice, nastavenia myši a trackpadu. |
| `~/.config/hypr/looknfeel.lua` | Ovláda medzery, okraje, animácie a zvyšok vzhľadu. |
| `~/.config/hypr/autostart.lua` | Ovláda ďalšie procesy spúšťané spolu s reláciou. |
| `~/.config/omarchy/shell.json` | Ovláda shell Omarchy: polohu panela, rozloženie a widgety, plus časovania šetriča obrazovky, zamykania a nečinnosti. |
| `~/.config/foot/foot.ini` | Ovláda tvoj terminál (foot je predvolený). |
| `~/.XCompose` | Definuje tvoje emoji s rýchlym prístupom a automatické dopĺňanie mena a e-mailu. Po vykonaní zmien nezabudni spustiť `omarchy restart xcompose`. |

Ak nakoniec urobíš veľa zmien, aby si si prispôsobil vlastné nastavenie, je dobrý nápad zálohovať všetky tieto dotfiles. [Stow je na to skvelý spôsob](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Obnovenie predvolených nastavení

Ak si konfiguráciu poriadne rozhodíš, existujú tri úrovne vrátenia zmien, od miernej po drastickú:

| Čo | Ako | Čo to urobí |
| --- | --- | --- |
| Jedna konfigurácia | _Aktualizácia > Konfigurácia_ v menu Omarchy | Obnoví konfiguráciu, ktorú si vyberieš, na predvolené nastavenie Omarchy |
| Všetky konfigurácie | `omarchy reinstall configs` | Obnoví každú konfiguráciu na predvolené nastavenie |
| Konfigurácie a balíky | `omarchy reinstall` | Preinštaluje všetky predvolené balíky Omarchy, prepne ťa na stabilný kanál (edge na Apple Silicon), zníži verziu všetkých balíkov, ktoré sú príliš nové, a obnoví všetky konfiguračné súbory |

Všetky tri prepíšu tvoje vlastné zmeny v konfiguráciách, ktoré obnovujú, takže si najprv skopíruj všetko, čo si chceš ponechať.

Ak problém spôsobil skôr aktualizácia než tvoje vlastné úpravy, namiesto toho [sa vráť k snímke](48-system-snapshots.md).

### Zmena klávesovej skratky

Z `~/.config` môžeš zmeniť takmer každé predvolené nastavenie, napríklad predvolené klávesové skratky. Uprav `~/.config/hypr/bindings.lua`, aby si napríklad nahradil [Obsidian](https://obsidian.md/) nástrojom [Joplin](https://joplinapp.org/) (nainštaluješ ho príkazom `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstráni existujúcu skratku pred pridaním jej náhrady. Prijíma rovnaké argumenty ako `o.bind`, vrátane pomocných funkcií na spúšťanie a možností skratiek. Na pridanie skratky použi `o.bind`, alebo na jej odstránenie bez náhrady použi `hl.unbind`.

### Spúšťanie vlastných aplikácií spolu s reláciou

Ak chceš, aby sa niečo spúšťalo pri každom prihlásení, napríklad synchronizačný démon, chatovacia aplikácia alebo tvoj vlastný skript, vlož to do `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

To spustí príkaz ako súčasť relácie, takže sa po tvojom odhlásení riadne vyčistí.

### Pridávanie vlastných exportov shellu, funkcií a aliasov

Omarchy sa dodáva s množstvom ergonomických aliasov a užitočných funkcií, ale je veľmi bežné, že si chceš pridať vlastné. Aliasy, funkcie a exporty pridávaj do `~/.bashrc`. Tento súbor sa pri aktualizáciách neprepíše. Ak chceš zmeniť ktorékoľvek z predvolených nastavení Omarchy, môžeš to bezpečne urobiť aj tu.

### Nastavenie premenných prostredia pre pracovnú plochu

Premenné, ktoré má vidieť celá pracovná plocha vrátane grafických aplikácií, patria do súborov v `~/.config/uwsm/env.d/`. Pomocný nástroj relácie Omarchy načíta tieto súbory Bash pred spustením Hyprland. Počas ich úprav maj otvorený funkčný terminál. Ak chceš prepísanie vypnúť, presuň ho von z `env.d`. Ak ti zmena zabráni v prihlásení, pozri si [obnovenie prihlásenia](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Pridávanie vlastných položiek do menu

Menu Omarchy (`Super + Space`) môžeš rozšíriť o vlastné riadky úpravou `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Položky sú kľúčované bodkovaným id a práve id ich umiestňuje do stromu, takže `personal` sa zobrazí v koreňovom menu a `personal.notes` sa zobrazí vnútri neho:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Opätovným použitím existujúceho id prepíšeš daný riadok namiesto pridania nového. Súbor sa dodáva so všetkými dostupnými poľami zdokumentovanými ako komentáre.

### Spúšťanie skriptov pri systémových udalostiach

Omarchy spúšťa hooky v niekoľkých okamihoch a môžeš na ne zavesiť vlastné skripty. Nachádzajú sa v `~/.config/omarchy/hooks/<event>.d/`, jeden priečinok pre každú udalosť, a každý súbor v ňom, ktorý nekončí na `.sample`, sa pri výskyte udalosti spustí pomocou bash, pod tvojím používateľom:

| Udalosť | Kedy sa spúšťa |
| ----- | ------------ |
| `post-boot` | Hneď po spustení pracovnej plochy |
| `post-update` | Ku koncu `omarchy update`, po balíkoch, migráciách a reštartoch služieb, pred aktualizáciou nástrojov mise |
| `pre-refresh-pacman` | Po tom, ako `omarchy refresh pacman` znova synchronizuje konfiguráciu balíkov, pred aktualizáciou balíkov; prepnutie kanála ho spustí počas toho istého kroku obnovenia |
| `theme-set` | Po zmene témy (názov témy v `$1`) |
| `font-set` | Po zmene písma (názov písma v `$1`) |
| `battery-low` | Keď je batéria takmer vybitá (percento v `$1`) |

Každý z týchto priečinkov už obsahuje súbor `.sample`, ktorý ukazuje tvar hooku. Ak ho chceš uviesť do prevádzky, odstráň z názvu `.sample`. Ak chceš nainštalovať skript, ktorý si napísal inde, použi `omarchy hook install post-boot ~/my-hook`, ktorý ho skopíruje dovnútra a nastaví ho ako spustiteľný.

Dve poznámky k hookom balíkov:

- `pre-refresh-pacman` je miesto, kam patria vlastné repozitáre alebo riadky `IgnorePkg`, pretože sa spúšťa pred transakciou balíkov.
- Hook, ktorý používa `sudo`, si tvoje heslo znova nevyžiada: `post-update` sa spúšťa, kým je oprávnenie sudo príkazu `omarchy update` ešte čerstvé, a `pre-refresh-pacman` sa spúšťa hneď po tom, ako `omarchy refresh pacman` sám použil sudo.

### Hackovanie samotného Omarchy

Pozri, toto je tvoj počítač. Môžeš si s ním robiť, čo len chceš. Ale ak trváš na zmene interných súborov Omarchy, neupravuj `/usr/share/omarchy`. Namiesto toho prepni na vývojový kanál cez _Aktualizácia > Kanál > Dev_. Tým sa Omarchy prepojí s git checkoutom zdrojového kódu v `~/omarchy`, ktorý môžeš meniť, koľko len srdce ráči. Nikto tu nie je na to, aby ti hovoril, čo máš robiť!
