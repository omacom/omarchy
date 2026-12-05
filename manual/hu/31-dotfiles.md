# Dotfiles

Az Omarchy elsősorban az úgynevezett dotfile-okon keresztül konfigurálható, amelyek a `~/.config` könyvtárban találhatók. Ezeket a te fájljaidnak tekintjük, amelyeket megváltoztathatsz. A `/usr/share/omarchy` könyvtárban található fájlok magához az Omarchyhoz tartoznak, és ezekbe nem kellene belenyúlnod. Ha valamit meg kell változtatnod a `/usr/share/omarchy` könyvtárban, akkor helyette a `~/.config` könyvtárban kell felülírnod az értéket.

A legfontosabb konfigurációk közvetlenül az Omarchy menüből (`Super + Space`) szerkeszthetők, például a _Beállítás > Billentyűzet > Billentyűparancsok_, a _Beállítás > Bemenet_ és a _Beállítás > Konfiguráció > [fájl]_. Ha így csinálod, minden folyamat, amelyet a konfiguráció szerkesztése után újra kell indítani, automatikusan újraindul, miután bezárod a szerkesztőt (új telepítéseknél a Plain, a 4.6 előtt telepített gépeken a Neovim; ezt a _Beállítás > Alapértelmezések > Szerkesztő_ menüpontban változtathatod meg).

