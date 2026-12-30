# Monitorok

Szinte minden, ami a képernyőiddel kapcsolatos, egy helyen állítható be: a felső sávban található kijelzőpanelen, amelyet a kijelző ikonra kattintva vagy a `Super + Ctrl + D` megnyomásával nyithatsz meg. Itt állíthatod be minden monitor méretezését, fényerejét, felbontását, frissítési gyakoriságát, forgatását és pozícióját, valamint az egész asztal szövegméretét. Ez a fejezet a panelt, a hozzá tartozó gyorsbillentyűket és azt a konfigurációs fájlt tárgyalja, amely néhány, a panellel el nem érhető dologhoz kell.

![A kijelzőpanel szövegméret-csúszkával, 1x-től 4x-ig terjedő méretezési gombokkal és két monitor elrendezésével](images/monitors-display-panel.webp)

### Méretezés

A méretezés határozza meg, hogy minden milyen nagyra rajzolódjon. Az Omarchy hagyja, hogy a Hyprland minden monitorhoz maga válasszon méretezést, így egy alacsonyabb pixelsűrűségű kijelzőt nem kényszerít 2x-re. Ha a választás nem ízlésed szerint való, mondjuk egy 27"-os vagy 32"-os 4K kijelzőn, változtasd meg:

- Válassz méretezést a kijelzőpanelen (`Super + Ctrl + D`), vagy
- Lépkedj végig a főbb értékeken (1x, 1.25x, 1.5x, 2x, 3x, 4x) a `Super + /` billentyűkombinációval felfelé és a `Super + Alt + /` billentyűkombinációval lefelé.

Akárhogy is teszed, a változás csak arra a monitorra vonatkozik, amelyen a fókusz van, így a laptop képernyője és egy külső kijelző is saját méretezést kaphat.

A panelen hozott döntéseid fizikai monitoronként a `~/.local/state/omarchy/monitors/settings` fájlban mentődnek, így újraindítás után is megmaradnak, és követik a monitort, bármelyik portra vagy dokkolóra csatlakoztatod is legközelebb.

#### Amikor egyes alkalmazások túl nagynak tűnnek

A GTK és X11 alkalmazások minden képernyőn egyetlen közös méretezést használnak. Az Omarchy a `GDK_SCALE` értékét a legalacsonyabb méretezésű csatlakoztatott monitor alapján állítja be, egész számra kerekítve, még mielőtt megnyitnád a kijelzőpanelt. Két különböző képernyőn ezek az alkalmazások a sűrűbb pixelsűrűségűn egy kicsit kicsinek tűnhetnek.

Ha az automatikus méretezés nem megfelelő a kijelződnek, válassz méretezést a panelen, és indítsd újra a rosszul kinéző alkalmazásokat. Ha az indítóból megnyitott alkalmazások továbbra is a korábbi méretezést használják, jelentkezz ki, majd vissza. A `GDK_SCALE` értékét a `~/.config/hypr/monitors.lua` fájlban egy olyan sorral is beállíthatod, mint a `hl.env("GDK_SCALE", "1")`. A csatlakoztatott monitorra a panelen elmentett méretezés elsőbbséget élvez.

### Szöveg nagyítása vagy kicsinyítése

A monitor méretezése mindennek a méretét megváltoztatja. Ha csak nagyobb vagy kisebb _szöveget_ szeretnél, használd a kijelzőpanel szövegméret-csúszkáját, vagy a mögötte álló parancsot:

```
omarchy display text size 14
```

Ez 9 és 20 közötti pixelméretet fogad el, és együtt mozgatja az Omarchy felületet, a GTK alkalmazásokat és a terminálodat, így az egész asztal arányos marad. Argumentum nélkül futtatva megnézheted, hol tartasz éppen, a `omarchy display text size reset` paranccsal pedig visszatérhetsz az alapértelmezetthez. A Foot az egyetlen lemaradó: nincs módja a konfigurációja újratöltésére, így a futó terminálok megtartják a régi méretüket, amíg nem nyitsz újat.

### Fényerő szabályozása

A monitor fényerejét a fényerő növelésére és csökkentésére szolgáló dedikált funkcióbillentyűk szabályozzák. Tartsd lenyomva a `Shift` billentyűt, miközben megnyomod őket, hogy maximális vagy minimális fényerőre ugorj. A billentyűk azt a kijelzőt szabályozzák, amelyen a fókusz van, így a külső monitorok ugyanúgy állíthatók, mint a laptop képernyője, akár a monitor által elérhetővé tett kerneles háttérvilágításon keresztül, akár DDC/CI-n keresztül (ez a szabvány a monitor kábelén keresztüli vezérlésére).

### Laptopkijelzők kiterjesztése és tükrözése

Amikor külső képernyőt csatlakoztatsz a laptopodhoz, a kijelző automatikusan kiterjesztésre kerül. Ezt a kijelzőpanelen az _Extend_ | _Mirror_ lehetőséggel, az Omarchy menüben a _Trigger > Hardware_ lehetőséggel, vagy a `Super + Ctrl + Alt + Delete` billentyűkombinációval tükrözésre változtathatod. Ez különösen hasznos, ha az a külső képernyő egy projektor, és szeretnél valamit mutatni, miközben dolgozol.

Amikor kiterjesztést használsz, a laptop fedelének lecsukása automatikusan kikapcsolja a belső képernyőt, a fedél felnyitása pedig visszakapcsolja. Ezt manuálisan is vezérelheted az Omarchy menü _Trigger > Hardware_ lehetőségével vagy a `Super + Ctrl + Delete` billentyűkombinációval.

