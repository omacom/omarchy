# Ablakok és munkaterületek

Az Omarchy egy csempéző asztali környezet: az ablakok úgy rendeződnek el, hogy kitöltsék a képernyőt, ahelyett hogy átfednék egymást, és te a billentyűzetről mozogsz közöttük, valamint a munkaterületek (virtuális asztalok) között. Az Omarchyban minden billentyűzettel történik. _MINDEN!_

Amikor a rendszer először elindul, egy üres munkaterületet kapsz a felső sávval és a dockkal, és rákattinthatsz egy alkalmazásra a dockban vagy az Omarchy logóra a felső sávban. De a gyors megoldás az, ha megnyomod a `Super + Space` billentyűkombinációt az Omarchy menü megjelenítéséhez, és innen szinte mindent meg tudsz csinálni.

![Egy üres munkaterület a felső sávval felül és a rögzített alkalmazások dockjával alul](images/navigation-dock.webp)

Az Omarchy menü azonban nem is arra való, hogy az esetek többségében ez legyen a rendszer kezelésének fő módja. Lehetsz ennél gyorsabb is! Az összes legfontosabb alkalmazás közvetlenül egyedi gyorsbillentyűkhöz van kötve. A terminált a `Super + Return`, a böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld ki egymás után, és látni fogod a Hyprland csempézésének varázsát működés közben:

