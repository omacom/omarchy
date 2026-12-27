# Monitorok

A képernyőiddel kapcsolatos szinte minden beállítás egy helyen található: a felső sávban lévő megjelenítési panelen, amelyet a megjelenítés ikonra kattintva vagy a `Super + Ctrl + D` megnyomásával nyithatsz meg. Itt állíthatod be az egyes monitorok méretezését, fényerejét, felbontását, frissítési gyakoriságát, elforgatását és helyzetét, valamint az egész asztal szövegméretét. Ez a fejezet a panelt, a hozzá tartozó gyorsbillentyűket és azt a konfigurációs fájlt tárgyalja, amely a panel által el nem ért néhány dologhoz szükséges.

![A megjelenítési panel szövegméret-csúszkával, 1x-től 4x-ig terjedő méretezési gombokkal és két monitor elrendezésével](images/monitors-display-panel.webp)

### Méretezés

A méretezés határozza meg, hogy minden milyen nagyra legyen rajzolva. Az Omarchy hagyja, hogy a Hyprland válasszon méretezést az egyes monitorokhoz, így egy alacsonyabb pixelsűrűségű kijelzőt nem kényszerít 2x-re. Ha a választás nem felel meg az ízlésednek, mondjuk egy 27" vagy 32" 4K kijelzőn, változtasd meg:

- Válassz méretezést a megjelenítési panelen (`Super + Ctrl + D`), vagy
- Lépkedj végig a főbb értékeken (1x, 1.25x, 1.5x, 2x, 3x, 4x) a `Super + /` kombinációval felfelé, a `Super + Alt + /` kombinációval pedig lefelé.

Akárhogy is teszed, a változás csak arra a monitorra vonatkozik, amelyiken éppen a fókusz van, így a laptop képernyője és egy külső kijelző is saját méretezést kaphat.

A panelen hozott döntéseidet a rendszer fizikai monitoronként menti a `~/.local/state/omarchy/monitors/settings` fájlba, így azok újraindítás után is megmaradnak, és követik a monitort, bármelyik portra vagy dokkra csatlakoztatod is legközelebb.

#### Amikor egyes alkalmazások túlméretezettnek tűnnek

A GTK- és X11-alkalmazások kivételt képeznek a monitoronkénti méretezés alól. Ezek minden képernyőre közös méretezést használnak, amelyet egy `GDK_SCALE` nevű környezeti változó állít be, és amíg nem választasz méretezést a megjelenítési panelen, addig alapból 2x kijelzőre rajzolva indulnak el. Így egy 1080p vagy 1440p kijelzőn túlméretezettnek tűnhetnek.

A megoldás az, hogy az adott monitorhoz 1x-et választasz a panelen, majd kilépsz a túlméretezett alkalmazásokból, és újra megnyitod őket, mivel a változás csak az azután indított alkalmazásokat éri el. (Az összes ablakot egyszerre is bezárhatod a `Ctrl + Alt + Del` kombinációval!)

Miután választottál méretezést, a `GDK_SCALE` a legalacsonyabb méretezésű monitort követi, így két különböző képernyő esetén ezek az alkalmazások inkább egy kicsit kicsinek tűnnek a sűrűbb kijelzőn, mintsem túlméretezettnek a másikon.

### Szöveg nagyítása vagy kicsinyítése

A monitor méretezése mindennek a méretét megváltoztatja. Ha csak nagyobb vagy kisebb _szöveget_ szeretnél, használd a megjelenítési panel szövegméret-csúszkáját, vagy a mögötte álló parancsot:

```
omarchy display text size 14
```

Ez 9 és 20 közötti pixelméretet fogad el, és együtt mozgatja az Omarchy felületét, a GTK-alkalmazásokat és a terminálodat, így az egész asztal arányos marad. Futtasd argumentum nélkül, hogy lásd, éppen hol tartasz, a `omarchy display text size reset` paranccsal pedig visszatérhetsz az alapértelmezetthez. A Foot az egyetlen lemaradó: nincs módja a konfigurációja újratöltésére, így a futó terminálok megtartják a régi méretüket, amíg nem nyitsz újat.

### Fényerő szabályozása

A monitor fényerejét a fényerő növelésére és csökkentésére szolgáló dedikált funkcióbillentyűkkel szabályozhatod. Tartsd lenyomva a `Shift` billentyűt, miközben megnyomod őket, hogy maximális vagy minimális fényerőre ugorj. A billentyűk azt a kijelzőt szabályozzák, amelyiken a fókusz van, így a külső monitorokat ugyanúgy állíthatod, mint a laptop képernyőjét, akár a monitor által elérhetővé tett kernel-háttérvilágításon keresztül, akár DDC/CI-n keresztül (ez a monitor kábelén keresztüli vezérlésének szabványa).

### Laptopkijelzők kiterjesztése és tükrözése

Amikor külső képernyőt csatlakoztatsz a laptopodhoz, a kijelző automatikusan kiterjesztésre kerül. Ezt tükrözésre változtathatod a megjelenítési panel _Kiterjesztés_ | _Tükrözés_ opciójával, az Omarchy menü _Trigger > Hardware_ pontjában, vagy a `Super + Ctrl + Alt + Delete` kombinációval. Ez különösen hasznos, ha az a külső képernyő egy projektor, és munka közben szeretnél valamit megmutatni.

Kiterjesztéskor a laptop fedelének lecsukása automatikusan kikapcsolja a belső képernyőt, a fedél felnyitása pedig visszakapcsolja azt. Ezt manuálisan is vezérelheted az Omarchy menü _Trigger > Hardware_ pontjában vagy a `Super + Ctrl + Delete` kombinációval.