Mi történik a fedél lecsukásakor, az az áramellátástól és a képernyőktől függ:

| Helyzet | A fedél lecsukása |
| --- | --- |
| Hálózatra csatlakoztatva, külső képernyő csatlakoztatva | A laptop ébren marad, még akkor is, ha a külső képernyő rövid időre lecsatlakozik |
| Hálózatra csatlakoztatva, nincs külső képernyő | A laptop zárol, de nem alszik el |
| Akkumulátoron | A laptop a szokásos módon felfüggesztődik |

### Több képernyő elrendezése

A kijelzőpanel ott rajzolja ki a képernyőidet, ahol vannak: húzz egyet egy másik oldalához, hogy oda mozgasd, és az elrendezés minden monitor többi beállításával együtt mentődik.

Minden olyan dologhoz, amit a panel nem fed le, adj hozzá `hl.monitor` bejegyzéseket a `~/.config/hypr/monitors.lua` fájlhoz. A fájl kommentelt példákkal érkezik a monitor kikapcsolva tartásához, a panel által nem kínált módokhoz, a 10 bites színhez és a változó frissítési gyakorisághoz, a többit pedig [a Hyprland monitorokról szóló dokumentációjában](https://wiki.hypr.land/Configuring/Basics/Monitors/) találod. Érdemes megnézned a [Hyprmon](https://github.com/erans/hyprmon/) alkalmazást is, ha szeretnél egy TUI-t, amely segít több képernyő elhelyezésében.

Az Omarchy soha nem szerkeszti a `monitors.lua` fájlt, és a panelen hozott döntések elsőbbséget élveznek ugyanannak a monitornak az abban szereplő bármely szabályával szemben. Ha inkább teljes egészében abban a fájlban állítanád be a monitoraidat, add hozzá az `omarchy_monitor_panel_settings = false` sort, és a panel módosításai csak addig maradnak érvényben, amíg a Hyprland újra nem tölt.

### Mozgás a képernyők között

A nyílbillentyűk az elrendezésedben közös éllel érintkező monitorok között működnek. Azok a képernyők, amelyek csak egy sarokban érintkeznek, vagy amelyek között rés van, nem szomszédok, ezért a `Ctrl + Alt + Tab` billentyűkombinációt használd a köztük való váltáshoz.

| Gyorsbillentyű | Monitorok között |
| --- | --- |
| `Super + Arrow` | Arra az oldali monitorra mozgatja a fókuszt, ha abban az irányban már nincs több ablak |
| `Super + Shift + Arrow` | Ablakot cserél az adott oldali monitoron lévő ablakkal |
| `Super + Alt + Arrow` | Az ablakot az adott oldali monitoron lévő csoportba mozgatja |
| `Super + Shift + Ctrl + Arrow` | Az ablakot az adott oldali monitorra mozgatja, az éppen mutatott munkaterületre |
| `Super + Shift + Alt + Arrow` | A munkaterületet az adott oldali monitorra mozgatja, megtartva a számát, ha az szabad |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | A fókuszt a következő vagy előző monitorra mozgatja, az elrendezéstől függetlenül |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Az aktuális monitoron maradnak |

### Munkaterületek monitoronként

Minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak, így a `Super + 1` mindig az aktuális monitor első munkaterületét jelenti.

A továbbiakra csak akkor van szükséged, ha Hyprland [munkaterület-szabályokat](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vagy ablaksabályokat írsz egy adott monitorhoz. A háttérben a Hyprland továbbra is minden monitoron átívelően számozza a munkaterületeket: a laptop képernyője (vagy az első monitor) kapja az 1–10-et, a következő monitor a 11–20-at, és így tovább, és minden monitor megtartja a saját blokkját minden csatlakoztatáskor. Ezeket a számokat használd a szabályaidban, így a 12-es munkaterület a második monitorod második munkaterülete. A `~/.local/state/omarchy/monitors/workspaces` fájl felsorolja, melyik monitor melyik blokkot kapta.

### Apple kijelzők

Ha Apple kijelzőt használsz, a szokásos billentyűzetes fényerőbillentyűk automatikusan működnek akkor is, amikor azon van a fókusz. Ez a kerneles háttérvilágításon keresztül történik, ha a kijelző elérhetővé tesz egyet, egyébként pedig az `asdcontrol` paranccsal.

Intel gépeken rendes Thunderbolt kábellel csatlakozz az Apple kijelzőkhöz. Thunderbolt nélküli más gépeken általában [DP + USB-A -> USB-C kábelt](https://www.amazon.com/dp/B0BNX7MS6N) kell használnod, hogy működjön. Ez a kábel az, amitől egy Studio Display hangszórói és webkamerája is megbízhatóan működik.

Ha Apple 6K XDR kijelzőt használsz, fantomképernyőt láthatsz a `hyprctl monitors` listájában. Ezt a `~/.config/hypr/monitors.lua` fájlban egy ehhez hasonló sorral kapcsolhatod ki: `hl.monitor({ output = "DP-2", disabled = true })`.

### Milyen monitort érdemes venni

Az Omarchy egy 2x-es méretezésre képes, retinaosztályú kijelzőn a legjobb. Erre van szükséged azokhoz a szép, éles programozóbetűtípusokhoz, és erre optimalizálták szinte az összes új, nagy felbontású képernyővel rendelkező prémium laptopot. Asztali gépen ez egy 27"-os 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vagy egy 32"-os 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) monitort jelent.