![Egy böngésző és egy terminál egymás mellett csempézve](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymás fölé rakd őket:

![A böngésző a terminál fölé rakva](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűkombinációt, hogy visszaálljanak egymás mellé. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt a böngészőben az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity Monitor elindításához. Ez lebegő ablakként jelenik meg, egy címsorral, amelynél fogva húzhatod, valamint gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. Minden lebegő ablak kap ilyet, bárhol is legyen. A csempézés gombjával vagy a `Super + T` billentyűkombinációval csempézheted (és ha újra megnyomod, ismét lebegő lesz, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

![Négy csempézett ablak: böngésző, terminál, activity monitor és fájlkezelő](images/navigation-fourway-tiling.webp)

### Mozgás a felületen

Ezeket a gyorsbillentyűket fogod egész nap használni. A teljes lista a [billentyűparancsok](10-hotkeys.md) oldalon található, és a `Super + K` megjeleníti a képernyőn.

| Billentyűkombináció | Funkció |
| --- | --- |
| `Super + Arrow` | A fókusz áthelyezése az abban az irányban lévő ablakra. A kurzor annak közepére mozog, és a képernyő szélén a fókusz átmegy az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Az ablak felcserélése az abban az irányban lévővel |
| `Super + 2` | Ugrás a második munkaterületre |
| `Super + Shift + 2` | A fókuszban lévő ablak áthelyezése a második munkaterületre (a `Super + Shift + 1` visszahozza) |
| `Super + Shift + Alt + 2` | A fókuszban lévő ablak áthelyezése a második munkaterületre anélkül, hogy átváltanál rá |
| `Super + W` or `Super + Q` | Az ablak bezárása |
| `Ctrl + Alt + Delete` | Minden ablak bezárása |
| `Super + F` | Teljes képernyő |
| `Super + Alt + F` | Teljes szélesség, a felső sáv megtartásával |
| `Super + Ctrl + F` | Teljes képernyő az ablakon belül (jó a YouTube-hoz!) |

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, átrendezheted, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

### Egynél több monitor

Egynél több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak, és minden monitor felső sávja a saját munkaterületeit mutatja, valamint azt, amelyiket éppen megjeleníti.

- A `Super + 2` az aktuális monitor második munkaterületére visz.
- A `Super + Tab` végigléptet az aktuális monitor munkaterületein.
- A `Super + Shift + Ctrl + Arrows` áthelyezi az aktuális ablakot az abban az irányban lévő monitorra, annak éppen megjelenített munkaterületére.
- A `Super + Shift + Alt + Arrows` áthelyezi az aktuális munkaterületet az abban az irányban lévő monitorra, ahol ugyanazt a számot veszi fel, ha az szabad.

A monitor megtartja a munkaterületeit, amikor kihúzod: azok egy másik képernyő munkaterületeihez csatlakoznak, az ott már meglévők után számozva, és visszatérnek a régi számaik alá, amikor a monitor visszatér.

### Dwindle és görgető elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Az egy munkaterületen megnyitott összes ablakot mindig láthatóan tartja, még akkor is, ha ehhez össze kell zsugorítania őket.

![A dwindle elrendezés három ablakkal, amelyek egy munkaterületen osztoznak](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgető elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, túl a kijelző látható szélén. Vagy lebegővé is teheted, ahol az ablakok szabadon átfedik egymást, és te helyezed el őket.

![A görgető elrendezés két teljes magasságú ablakkal és egy értesítéssel, amely szerint a munkaterület elrendezése görgetőre van állítva](images/navigation-scrolling-layout.webp)

A `Super + L` megnyomása egyetlen munkaterületet lebegővé alakít, újbóli megnyomása görgetővé teszi, harmadik megnyomása pedig visszaállítja dwindle-re. A `Super + Alt + L` a másik irányban halad végig rajtuk.

A felső sáv az aktuális munkaterületet az elrendezésével jelöli: négyzet a dwindle, háromszög a lebegő és kör a görgető esetén. Erre a jelre kattintva szintén váltogatod az elrendezést, akárcsak a kijelző gombbal azokon a laptopokon, amelyeken van ilyen.

A választás munkaterületenként érvényes, és megmarad. Így az 1-es munkaterületet dwindle-en tarthatod böngészéshez, a 2-es munkaterületet görgetőn kódoláshoz, és újraindítás után is így térnek vissza.

Az az ablak, amely egyébként is lebeg (amelyet a `Super + T` billentyűkombinációval pattintottál ki, vagy egy olyan alkalmazás, amely mindig lebegve nyílik meg), lebegő marad, amikor a munkaterület visszatér a csempézéshez.

### Az alapértelmezett elrendezés

Az új munkaterületek, és azok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. A _Megjelenés > Munkaterület elrendezése_ alatt választhatod ki: Csempézés, Lebegő vagy Görgetés. Az `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

Az alapértelmezett elrendezés megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg az, amelyiken ablakok vannak, megtartja a meglévő elrendezését. A dockba minimalizált ablak továbbra is ablaknak számít azon a munkaterületen, amelyet elhagyott.

### Lebegő munkaterületek

A lebegő munkaterület úgy működik, mint egy hagyományos asztali környezet: az ablakok átfedik egymást, és te mozgatod és méretezed őket. Minden ablak kap egy címsort a témád színeiben, gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz.

![Egy lebegő munkaterület átfedő ablakokkal, mindegyik címsorral és minimalizáló, maximalizáló, csempéző és bezáró gombokkal](images/navigation-floating-workspace.webp)

- Kattints egy ablakra, hogy előtérbe hozd.
- Méretezd át bármelyik széléről vagy sarkáról.
- Kattints duplán egy címsorra az ablak maximalizálásához a felső sáv láthatóan tartása mellett, és újra a régi méret visszakapásához.
- A `Super + M` szintén minimalizálja a fókuszban lévő ablakot. A minimalizált ablak a dockban várakozik; kattints az alkalmazására, hogy visszahozd.

A Chrome és más Chromium-alapú böngészők ugyanazt a címsort kapják, mert az Omarchy úgy állítja be őket, hogy a rendszer címsorát használják. Az a böngésző, amelyet visszaállítottál a saját keretére, kihagyja a címsort, és helyette a saját fejlécét használja; a `Super + Alt + F` maximalizálja, a `Super + M` pedig minimalizálja.

### A dock

Minden munkaterületnek van dockja a rögzített alkalmazásaiddal, minden futó alkalmazással, valamint egy alkalmazások gombbal, amely megnyitja az összes alkalmazás rácsát. A `Super + Alt + Space` és az Omarchy menüben az _Alkalmazások_ szintén megnyitja ezt a rácsot. A dock kint marad, amíg a munkaterület üres, és amint a munkaterületen ablak van, elrejtőzik, amíg a mutató el nem éri a szélét. A teljes képernyős ablak teljesen elrejti.

![A dock két csempézett ablak, a fájlkezelő és a Neovim fölött megjelenítve](images/navigation-dock-windows.webp)

![Az alkalmazásrács egy keresőmezővel és minden telepített alkalmazás ikonjával](images/navigation-apps-grid.webp)

| Tedd ezt | Mire való |
| --- | --- |
| Kattints egy alkalmazásra | Megnyitásához, vagy az ablakának előtérbe hozásához. Kattints újra az ablakai közötti váltáshoz |
| Kattints középső gombbal egy alkalmazásra | Új ablak megnyitásához |
| Kattints jobb gombbal egy alkalmazásra | A dockban tartásához, kivételéhez vagy kilépéséhez belőle |
| Húzz egy ikont a dock mentén | Az áthelyezéséhez. Ha egy futó alkalmazást a többi közé húzol, ott marad |
| Húzd az alkalmazások gombot a képernyő egy másik széle felé | A dock oda helyezéséhez |
| Kattints jobb gombbal az alkalmazások gombra | A _Pozíció_, az _Elrendezés_, a _Láthatóság_ és a _Háttér_ beállításához |
| Kattints jobb gombbal egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt | Az eltávolításához |

Néhány alkalmazás másként reagál egy kattintásra. A Files csak az aktuális munkaterületről hoz vissza egy ablakot, egyébként újat nyit. A Terminal és az Agent mindig újabb ablakot indít, bár a minimalizált ablak visszatér először. Azok az alkalmazások, amelyeket a dockban tartasz, halványak, amíg nem futnak.

Az alkalmazások gomb menüje, az Omarchy menüben a _Megjelenés_, valamint a terminálban kiadott parancsok ugyanazokat a beállításokat módosítják:

| Beállítás | Mit csinál | Az Omarchy menüben | Terminálból |
| --- | --- | --- | --- |
| _Pozíció_ | Kiválasztja, a képernyő melyik szélére kerüljön a dock | _Megjelenés > Dock > Pozíció_ | `omarchy dock position left` |
| _Elrendezés_ | Beállítja [az alapértelmezett elrendezést](#the-default-layout) | _Megjelenés > Munkaterület elrendezése_ | `omarchy hyprland workspace layout default scrolling` |
| _Láthatóság_ | A dockot mindig bekapcsolva tartja, az első alkalmazás elrejti, vagy mindig rejtve tartja | _Megjelenés > Dock > Láthatóság_ | `omarchy dock visibility always` |
| _Háttér_ | Az ikonokat mindig _Glassy_ vagy _Clear_ állapotban tartja | _Megjelenés > Dock > Háttér_ | `omarchy dock background glassy` |

Hacsak nem állítasz be hátteret, az ikonok csupaszon állnak egy üres munkaterületen, és egy üveges polcon, amely elhomályosítja, ami mögöttük van, amint a munkaterületen ablak van.

A dock kikapcsolásához használd a _Megjelenés > Dock > Láthatóság > Letiltás_ lehetőséget vagy az `omarchy dock visibility off` parancsot.

### Asztali ikonok

Az asztal úgy, ahogy van, csupasz. A _Megjelenés > Asztali ikonok_ ikonokat helyez le a bal vagy jobb oldalára: a számítógépedhez, a saját mappádhoz, a dokumentumokhoz, a lemezhez, a hálózathoz, a böngészőhöz, a terminálhoz, a beállításokhoz és a kukához. Kattints duplán egyre a megnyitásához.

Ha csak néhányat szeretnél közülük, nevezd meg sorrendben azokat, amelyeket szeretnél:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Ablakok csoportosítása

A csoport több ablak, amelyek egy csempén osztoznak, mint a lapok. Az ablakokat a `Super + G` használatával csoportosítod. Amint egy csoportban vagy, minden ablak, amelyet ennek aktív állapota mellett indítasz, a csoporthoz tartozik. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül, sorrendben a csoportosított ablakokra ugorhatsz.

Egy ablakot kivehetsz a csoportból a `Super + Alt + G` billentyűkombinációval, vagy az egész csoportot szétbonthatod a `Super + G` újbóli megnyomásával. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval helyezheted át a csoportba.

### Ablakok kipattintása

Egy ablakot kipattinthatsz a munkaterület-kiosztásából a `Super + O` billentyűkombinációval. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

![Az activity monitor kipattintva és lebegve két csempézett ablak fölött](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely rárakódik bármelyik munkaterületre, amelyen éppen vagy. A rajta lévőket a `Super + S` billentyűkombinációval érheted el, és a `Super + Alt + S` billentyűkombinációval helyezhetsz oda ablakokat.

Jól működik vezérlőkhöz vagy egy terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely legördül bármelyik munkaterület fölé, amelyen éppen vagy. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod be és ki (amerikai kiosztásokon grave), és a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda ablakot.

Amikor először megnyílik, elindítja az alapértelmezett [agent](32-ai.md) alkalmazásodat, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre helyezett panelként gördül le, ahelyett hogy átfogná a képernyőt. Tegyél rá egy második alkalmazást, és visszatér a teljes szélességhez, így a kettőnek van helye egymás mellett elhelyezkedni.

Ha egy ablakot le akarsz venni akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkaterületre valamivel, például a `Super + Shift + 1` billentyűkombinációval.

### Kell egy kis megszokás!

Kell egy kis idő, amíg megszokod, hogy így navigálsz az asztalodon, de amint sikerül, nehéz lesz visszatérni egy hagyományos, egérvezérelt asztali élményhez!