Íme a `~/.config` legfontosabb fájljainak listája, és hogy mit vezérelnek:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | A fő Hyprland-konfiguráció. Betölti az Omarchy alapértelmezéseit és az alábbi felülíró fájljaidat. [Tudj meg többet a Hyprland-konfigurációkról](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | A saját billentyűparancsaid és az alapértelmezések felülírásai. |
| `~/.config/hypr/monitors.lua` | Olyan monitorbeállítások, amelyeket a monitorpanel nem fed le, például elforgatás, extra módok, vagy egy monitor kikapcsolva tartása. |
| `~/.config/hypr/input.lua` | A billentyűzetkiosztásodat, az egeredet és az érintőpad beállításait vezérli. |
| `~/.config/hypr/looknfeel.lua` | A réseket, szegélyeket, animációkat és a megjelenés többi részét vezérli. |
| `~/.config/hypr/autostart.lua` | A munkamenettel együtt indított extra folyamatokat vezérli. |
| `~/.config/omarchy/shell.json` | Az Omarchy shellt vezérli: a sáv helyzetét, elrendezését és widgetjeit, valamint a képernyővédő, a zárolás és a tétlenség időzítéseit. |
| `~/.config/foot/foot.ini` | A terminálodat vezérli (alapértelmezés szerint a foot). |
| `~/.XCompose` | A gyors elérésű emojikat és a név/e-mail automatikus kiegészítést határozza meg. A módosítások után mindenképpen futtasd az `omarchy-restart-xcompose` parancsot. |

Ha végül sok módosítást végzel a saját beállításaid finomhangolásához, érdemes biztonsági másolatot készítened az összes dotfile-ról. [A Stow remek módja ennek](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Saját alkalmazásaid indítása a munkamenettel

Ha szeretnéd, hogy valami minden bejelentkezéskor fusson — egy szinkronizáló daemon, egy csevegőalkalmazás, a saját szkripted —, tedd be a `~/.config/hypr/autostart.lua` fájlba:

```lua
o.launch_on_start("my-service")
```

Ez a parancsot a munkamenet részeként indítja el, így kijelentkezéskor megfelelően leáll.

### Szkriptek futtatása rendszereseményekre

Az Omarchy néhány pillanatban hookokat indít, és ezekre akaszthatod a saját szkriptjeidet. Ezek a `~/.config/omarchy/hooks/<event>.d/` könyvtárban találhatók, eseményenként egy könyvtárban, és az ott található minden fájl, amely nem `.sample` végződésű, bash-sel lefut, amikor az esemény bekövetkezik:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Közvetlenül az asztal elindulása után |
| `post-update` | Az `omarchy update` vége felé, a csomagok, migrációk és szolgáltatás-újraindítások után, a mise eszközök frissítése előtt |
| `pre-refresh-pacman` | Miután az `omarchy refresh pacman` újraszinkronizálta a csomagkonfigurációt, a csomagok frissítése előtt; csatornaváltáskor ugyanezen frissítési lépés során fut le |
| `theme-set` | Témaváltás után (a téma neve a `$1` változóban) |
| `font-set` | Betűtípusváltás után (a betűtípus neve a `$1` változóban) |
| `battery-low` | Amikor az akkumulátor töltöttsége alacsony (a százalék a `$1` változóban) |

A `pre-refresh-pacman` hook az a hely, ahová az egyéni tárolók vagy az `IgnorePkg` sorok valók, mivel a csomagtranzakció előtt fut le. Mindkettő a te felhasználódként fut. A `post-update` akkor fut, amikor az `omarchy update` sudo engedélye még friss, így egy `sudo`-t használó hook nem fogja újra kérni a jelszavadat; a `pre-refresh-pacman` közvetlenül azután fut, hogy az `omarchy refresh pacman` maga használta a sudo-t.

Ezek mindegyik könyvtárában már található egy `.sample` fájl, amely megmutatja egy hook formáját — csak töröld a `.sample` részt a névből, hogy működésbe hozd. Egy máshol megírt szkript telepítéséhez használd az `omarchy hook install post-boot ~/my-hook` parancsot, amely bemásolja és futtathatóvá teszi.

### Saját menübejegyzések hozzáadása

Az Omarchy menü (`Super + Space`) bővíthető saját sorokkal a `~/.config/omarchy/extensions/omarchy-menu.jsonc` szerkesztésével. A bejegyzések kulcsa egy pontokkal tagolt id, és az id helyezi el őket a fában, így a `personal` a gyökérmenüben jelenik meg, a `personal.notes` pedig azon belül:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ha egy meglévő id-t használsz újra, akkor azt a sort írod felül új hozzáadása helyett. A fájl az összes elérhető mezőt dokumentáló megjegyzésekkel érkezik.

### Saját shell exportok, függvények és aliasok hozzáadása

Az Omarchy egy csomó ergonomikus aliasszal és hasznos függvénnyel érkezik, de nagyon gyakori, hogy az ember sajátokat szeretne hozzáadni. Az aliasokat, függvényeket és exportokat egyaránt a `~/.bashrc` fájlba kell tenned. Ezt a fájlt frissítésekkor nem írjuk felül. Ha az Omarchy alapértelmezései közül bármelyiket meg szeretnéd változtatni, azokat is biztonságosan hozzáadhatod ide.

### Környezeti változók beállítása az asztalhoz

Az asztali munkamenet exportjai a `~/.config/uwsm/env.d/` könyvtárba tartoznak. Ezek a fájlok az asztal elindulása előtt futnak le, így egy shellhiba visszadobhat a bejelentkezési képernyőre. Szerkesztésük közben tarts nyitva egy működő terminált. Egy felülírás letiltásához mozgasd ki az `env.d` könyvtárból. Ha egy módosítás megakadályozza a bejelentkezést, lásd a [bejelentkezési helyreállítás](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) részt.

### Belső Omarchy-fájlok módosítása

Nézd, ez a te számítógéped. Azt csinálhatsz vele, amit csak akarsz, de azt tanácsolnám, hogy ne módosítsd közvetlenül a `/usr/share/omarchy` könyvtárban lévő fájlokat. Ezek az Omarchy pacman csomaghoz tartoznak, így a módosításaidat a következő frissítés egyszerűen felülírja. Jobban jársz, ha a nem tetsző alapértelmezett értékeket inkább a `~/.config/*` mappában írod felül.

Így szinte mindent megváltoztathatsz, például az alapértelmezett billentyűparancsokat is. Csak szerkeszd a `~/.config/hypr/bindings.lua` fájlt, hogy mondjuk az [Obsidian](https://obsidian.md/) helyett a [Joplin](https://joplinapp.org/) legyen (telepítés az `omarchy-pkg-add joplin-bin` paranccsal):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Az `o.rebind` eltávolítja a meglévő hozzárendelést, mielőtt hozzáadná a helyettesítését. Ugyanazokat az argumentumokat fogadja el, mint az `o.bind`, beleértve az indító segédfüggvényeket és a hozzárendelési opciókat is. Hozzárendelés hozzáadásához használd az `o.bind` függvényt, vagy a `hl.unbind` függvényt, ha helyettesítés nélkül szeretnéd eltávolítani.

Ha ragaszkodsz ahhoz, hogy a belső Omarchy-fájlokban turkálj, válts a dev csatornára a _Frissítés > Csatorna > Dev_ menüpontban. Ez az Omarchy-t a forráskód git checkoutjához kapcsolja a `~/omarchy` könyvtárban, amelyet kedvedre megváltoztathatsz. Itt senki nem fogja megmondani neked, mit csinálj!

### Módosítások visszaállítása

Ha végül összekutyulod a konfigurációkat, bármikor visszaállíthatod őket az alapértelmezésekre az Omarchy menü _Frissítés > Konfiguráció_ menüpontjában. Vagy az `omarchy reinstall configs` futtatásával mindent visszaállíthatsz.
