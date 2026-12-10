# Konfigurációs fájlok (Dotfiles)

Az Omarchy szinte minden beállítása egyszerű szöveges fájlokban található, és a rendszered testreszabása azt jelenti, hogy ezek egyikét szerkeszted. Linuxon ezeket dotfile-oknak hívják, mert olyan rejtett mappákban élnek, amelyek neve ponttal kezdődik. Két helyet kell ismerned:

- `~/.config` a te fájljaidat tartalmazza, a te módosításaidhoz. A frissítések békén hagyják őket, kivéve azt a ritka esetet, amikor egy frissítésnek vissza kell állítania egy konfigurációt az eredeti állapotába, és ilyenkor a te verziód mellette marad `.bak.<timestamp>` fájlként.
- `/usr/share/omarchy` az Omarchy saját alapértelmezéseit tartalmazza. Ne szerkeszd ezeket: az Omarchy csomaghoz tartoznak, így a módosításaidat a következő frissítés egyszerűen felülírja. Egy alapértelmezés megváltoztatásához ehelyett a `~/.config` alatt írd felül az értékét.

A legegyszerűbb belépési pont az Omarchy menü (`Super + Space`): a _Setup > Keyboard > Keybindings_, a _Setup > Input_ és a _Setup > Config > [file]_ megnyitja a kulcsfontosságú konfigurációkat a szerkesztődben (új telepítéseken Plain, a 4.6 előtt telepített gépeken Neovim; a _Setup > Defaults > Editor_ alatt változtathatod meg). Ha így szerkesztesz egy fájlt, minden, amit újra kell indítani, automatikusan újraindul, amikor bezárod a szerkesztőt.

### A kulcsfájlok

