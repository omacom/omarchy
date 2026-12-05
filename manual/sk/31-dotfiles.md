# Dotfiles

Omarchy sa konfiguruje predovšetkým prostredníctvom takzvaných dotfiles, ktoré sa nachádzajú v `~/.config`. Tie sa považujú za vaše súbory určené na vaše úpravy. Súbory, ktoré sa nachádzajú v `/usr/share/omarchy`, patria samotnému Omarchy a do tých by ste nemali zasahovať. Ak potrebujete niečo zmeniť v `/usr/share/omarchy`, mali by ste namiesto toho prepísať danú hodnotu v `~/.config`.

Kľúčové konfigurácie môžete upravovať priamo z menu Omarchy (`Super + Space`), napríklad _Nastavenie > Klávesnica > Klávesové skratky_, _Nastavenie > Vstup_ a _Nastavenie > Konfigurácia > [file]_. Keď to urobíte týmto spôsobom, každý proces, ktorý je po úpravách konfigurácie potrebné reštartovať, sa po zatvorení editora automaticky reštartuje (Plain pri nových inštaláciách, Neovim na počítačoch nainštalovaných pred verziou 4.6; zmeníte to cez _Nastavenie > Predvolené > Editor_).

Tu je zoznam kľúčových súborov v `~/.config` a toho, čo ovládajú:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hlavná konfigurácia Hyprland. Načítava predvolené nastavenia Omarchy plus vaše súbory s prepismi nižšie. [Viac o konfiguráciách Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše vlastné klávesové skratky a prepisy predvolených. |
| `~/.config/hypr/monitors.lua` | Nastavenia monitorov, ktoré panel monitorov nepokrýva, napríklad rotácia, ďalšie režimy alebo ponechanie monitora vypnutého. |
| `~/.config/hypr/input.lua` | Ovláda rozloženie klávesnice, myš a nastavenia trackpadu. |
| `~/.config/hypr/looknfeel.lua` | Ovláda medzery, okraje, animácie a zvyšok vzhľadu. |
| `~/.config/hypr/autostart.lua` | Ovláda ďalšie procesy spúšťané so reláciou. |
| `~/.config/omarchy/shell.json` | Ovláda shell Omarchy: polohu panela, rozloženie a widgety, plus šetrič obrazovky, zamykanie a časovania nečinnosti. |
| `~/.config/foot/foot.ini` | Ovláda váš terminál (foot je predvolený). |
| `~/.XCompose` | Definuje vaše rýchlo dostupné emoji a automatické dopĺňanie mena/e-mailu. Po vykonaní zmien nezabudnite spustiť `omarchy-restart-xcompose`. |

Ak nakoniec urobíte veľa zmien pri ladení vlastného nastavenia, je dobré si všetky tieto dotfiles zálohovať. [Stow je na to skvelý spôsob](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Spúšťanie vlastných aplikácií so reláciou

Ak chcete, aby sa niečo spúšťalo pri každom prihlásení — synchronizačný démon, chatovacia aplikácia, váš vlastný skript — vložte to do `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tým sa príkaz spustí ako súčasť relácie, takže sa pri odhlásení správne vyčistí.

### Spúšťanie skriptov pri systémových udalostiach

Omarchy spúšťa hooky v niekoľkých okamihoch a môžete na ne zavesiť vlastné skripty. Nachádzajú sa v `~/.config/omarchy/hooks/<event>.d/`, jeden adresár pre každú udalosť, a každý súbor v ňom, ktorý nekončí na `.sample`, sa pri výskyte udalosti spustí pomocou bash:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Hneď po spustení desktopu |
| `post-update` | Ku koncu `omarchy update`, po balíkoch, migráciách a reštartoch služieb, pred aktualizáciou nástrojov mise |
| `pre-refresh-pacman` | Po tom, ako `omarchy refresh pacman` znovu zosynchronizuje konfiguráciu balíkov, pred aktualizáciou balíkov; prepnutie kanála ho spustí počas toho istého kroku obnovenia |
| `theme-set` | Po zmene témy (názov témy v `$1`) |
| `font-set` | Po zmene písma (názov písma v `$1`) |
| `battery-low` | Keď je batéria takmer vybitá (percento v `$1`) |

Hook `pre-refresh-pacman` je miestom, kam patria vlastné repozitáre alebo riadky `IgnorePkg`, keďže sa spúšťa pred transakciou balíkov. Oba sa spúšťajú pod vaším používateľom. `post-update` beží, kým je autorizácia sudo pre `omarchy update` ešte čerstvá, takže hook, ktorý používa `sudo`, nebude znova žiadať vaše heslo; `pre-refresh-pacman` beží hneď po tom, ako `omarchy refresh pacman` samo použilo sudo.

Každý z týchto adresárov už obsahuje súbor `.sample`, ktorý ukazuje tvar hooku — odstráňte zo názvu `.sample` a uvediete ho do prevádzky. Ak chcete nainštalovať skript, ktorý ste napísali inde, použite `omarchy hook install post-boot ~/my-hook`, čo ho skopíruje dnu a urobí ho spustiteľným.

### Pridávanie vlastných položiek do menu

Menu Omarchy (`Super + Space`) môžete rozšíriť o vlastné riadky úpravou `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Položky sú kľúčované bodkovým id a práve toto id ich umiestňuje do stromu, takže `personal` sa zobrazí v koreňovom menu a `personal.notes` sa zobrazí vnútri neho:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Opätovným použitím existujúceho id prepíšete daný riadok namiesto pridania nového. Súbor sa dodáva so všetkými dostupnými poľami zdokumentovanými ako komentáre.

### Pridávanie vlastných exportov, funkcií a aliasov shellu

Omarchy sa dodáva s kopou ergonomických aliasov a užitočných funkcií, ale je veľmi bežné chcieť si pridať vlastné. Aliasy, funkcie aj exporty by ste mali pridávať do `~/.bashrc`. Tento súbor sa pri aktualizáciách neprepíše. Ak chcete zmeniť niektoré z predvolených nastavení Omarchy, môžete ich bezpečne pridať aj sem.

### Nastavenie premenných prostredia pre desktop

Exporty relácie desktopu patria do `~/.config/uwsm/env.d/`. Tieto súbory sa spúšťajú pred spustením vášho desktopu, takže chyba shellu vás môže vrátiť späť na prihlasovaciu obrazovku. Počas ich úprav majte otvorený funkčný terminál. Ak chcete prepísanie deaktivovať, presuňte ho mimo `env.d`. Pozrite si [obnovu prihlásenia](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), ak zmena bráni prihláseniu.

### Zmena interných súborov Omarchy

Pozrite, toto je váš počítač. Môžete si s ním robiť, čo chcete, ale neodporúčal by som vám robiť zmeny priamo v súboroch v `/usr/share/omarchy`. Patria balíku Omarchy v pacmane, takže vaše zmeny sa pri ďalšej aktualizácii jednoducho prepíšu. Oveľa lepšie urobíte, ak akékoľvek predvolené hodnoty, ktoré sa vám nepáčia, prepíšete namiesto toho v priečinku `~/.config/*`.

Týmto spôsobom môžete zmeniť takmer všetko, napríklad predvolené klávesové skratky. Stačí upraviť `~/.config/hypr/bindings.lua` a povedzme nahradiť [Obsidian](https://obsidian.md/) aplikáciou [Joplin](https://joplinapp.org/) (nainštalujete pomocou `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstráni existujúcu skratku pred pridaním jej náhrady. Berie rovnaké argumenty ako `o.bind`, vrátane pomocníkov na spúšťanie a možností skratiek. Na pridanie skratky použite `o.bind`, alebo na jej odstránenie bez náhrady použite `hl.unbind`.

Ak trváte na hackovaní interných súborov Omarchy, prepnite na kanál dev cez _Aktualizácia > Kanál > Dev_. Tým sa Omarchy prepojí na git checkout zdrojového kódu v `~/omarchy`, ktorý môžete meniť podľa ľubovôle. Nikto tu nie je, kto by vám hovoril, čo máte robiť!

### Vrátenie akýchkoľvek zmien

Ak nakoniec v konfiguráciách narobíte neporiadok, vždy ich môžete vrátiť na predvolené hodnoty cez _Aktualizácia > Konfigurácia_ v menu Omarchy. Alebo spustením `omarchy reinstall configs`, čím resetujete všetko.
