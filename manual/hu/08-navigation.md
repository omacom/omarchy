# Ablakok és munkaterületek

Az Omarchy egy csempéző asztali környezet: az ablakok úgy rendeződnek el, hogy kitöltsék a képernyőt, ahelyett hogy átfednék egymást, és a billentyűzetről mozogsz közöttük, valamint a munkaterületek (virtuális asztalok) között. Az Omarchyban minden a billentyűzetről történik. _MINDEN!_

Amikor a rendszer először elindul, egy üres munkaterületet kapsz a felső sávval és a dockkal, és kattinthatsz egy alkalmazásra a dockban vagy az Omarchy logóra a felső sávban. De a gyors mód az, ha megnyomod a `Super + Space` billentyűkombinációt az Omarchy menü előhívásához, és innen szinte mindent meg tudsz csinálni.

![Egy üres munkaterület, felül a felső sávval, alul a rögzített alkalmazások dockjával](images/navigation-dock.webp)

De az Omarchy menünek még csak nem is az a rendeltetése, hogy az esetek többségében ez legyen a rendszer kezelésének fő módja. Lehetsz ennél gyorsabb is! Az összes legfontosabb alkalmazás közvetlenül egyedi gyorsbillentyűkhöz van kötve. A terminált a `Super + Return`, egy böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítasz. Próbáld meg egymás után, és látni fogod a Hyprland csempézésének varázsát működés közben:

