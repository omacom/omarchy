# Ablakok és munkaterületek

Az Omarchy egy csempéző asztali környezet: az ablakok úgy rendeződnek el, hogy kitöltsék a képernyőt, ahelyett, hogy átfednék egymást, és a billentyűzetről mozogsz közöttük, valamint a munkaterületek (virtuális asztalok) között. Az Omarchyban minden a billentyűzetről történik. _MINDEN!_

Amikor a rendszer először elindul, egy üres munkaterületet kapsz a felső sávval és a dockkal, és kattinthatsz egy alkalmazásra a dockban vagy az Omarchy logóra a felső sávban. De a gyors mód az, ha megnyomod a `Super + Space` billentyűket az Omarchy menü előhívásához, és innen szinte mindent meg tudsz csinálni.

![Egy üres munkaterület a felső sávval felül és a rögzített alkalmazások dockjával alul](images/navigation-dock.webp)

De az Omarchy menü még csak nem is arra való, hogy az esetek többségében ez legyen a rendszer kezelésének fő módja. Ennél is gyorsabb tudsz lenni! Az összes legfontosabb alkalmazás közvetlenül külön gyorsbillentyűkhöz van kötve. A terminált a `Super + Return` billentyűkkel, a böngészőt pedig a `Super + Shift + Return` billentyűkkel indítod. Próbáld meg az egyiket a másik után, és meglátod a Hyprland csempézésének varázsát működés közben:

