# Monitorok

Szinte mindent egy helyen állíthatsz be a képernyőidről: a felső sávban található megjelenítési panelen, amelyet a megjelenítés ikonra kattintva vagy a `Super + Ctrl + D` lenyomásával nyithatsz meg. Itt állíthatod be az egyes monitorok méretezését, fényerejét, felbontását, frissítési gyakoriságát, elforgatását és pozícióját, valamint az egész asztal szövegméretét. Ez a fejezet a panelt, a hozzá tartozó gyorsbillentyűket és azt a konfigurációs fájlt tárgyalja, amely a panel által nem elérhető néhány dologra szolgál.

![A megjelenítési panel szövegméret-csúszkával, 1x-től 4x-ig terjedő méretezési gombokkal és két monitor elrendezésével](images/monitors-display-panel.webp)

### Méretezés

A méretezés határozza meg, mekkora méretben jelenik meg minden. Az Omarchy hagyja, hogy a Hyprland válasszon méretezést az egyes monitorokhoz, így egy alacsonyabb pixelsűrűségű kijelzőt nem kényszerít 2x-re. Ha a választás nem ízlésed szerint való, mondjuk egy 27" vagy 32" 4K kijelzőn, változtasd meg:

- Válassz méretezést a megjelenítési panelen (`Super + Ctrl + D`), vagy
- Lépkedj végig a főbb értékeken (1x, 1.25x, 1.6x, 2x, 3x, 4x) a `Super + /` billentyűkombinációval felfelé és a `Super + Alt + /` billentyűkombinációval lefelé.

Akárhogy is teszed, a változtatás csak arra a monitorra vonatkozik, amelyiken éppen a fókusz van, így a laptop képernyője és egy külső kijelző is saját méretezést kaphat.

A panelen megadott beállításaidat a rendszer fizikai monitoronként menti a `~/.local/state/omarchy/monitors/settings` fájlba, így újraindítás után is megmaradnak, és követik a monitort, bármelyik portra vagy dokkra csatlakoztatod is legközelebb.

#### Amikor egyes alkalmazások túl nagy méretben jelennek meg

A GTK és X11 alkalmazások kivételt jelentenek a monitoronkénti méretezés alól. Ezek minden képernyőn közös méretezést használnak, amelyet egy `GDK_SCALE` nevű környezeti változó állít be, és kezdetben 2x-es kijelzőhöz rajzolódnak ki, amíg nem választasz méretezést a megjelenítési panelen. Így egy 1080p vagy 1440p kijelzőn túl nagy méretben jelenhetnek meg.

A megoldás az, hogy az adott monitorhoz 1x-et választasz a panelen, majd bezárod és újra megnyitod a túl nagy méretű alkalmazásokat, mivel a változtatás csak az utána indított alkalmazásokhoz jut el. (Az összes ablakot egyszerre is bezárhatod a `Ctrl + Alt + Del` billentyűkombinációval!)

Miután választottál méretezést, a `GDK_SCALE` a legkisebb méretezésű monitort követi, így két különböző képernyő esetén ezek az alkalmazások inkább egy kicsit kisebbek lesznek a sűrűbb kijelzőn, mintsem túl nagyok a másikon.

### Szöveg nagyítása vagy kicsinyítése

A monitor méretezése mindennek a méretét megváltoztatja. Ha csak nagyobb vagy kisebb _szöveget_ szeretnél, használd a szövegméret-csúszkát a megjelenítési panelen, vagy a mögötte álló parancsot:

```
omarchy display text size 14
```

Ez 9 és 20 közötti pixelméretet fogad el, és együtt mozgatja az Omarchy felületet, a GTK alkalmazásokat és a terminálodat, így az egész asztal arányos marad. Argumentum nélkül futtatva megnézheted, hol tartasz éppen, a `omarchy display text size reset` paranccsal pedig visszaállhatsz az alapértelmezettre. A Foot az egyetlen lemaradó: nincs módja a konfigurációja újratöltésére, így a futó terminálok megtartják a régi méretüket, amíg nem nyitsz újat.

### Fényerő szabályozása

A monitor fényerejét a fényerő növelésére és csökkentésére szolgáló dedikált funkcióbillentyűkkel szabályozhatod. Tartsd lenyomva a `Shift` billentyűt, miközben megnyomod őket, ha maximális vagy minimális fényerőre szeretnél ugrani. A billentyűk azt a kijelzőt szabályozzák, amelyiken éppen a fókusz van, így a külső monitorokat ugyanúgy állíthatod, mint a laptop képernyőjét, akár a monitor által biztosított kernel háttérvilágításon keresztül, akár DDC/CI-n keresztül (ez a szabvány a monitor kábelén keresztüli vezérlésére).

### Laptopkijelzők kiterjesztése és tükrözése

Amikor külső képernyőt csatlakoztatsz a laptopodhoz, a kijelző automatikusan kiterjesztésre kerül. Ezt tükrözésre változtathatod a megjelenítési panelen található _Extend_ | _Mirror_ lehetőséggel, az Omarchy menü _Trigger > Hardware_ pontjában, vagy a `Super + Ctrl + Alt + Delete` billentyűkombinációval. Ez különösen hasznos, ha az a külső képernyő egy projektor, és szeretnél valamit megmutatni munka közben.

Kiterjesztés esetén a laptop fedelének lecsukása automatikusan kikapcsolja a belső képernyőt, a fedél felnyitása pedig visszakapcsolja azt. Ezt manuálisan is vezérelheted az Omarchy menü _Trigger > Hardware_ pontjában vagy a `Super + Ctrl + Delete` billentyűkombinációval.

