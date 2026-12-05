# Monitorok

Az Omarchy egy 2x méretezésre képes, retina osztályú kijelzőn a legjobb. Ilyen kell ahhoz, hogy megkapd azokat a szép, éles programozóbetűtípusokat. Szinte minden új, nagy felbontású képernyővel szerelt prémium laptop erre van optimalizálva. Ilyet akarsz használni egy 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vagy 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) kijelzőhöz.

Az Omarchy hagyja, hogy a Hyprland válasszon méretezést minden monitorhoz, így egy alacsonyabb pixelsűrűségű kijelzőt nem kényszerít 2x méretezésre. Ha a választás nem ízlésed szerint való, mondjuk egy 27" vagy 32" 4K kijelzőn, válassz tört méretezést a felső sávban lévő kijelzőpanelen (`Super + Ctrl + D`), vagy állítsd be az alapértelmezést minden monitorra a `~/.config/hypr/monitors.lua` megnyitásával, és válts az ahhoz a kombinációhoz ajánlott értékre:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

A GTK és X11 alkalmazások kivételek: kezdetben 2x kijelzőre rajzolva indulnak, amíg nem választasz méretezést a kijelzőpanelen. Ha 1080p vagy 1440p kijelzőt használsz, és túl nagyra nőnek, válaszd az 1x értéket a panelen, vagy állítsd be magad:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

A `GDK_SCALE` módosításai a módosítás után indított alkalmazásokra vonatkoznak (és a GTK csak egész számokat vesz figyelembe, ezért tartsd a monitor méretezéséhez legközelebbi egész értéken). Úgyhogy a módosítás után mindenképpen lépj ki azokból az ablakokból, amelyek túlméretesek (vagy zárd be az összes ablakot a `Ctrl + Alt + Del` billentyűkombinációval!).

Gyorsan végig is lépkedhetsz a fő monitor-méretezési arányokon (1x, 1.25x, 1.6x, 2x, 3x, 4x) a `Super + /` billentyűkombinációval felfelé és a `Super + Alt + /` billentyűkombinációval lefelé, vagy kiválaszthatsz egyet a felső sávban lévő kijelzőpanelről. Ezek csak azt a monitort módosítják, amelyiken a fókusz van, így a laptop képernyőjének és egy külső kijelzőnek külön-külön méretezése lehet. A panel beállítja az egyes monitorok fényerejét, felbontását, képfrissítési gyakoriságát és elforgatását is, és tartalmazza az alább leírt szövegméret-csúszkát is. A választásaid az adott fizikai monitorhoz a `~/.local/state/omarchy/monitors/settings` fájlba mentődnek, így újraindítás után is megmaradnak, és követik a monitort, bármelyik portba vagy dokkolóba csatlakoztatod is legközelebb. Ezek elsőbbséget élveznek ugyanannak a monitornak a `~/.config/hypr/monitors.lua` fájlban lévő bármely szabályával szemben, amelyet az Omarchy soha nem szerkeszt. Ha inkább teljes egészében abban a fájlban állítanád be a monitoraidat, add hozzá az `omarchy_monitor_panel_settings = false` sort, és a panel módosításai csak addig maradnak érvényben, amíg a Hyprland újra nem töltődik. Mivel a `GDK_SCALE` egyetlen érték az összes képernyőre, a kiválasztott méretezés a legalacsonyabb méretezésű monitor alapján állítja be, így az X11 alkalmazások a sűrűbb képernyőn egy kicsit kicsik lesznek, a másikon pedig nem lesznek túlméretesek.

### Szöveg nagyítása vagy kicsinyítése

A monitor méretezése mindennek a méretét megváltoztatja. Ha csak nagyobb vagy kisebb _szöveget_ szeretnél, arra egyetlen beállítás szolgál:

```
omarchy display text size 14
```

Ez 9 és 20 közötti pixelméretet fogad, és együtt mozgatja az Omarchy felületét, a GTK alkalmazásokat és a terminálodat, így az egész asztal arányos marad. Futtasd argumentum nélkül, hogy lásd, hol tartasz, a `omarchy display text size reset` paranccsal pedig visszatérhetsz az alapértelmezéshez. A Foot az egyetlen lemaradó: nincs módja a konfigurációja újratöltésére, így a futó terminálok megtartják a régi méretüket, amíg nem nyitsz újat.

### Laptopkijelzők kiterjesztése és tükrözése

Amikor külső képernyőt csatlakoztatsz a laptopodhoz, a kijelző automatikusan kiterjesztődik. Ezt azonban tükrözésre is átállíthatod a felső sávban lévő kijelzőpanelen az _Extend_ | _Mirror_ lehetőséggel, az Omarchy menüben a _Trigger > Hardware_ alatt, vagy a `Super + Ctrl + Alt + Delete` billentyűkombinációval. Ez különösen akkor hasznos, ha az a külső képernyő egy projektor, és munka közben szeretnél valamit megmutatni.

