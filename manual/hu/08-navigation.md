# Ablakok és munkaterületek

Az Omarchy egy csempéző asztali környezet: az ablakok úgy rendeződnek, hogy kitöltsék a képernyőt, ahelyett, hogy átfednék egymást, és a billentyűzetről mozogsz közöttük, valamint a munkaterületek (virtuális asztalok) között. Az Omarchyban minden a billentyűzeten keresztül történik. _MINDEN!_

Amikor a rendszer először elindul, egy üres munkaterületet kapsz a felső sávval és a dockkal, és kattinthatsz egy alkalmazásra a dockban vagy az Omarchy logóra a felső sávban. De a gyors mód az, ha lenyomod a `Super + Space` billentyűkombinációt az Omarchy menü előhívásához, és innen szinte mindent meg tudsz csinálni.

![Egy üres munkaterület a felső sávval felül és a rögzített alkalmazások dockjával alul](images/navigation-dock.webp)

De az Omarchy menünek nem is az a célja, hogy legtöbbször ez legyen a rendszer kezelésének fő módja. Ennél gyorsabb is lehetsz! Az összes legfontosabb alkalmazás közvetlenül külön gyorsbillentyűkhöz van kötve. A terminált a `Super + Return` billentyűkombinációval, a böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld meg az egyiket a másik után, és látni fogod a Hyprland csempézésének varázsát működés közben:

![Egy böngésző és egy terminál egymás mellett csempézve](images/navigation-browser-terminal.webp)

Ezután lenyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymásra halmozd őket:

![A böngésző a terminál tetejére halmozva](images/navigation-stacked.webp)

