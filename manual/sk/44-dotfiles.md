# Konfiguračné súbory (Dotfiles)

Takmer všetko v Omarchy je nastavené v obyčajných textových súboroch a zmeniť svoje nastavenie znamená upraviť niektorý z nich. V Linuxe sa im hovorí dotfiles, pretože žijú v skrytých priečinkoch, ktorých názvy začínajú bodkou. Poznať treba dve miesta:

- `~/.config` obsahuje vaše súbory, pre vaše zmeny. Aktualizácie ich nechávajú na pokoji, okrem vzácnych prípadov, keď aktualizácia musí obnoviť konfiguráciu do pôvodného stavu, a vtedy sa vaša verzia zachová vedľa nej ako súbor `.bak.<timestamp>`.
- `/usr/share/omarchy` obsahuje vlastné predvolené hodnoty Omarchy. Tieto neupravujte: patria balíčku Omarchy, takže vaše zmeny sa pri ďalšej aktualizácii jednoducho prepíšu. Ak chcete zmeniť predvolenú hodnotu, prepíšte jej hodnotu namiesto toho v `~/.config`.

Najľahšia cesta dovnútra je cez menu Omarchy (`Super + Space`): _Nastavenie > Klávesnica > Klávesové skratky_, _Nastavenie > Vstup_ a _Nastavenie > Konfigurácia > [file]_ otvoria kľúčové konfigurácie vo vašom editore (Plain na nových inštaláciách, Neovim na počítačoch nainštalovaných pred verziou 4.6; zmeníte ho v _Nastavenie > Predvolené > Editor_). Keď súbor upravíte takto, všetko, čo treba reštartovať, sa za vás reštartuje, keď editor zatvoríte.

### Kľúčové súbory