| Fájl                  | Cél              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | A fő Hyprland-konfiguráció. Betölti az Omarchy alapértelmezéseit és az alábbi felülíró fájljaidat. [További információ a Hyprland-konfigurációkról](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Saját gyorsbillentyűid és az alapértelmezések felülírásai. |
| `~/.config/hypr/monitors.lua` | Olyan monitorbeállítások, amelyeket a monitorpanel nem fed le, például elforgatás, extra módok, vagy egy monitor kikapcsolva tartása. |
| `~/.config/hypr/input.lua` | A billentyűzetkiosztásodat, az egeredet és az érintőpad beállításait szabályozza. |
| `~/.config/hypr/looknfeel.lua` | A réseket, szegélyeket, animációkat és a megjelenés többi részét szabályozza. |
| `~/.config/hypr/autostart.lua` | A munkamenettel együtt indított extra folyamatokat szabályozza. |
| `~/.config/omarchy/shell.json` | Az Omarchy shellt szabályozza: a sáv pozícióját, elrendezését és widgetjeit, plusz a képernyővédő, a zárolás és a tétlenségi időzítéseket. |
| `~/.config/foot/foot.ini` | A terminálodat szabályozza (az alapértelmezett a foot). |
| `~/.XCompose` | Meghatározza a gyors elérési emojikat és a név/e-mail automatikus kiegészítést. Módosítás után mindenképp futtasd a `omarchy restart xcompose` parancsot. |

Ha végül sok módosítást végzel a saját beállításod finomhangolásához, jó ötlet biztonsági másolatot készíteni ezekről a dotfile-okról. [A Stow remek módja ennek](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Visszaállítás az alapértelmezésekre

Ha összekuszálod a konfigurációdat, a visszavonásnak három szintje van, az enyhétől a drasztikusig:

| Mi | Hogyan | Mit csinál |
| --- | --- | --- |
| Egy konfiguráció | _Update > Config_ az Omarchy menüben | Visszaállítja a kiválasztott konfigurációt az Omarchy alapértelmezésére |
| Minden konfiguráció | `omarchy reinstall configs` | Minden konfigurációt visszaállít az alapértelmezésre |
| Konfigurációk és csomagok | `omarchy reinstall` | Újratelepíti az összes alapértelmezett Omarchy-csomagot, a stable csatornára állít (Apple Silicon esetén edge), visszaminősít minden túl új csomagot, és visszaállítja az összes konfigurációs fájlt |

Mindhárom felülírja a saját módosításaidat azokban a konfigurációkban, amelyeket visszaállít, ezért előbb másolj ki mindent, amit meg akarsz tartani.

Ha a probléma nem a saját szerkesztéseidből, hanem egy frissítésből ered, ehelyett [állj vissza egy pillanatképre](48-system-snapshots.md).

### Gyorsbillentyű megváltoztatása

Szinte minden alapértelmezést megváltoztathatsz a `~/.config` alól, például az alapértelmezett gyorsbillentyűket. Szerkeszd a `~/.config/hypr/bindings.lua` fájlt, mondjuk az [Obsidian](https://obsidian.md/) [Joplinra](https://joplinapp.org/) cseréléséhez (telepítés: `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` eltávolítja a meglévő hozzárendelést, mielőtt hozzáadná a cseréjét. Ugyanazokat az argumentumokat fogadja, mint az `o.bind`, beleértve az indítási segédfüggvényeket és a hozzárendelési beállításokat. Hozzárendelés hozzáadásához használd az `o.bind` függvényt, eltávolításához csere nélkül pedig a `hl.unbind` függvényt.

### Saját alkalmazások indítása a munkamenettel

Ha azt szeretnéd, hogy valami minden bejelentkezéskor fusson, például egy szinkronizálási démon, egy csevegőalkalmazás vagy a saját szkripted, tedd a `~/.config/hypr/autostart.lua` fájlba:

```lua
o.launch_on_start("my-service")
```

Ez a munkamenet részeként indítja el a parancsot, így kijelentkezéskor rendesen leáll.

### Saját shell exportok, függvények és aliasok hozzáadása

Az Omarchy egy csomó ergonomikus aliasszal és hasznos függvénnyel érkezik, de nagyon gyakori, hogy az ember a sajátjait is hozzá akarja adni. Az aliasokat, függvényeket és exportokat a `~/.bashrc` fájlba tedd. Ezt a fájlt a frissítések nem írják felül. Ha az Omarchy alapértelmezései közül bármelyiket meg akarod változtatni, azt is nyugodtan megteheted itt.

### Környezeti változók beállítása az asztali környezethez

Azok a változók, amelyeket az egész asztali környezetnek látnia kell, nem csak a terminálodnak, a `~/.config/uwsm/env.d/` alatti fájlokba tartoznak (a UWSM az a munkamenet-kezelő, amely elindítja az asztali környezetet). Ezek a fájlok az asztali környezeted indulása előtt futnak le, így egy shellhiba valamelyikben visszaküldhet a bejelentkezési képernyőre. Szerkesztésük közben tarts nyitva egy működő terminált. Egy felülírás letiltásához mozgasd ki a fájlt az `env.d` könyvtárból. Ha egy módosítás megakadályozza a bejelentkezést, lásd a [bejelentkezési helyreállítást](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Saját menübejegyzések hozzáadása

Az Omarchy menü (`Super + Space`) saját sorokkal bővíthető a `~/.config/omarchy/extensions/omarchy-menu.jsonc` szerkesztésével. A bejegyzések kulcsa egy pontos azonosító, és ez az azonosító helyezi el őket a fában, így a `personal` a gyökérmenüben jelenik meg, a `personal.notes` pedig azon belül:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ha egy meglévő azonosítót használsz újra, azt a sort írod felül új hozzáadása helyett. A fájlban az összes elérhető mező megjegyzések formájában dokumentálva van.

### Szkriptek futtatása rendszereseményekre

Az Omarchy néhány pillanatban hookokat indít, és ezekre saját szkripteket akaszthatsz. Ezek a `~/.config/omarchy/hooks/<event>.d/` alatt élnek, eseményenként egy könyvtárban, és minden ott lévő fájl, amely nem `.sample` végződésű, bash-sel, a te felhasználódként fut le, amikor az esemény bekövetkezik:

| Esemény | Mikor fut |
| ----- | ------------ |
| `post-boot` | Közvetlenül az asztali környezet elindulása után |
| `post-update` | Az `omarchy update` vége felé, a csomagok, migrációk és szolgáltatás-újraindítások után, a mise eszközök frissítése előtt |
| `pre-refresh-pacman` | Miután az `omarchy refresh pacman` újraszinkronizálja a csomagkonfigurációt, mielőtt frissítené a csomagokat; csatornaváltáskor ugyanabban a frissítési lépésben fut le |
| `theme-set` | Témaváltás után (a téma neve a `$1`-ben) |
| `font-set` | Betűtípus-váltás után (a betűtípus neve a `$1`-ben) |
| `battery-low` | Amikor az akkumulátor töltöttsége alacsony lesz (a százalék a `$1`-ben) |

Mindegyik könyvtárban már van egy `.sample` fájl, amely megmutatja egy hook formáját. A működésbe hozásához dobd el a `.sample` részt a nevéből. Egy máshol megírt szkript telepítéséhez használd az `omarchy hook install post-boot ~/my-hook` parancsot, amely bemásolja és futtathatóvá teszi.

Két megjegyzés a csomag-hookokhoz:

- A `pre-refresh-pacman` az a hely, ahová az egyéni tárolók vagy `IgnorePkg` sorok tartoznak, mivel a csomagtranzakció előtt fut le.
- Egy `sudo`-t használó hook nem kéri újra a jelszavadat: a `post-update` akkor fut, amikor az `omarchy update` sudo jogosultsága még friss, a `pre-refresh-pacman` pedig közvetlenül azután fut, hogy az `omarchy refresh pacman` maga is használta a sudo-t.

### Az Omarchy maga megbütykölése

Nézd, ez a te számítógéped. Azt csinálsz vele, amit akarsz. De ha ragaszkodsz az Omarchy belső fájljainak megváltoztatásához, ne a `/usr/share/omarchy` könyvtárat szerkeszd. Ehelyett válts a dev csatornára a _Update > Channel > Dev_ útvonalon. Ez összekapcsolja az Omarchyt a forráskód egy git checkoutjával a `~/omarchy` könyvtárban, amelyet kedvedre megváltoztathatsz. Itt aztán senki nem fogja megmondani neked, mit csinálj!