![Egy böngésző és egy terminál egymás mellett csempézve](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymásra rakd őket:

![A böngésző a terminál tetejére rakva](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűkombinációt, hogy visszakerüljenek egymás mellé. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt, miközben a böngészőben vagy, az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity Monitor elindításához. Ez lebegő ablakként jelenik meg, egy címsorral, amelynél fogva húzhatod, és gombokkal a minimalizálásához, maximalizálásához, csempézéséhez és bezárásához. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkombinációval (és nyomd meg újra, hogy ismét lebegő legyen, mivel egy csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Egy takaros négyes elrendezésed lesz:

![Négy csempézett ablak: böngésző, terminál, activity monitor és fájlkezelő](images/navigation-fourway-tiling.webp)

### Közlekedés

Ezeket a gyorsbillentyűket fogod egész nap használni. A teljes lista a [gyorsbillentyűk](10-hotkeys.md) oldalon található, és a `Super + K` megmutatja a képernyőn.

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Arrow` | A fókuszt az adott irányban lévő ablakra viszi. A kurzor annak közepére lép, és a képernyő szélén a fókusz továbbmegy az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Felcseréli az ablakot az adott irányban lévővel |
| `Super + 2` | A második munkaterületre lép |
| `Super + Shift + 2` | A fókuszban lévő ablakot a második munkaterületre viszi (a `Super + Shift + 1` visszaviszi) |
| `Super + Shift + Alt + 2` | A fókuszban lévő ablakot a második munkaterületre viszi anélkül, hogy átváltana rá |
| `Super + W` vagy `Super + Q` | Bezárja az ablakot |
| `Ctrl + Alt + Delete` | Bezár minden ablakot |
| `Super + F` | Teljes képernyő |
| `Super + Alt + F` | Teljes szélesség, a felső sáv megtartásával |
| `Super + Ctrl + F` | Teljes képernyő az ablakon belül (jó YouTube-hoz!) |

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, át tudod rendezni, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

### Több monitor

Több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak, és minden monitor felső sávja a saját munkaterületeit mutatja, valamint azt, amelyiket éppen mutatja.

- A `Super + 2` annak a monitornak a második munkaterületére lép, amelyiken éppen vagy.
- A `Super + Tab` végigléptet annak a monitornak a munkaterületein, amelyiken éppen vagy.
- A `Super + Shift + Ctrl + Arrows` az ablakot, amelyiken éppen vagy, az adott irányban lévő monitorra viszi, az általa éppen mutatott munkaterületre.
- A `Super + Shift + Alt + Arrows` a munkaterületet, amelyiken éppen vagy, az adott irányban lévő monitorra viszi át, ahol ugyanazt a számot veszi fel, ha az szabad.

Egy monitor megtartja a munkaterületeit, amikor kihúzod: azok egy másik képernyő munkaterületeihez csatlakoznak, az ott már meglévők után számozva, és régi számaik alá mennek vissza, amikor a monitor visszatér.

### Dwindle és görgetős elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkaterületen megnyitott összes ablakodat mindenkor láthatóan tartja, még akkor is, ha ehhez össze kell zsugorítania őket.

![A dwindle elrendezés három ablakkal, amelyek egy munkaterületen osztoznak](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgetős elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé is teheted, ahol az ablakok szabadon átfedik egymást, és te helyezed el őket.

![A görgetős elrendezés két teljes magasságú ablakkal és egy értesítéssel, hogy a munkaterület elrendezése görgetősre van állítva](images/navigation-scrolling-layout.webp)

A `Super + L` megnyomása egyetlen munkaterületet lebegővé alakít, újbóli megnyomása görgetőssé alakítja, egy harmadik megnyomás pedig visszaviszi dwindle-re. A `Super + Alt + L` a másik irányban megy végig rajtuk.

A felső sáv az elrendezésével jelöli azt a munkaterületet, amelyiken éppen vagy: egy négyzet a dwindle-t, egy háromszög a lebegőt, és egy kör a görgetőst jelöli. Az adott jelre kattintás is végigléptet az elrendezésen, és ugyanezt teszi a kijelző billentyű azokon a laptopokon, amelyeken van ilyen.

A választás munkaterületenként történik, és megmarad. Így az 1-es munkaterületet dwindle-en tarthatod böngészéshez, a 2-es munkaterületet pedig görgetősön kódoláshoz, és újraindítás után is így fognak visszatérni.

Egy ablak, amely amúgy is lebeg (amelyiket a `Super + T` billentyűkombinációval pattintottál ki, vagy egy alkalmazás, amely mindig lebegve nyílik meg), lebegve marad, amikor a munkaterület visszamegy csempézésre.

### Az alapértelmezett elrendezés

Az új munkaterületek, és mindazok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. Válaszd ki a _Megjelenés > Munkaterület elrendezése_ alatt: Csempézés, Lebegő vagy Görgetős. A `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

Az alapértelmezett elrendezés megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg egy olyan, amelyiken ablakok vannak, megtartja a meglévő elrendezését. Egy dockba minimalizált ablak továbbra is az azon a munkaterületen lévő ablaknak számít, amelyiket elhagyta.

### Lebegő munkaterületek

Egy lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te mozgatod és méretezed őket. Minden ablak kap egy címsort a témád színeiben, gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz.

![Egy lebegő munkaterület átfedő ablakokkal, mindegyik címsorral és minimalizáló, maximalizáló, csempéző és bezáró gombokkal](images/navigation-floating-workspace.webp)

- Kattints egy ablakra, hogy előtérbe hozd.
- Méretezd át bármelyik széléről vagy sarkáról.
- Kattints duplán egy címsorra az ablak maximalizálásához, miközben a felső sáv látható marad, és ismét a régi méretének visszakapásához.
- A `Super + M` a fókuszban lévő ablakot is minimalizálja. Egy minimalizált ablak a dockban várakozik; kattints az alkalmazására, hogy visszahozd.

A Chrome és más Chromium-alapú böngészők ugyanazt a címsort kapják, mert az Omarchy úgy állítja be őket, hogy a rendszer címsorát használják. Egy böngésző, amelyet visszaváltottál a saját keretére, kihagyja a címsort, és helyette a saját fejlécét használja; a `Super + Alt + F` maximalizálja, és a `Super + M` minimalizálja.

### A dock

Minden munkaterületnek van egy dockja, a rögzített alkalmazásaiddal, mindennel, ami fut, és egy alkalmazások gombbal, amely minden alkalmazás rácsát nyitja meg. A `Super + Alt + Space` és az Omarchy menüben az _Alkalmazások_ is megnyitja azt a rácsot. A dock kint marad, amíg egy munkaterület üres, és amint a munkaterületen van egy ablak, elrejtőzik, amíg a mutató el nem éri a szélét. Egy teljes képernyős ablak teljesen elrejti.

![A dock két csempézett ablak, a fájlkezelő és a Neovim felett megjelenítve](images/navigation-dock-windows.webp)

![Az alkalmazások rácsa egy keresőmezővel és minden telepített alkalmazás ikonjával](images/navigation-apps-grid.webp)

| Tedd ezt | Ehhez |
| --- | --- |
| Kattints egy alkalmazásra | Nyisd meg, vagy hozd előtérbe az ablakát. Kattints újra, hogy végigléptess az ablakain |
| Kattints középső gombbal egy alkalmazásra | Nyiss egy új ablakot |
| Kattints jobb gombbal egy alkalmazásra | Tartsd a dockban, vedd ki belőle, vagy lépj ki belőle |
| Húzz egy ikont a dock mentén | Mozgasd. Egy futó alkalmazás behúzása a többi közé ott tartja |
| Húzd az alkalmazások gombot a képernyő egy másik széle felé | Mozgasd oda a dockot |
| Kattints jobb gombbal az alkalmazások gombra | Állítsd be a _Pozíció_, _Elrendezés_, _Láthatóság_ és _Háttér_ beállításokat |
| Kattints jobb gombbal egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt | Távolítsd el |

Néhány alkalmazás másként válaszol egy kattintásra. A Files csak az éppen használt munkaterületről hoz vissza egy ablakot, egyébként újat nyit. A Terminal és az Agent mindig egy újabb ablakot indít, bár egy minimalizált ablak jön vissza először. Az alkalmazások, amelyeket a dockban tartasz, halványak, amíg nem futnak.

Az alkalmazások gomb menüje, az Omarchy menüben a _Megjelenés_, és a terminálban kiadott parancsok mind ugyanazokat a beállításokat változtatják meg:

| Beállítás | Mit csinál | Az Omarchy menüben | Terminálból |
| --- | --- | --- | --- |
| _Pozíció_ | Kiválasztja a képernyő szélét, amelyen a dock ül | _Megjelenés > Dock > Pozíció_ | `omarchy dock position left` |
| _Elrendezés_ | Beállítja [az alapértelmezett elrendezést](#the-default-layout) | _Megjelenés > Munkaterület elrendezése_ | `omarchy hyprland workspace layout default scrolling` |
| _Láthatóság_ | A dockot mindig bekapcsolva tartja, az első alkalmazással elrejteti, vagy mindig rejtve tartja | _Megjelenés > Dock > Láthatóság_ | `omarchy dock visibility always` |
| _Háttér_ | Az ikonokat mindig _Glassy_ vagy _Clear_ módban tartja | _Megjelenés > Dock > Háttér_ | `omarchy dock background glassy` |

Hacsak nem állítasz be hátteret, az ikonok csupaszon állnak egy üres munkaterületen, és egy üveges polcon, amely elhomályosít mindent, ami mögöttük van, amint a munkaterületen van egy ablak.

A dock kikapcsolásához használd a _Megjelenés > Dock > Láthatóság > Letiltás_ lehetőséget vagy a `omarchy dock visibility off` parancsot.

### Asztali ikonok

Az asztal úgy, ahogy érkezik, csupasz. A _Megjelenés > Asztali ikonok_ ikonokat helyez le annak bal vagy jobb oldalára, a számítógépedhez, saját mappádhoz, dokumentumaidhoz, lemezedhez, hálózatodhoz, böngésződhöz, terminálodhoz, beállításaidhoz és szemetesedhez. Kattints duplán az egyikre a megnyitásához.

Ha csak néhányat szeretnél közülük, nevezd meg azokat, amelyeket akarsz, sorrendben:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Ablakok csoportosítása

Egy csoport több ablak, amelyek egyetlen csempén osztoznak, mint a lapok. Az ablakokat a `Super + G` billentyűkombinációval csoportosítod. Amint egy csoportban vagy, minden ablak, amelyet elindítasz, amíg az aktív, a csoporthoz fog tartozni. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül a csoportosított ablakokra léphetsz sorrendben.

Egy ablakot a `Super + Alt + G` billentyűkombinációval mozdíthatsz ki a csoportosításból, vagy az egész csoportot szétbonthatod a `Super + G` újbóli megnyomásával. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval be tudod mozgatni abba.

### Ablakok kipattintása

Egy ablakot a `Super + O` billentyűkombinációval kipattinthatsz a munkaterületi helyéről. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

![Az activity monitor kipattintva és két csempézett ablak felett lebegve](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely rárakódik bármelyik munkaterületre, amelyiken éppen vagy. Az azon lévő dolgokat a `Super + S` billentyűkombinációval éred el, és ablakokat a `Super + Alt + S` billentyűkombinációval helyezel oda.

Jól működik kezelőszervekhez vagy egy terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely leereszkedik bármelyik munkaterület fölé, amelyiken éppen vagy. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod ki-be (amerikai kiosztásokon grave), és egy ablakot a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda.

Amikor először nyílik meg, egy terminált indít. Ha inkább az alapértelmezett [agent](32-ai.md) legyen ott, válaszd ki a _Beállítás > Billentyűzet > Qconsole_ alatt. Azok a gépek, amelyeket azelőtt telepítettek, hogy ez a beállítás létezett volna, az agenten maradnak, amíg meg nem változtatod.

Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként ereszkedik le, ahelyett hogy átfogná a képernyőt. Tegyél rá egy második alkalmazást, és visszamegy teljes szélességre, hogy a kettőnek legyen helye egymás mellett ülni.

Egy ablaknak a scratchpadről vagy a konzolról való lemozdításához küldd közvetlenül egy másik munkaterületre valami olyasmivel, mint a `Super + Shift + 1`.

### Kell egy kis idő, mire megszokod!

Kell egy kis idő, mire megszokod, hogy így közlekedj az asztalodon, de amint megszokod, nehéz lesz visszatérni egy hagyományos, egérvezérelt asztali élményhez!