Az, hogy a fedél lecsukása mit tesz, az áramellátástól és a képernyőktől függ:

| Helyzet | A fedél lecsukása |
| --- | --- |
| Hálózatra csatlakoztatva, külső képernyő csatlakoztatva | A laptop ébren marad, még akkor is, ha a külső képernyő rövid időre lecsatlakozik |
| Hálózatra csatlakoztatva, külső képernyő nélkül | A laptop zárol, de nem alszik el |
| Akkumulátorról | A laptop a szokásos módon felfüggesztésre kerül |

### Több képernyő elrendezése

A megjelenítési panel ott rajzolja meg a képernyőidet, ahol azok elhelyezkednek: húzz egyet egy másik oldalához, hogy oda helyezd, és az elrendezés az egyes monitorok többi beállításával együtt mentésre kerül.

Minden olyan dologhoz, amit a panel nem fed le, adj hozzá `hl.monitor` bejegyzéseket a `~/.config/hypr/monitors.lua` fájlhoz. A fájl kommentelt példákkal érkezik monitor kikapcsolva tartásához, a panel által nem kínált módokhoz, 10 bites színhez és változó frissítési gyakorisághoz, a többit pedig [a Hyprland monitor-dokumentációja](https://wiki.hypr.land/Configuring/Basics/Monitors/) tartalmazza. Érdemes megnézned a [Hyprmon](https://github.com/erans/hyprmon/) alkalmazást is, ha szeretnél egy TUI-t, amely segít több képernyő pozicionálásában.

Az Omarchy soha nem szerkeszti a `monitors.lua` fájlt, és a panelen hozott döntések elsőbbséget élveznek az abban szereplő, ugyanarra a monitorra vonatkozó bármely szabállyal szemben. Ha inkább teljes egészében abban a fájlban állítanád be a monitoraidat, add hozzá az `omarchy_monitor_panel_settings = false` sort, és a panel módosításai csak addig maradnak érvényben, amíg a Hyprland újra nem töltődik.

### Mozgás a képernyők között

A nyílbillentyűk azokon a monitorokon keresztül működnek, amelyek közös éllel rendelkeznek az elrendezésedben. Azok a képernyők, amelyek csak egy sarokban érintkeznek, vagy amelyek között rés van, nem szomszédok, ezért a `Ctrl + Alt + Tab` kombinációval juthatsz át közöttük.

| Gyorsbillentyű | Képernyők között |
| --- | --- |
| `Super + Arrow` | A fókuszt arra az oldalon lévő monitorra helyezi, amint abban az irányban már nincs több ablak |
| `Super + Shift + Arrow` | Ablakot cserél az azon az oldalon lévő monitoron lévő ablakkal |
| `Super + Alt + Arrow` | Az ablakot az azon az oldalon lévő monitoron lévő csoportba helyezi |
| `Super + Shift + Ctrl + Arrow` | Az ablakot az azon az oldalon lévő monitorra helyezi, az általa mutatott munkaterületre |
| `Super + Shift + Alt + Arrow` | A munkaterületet az azon az oldalon lévő monitorra helyezi, megtartva a számát, ha az szabad |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | A fókuszt a következő vagy előző monitorra helyezi, bármilyen is az elrendezés |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Azon a monitoron maradsz, amelyiken vagy |

### Munkaterületek az egyes monitorokon

Minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak, így a `Super + 1` mindig annak a monitornak az első munkaterületét jelenti, amelyiken éppen vagy.

A továbbiakra csak akkor van szükséged, ha Hyprland [munkaterület-szabályokat](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vagy ablakszabályokat írsz egy adott monitorhoz. A háttérben a Hyprland továbbra is az összes monitoron keresztül számozza a munkaterületeket: a laptop képernyője (vagy az első monitor) kapja az 1–10 tartományt, a következő monitor a 11–20 tartományt, és így tovább, és minden monitor megtartja a saját blokkját minden alkalommal, amikor csatlakoztatod. Ezeket a számokat használd a szabályaidban, így a 12-es munkaterület a második monitorod második munkaterülete. A `~/.local/state/omarchy/monitors/workspaces` fájl sorolja fel, hogy melyik monitor melyik blokkot kapta.

### Apple kijelzők

Ha Apple kijelzőt használsz, a szokásos billentyűzetes fényerőbillentyűk automatikusan működnek akkor is, amikor azon van a fókusz. Ez a kernel-háttérvilágításon keresztül történik, amikor a kijelző elérhetővé tesz egyet, egyébként pedig az `asdcontrol` paranccsal.

Intel gépeken rendes Thunderbolt kábellel csatlakozz az Apple kijelzőkhöz. Thunderbolt nélküli más gépeken általában egy [DP + USB-A -> USB-C kábelt](https://www.amazon.com/dp/B0BNX7MS6N) kell használnod, hogy működjön. Ez a kábel biztosítja azt is, hogy egy Studio Display hangszórói és webkamerája megbízhatóan működjenek.

Ha Apple 6K XDR kijelzőt használsz, fantomképernyőt láthatsz a `hyprctl monitors` listádban. Ezt valami ilyesmivel kapcsolhatod ki a `~/.config/hypr/monitors.lua` fájlban: `hl.monitor({ output = "DP-2", disabled = true })`.

### Milyen monitort érdemes venni

Az Omarchy akkor a legjobb, ha 2x-re képes, retina osztályú kijelzőn használod. Erre van szükséged ahhoz, hogy megkapd azokat a szép, éles programozóbetűtípusokat, és erre optimalizálták szinte az összes új, nagy felbontású képernyővel rendelkező prémium laptopot is. Asztali gépen ez egy 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vagy egy 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) monitort jelent.