Nyomd meg ismét a `Super + J` billentyűkombinációt, hogy visszakerüljenek egymás mellé. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt, miközben a böngészőben vagy, az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity Monitor elindításához. Ez lebegő ablakként jelenik meg, egy címsorral, amelynél fogva húzhatod, és gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkombinációval (és nyomd meg ismét, hogy újra lebegő legyen, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Egy rendezett négyes felállásod lesz:

![Négy csempézett ablak: böngésző, terminál, Activity Monitor és fájlkezelő](images/navigation-fourway-tiling.webp)

### Közlekedés

Ezeket a gyorsbillentyűket fogod egész nap használni. A teljes lista a [gyorsbillentyűk](10-hotkeys.md) oldalon található, és a `Super + K` megjeleníti a képernyőn.

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Arrow` | A fókusz áthelyezése az abban az irányban lévő ablakra. A kurzor annak közepére mozog, és a képernyő szélén a fókusz átkerül az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Az ablak felcserélése az abban az irányban lévővel |
| `Super + 2` | Ugrás a második munkaterületre |
| `Super + Shift + 2` | A fókuszban lévő ablak áthelyezése a második munkaterületre (a `Super + Shift + 1` visszateszi) |
| `Super + Shift + Alt + 2` | A fókuszban lévő ablak áthelyezése a második munkaterületre anélkül, hogy átváltanál rá |
| `Super + W` vagy `Super + Q` | Az ablak bezárása |
| `Ctrl + Alt + Delete` | Az összes ablak bezárása |
| `Super + F` | Teljes képernyő |
| `Super + Alt + F` | Teljes szélesség, a felső sáv megtartásával |
| `Super + Ctrl + F` | Teljes képernyő az ablakon belül (jó a YouTube-hoz!) |

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, át tudod rendezni, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

### Több monitor

Több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak, és minden monitor felső sávja a saját munkaterületeit mutatja, valamint azt, amelyiket éppen megjeleníti.

- A `Super + 2` arra a monitorra visz, amelyiken vagy, annak a második munkaterületére.
- A `Super + Tab` végiglépeget annak a monitornak a munkaterületein, amelyiken vagy.
- A `Super + Shift + Ctrl + Arrows` áthelyezi azt az ablakot, amelyiken vagy, az abban az irányban lévő monitorra, az ott éppen megjelenített munkaterületre.
- A `Super + Shift + Alt + Arrows` áthelyezi azt a munkaterületet, amelyiken vagy, az abban az irányban lévő monitorra, ahol ugyanazt a számot veszi fel, ha az szabad.

Egy monitor megtartja a munkaterületeit, amikor kihúzod: ezek csatlakoznak egy másik képernyő munkaterületeihez, az ott már meglévők után számozva, és visszakerülnek a régi számaik alá, amikor a monitor visszatér.

### Dwindle kontra görgető elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Az egy munkaterületen megnyitott összes ablakot mindenkor láthatóan tartja, még akkor is, ha ehhez össze kell zsugorítania őket.

![A dwindle elrendezés három ablakkal, amelyek egy munkaterületen osztoznak](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgető elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé is teheted, ahol az ablakok szabadon átfedik egymást, és te helyezed el őket magad.

![A görgető elrendezés két teljes magasságú ablakkal és egy értesítéssel, hogy a munkaterület elrendezése görgetőre van állítva](images/navigation-scrolling-layout.webp)

A `Super + L` lenyomása egyetlen munkaterületet lebegővé alakít, ismételt lenyomása görgetővé alakítja, egy harmadik lenyomás pedig visszaállítja dwindle-re. A `Super + Alt + L` a másik irányban megy végig rajtuk.

A felső sáv megjelöli azt a munkaterületet, amelyiken vagy, az elrendezésével: egy négyzet a dwindle-t, egy háromszög a lebegőt, és egy kör a görgetőt jelöli. Erre a jelre kattintva is váltogathatod az elrendezést, és ugyanezt teszi a kijelző gomb is azokon a laptopokon, amelyeken van ilyen.

A választás munkaterületenként történik, és megmarad. Így az 1-es munkaterületet dwindle-n tarthatod böngészéshez, a 2-es munkaterületet görgetőn kódoláshoz, és újraindítás után is így térnek vissza.

Egy ablak, amely amúgy is lebeg (amelyet kipattintottál a `Super + T` billentyűkombinációval, vagy egy alkalmazás, amely mindig lebegve nyílik meg), lebegve marad, amikor a munkaterület visszavált csempézésre.

### Az alapértelmezett elrendezés

Az új munkaterületek, és azok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. A _Megjelenés > Munkaterület elrendezése_ alatt választhatod ki: Csempézés, Lebegő vagy Görgetés. Az `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

Az alapértelmezett elrendezés megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg amelyiken ablakok vannak, megtartja a meglévő elrendezését. A dockba minimalizált ablak továbbra is annak a munkaterületnek az ablakaként számít, amelyet elhagyott.

### Lebegő munkaterületek

Egy lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te mozgatod és méretezed őket magad. Minden ablak kap egy címsort a témád színeiben, gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz.

![Egy lebegő munkaterület átfedő ablakokkal, mindegyiken címsorral és minimalizáló, maximalizáló, csempéző és bezáró gombokkal](images/navigation-floating-workspace.webp)

- Kattints egy ablakra, hogy előtérbe hozd.
- Méretezd át bármelyik széléről vagy sarkáról.
- Kattints duplán egy címsorra az ablak maximalizálásához, miközben a felső sáv látható marad, és ismét a régi méretének visszakapásához.
- A `Super + M` is minimalizálja a fókuszban lévő ablakot. Egy minimalizált ablak a dockban várakozik; kattints az alkalmazására, hogy visszahozd.

A Chrome és más Chromium-alapú böngészők ugyanezt a címsort kapják, mert az Omarchy úgy állítja be őket, hogy a rendszer címsorát használják. Egy böngésző, amelyet visszaváltottál a saját keretére, kihagyja a címsort, és helyette a saját fejlécét használja; a `Super + Alt + F` maximalizálja, és a `Super + M` minimalizálja.

### A dock

Minden munkaterületnek van egy dockja, a rögzített alkalmazásaiddal, mindennel, ami fut, és egy alkalmazások gombbal, amely megnyitja minden alkalmazás rácsát. A `Super + Alt + Space` és az Omarchy menüben az _Alkalmazások_ is megnyitja ezt a rácsot. A dock kint marad, amíg egy munkaterület üres, és amint a munkaterületen van egy ablak, elrejtőzik, amíg a mutató el nem éri a szélét. Egy teljes képernyős ablak teljesen elrejti.

![A dock két csempézett ablak, a fájlkezelő és a Neovim felett megjelenítve](images/navigation-dock-windows.webp)

![Az alkalmazások rácsa keresőmezővel és minden telepített alkalmazás ikonjával](images/navigation-apps-grid.webp)

| Tedd ezt | Ehhez |
| --- | --- |
| Kattints egy alkalmazásra | Nyisd meg, vagy hozd előre az ablakát. Kattints ismét az ablakai közötti lépegetéshez |
| Középső kattintás egy alkalmazásra | Új ablak megnyitása |
| Jobb kattintás egy alkalmazásra | Tartsd meg a dockban, vedd ki onnan, vagy lépj ki belőle |
| Húzz egy ikont a dock mentén | Helyezd át. Ha egy futó alkalmazást a többi közé húzol, ott marad |
| Húzd az alkalmazások gombot a képernyő egy másik széle felé | Helyezd át oda a dockot |
| Jobb kattintás az alkalmazások gombra | Állítsd be a _Pozíciót_, az _Elrendezést_, a _Láthatóságot_ és a _Hátteret_ |
| Jobb kattintás egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt | Távolítsd el |

Néhány alkalmazás máshogy válaszol egy kattintásra. A Files csak arról a munkaterületről hoz vissza egy ablakot, amelyiken vagy, és egyébként újat nyit. A Terminal és az Agent mindig újabb ablakot indít, bár egy minimalizált ablak jön vissza először. Az alkalmazások, amelyeket a dockban tartasz, elhalványulnak, amíg nem futnak.

Az alkalmazások gomb menüje, az Omarchy menüben a _Megjelenés_, és a terminálban kiadott parancsok mind ugyanazokat a beállításokat módosítják:

| Beállítás | Mit csinál | Az Omarchy menüben | Terminálból |
| --- | --- | --- | --- |
| _Pozíció_ | Kiválasztja a képernyő szélét, amelyen a dock elhelyezkedik | _Megjelenés > Dock > Pozíció_ | `omarchy dock position left` |
| _Elrendezés_ | Beállítja [az alapértelmezett elrendezést](#the-default-layout) | _Megjelenés > Munkaterület elrendezése_ | `omarchy hyprland workspace layout default scrolling` |
| _Láthatóság_ | Mindig bekapcsolva tartja a dockot, az első alkalmazással elrejteti, vagy mindig rejtve tartja | _Megjelenés > Dock > Láthatóság_ | `omarchy dock visibility always` |
| _Háttér_ | Mindig _Glassy_ vagy _Clear_ állapotban tartja az ikonokat | _Megjelenés > Dock > Háttér_ | `omarchy dock background glassy` |

Hacsak nem állítasz be hátteret, az ikonok csupaszon állnak egy üres munkaterületen, és egy üveges polcon, amely elhomályosítja, ami mögöttük van, amint a munkaterületen van egy ablak.

A dock kikapcsolásához használd a _Megjelenés > Dock > Láthatóság > Kikapcsolás_ menüpontot vagy az `omarchy dock visibility off` parancsot.

### Ablakok csoportosítása

Egy csoport több ablak, amelyek egyetlen csempén osztoznak, mint a lapok. Az ablakokat a `Super + G` billentyűkombinációval csoportosítod. Amint egy csoportban vagy, minden ablak, amelyet elindítasz, amíg az aktív, a csoporthoz fog tartozni. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül a csoportosított ablakokhoz ugorhatsz sorrendben.

Egy ablakot kivehetsz a csoportosításból a `Super + Alt + G` billentyűkombinációval, vagy szétszedheted az egész csoportot a `Super + G` ismételt lenyomásával. Végül, a csoporton kívüli ablakokat behelyezheted abba a `Super + Alt + Arrows` billentyűkombinációval.

### Ablakok kipattintása

Egy ablakot kipattinthatsz a munkaterülethez rendeltségéből a `Super + O` billentyűkombinációval. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

![Az Activity Monitor kipattintva és két csempézett ablak felett lebegve](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely ráfed arra a munkaterületre, amelyiken éppen vagy. Ami rajta van, azt a `Super + S` billentyűkombinációval éred el, és ablakokat a `Super + Alt + S` billentyűkombinációval helyezel oda.

Jól működik vezérlőkhöz vagy egy terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely legördül arra a munkaterületre, amelyiken éppen vagy. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod be és ki (az US kiosztásokon a grave), és egy ablakot a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda.

Amikor először megnyílik, elindítja az alapértelmezett [agent](32-ai.md) alkalmazásodat, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként gördül le, ahelyett, hogy átérné a képernyőt. Tegyél rá egy második alkalmazást, és visszavált teljes szélességre, hogy a kettőnek legyen helye egymás mellett ülni.

Ahhoz, hogy egy ablakot levegyél akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkaterületre valami olyasmivel, mint a `Super + Shift + 1`.

### Kell egy kis megszokás!

Kell egy kis idő, amíg megszokod, hogy így közlekedj az asztalodon, de ha egyszer megszokod, nehéz lesz visszamenni egy hagyományos, egérvezérelt asztali élményhez!
