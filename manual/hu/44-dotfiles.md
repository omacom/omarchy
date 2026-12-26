# Konfigurációs fájlok (Dotfiles)

Az Omarchy szinte minden része egyszerű szöveges fájlokban van beállítva, és a rendszered testreszabása azt jelenti, hogy ezek egyikét szerkeszted. Linuxon ezeket dotfile-oknak hívják, mert rejtett mappákban élnek, amelyek neve ponttal kezdődik. Két helyet kell ismerned:

- A `~/.config` a te fájljaidat tartalmazza, a te módosításaidhoz. A frissítések békén hagyják őket, kivéve azt a ritka esetet, amikor egy frissítésnek vissza kell állítania egy konfigurációt az eredeti állapotába, és ilyenkor a te verziód mellette marad egy `.bak.<timestamp>` fájlként.
- A `/usr/share/omarchy` az Omarchy saját alapértelmezéseit tartalmazza. Ne szerkeszd ezeket: az Omarchy csomaghoz tartoznak, így a módosításaid egyszerűen felülíródnak a következő frissítéskor. Egy alapértelmezés megváltoztatásához ehelyett írd felül az értékét a `~/.config` alatt.

A legkönnyebb bejutási út az Omarchy menü (`Super + Space`): a _Setup > Keyboard > Keybindings_, a _Setup > Hardware > Input_ és a _Setup > Config > [file]_ megnyitja a kulcsfontosságú konfigurációkat a szerkesztődben (új telepítéseknél Plain, a 4.6 előtt telepített gépeken Neovim; a _Setup > Defaults > Editor_ alatt változtathatod meg). Ha így szerkesztesz egy fájlt, minden, amit újra kell indítani, automatikusan újraindul helyetted, amikor bezárod a szerkesztőt.

### A kulcsfájlok