![Egy böngésző és egy terminál egymás mellett csempézve](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűket, hogy egymás mellé helyett egymásra rakd őket:

![A böngésző a terminál tetejére rakva](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűket, hogy visszaállítsd őket egymás mellé. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűket a böngészőben az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűket az Activity Monitor elindításához. Ez lebegő ablakként jelenik meg, címsorral, amelynél fogva húzhatod, valamint gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkkel (és nyomd meg újra, hogy ismét lebegővé tedd, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűket a fájlkezelő megnyitásához. Szép négyes felállásod lesz:

![Négy csempézett ablak: böngésző, terminál, activity monitor és fájlkezelő](images/navigation-fourway-tiling.webp)

### Mozgás

Ezeket a gyorsbillentyűket fogod egész nap használni. A teljes lista a [gyorsbillentyűk](10-hotkeys.md) oldalon található, és a `Super + K` megjeleníti a képernyőn.

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Arrow` | Fókusz áthelyezése az adott irányban lévő ablakra. A kurzor annak közepére mozog, és a képernyő szélén a fókusz átmegy az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Az ablak felcserélése az adott irányban lévővel |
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

- A `Super + 2` arra a monitorra visz, amelyiken vagy, annak második munkaterületére.
- A `Super + Tab` végigléptet annak a monitornak a munkaterületein, amelyiken vagy.
- A `Super + Shift + Ctrl + Arrows` az ablakot, amelyiken vagy, az adott irányban lévő monitorra viszi, az általa éppen megjelenített munkaterületre.
- A `Super + Shift + Alt + Arrows` a munkaterületet, amelyiken vagy, az adott irányban lévő monitorra viszi, ahol ugyanazt a számot kapja, ha az szabad.

A monitor kihúzáskor megtartja a munkaterületeit: azok csatlakoznak egy másik képernyő munkaterületeihez, az ott már meglévők után számozva, és visszakapják régi számaikat, amikor a monitor visszatér.

### Dwindle és görgetős elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Az egy munkaterületen megnyitott összes ablakot mindig láthatóan tartja, még ha ehhez össze is kell zsugorítania őket.

![A dwindle elrendezés három ablakkal, amelyek egy munkaterületen osztoznak](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgetős elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé is teheted, ahol az ablakok szabadon átfedik egymást, és te helyezed el őket.

![A görgetős elrendezés két teljes magasságú ablakkal és egy értesítéssel arról, hogy a munkaterület elrendezése görgetősre van állítva](images/navigation-scrolling-layout.webp)

A `Super + L` megnyomása egyetlen munkaterületet lebegővé alakít, újbóli megnyomása görgetőssé alakítja, harmadik megnyomása pedig visszaállítja dwindle-re. A `Super + Alt + L` a másik irányban halad végig rajtuk.

A felső sáv az elrendezésével jelöli azt a munkaterületet, amelyiken vagy: négyzettel a dwindle-t, háromszöggel a lebegőt és körrel a görgetőst. Arra a jelre kattintva is végigléptethetsz az elrendezéseken, és ugyanezt teszi a kijelző billentyű azokon a laptopokon, amelyeken van ilyen.

A választás munkaterületenként érvényes, és megmarad. Így az 1-es munkaterületet dwindle-n tarthatod böngészéshez, a 2-es munkaterületet pedig görgetősön kódoláshoz, és újraindítás után is így térnek vissza.

Az az ablak, amely amúgy is lebeg (amelyet a `Super + T` billentyűkkel pattintottál ki, vagy egy olyan alkalmazás, amely mindig lebegve nyílik meg), lebegő marad, amikor a munkaterület visszamegy csempézésre.

### Az alapértelmezett elrendezés

Az új munkaterületek, és azok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkkel, az alapértelmezett elrendezést használják. Válaszd ki a _Megjelenés > Munkaterület elrendezése_ alatt: Csempézés, Lebegő vagy Görgetés. Az `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

Az alapértelmezett elrendezés megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg amelyiken ablakok vannak, megtartja a meglévő elrendezését. A dockba minimalizált ablak továbbra is annak a munkaterületnek az ablakaként számít, amelyiket elhagyta.

### Lebegő munkaterületek

A lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te mozgatod és méretezed őket. Minden ablak a témád színeiben pompázó címsort kap, minimalizáló, maximalizáló, csempéző és bezáró gombokkal.

![Egy lebegő munkaterület átfedő ablakokkal, mindegyik címsorral és minimalizáló, maximalizáló, csempéző és bezáró gombokkal](images/navigation-floating-workspace.webp)

- Kattints egy ablakra, hogy előtérbe hozd.
- Méretezd át bármelyik széléről vagy sarkáról.
- Kattints duplán egy címsorra az ablak maximalizálásához úgy, hogy a felső sáv látható maradjon, és ismét a régi méret visszaállításához.
- A `Super + M` is minimalizálja a fókuszban lévő ablakot. A minimalizált ablak a dockban várakozik; kattints az alkalmazására, hogy visszahozd.

A Chrome és más Chromium-alapú böngészők ugyanezt a címsort kapják, mert az Omarchy úgy állítja be őket, hogy a rendszer címsorát használják. Az a böngésző, amelyet visszaváltottál a saját keretére, kihagyja a címsort, és helyette a saját fejlécét használja; a `Super + Alt + F` maximalizálja, a `Super + M` pedig minimalizálja.

### A dock

Minden munkaterületnek van dockja, a rögzített alkalmazásaiddal, mindennel, ami fut, és egy alkalmazások gombbal, amely minden alkalmazás rácsát megnyitja. A `Super + Alt + Space` és az Omarchy menüben az _Alkalmazások_ is megnyitja ezt a rácsot. A dock kint marad, amíg egy munkaterület üres, és amint a munkaterületen van egy ablak, elrejtőzik, amíg a mutató el nem éri a szélét. A teljes képernyős ablak teljesen elrejti.

![A dock két csempézett ablak, a fájlkezelő és a Neovim felett megjelenítve](images/navigation-dock-windows.webp)

![Az alkalmazások rácsa keresőmezővel és minden telepített alkalmazás ikonjával](images/navigation-apps-grid.webp)

| Tedd ezt | Ehhez |
| --- | --- |
| Kattints egy alkalmazásra | Nyisd meg, vagy hozd előtérbe az ablakát. Kattints újra az ablakai közötti léptetéshez |
| Középső kattintás egy alkalmazásra | Nyiss egy új ablakot |
| Jobb kattintás egy alkalmazásra | Tartsd a dockban, vedd ki onnan, vagy lépj ki belőle |
| Húzz egy ikont a dock mentén | Mozgasd. Ha egy futó alkalmazást a többi közé húzol, ott marad |
| Húzd az alkalmazások gombot a képernyő egy másik széle felé | Mozgasd oda a dockot |
| Jobb kattintás az alkalmazások gombra | Állítsd be a _Pozíció_, _Elrendezés_, _Láthatóság_ és _Háttér_ értékét |
| Jobb kattintás egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt | Távolítsd el |

Néhány alkalmazás máshogy reagál a kattintásra. A Files csak arról a munkaterületről hoz vissza ablakot, amelyiken vagy, egyébként újat nyit. A Terminal és az Agent mindig újabb ablakot indít, bár a minimalizált ablak jön vissza először. Azok az alkalmazások, amelyeket a dockban tartasz, elhalványulnak, amíg nem futnak.

Az alkalmazások gomb menüje, az Omarchy menüben a _Megjelenés_, és a terminálban kiadott parancsok mind ugyanazokat a beállításokat módosítják:

| Beállítás | Mit csinál | Az Omarchy menüben | Terminálból |
| --- | --- | --- | --- |
| _Pozíció_ | Kiválasztja, a képernyő melyik szélén helyezkedjen el a dock | _Megjelenés > Dock > Dock Pozíció_ | `omarchy dock position left` |
| _Elrendezés_ | Beállítja [az alapértelmezett elrendezést](#the-default-layout) | _Megjelenés > Munkaterület elrendezése_ | `omarchy hyprland workspace layout default scrolling` |
| _Láthatóság_ | A dockot mindig bekapcsolva tartja, az első alkalmazással elrejteti, vagy mindig rejtve tartja | _Megjelenés > Dock > Dock Láthatóság_ | `omarchy dock visibility always` |
| _Háttér_ | Az ikonokat mindig _Glassy_ vagy _Clear_ módban tartja | _Megjelenés > Dock > Dock Háttér_ | `omarchy dock background glassy` |

Hacsak nem állítasz be hátteret, az ikonok csupaszon állnak egy üres munkaterületen, és egy üveges polcon, amely elhomályosítja, ami mögöttük van, amint a munkaterületen van egy ablak.

A dock kikapcsolásához használd a _Megjelenés > Dock > Dock Láthatóság > Dock Letiltása_ lehetőséget vagy az `omarchy dock visibility off` parancsot.

### Ablakok csoportosítása

A csoport több ablak, amelyek egyetlen csempén osztoznak, mint a lapok. Az ablakokat a `Super + G` billentyűkkel csoportosítod. Amint egy csoportban vagy, minden ablak, amelyet akkor indítasz, amikor az aktív, a csoporthoz fog tartozni. E csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkkel mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkkel közvetlenül a csoportosított ablakokra ugorhatsz sorrendben.

Egy ablakot a `Super + Alt + G` billentyűkkel vehetsz ki a csoportosításból, vagy a `Super + G` újbóli megnyomásával az egész csoportot szétbonthatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkkel viheted be a csoportba.

### Ablakok kipattintása

Egy ablakot a `Super + O` billentyűkkel kipattinthatsz a munkaterület-kiosztásából. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

![Az activity monitor kipattintva és két csempézett ablak felett lebegve](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely ráfed arra a munkaterületre, amelyiken éppen vagy. A rajta lévő dolgokat a `Super + S` billentyűkkel éred el, és a `Super + Alt + S` billentyűkkel helyezel oda ablakokat.

Jól működik vezérlőkhöz vagy egy terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely legördül arra a munkaterületre, amelyiken éppen vagy. A `Super + the key above Tab` billentyűkkel kapcsolhatod be és ki (amerikai kiosztásokon a grave), és a `Super + Shift + the key above Tab` billentyűkkel helyezhetsz oda ablakot.

Amikor először megnyílik, elindítja az alapértelmezett [agent](32-ai.md) alkalmazásodat, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként gördül le, ahelyett, hogy átfogná a képernyőt. Tegyél rá egy második alkalmazást, és visszamegy teljes szélességre, hogy a kettőnek legyen helye egymás mellett ülni.

Ha egy ablakot le akarsz venni akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkaterületre valami olyasmivel, mint a `Super + Shift + 1`.

### Kell egy kis megszokás!

Kell egy kis idő, amíg megszokod, hogy így navigálsz az asztalodon, de ha egyszer megszokod, nehéz lesz visszatérni a hagyományos, egérvezérelt asztali élményhez!
