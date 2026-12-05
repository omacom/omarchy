# Navigáció

Az Omarchyban minden a billentyűzettel történik — _MINDEN!_ Amikor a rendszer először elindul, egy üres munkaterületet kapsz a felső sávval és a dokkal, és kattinthatsz egy alkalmazásra a dokkban vagy az Omarchy logóra a sávban. De a gyors mód az, ha megnyomod a `Super + Space` billentyűkombinációt az Omarchy Menü megjelenítéséhez, és innen szinte mindent meg tudsz tenni.

De az Omarchy menünek még csak nem is az a rendeltetése, hogy legtöbbször ez legyen a rendszer kezelésének fő módja. Ennél is gyorsabbak tudunk lenni! Minden legfontosabb alkalmazás közvetlenül külön gyorsbillentyűhöz van kötve. A terminált a `Super + Return` billentyűkombinációval, a böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld meg egymás után, és látni fogod a Hyprland csempézésének varázsát működés közben:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás fölé rakd őket, ahelyett, hogy egymás mellett lennének:

 ![navigation-stacked](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűkombinációt, hogy visszaállítsd őket egymás melletti pozíciójukba. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt a böngészőben az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity monitor elindításához. Ez lebegő ablakként jelenik meg, címsorral, amelynél fogva húzhatod, és gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkombinációval (és nyomd meg újra, hogy ismét lebegő legyen, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

A `Super + Arrow` billentyűkombinációval navigálsz az ablakok között, hogy kiválaszd, melyik legyen aktív. Ez átváltja a fókuszt, és a kurzort az új alkalmazás közepére mozgatja. A képernyő szélén továbbmegy az azon az oldalon lévő monitorra.

Ha megnyomod a `Super + Shift + 2` billentyűkombinációt, az aktuálisan fókuszban lévő alkalmazást a második munkaterületre helyezed. A `Super + Shift + 1` visszahozza. (A `Super + Shift + Alt + 2` pedig az aktuálisan fókuszban lévő alkalmazást a második munkaterületre helyezi anélkül, hogy átváltanál rá).

Több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak. A `Super + 2` az aktuális monitor második munkaterületére visz, és minden monitor felső sávja mutatja a saját munkaterületeit és azt, amelyiket éppen mutatja. A `Super + Tab` végiglépeget az aktuális monitor munkaterületein. A `Super + Shift + Ctrl + Arrows` az aktuális ablakot az adott irányban lévő monitorra helyezi át, annak éppen megjelenített munkaterületére, a `Super + Shift + Alt + Arrows` pedig az aktuális munkaterületet viszi át az adott irányban lévő monitorra, ahol ugyanazt a számot kapja, ha az szabad. A monitor megtartja a munkaterületeit, amikor kihúzod: azok csatlakoznak egy másik képernyőéhez, annak meglévő munkaterületei után számozva, és visszatérnek a régi számaik alá, amikor a monitor visszatér.

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, átrendezheted, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

Egy ablakot a `Super + W` vagy a `Super + Q` billentyűkombinációval zársz be (az összes ablakot pedig a `Ctrl + Alt + Delete` billentyűkombinációval).

Teljes képernyőre is válthatsz a `Super + F` billentyűkombinációval, vagy akár csak teljes szélességre (a felső sáv megtartásával) a `Super + Alt + F` billentyűkombinációval, illetve egy ablakon belül teljes képernyőre a `Super + Ctrl + F` billentyűkombinációval (jó a YouTube-hoz!).

### Dwindle és görgetős elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkaterületen minden megnyitott ablakot mindig láthatóan tart, még akkor is, ha ehhez össze kell zsugorítania őket.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgetős elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé teheted, ahol az ablakok szabadon átfedik egymást, és te helyezed el őket.

A `Super + L` megnyomása egyetlen munkaterületet lebegővé alakít, újbóli megnyomása görgetőssé alakítja, harmadik megnyomása pedig visszateszi dwindle-be. A `Super + Alt + L` a másik irányban megy végig rajtuk. Az az ablak, amely amúgy is lebeg — amelyet a `Super + T` billentyűkombinációval pattintottál ki, vagy egy olyan alkalmazás, amely mindig lebegve nyílik meg — lebegve marad, amikor a munkaterület visszatér a csempézéshez. A felső sáv az elrendezésével jelöli az aktuális munkaterületet: négyzet a dwindle, háromszög a lebegő és kör a görgetős esetén. Erre a jelre kattintva szintén végiglépegethetsz az elrendezéseken, és ugyanezt teszi a kijelzőbillentyű is azokon a laptopokon, amelyeken van ilyen.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A választás munkaterületenként történik, és megmarad. Így az 1. munkaterületet dwindle-en tarthatod böngészéshez, a 2. munkaterületet pedig görgetésen kódoláshoz, és újraindítás után is így térnek vissza.

Ha a görgetős elrendezést szeretnéd alapértelmezettként használni, ezt a `~/.config/hypr/looknfeel.lua` fájlban állíthatod be:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebegő munkaterületek

A lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te mozgatod és méretezed őket. Minden ablak a témád színeiben pompázó címsort kap, a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz szükséges gombokkal. A `Super + M` a fókuszban lévő ablakot is minimalizálja. A minimalizált ablak a dokkban vár; kattints az alkalmazására, hogy visszahozd. Kattints egy ablakra, hogy előtérbe hozd. Bármelyik széléről vagy sarkáról átméretezheted. Kattints duplán egy címsorra az ablak maximalizálásához, miközben a felső sáv látható marad, és kattints ismét duplán a régi méret visszaállításához. A Chrome és más Chromium-alapú böngészők ugyanazt a címsort kapják, mert az Omarchy úgy állítja be őket, hogy a rendszer címsorát használják. Az a böngésző, amelyet visszaváltottál a saját keretére, kihagyja a címsort, és ehelyett a saját fejlécét használja; a `Super + Alt + F` maximalizálja, a `Super + M` pedig minimalizálja.

Minden munkaterületnek van dokkja, a kitűzött alkalmazásaiddal, mindennel, ami fut, és minden alkalmazás rácsával az alkalmazások gombja mögött, amelyet a `Super + Alt + Space` és az Omarchy menü _Alkalmazások_ pontja is megnyit. Kattints jobb gombbal egy alkalmazásra a rácsban, vagy nyomd meg a `Delete` billentyűt az eltávolításához. Kattints egy alkalmazásra a megnyitásához, vagy az ablakának előtérbe hozásához; kattints újra az ablakai közötti végiglépegetéshez. A Files csak az aktuális munkaterületről hoz vissza ablakot, egyébként újat nyit, a Terminal és az Agent pedig mindig újat indít, bár egy minimalizált ablak jön vissza először. A középső kattintás új ablakot nyit. Húzz egy ikont a dokk mentén a mozgatásához; egy futó alkalmazás behúzása a többi közé ott tartja azt. Kattints jobb gombbal egy alkalmazás dokkban tartásához, eltávolításához vagy kilépéséhez. A dokk kint marad, amíg egy munkaterület üres, és amint a munkaterületen ablak van, elrejtőzik, amíg a mutató el nem éri a szélét. A teljes képernyős ablak teljesen elrejti. Húzd az alkalmazások gombját a képernyő másik széle felé, hogy oda helyezd a dokkot. Kattints rá jobb gombbal a _Pozíció_ért, egy szél kiválasztásához, az _Elrendezés_ért, az alapértelmezett elrendezés beállításához, ahogy a _Megjelenés > Munkaterület elrendezése_ teszi, és a _Láthatóság_ért, hogy a dokk mindig bekapcsolva legyen, az első alkalmazás elrejtse, vagy mindig rejtve maradjon. A `omarchy dock visibility always` ezt terminálból állítja be. Az ikonok üres munkaterületen csupaszon állnak, és egy üveges polcon, amely elhomályosít mindent mögöttük, amint a munkaterületen ablak van; ugyanabban a menüben a _Háttér_ ehelyett mindig _Üveges_ vagy _Átlátszó_ állapotban tartja őket, ahogy a _Megjelenés > Dokk > Dokk háttere_ és a `omarchy dock background glassy` teszi. A pozíció szintén a _Megjelenés > Dokk > Dokk pozíciója_ alatt található, és a `omarchy dock position left` terminálból állítja be. A dokkban tartott alkalmazások halványak, amíg nem futnak. A dokk kikapcsolásához használd a _Megjelenés > Dokk > Dokk láthatósága > Dokk letiltása_ lehetőséget vagy a `omarchy dock visibility off` parancsot.

Az új munkaterületek, és azok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. Az alapértelmezett megváltoztatása minden ablak nélküli munkaterületet arra állít vissza, míg az, amelyiken ablakok vannak, megtartja a meglévő elrendezését. A dokkba minimalizált ablak továbbra is ablaknak számít azon a munkaterületen, amelyet elhagyott. Válaszd ki a _Megjelenés > Munkaterület elrendezése_ alatt: Csempézés, Lebegő vagy Görgetés. A `omarchy hyprland workspace layout default scrolling` ezt terminálból állítja be.

### Ablakok csoportosítása

Az ablakok a `Super + G` billentyűkombinációval csoportosíthatók. Amint egy csoportban vagy, minden ablak, amelyet annak aktív állapotában indítasz, a csoporthoz fog tartozni. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül a csoportosított ablakokhoz ugorhatsz sorrendben.

Egy ablakot a `Super + Alt + G` billentyűkombinációval mozgathatsz ki a csoportosításból, vagy a `Super + G` ismételt megnyomásával az egész csoportot feloszlathatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval mozgathatod be a csoportba.

### Ablakok kipattintása

A `Super + O` billentyűkombinációval kipattinthatsz egy ablakot a munkaterület-kiosztásából. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely rárakódik arra a munkaterületre, amelyiken éppen vagy. A rajta lévő dolgokhoz a `Super + S` billentyűkombinációval férsz hozzá, és a `Super + Alt + S` billentyűkombinációval helyezel oda ablakokat.

Jól működik vezérlőkhöz vagy egy terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely legördül arra a munkaterületre, amelyiken éppen vagy. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod be és ki (amerikai kiosztásokon a fordított ékezet), és a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda ablakot.

Amikor először nyílik meg, elindítja az alapértelmezett agented, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként gördül le, ahelyett, hogy átérné a képernyőt. Tegyél rá egy második alkalmazást, és visszatér a teljes szélességhez, hogy a kettőnek legyen helye egymás mellett ülni.

Ha egy ablakot le szeretnél mozgatni akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkaterületre például a `Super + Shift + 1` billentyűkombinációval.

### Kell egy kis megszokás!

Kell egy kis idő, amíg megszokod, hogy így navigálsz az asztalodon, de ha egyszer megteszed, nehéz lesz visszatérni a hagyományos, egérvezérelt asztali élményhez!
