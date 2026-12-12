# Monitorok

Szinte mindent a képernyőidről egy helyen állíthatsz be: a felső sávban található kijelzőpanelen, amelyet a kijelző ikonra kattintva vagy a `Super + Ctrl + D` lenyomásával nyithatsz meg. Itt állíthatod be minden monitor méretezését, fényerejét, felbontását, frissítési gyakoriságát, elforgatását és pozícióját, valamint az egész asztal szövegméretét. Ez a fejezet a panelt, a hozzá tartozó gyorsbillentyűket és azt a konfigurációs fájlt tárgyalja, amely néhány, a panelen el nem érhető dologhoz kell.

![A kijelzőpanel szövegméret-csúszkával, 1x és 4x közötti méretezési gombokkal és két monitor elrendezésével](images/monitors-display-panel.webp)

### Méretezés

A méretezés határozza meg, mekkora méretben jelenik meg minden. Az Omarchy hagyja, hogy a Hyprland válasszon méretezést minden monitorhoz, így egy alacsonyabb pixelsűrűségű kijelzőt nem kényszerít 2x-re. Ha a választás nem ízlésed szerint való, mondjuk egy 27" vagy 32" 4K kijelzőn, változtasd meg:

- Válassz méretezést a kijelzőpanelen (`Super + Ctrl + D`), vagy
- Lépegess végig a főbb értékeken (1x, 1.25x, 1.6x, 2x, 3x, 4x) a `Super + /` kombinációval felfelé és a `Super + Alt + /` kombinációval lefelé.

Akárhogy is, a változtatás csak arra a monitorra vonatkozik, amelyiken éppen a fókusz van, így a laptop képernyőjének és egy külső kijelzőnek is lehet saját méretezése.

A panelen megadott beállításaid fizikai monitoronként a `~/.local/state/omarchy/monitors/settings` fájlba mentődnek, így újraindítás után is megmaradnak, és követik a monitort, bármelyik porthoz vagy dokkhoz csatlakoztatod is legközelebb.

#### Amikor egyes alkalmazások túl nagy méretben jelennek meg

A GTK és X11 alkalmazások kivételt képeznek a monitoronkénti méretezés alól. Minden képernyőn egy közös méretezést használnak, amelyet a `GDK_SCALE` nevű környezeti változó állít be, és kezdetben 2x kijelzőre rajzolva indulnak, amíg nem választasz méretezést a kijelzőpanelen. Így egy 1080p vagy 1440p kijelzőn túl nagy méretben jelenhetnek meg.

A megoldás az, hogy az adott monitorhoz 1x értéket választasz a panelen, majd bezárod és újra megnyitod a túlméretezett alkalmazásokat, mivel a változtatás csak az utána elindított alkalmazásokra vonatkozik. (Az összes ablakot egyszerre is bezárhatod a `Ctrl + Alt + Del` kombinációval!)

Ha már választottál méretezést, a `GDK_SCALE` a legalacsonyabb méretezésű monitort követi, így két különböző képernyő esetén ezek az alkalmazások egy kicsit kicsik lesznek a sűrűbb pixelsűrűségűn, nem pedig túl nagyok a másikon.

### A szöveg nagyítása vagy kicsinyítése

A monitor méretezése mindennek a méretét megváltoztatja. Ha csak nagyobb vagy kisebb _szöveget_ szeretnél, használd a szövegméret-csúszkát a kijelzőpanelen, vagy a mögötte lévő parancsot:

```
omarchy display text size 14
```

Ez 9 és 20 közötti pixelméretet fogad, és egyszerre állítja át az Omarchy felületét, a GTK alkalmazásokat és a terminálodat, így az egész asztal arányos marad. Futtasd argumentum nélkül, hogy lásd, hol tartasz éppen, a `omarchy display text size reset` paranccsal pedig visszaállhatsz az alapértelmezettre. A Foot az egyetlen lemaradó: nincs módja a konfigurációja újratöltésére, így a futó terminálok megtartják régi méretüket, amíg nem nyitsz újat.

### A fényerő szabályozása

A monitor fényerejét a külön erre szolgáló fényerő fel/le funkcióbillentyűkkel szabályozhatod. Tartsd lenyomva a `Shift` billentyűt megnyomásuk közben a maximális vagy minimális fényerő eléréséhez. A billentyűk azt a kijelzőt vezérlik, amelyiken a fókusz van, így a DDC/CI-t (a monitor kábelén keresztüli vezérlésének szabványát) támogató külső monitorok ugyanúgy állíthatók, mint a laptop képernyője.

### Laptopkijelzők kiterjesztése és tükrözése

Amikor külső képernyőt csatlakoztatsz a laptopodhoz, a kijelző automatikusan kiterjesztődik. Ezt tükrözésre változtathatod a kijelzőpanel _Extend_ | _Mirror_ kapcsolójával, az Omarchy menü _Trigger > Hardware_ pontjával, vagy a `Super + Ctrl + Alt + Delete` kombinációval. Ez különösen akkor hasznos, ha az a külső képernyő egy projektor, és mutatni szeretnél valamit munka közben.

Kiterjesztés közben a laptop fedelének lecsukása automatikusan kikapcsolja a belső képernyőt, felnyitása pedig visszakapcsolja. Ezt kézzel is vezérelheted az Omarchy menü _Trigger > Hardware_ pontjával vagy a `Super + Ctrl + Delete` kombinációval.