| Fájl                  | Rendeltetés              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | A fő Hyprland-konfiguráció. Betölti az Omarchy alapértelmezéseit, plusz az alábbi felülíró fájljaidat. [További információ a Hyprland-konfigurációkról](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | A saját gyorsbillentyűid és az alapértelmezések felülírásai. |
| `~/.config/hypr/monitors.lua` | Olyan monitorbeállítások, amelyeket a monitorpanel nem fed le, például elforgatás, extra módok, vagy egy monitor kikapcsolva tartása. |
| `~/.config/hypr/input.lua` | A billentyűzetkiosztásodat, az egeredet és az érintőpad beállításait szabályozza. |
| `~/.config/hypr/looknfeel.lua` | A réseket, kereteket, animációkat és a megjelenés többi részét szabályozza. |
| `~/.config/hypr/autostart.lua` | A munkamenettel együtt induló extra folyamatokat szabályozza. |
| `~/.config/omarchy/shell.json` | Az Omarchy shellt szabályozza: a sáv helyzetét, elrendezését és widgetjeit, plusz a képernyővédő, a zárolás és a tétlenségi időzítéseket. |
| `~/.config/foot/foot.ini` | A terminálodat szabályozza (alapértelmezésben a foot). |
| `~/.XCompose` | Meghatározza a gyorselérésű emojijaidat és a név/e-mail automatikus kiegészítést. A módosítások után mindenképp futtasd az `omarchy restart xcompose` parancsot. |

Ha végül sok módosítást végzel a saját rendszered finomhangolásához, jó ötlet biztonsági másolatot készíteni ezekről a dotfile-okról. [A Stow remek módja ennek](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Visszaállítás az alapértelmezésekre

Ha összekuszálod a konfigurációdat, a visszavonásnak három szintje van, az enyhétől a drasztikusig:

| Mi | Hogyan | Mit csinál |
| --- | --- | --- |
| Egy konfiguráció | _Update > Config_ az Omarchy menüben | A kiválasztott konfigurációt visszaállítja az Omarchy alapértelmezésére |
| Minden konfiguráció | `omarchy reinstall configs` | Minden konfigurációt visszaállít az alapértelmezésre |
| Konfigurációk és csomagok | `omarchy reinstall` | Újratelepíti az összes alapértelmezett Omarchy csomagot, a stabil csatornára állít (Apple Siliconon edge), visszaminősíti a túl új csomagokat, és visszaállítja az összes konfigurációs fájlt |

Mindhárom felülírja a saját módosításaidat azokban a konfigurációkban, amelyeket visszaállít, ezért előbb másold ki mindazt, amit meg akarsz tartani.

Ha a problémát egy frissítés okozta, nem a saját szerkesztéseid, akkor ehelyett [állj vissza egy pillanatképre](48-system-snapshots.md).

### Gyorsbillentyű megváltoztatása

Szinte minden alapértelmezést megváltoztathatsz a `~/.config` alól, például az alapértelmezett gyorsbillentyűket. Szerkeszd a `~/.config/hypr/bindings.lua` fájlt, hogy mondjuk lecseréld az [Obsidian](https://obsidian.md/) alkalmazást a [Joplin](https://joplinapp.org/) alkalmazásra (telepítés: `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Az `o.rebind` eltávolítja a meglévő hozzárendelést, mielőtt hozzáadná a helyettesítését. Ugyanazokat az argumentumokat fogadja, mint az `o.bind`, beleértve az indító segédfüggvényeket és a hozzárendelési beállításokat. Használd az `o.bind` függvényt hozzárendelés hozzáadásához, vagy a `hl.unbind` függvényt, ha eltávolítanál egyet anélkül, hogy lecserélnéd.

### Saját alkalmazásaid indítása a munkamenettel

Ha azt akarod, hogy valami minden bejelentkezéskor fusson, például egy szinkronizáló démon, egy csevegőalkalmazás vagy a saját szkripted, tedd a `~/.config/hypr/autostart.lua` fájlba:

```lua
o.launch_on_start("my-service")
```

Ez a parancsot a munkamenet részeként indítja el, így kijelentkezéskor rendesen le is áll.

### Saját shell exportok, függvények és aliasok hozzáadása

Az Omarchy egy csomó ergonomikus aliasszal és hasznos függvénnyel érkezik, de nagyon gyakori, hogy az ember sajátokat is hozzá akar adni. Az aliasokat, függvényeket és exportokat a `~/.bashrc` fájlba vedd fel. Ezt a fájlt a frissítések nem fogják felülírni. Ha az Omarchy alapértelmezései közül bármelyiket meg akarod változtatni, azt is nyugodtan megteheted itt.

### Környezeti változók beállítása az asztali környezethez

Azok a változók, amelyeket az egész asztali környezetnek látnia kell, a grafikus alkalmazásokat is beleértve, a `~/.config/uwsm/env.d/` alatti fájlokba tartoznak. Az Omarchy munkamenet-segédje ezeket a Bash fájlokat a Hyprland indítása előtt olvassa be. Szerkesztés közben tarts nyitva egy működő terminált. Egy felülírás letiltásához mozgasd ki a fájlt az `env.d` könyvtárból. Ha egy módosítás megakadályozza a bejelentkezést, lásd a [bejelentkezés helyreállítása](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) részt.

### Saját menübejegyzések hozzáadása

Az Omarchy menü (`Super + Space`) saját sorokkal bővíthető a `~/.config/omarchy/extensions/omarchy-menu.jsonc` szerkesztésével. A bejegyzések kulcsa egy pontokkal tagolt id, és az id helyezi el őket a fában, így a `personal` a gyökérmenüben jelenik meg, a `personal.notes` pedig azon belül:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ha egy meglévő id-t használsz újra, azt a sort írod felül, nem újat adsz hozzá. A fájl az összes elérhető mezőt kommentekben dokumentálva tartalmazza.

### Szkriptek futtatása rendszereseményekre

Az Omarchy néhány pillanatban hookokat indít, és saját szkripteket akaszthatsz rájuk. Ezek a `~/.config/omarchy/hooks/<event>.d/` könyvtárban élnek, eseményenként egy könyvtárban, és az ott lévő minden fájl, amely nem `.sample` végződésű, bash-sel, a te felhasználódként fut, amikor az esemény bekövetkezik:

| Esemény | Mikor fut |
| ----- | ------------ |
| `post-boot` | Közvetlenül az asztali környezet indulása után |
| `post-update` | Az `omarchy update` vége felé, a csomagok, migrációk és szolgáltatás-újraindítások után, mielőtt a mise eszközök frissülnének |
| `pre-refresh-pacman` | Miután az `omarchy refresh pacman` újraszinkronizálta a csomagkonfigurációt, mielőtt frissítené a csomagokat; egy csatornaváltás ugyanezen frissítési lépés során futtatja |
| `theme-set` | Témaváltás után (a téma neve a `$1` értékben) |
| `font-set` | Betűtípus-váltás után (a betűtípus neve a `$1` értékben) |
| `battery-low` | Amikor az akkumulátor töltöttsége alacsony (a százalék a `$1` értékben) |

Mindegyik könyvtárban már van egy `.sample` fájl, amely megmutatja egy hook alakját. Hagyd le a `.sample` utótagot a névről, hogy munkára fogd. Máshol megírt szkript telepítéséhez használd az `omarchy hook install post-boot ~/my-hook` parancsot, amely bemásolja és futtathatóvá teszi.

Két megjegyzés a csomag-hookokhoz:

- A `pre-refresh-pacman` az a hely, ahová az egyéni tárolók vagy az `IgnorePkg` sorok tartoznak, mivel a csomagtranzakció előtt fut.
- Egy `sudo`-t használó hook nem fogja újra kérni a jelszavadat: a `post-update` akkor fut, amikor az `omarchy update` sudo engedélye még friss, a `pre-refresh-pacman` pedig közvetlenül azután fut, hogy az `omarchy refresh pacman` maga is használta a sudo-t.

### Az Omarchy maga hekkelése

Nézd, ez a te számítógéped. Azt csinálsz vele, amit csak akarsz. De ha ragaszkodsz az Omarchy belső fájljainak megváltoztatásához, ne a `/usr/share/omarchy` könyvtárat szerkeszd. Ehelyett válts a dev csatornára az _Update > Channel > Dev_ útvonalon. Ez az Omarchy-t a forráskód git checkoutjához kapcsolja a `~/omarchy` könyvtárban, amelyet kedvedre megváltoztathatsz. Itt aztán senki sem fogja megmondani neked, mit csinálj!
