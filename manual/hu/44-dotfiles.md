# Konfigurációs fájlok (Dotfiles)

Az Omarchy szinte minden beállítása egyszerű szöveges fájlokban található, és a rendszer testreszabása azt jelenti, hogy szerkeszted valamelyiket. Linuxon ezeket dotfile-oknak hívják, mert rejtett mappákban élnek, amelyek neve ponttal kezdődik. Két helyet kell ismerned:

- `~/.config` a te fájljaidat tartalmazza, a te módosításaidhoz. A frissítések békén hagyják őket, kivéve azt a ritka esetet, amikor egy frissítésnek vissza kell állítania egy konfigurációt az eredeti állapotába, és ilyenkor a te verziód mellette marad egy `.bak.<timestamp>` fájlban.
- `/usr/share/omarchy` az Omarchy saját alapértelmezéseit tartalmazza. Ne szerkeszd ezeket: az Omarchy csomaghoz tartoznak, így a módosításaidat a következő frissítés egyszerűen felülírja. Egy alapértelmezés megváltoztatásához ehelyett írd felül az értékét a `~/.config` alatt.

A legegyszerűbb belépési pont az Omarchy menü (`Super + Space`): a _Setup > Keyboard > Keybindings_, a _Setup > Input_ és a _Setup > Config > [file]_ megnyitja a legfontosabb konfigurációkat a szerkesztődben (új telepítéseken Plain, a 4.6 előtt telepített gépeken Neovim; ezt a _Setup > Defaults > Editor_ alatt módosíthatod). Ha így szerkesztesz egy fájlt, minden, amit újra kell indítani, automatikusan újraindul helyetted, amikor bezárod a szerkesztőt.