Azt, hogy mi történik a fedél lecsukásakor, az áramellátás és a képernyők határozzák meg:

| Helyzet | A fedél lecsukása |
| --- | --- |
| Csatlakoztatva, külső képernyővel | A laptop ébren marad, még akkor is, ha a külső képernyő rövid időre lecsatlakozik |
| Csatlakoztatva, külső képernyő nélkül | A laptop zárol, de nem alszik el |
| Akkumulátorról | A laptop a szokásos módon felfüggeszti magát |

### Több képernyő elrendezése

A kijelzőpanel ott rajzolja ki a képernyőidet, ahol vannak: húzz egyet egy másik oldalához, hogy oda mozgasd, és az elrendezés minden monitor többi beállításával együtt mentődik.

Mindenhez, amit a panel nem fed le, adj `hl.monitor` bejegyzéseket a `~/.config/hypr/monitors.lua` fájlhoz. A fájl kommentelt példákat tartalmaz monitor kikapcsolva tartásához, a panelen nem elérhető módokhoz, 10 bites színhez és változó frissítési gyakorisághoz, a többit pedig [a Hyprland monitor dokumentációja](https://wiki.hypr.land/Configuring/Basics/Monitors/) tartalmazza. Megnézheted a [Hyprmon](https://github.com/erans/hyprmon/) eszközt is, ha TUI-t szeretnél, amely segít több képernyő pozicionálásában.

Az Omarchy sosem szerkeszti a `monitors.lua` fájlt, és a panelen megadott beállítások elsőbbséget élveznek az abban a fájlban ugyanarra a monitorra vonatkozó bármely szabállyal szemben. Ha inkább teljes egészében abban a fájlban állítanád be a monitoraidat, add hozzá az `omarchy_monitor_panel_settings = false` sort, és a panel változtatásai csak addig maradnak érvényben, amíg a Hyprland újra nem töltődik.

### Mozgás a képernyők között

A nyílbillentyűk az elrendezésedben közös éllel érintkező monitorok között működnek. Azok a képernyők, amelyek csak egy sarokban érintkeznek, vagy amelyek között rés van, nem szomszédok, így a `Ctrl + Alt + Tab` kombinációval juthatsz át közöttük.

| Gyorsbillentyű | Monitorok között |
| --- | --- |
| `Super + Arrow` | Átviszi a fókuszt az azon az oldalon lévő monitorra, ha már nincs ablak abban az irányban |
| `Super + Shift + Arrow` | Helyet cserél az azon az oldalon lévő monitoron lévő ablakkal |
| `Super + Alt + Arrow` | Átviszi az ablakot egy csoportba az azon az oldalon lévő monitoron |
| `Super + Shift + Ctrl + Arrow` | Átviszi az ablakot az azon az oldalon lévő monitorra, az általa mutatott munkaterületre |
| `Super + Shift + Alt + Arrow` | Átviszi a munkaterületet az azon az oldalon lévő monitorra, megtartva a számát, ha az szabad |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Átviszi a fókuszt a következő vagy előző monitorra, az elrendezéstől függetlenül |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Az éppen használt monitoron marad |

### Munkaterületek minden monitoron

Minden monitornak megvannak a saját 1-től 10-ig terjedő munkaterületei, így a `Super + 1` mindig az éppen használt monitor első munkaterületét jelenti.

Ennek a résznek a többi része csak akkor kell neked, ha Hyprland [munkaterület-szabályokat](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vagy ablakszabályokat írsz egy adott monitorhoz. A háttérben a Hyprland továbbra is az összes monitoron keresztül számozza a munkaterületeket: a laptop képernyője (vagy az első monitor) kapja az 1–10-et, a következő monitor a 11–20-at, és így tovább, és minden monitor megtartja a saját blokkját minden csatlakoztatáskor. Ezeket a számokat használd a szabályaidban, így például a 12-es munkaterület a második monitorod második munkaterülete. A `~/.local/state/omarchy/monitors/workspaces` fájl sorolja fel, melyik monitor melyik blokkot kapta.

### Apple kijelzők

Ha Apple kijelzőt használsz, a szokásos billentyűzeti fényerő-billentyűk automatikusan működnek is, amikor azon van a fókusz. Ez az `asdcontrol` parancson keresztül történik.

Intel gépeken szokásos Thunderbolt kábellel csatlakozz az Apple kijelzőkhöz. Más, Thunderbolt nélküli gépeken jellemzően [DP + USB-A -> USB-C kábelt](https://www.amazon.com/dp/B0BNX7MS6N) kell használnod, hogy működjön. Ez a kábel az, amely a Studio Display hangszóróit és webkameráját is megbízhatóan működésre bírja.

Ha Apple 6K XDR kijelzőt használsz, fantomképernyőt láthatsz a `hyprctl monitors` listájában. Ezt kikapcsolhatod például egy `hl.monitor({ output = "DP-2", disabled = true })` sorral a `~/.config/hypr/monitors.lua` fájlban.

### Milyen monitort vegyél

Az Omarchy egy 2x-képes, retina osztályú kijelzőn mutatja meg magát a legjobban. Erre van szükséged azokhoz a szép, éles programozó betűtípusokhoz, és erre optimalizálták szinte az összes új, nagy felbontású képernyővel rendelkező prémium laptopot is. Asztali gépen ez egy 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vagy egy 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) monitort jelent.