Az, hogy a fedél lecsukása mit tesz, az áramellátástól és a képernyőktől függ:

| Helyzet | A fedél lecsukása |
| --- | --- |
| Hálózatra csatlakoztatva, külső képernyő csatlakoztatva | A laptop ébren marad, még akkor is, ha a külső képernyő rövid időre lecsatlakozik |
| Hálózatra csatlakoztatva, külső képernyő nélkül | A laptop zárolódik, de nem alszik el |
| Akkumulátorról üzemel | A laptop a szokásos módon felfüggesztődik |

### Több képernyő elrendezése

A megjelenítési panel ott rajzolja ki a képernyőidet, ahol azok elhelyezkednek: húzz egyet egy másik oldalához, hogy oda helyezd, és az elrendezés az adott monitor többi beállításával együtt mentésre kerül.

Minden olyan dologhoz, amit a panel nem fed le, adj `hl.monitor` bejegyzéseket a `~/.config/hypr/monitors.lua` fájlhoz. A fájl kommentelt példákkal érkezik monitor kikapcsolva tartásához, a panel által nem kínált módokhoz, 10 bites színhez és változó frissítési gyakorisághoz, a többit pedig [a Hyprland monitorokról szóló dokumentációja](https://wiki.hypr.land/Configuring/Basics/Monitors/) tartalmazza. Megnézheted a [Hyprmon](https://github.com/erans/hyprmon/) alkalmazást is, ha szeretnél egy TUI-t, amely segít több képernyő pozicionálásában.

Az Omarchy sosem szerkeszti a `monitors.lua` fájlt, és a panelen megadott beállítások elsőbbséget élveznek az ugyanarra a monitorra vonatkozó bármely szabályával szemben. Ha inkább teljes egészében abban a fájlban állítanád be a monitoraidat, add hozzá az `omarchy_monitor_panel_settings = false` sort, és a panel változtatásai csak addig maradnak érvényben, amíg a Hyprland újra nem töltődik.

### Mozgás a képernyők között

A nyílbillentyűk azokon a monitorokon keresztül működnek, amelyek közös éllel érintkeznek az elrendezésedben. Azok a képernyők, amelyek csak egy sarokban érintkeznek, vagy amelyek között rés van, nem szomszédok, ezért a `Ctrl + Alt + Tab` billentyűkombinációt használd a közöttük való átjutáshoz.

| Gyorsbillentyű | Monitorok között |
| --- | --- |
| `Super + Arrow` | Áthelyezi a fókuszt az azon az oldalon lévő monitorra, amint már nincs több ablak abban az irányban |
| `Super + Shift + Arrow` | Csere az azon az oldalon lévő monitoron található ablakkal |
| `Super + Alt + Arrow` | Áthelyezi az ablakot egy csoportba az azon az oldalon lévő monitoron |
| `Super + Shift + Ctrl + Arrow` | Áthelyezi az ablakot az azon az oldalon lévő monitorra, az általa mutatott munkaterületre |
| `Super + Shift + Alt + Arrow` | Áthelyezi a munkaterületet az azon az oldalon lévő monitorra, megtartva a számát, ha az szabad |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Áthelyezi a fókuszt a következő vagy előző monitorra, az elrendezéstől függetlenül |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Azon a monitoron marad, amelyiken éppen vagy |

### Munkaterületek az egyes monitorokon

Minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak, így a `Super + 1` mindig annak a monitornak az első munkaterületét jelenti, amelyiken éppen vagy.

A továbbiakra csak akkor van szükséged, ha egy adott monitorra vonatkozó Hyprland [munkaterület-szabályokat](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vagy ablakszabályokat írsz. A színfalak mögött a Hyprland továbbra is az összes monitoron keresztül számozza a munkaterületeket: a laptop képernyője (vagy az első monitor) kapja az 1–10-et, a következő monitor a 11–20-at, és így tovább, és minden monitor megtartja a saját blokkját minden alkalommal, amikor csatlakoztatod. Ezeket a számokat használd a szabályaidban, így a 12-es munkaterület a második monitorod második munkaterülete. A `~/.local/state/omarchy/monitors/workspaces` fájl felsorolja, melyik blokk melyik monitorhoz tartozik.

### Apple kijelzők

Ha Apple kijelzőt használsz, a szokásos billentyűzetes fényerőszabályzó billentyűk automatikusan működnek akkor is, amikor éppen azon van a fókusz. Ez a kernel háttérvilágításon keresztül történik, amikor a kijelző biztosít ilyet, egyébként pedig az `asdcontrol` paranccsal.

Intel gépeken rendes Thunderbolt kábellel csatlakozz Apple kijelzőkhöz. Más, Thunderbolt nélküli gépeken általában egy [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) kábelt kell használnod ahhoz, hogy működjön. Ez a kábel biztosítja azt is, hogy egy Studio Display hangszórói és webkamerája megbízhatóan működjenek.

Ha Apple 6K XDR kijelzőt használsz, egy fantomképernyőt láthatsz a `hyprctl monitors` listájában. Ezt kikapcsolhatod például a `~/.config/hypr/monitors.lua` fájlban található `hl.monitor({ output = "DP-2", disabled = true })` kóddal.

### Milyen monitort érdemes venni

Az Omarchy 2x-re képes, retina-osztályú kijelzőn működik a legjobban. Erre van szükséged azokhoz a szép, éles programozó betűtípusokhoz, és erre optimalizálták szinte az összes új, nagy felbontású képernyővel rendelkező prémium laptopot. Asztali gépen ez egy 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vagy egy 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) monitort jelent.