Kiterjesztéskor a laptop fedelének lecsukása automatikusan kikapcsolja a belső képernyőt. A fedél felnyitása visszakapcsolja. Ezt kézzel is vezérelheted az Omarchy menü _Trigger > Hardware_ pontjában, vagy a `Super + Ctrl + Delete` billentyűkombinációval.

Amíg a laptop hálózatra van csatlakoztatva, a fedél lecsukása soha nem altatja el, így a dokkolt laptop ébren marad akkor is, ha a külső képernyő rövid időre lecsatlakozik. Ha nincs külső képernyő csatlakoztatva, a fedél lecsukása hálózati tápellátás mellett csak zárolja a gépet. Akkumulátorról a fedél lecsukása a szokásos módon felfüggeszti a rendszert.

### Több képernyő elrendezése

A Hyprland remekül működik több képernyővel. A felső sávban lévő kijelzőpanel ott rajzolja ki őket, ahol éppen vannak: húzz egyet egy másik oldalához, hogy oda kerüljön, és az elrendezés minden monitor többi beállításával együtt mentődik. Mindenről, amit a panel nem fed le, olvass bővebben arról, hogyan rendezd el őket [a Hyprland monitorokról szóló dokumentációjában](https://wiki.hypr.land/Configuring/Basics/Monitors/). Az Omarchyban ezek a `~/.config/hypr/monitors.lua` fájlba kerülnek `hl.monitor` bejegyzésekként — a fájl kommentált példákkal érkezik egy monitor kikapcsolva tartásához, a panel által nem kínált módokhoz, 10 bites színhez és változó képfrissítési gyakorisághoz.

Minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak, így a `Super + 1` mindig annak a monitornak az első munkaterületét jelenti, amelyiken éppen vagy. A háttérben a Hyprland továbbra is az összes monitoron átívelően számozza a munkaterületeket: a laptop képernyője (vagy az első monitor) kapja az 1–10 tartományt, a következő monitor a 11–20 tartományt, és így tovább, és minden monitor minden csatlakoztatáskor megtartja a saját blokkját. Ezeket a számokat használd, ha [munkaterület-szabályokat](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vagy ablaksabályokat írsz egy adott monitorhoz, így a 12-es munkaterület a második monitorod második munkaterülete. A `~/.local/state/omarchy/monitors/workspaces` felsorolja, melyik blokk melyik monitorhoz tartozik.

A nyílbillentyűk olyan monitorok között működnek, amelyek közös éllel érintkeznek az elrendezésedben. Azok a képernyők, amelyek csak egy sarokban érintkeznek, vagy amelyek között rés van, nem szomszédok, ezért a `Ctrl + Alt + Tab` billentyűkombinációval juthatsz át közöttük.

| Gyorsbillentyű | Monitorok között |
| --- | --- |
| `Super + Arrow` | A fókuszt az azon az oldalon lévő monitorra viszi, amint abban az irányban már nincs több ablak |
| `Super + Shift + Arrow` | Helyet cserél az azon az oldalon lévő monitoron lévő ablakkal |
| `Super + Alt + Arrow` | Az ablakot egy csoportba helyezi át az azon az oldalon lévő monitoron |
| `Super + Shift + Ctrl + Arrow` | Az ablakot az azon az oldalon lévő monitorra helyezi, az általa éppen mutatott munkaterületre |
| `Super + Shift + Alt + Arrow` | A munkaterületet az azon az oldalon lévő monitorra helyezi, és megtartja a számát, ha az szabad |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | A fókuszt a következő vagy előző monitorra viszi, az elrendezéstől függetlenül |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Azon a monitoron maradnak, amelyiken éppen vagy |

Megnézheted a [Hyprmon](https://github.com/erans/hyprmon/) eszközt is, ha szeretnél egy TUI-t, amely segít több képernyő pozicionálásában.

### Fényerő szabályozása

A monitor fényerejét a fényerő növelésére és csökkentésére szolgáló dedikált funkcióbillentyűk szabályozzák. Ha ezek megnyomása közben lenyomva tartod a Shift billentyűt, maximális vagy minimális fényerőre ugrasz. A billentyűk azt a kijelzőt vezérlik, amelyiken a fókusz van, így a DDC/CI protokollt beszélő külső monitorok ugyanúgy állíthatók, mint a laptop képernyője.

### Apple kijelzők

Ha Apple kijelzőt használsz, a szokásos billentyűzetes fényerőbillentyűk automatikusan működni fognak akkor is, ha az Apple kijelzőn van a fókusz. Ez az `asdcontrol` paranccsal történik.

Megjegyzés: ha Apple 6K XDR kijelzőt használsz, fantomképernyőt láthatsz a `hyprctl monitors` listájában. Ezt a `~/.config/hypr/monitors.lua` fájlban valami ilyesmivel kapcsolhatod ki: `hl.monitor({ output = "DP-2", disabled = true })`.

Intel gépeken szokásos Thunderbolt kábellel érdemes Apple kijelzőkhöz csatlakoznod. Thunderbolt nélküli más gépeken általában [DP + USB-A -> USB-C kábelt](https://www.amazon.com/dp/B0BNX7MS6N) kell használnod, hogy működjön.