### A legfontosabb fájlok

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | A fő Hyprland konfiguráció. Betölti az Omarchy alapértelmezéseit és az alábbi felülíró fájljaidat. [További információ a Hyprland konfigurációkról](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | A saját gyorsbillentyűid és az alapértelmezések felülírásai. |
| `~/.config/hypr/monitors.lua` | Olyan monitorbeállítások, amelyeket a monitorpanel nem fed le, például elforgatás, extra módok, vagy egy monitor kikapcsolva tartása. |
| `~/.config/hypr/input.lua` | A billentyűzetkiosztást, az egeret és az érintőpad beállításait vezérli. |
| `~/.config/hypr/looknfeel.lua` | A réseket, kereteket, animációkat és a megjelenés többi részét vezérli. |
| `~/.config/hypr/autostart.lua` | A munkamenettel együtt indított extra folyamatokat vezérli. |
| `~/.config/omarchy/shell.json` | Az Omarchy shellt vezérli: a sáv pozícióját, az elrendezést és a widgeteket, valamint a képernyővédő, a zárolás és a tétlenség időzítéseit. |
| `~/.config/foot/foot.ini` | A terminálodat vezérli (alapértelmezés szerint a foot). |
| `~/.XCompose` | A gyors elérésű emojikat és a név/e-mail automatikus kiegészítést határozza meg. Módosítás után mindenképp futtasd az `omarchy restart xcompose` parancsot. |

Ha végül sok módosítást végzel a saját rendszered finomhangolásához, jó ötlet biztonsági másolatot készíteni az összes ilyen dotfile-ról. [A Stow remek módja ennek](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Visszaállítás az alapértelmezésekre

Ha rendetlenséget csinálsz a konfigurációdban, a visszavonásnak három szintje van, az enyhétől a drasztikusig:

| What | How | What it does |
| --- | --- | --- |
| Egy konfiguráció | _Update > Config_ az Omarchy menüben | Visszaállítja a kiválasztott konfigurációt az Omarchy alapértelmezésére |
| Minden konfiguráció | `omarchy reinstall configs` | Minden konfigurációt visszaállít az alapértelmezésre |
| Konfigurációk és csomagok | `omarchy reinstall` | Újratelepíti az összes alapértelmezett Omarchy csomagot, a stabil csatornára állít (Apple Silicon esetén edge), visszaminősít minden túl új csomagot, és visszaállítja az összes konfigurációs fájlt |

Mindhárom felülírja a saját módosításaidat azokban a konfigurációkban, amelyeket visszaállít, ezért előbb másold ki mindazt, amit meg akarsz tartani.

Ha a problémát egy frissítés okozta, és nem a saját szerkesztéseid, akkor ehelyett [állj vissza egy pillanatképre](48-system-snapshots.md).

### Gyorsbillentyű módosítása

Szinte minden alapértelmezést megváltoztathatsz a `~/.config` alól, például az alapértelmezett gyorsbillentyűket is. Szerkeszd a `~/.config/hypr/bindings.lua` fájlt, ha mondjuk az [Obsidian](https://obsidian.md/) helyett a [Joplin](https://joplinapp.org/) alkalmazást szeretnéd használni (telepítés: `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Az `o.rebind` eltávolítja a meglévő hozzárendelést, mielőtt hozzáadná a helyettesítőjét. Ugyanazokat az argumentumokat fogadja, mint az `o.bind`, beleértve az indítási segítőket és a hozzárendelési beállításokat is. Használd az `o.bind` parancsot egy hozzárendelés hozzáadásához, vagy a `hl.unbind` parancsot egy hozzárendelés eltávolításához anélkül, hogy helyettesítenéd.

### Saját alkalmazások indítása a munkamenettel

Ha azt szeretnéd, hogy valami minden bejelentkezéskor fusson, például egy szinkronizáló démon, egy csevegőalkalmazás vagy a saját szkripted, tedd a `~/.config/hypr/autostart.lua` fájlba:

```lua
o.launch_on_start("my-service")
```

Ez a munkamenet részeként indítja el a parancsot, így kijelentkezéskor rendesen le is áll.

### Saját shell exportok, függvények és aliasok hozzáadása

Az Omarchy egy csomó ergonomikus aliasszal és hasznos függvénnyel érkezik, de nagyon gyakori, hogy az ember hozzá akar adni a sajátjai közül is. Az aliasokat, függvényeket és exportokat a `~/.bashrc` fájlba add hozzá. Ezt a fájlt a frissítések nem írják felül. Ha az Omarchy bármelyik alapértelmezését meg akarod változtatni, azt is nyugodtan megteheted itt.

### Környezeti változók beállítása az asztali környezethez

Azok a változók, amelyeket az egész asztali környezetnek látnia kell, a grafikus alkalmazásokat is beleértve, a `~/.config/uwsm/env.d/` alatti fájlokba tartoznak. Az Omarchy munkamenet-segédje ezeket a Bash fájlokat a Hyprland indítása előtt olvassa be. Szerkesztés közben tarts nyitva egy működő terminált. Egy felülírás letiltásához helyezd ki azt az `env.d` könyvtárból. Ha egy módosítás megakadályozza a bejelentkezést, lásd a [bejelentkezési helyreállítást](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Saját menübejegyzések hozzáadása

Az Omarchy menü (`Super + Space`) bővíthető saját sorokkal a `~/.config/omarchy/extensions/omarchy-menu.jsonc` szerkesztésével. A bejegyzések kulcsa egy pontozott azonosító, és ez az azonosító helyezi el őket a fában, így a `personal` a gyökérmenüben jelenik meg, a `personal.notes` pedig azon belül:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Ha egy meglévő azonosítót használsz újra, akkor azt a sort írod felül ahelyett, hogy újat adnál hozzá. A fájl az összes elérhető mezőt dokumentáló megjegyzésekkel érkezik.

### Szkriptek futtatása rendszereseményekre

Az Omarchy néhány pillanatban hookokat indít, és ezekre akaszthatod a saját szkriptjeidet. Ezek a `~/.config/omarchy/hooks/<event>.d/` alatt találhatók, eseményenként egy könyvtárban, és minden olyan fájl, amely nem `.sample` végződésű, bash-sel, a te felhasználódként fut, amikor az esemény bekövetkezik:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Közvetlenül az asztali környezet elindulása után |
| `post-update` | Az `omarchy update` vége felé, a csomagok, migrációk és szolgáltatás-újraindítások után, mielőtt a mise eszközök frissülnének |
| `pre-refresh-pacman` | Miután az `omarchy refresh pacman` újraszinkronizálta a csomagkonfigurációt, mielőtt frissítené a csomagokat; egy csatornaváltás ugyanezen frissítési lépés során futtatja |
| `theme-set` | Témaváltás után (a téma neve a `$1` paraméterben) |
| `font-set` | Betűtípus-váltás után (a betűtípus neve a `$1` paraméterben) |
| `battery-low` | Amikor az akkumulátor töltöttsége alacsony lesz (a százalék a `$1` paraméterben) |

Mindegyik könyvtár már tartalmaz egy `.sample` fájlt, amely megmutatja egy hook formáját. Vedd le a `.sample` részt a névből, hogy munkára fogd. Egy máshol megírt szkript telepítéséhez használd az `omarchy hook install post-boot ~/my-hook` parancsot, amely bemásolja és futtathatóvá teszi.

Két megjegyzés a csomaghookokhoz:

- A `pre-refresh-pacman` az a hely, ahová az egyéni tárolók vagy az `IgnorePkg` sorok tartoznak, mivel a csomagtranzakció előtt fut.
- Egy `sudo` parancsot használó hook nem kéri újra a jelszavadat: a `post-update` akkor fut, amikor az `omarchy update` sudo engedélye még friss, a `pre-refresh-pacman` pedig közvetlenül azután fut, hogy az `omarchy refresh pacman` maga használta a sudo parancsot.

### Az Omarchy maga bütykölése

Nézd, ez a te számítógéped. Azt csinálsz vele, amit csak akarsz. De ha ragaszkodsz az Omarchy belső fájljainak megváltoztatásához, ne a `/usr/share/omarchy` könyvtárat szerkeszd. Válts helyette a dev csatornára az _Update > Channel > Dev_ menüponton keresztül. Ez összekapcsolja az Omarchy-t a forráskód egy git checkoutjával a `~/omarchy` könyvtárban, amelyet kedved szerint szabadon megváltoztathatsz. Itt aztán senki nem fogja megmondani, mit csinálj!