| Súbor                  | Účel              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hlavná konfigurácia Hyprland. Načítava predvolené hodnoty Omarchy plus vaše prepisujúce súbory nižšie. [Viac o konfiguráciách Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše vlastné klávesové skratky a prepísania predvolených hodnôt. |
| `~/.config/hypr/monitors.lua` | Nastavenia monitorov, ktoré panel monitorov nepokrýva, ako otočenie, ďalšie režimy alebo ponechanie monitora vypnutého. |
| `~/.config/hypr/input.lua` | Ovláda rozloženie vašej klávesnice, nastavenia myši a trackpadu. |
| `~/.config/hypr/looknfeel.lua` | Ovláda medzery, okraje, animácie a zvyšok vzhľadu. |
| `~/.config/hypr/autostart.lua` | Ovláda ďalšie procesy spúšťané so reláciou. |
| `~/.config/omarchy/shell.json` | Ovláda shell Omarchy: polohu panela, rozloženie a widgety, plus časovania šetriča obrazovky, zamykania a nečinnosti. |
| `~/.config/foot/foot.ini` | Ovláda váš terminál (foot je predvolený). |
| `~/.XCompose` | Definuje vaše rýchlo dostupné emoji a automatické dopĺňanie mena/e-mailu. Po vykonaní zmien nezabudnite spustiť `omarchy restart xcompose`. |

Ak nakoniec budete robiť veľa zmien pri ladení vlastného nastavenia, je dobrý nápad všetky tieto dotfiles zálohovať. [Stow je na to skvelý spôsob](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Obnovenie predvolených hodnôt

Ak si konfiguráciu rozbijete, existujú tri úrovne vrátenia zmien, od miernej po drastickú:

| Čo | Ako | Čo to urobí |
| --- | --- | --- |
| Jedna konfigurácia | _Aktualizácia > Konfigurácia_ v menu Omarchy | Obnoví vybranú konfiguráciu na predvolenú hodnotu Omarchy |
| Všetky konfigurácie | `omarchy reinstall configs` | Obnoví každú konfiguráciu na predvolenú hodnotu |
| Konfigurácie a balíčky | `omarchy reinstall` | Preinštaluje všetky predvolené balíčky Omarchy, prepne vás na stabilný kanál (edge na Apple Silicon), zníži verziu všetkých balíčkov, ktoré sú príliš nové, a obnoví všetky konfiguračné súbory |

Všetky tri prepíšu vaše vlastné zmeny v konfiguráciách, ktoré obnovujú, takže si najprv skopírujte všetko, čo si chcete ponechať.

Ak problém spôsobila aktualizácia, a nie vaše vlastné úpravy, [vráťte sa namiesto toho k snímke](48-system-snapshots.md).

### Zmena klávesovej skratky

Z `~/.config` môžete zmeniť takmer každú predvolenú hodnotu, napríklad predvolené klávesové skratky. Upravte `~/.config/hypr/bindings.lua`, aby ste, povedzme, nahradili [Obsidian](https://obsidian.md/) aplikáciou [Joplin](https://joplinapp.org/) (nainštalujete príkazom `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstráni existujúcu väzbu pred pridaním jej náhrady. Berie rovnaké argumenty ako `o.bind`, vrátane pomocníkov na spúšťanie a možností väzby. Pomocou `o.bind` väzbu pridáte, pomocou `hl.unbind` ju odstránite bez náhrady.

### Spúšťanie vlastných aplikácií so reláciou

Ak chcete, aby sa niečo spúšťalo pri každom prihlásení, napríklad synchronizačný démon, chatovacia aplikácia alebo váš vlastný skript, vložte to do `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tým sa príkaz spustí ako súčasť relácie, takže sa pri odhlásení poriadne uprace.

### Pridávanie vlastných exportov shellu, funkcií a aliasov

Omarchy dodáva kopu ergonomických aliasov a užitočných funkcií, ale je veľmi bežné chcieť si pridať vlastné. Aliasy, funkcie a exporty pridávajte do `~/.bashrc`. Tento súbor sa pri aktualizáciách neprepíše. Ak chcete zmeniť ktorúkoľvek z predvolených hodnôt Omarchy, môžete to bezpečne urobiť aj tu.

### Nastavovanie premenných prostredia pre pracovnú plochu

Premenné, ktoré má vidieť celá pracovná plocha, nielen váš terminál, patria do súborov v `~/.config/uwsm/env.d/` (UWSM je správca relácie, ktorý spúšťa pracovnú plochu). Tieto súbory sa spúšťajú pred spustením pracovnej plochy, takže chyba shellu v jednom z nich vás môže poslať späť na prihlasovaciu obrazovku. Pri ich úprave majte otvorený funkčný terminál. Ak chcete prepísanie vypnúť, presuňte ho von z `env.d`. Ak vám zmena zabráni v prihlásení, pozrite si [obnovu prihlásenia](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Pridávanie vlastných položiek menu

Menu Omarchy (`Super + Space`) môžete rozšíriť o vlastné riadky úpravou `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Položky sú kľúčované bodkovaným id a práve id ich umiestňuje do stromu, takže `personal` sa zobrazí v koreňovom menu a `personal.notes` sa zobrazí vnútri neho:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ak znova použijete existujúce id, prepíšete daný riadok namiesto pridania nového. Súbor sa dodáva so všetkými dostupnými poľami zdokumentovanými ako komentáre.

### Spúšťanie skriptov pri systémových udalostiach

Omarchy spúšťa hooky v niekoľkých okamihoch a môžete na ne zavesiť vlastné skripty. Žijú v `~/.config/omarchy/hooks/<event>.d/`, jeden priečinok na udalosť, a každý súbor v ňom, ktorý nekončí na `.sample`, sa pri danej udalosti spustí cez bash, ako váš používateľ:

| Udalosť | Kedy sa spúšťa |
| ----- | ------------ |
| `post-boot` | Hneď po spustení pracovnej plochy |
| `post-update` | Ku koncu `omarchy update`, po balíčkoch, migráciách a reštartoch služieb, pred aktualizáciou nástrojov mise |
| `pre-refresh-pacman` | Po tom, ako `omarchy refresh pacman` znovu zosynchronizuje konfiguráciu balíčkov, pred aktualizáciou balíčkov; prepnutie kanála ho spustí počas rovnakého kroku obnovenia |
| `theme-set` | Po zmene témy (názov témy v `$1`) |
| `font-set` | Po zmene písma (názov písma v `$1`) |
| `battery-low` | Keď je batéria slabá (percento v `$1`) |

Každý z týchto priečinkov už obsahuje súbor `.sample`, ktorý ukazuje tvar hooku. Ak ho chcete uviesť do práce, odstráňte z názvu `.sample`. Ak chcete nainštalovať skript, ktorý ste napísali inde, použite `omarchy hook install post-boot ~/my-hook`, čo ho skopíruje dovnútra a nastaví ako spustiteľný.

Dve poznámky k hookom balíčkov:

- `pre-refresh-pacman` je miesto, kam patria vlastné repozitáre alebo riadky `IgnorePkg`, pretože sa spúšťa pred transakciou balíčkov.
- Hook, ktorý používa `sudo`, si vaše heslo znova nepýta: `post-update` beží, kým je autorizácia sudo z `omarchy update` ešte čerstvá, a `pre-refresh-pacman` beží hneď po tom, ako `omarchy refresh pacman` sám použil sudo.

### Úpravy samotného Omarchy

Pozrite, toto je váš počítač. Môžete si s ním robiť, čo chcete. Ale ak trváte na zmene interných súborov Omarchy, neupravujte `/usr/share/omarchy`. Namiesto toho prepnite na vývojový kanál cez _Aktualizácia > Kanál > Dev_. Tým sa Omarchy prepojí s git checkoutom zdrojového kódu v `~/omarchy`, ktorý môžete meniť, koľko len chcete. Nikto vám tu nebude hovoriť, čo máte robiť!
