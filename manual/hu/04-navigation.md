# Navigáció

Minden az Omarchyban billentyűzetről történik — _MINDEN!_ Amikor a rendszer először elindul, egérrel önmagában szó szerint semmit sem tudsz csinálni. De megnyomhatod a `Super + Space` billentyűkombinációt az Omarchy menü előhívásához, és innen szinte mindent meg tudsz tenni.

De az Omarchy menünek még csak nem is az a rendeltetése, hogy az idő nagy részében ez legyen a rendszer kezelésének fő módja. Tudunk ennél gyorsabbak is lenni! Minden legfontosabb alkalmazás közvetlenül külön gyorsbillentyűkhöz van kötve. A terminált a `Super + Return`, a böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld meg egymás után megnyomni őket, és meglátod a Hyprland csempézésének varázsát működés közben:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymásra halmozd őket:

 ![navigation-stacked](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűkombinációt, hogy visszakerüljenek egymás mellé. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt a böngészőben az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity monitor elindításához. Ez lebegő ablakként jelenik meg, címsorral, amelynél fogva húzhatod, valamint gombokkal a minimalizálásához, maximalizálásához és bezárásához. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a `Super + T` billentyűkombinációval (és nyomd meg újra, hogy ismét lebegő legyen). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

A `Super + Arrow` billentyűkombinációval navigálhatsz az aktívvá tenni kívánt ablakok között. Ez váltja a fókuszt, és a kurzort az új alkalmazás közepére mozgatja. A képernyő szélén továbbmegy az azon az oldalon lévő monitorra.

Ha megnyomod a `Super + Shift + 2` billentyűkombinációt, az éppen fókuszban lévő alkalmazást a második munkaterületre mozgatod. A `Super + Shift + 1` visszahozza. (A `Super + Shift + Alt + 2` pedig az éppen fókuszban lévő alkalmazást a második munkaterületre mozgatja anélkül, hogy átváltana rá).

Egynél több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak. A `Super + 2` az éppen használt monitor második munkaterületére megy, és minden monitor felső sávja a saját munkaterületeit és a éppen mutatottat jeleníti meg. A `Super + Tab` végigléptet az éppen használt monitor munkaterületein. A `Super + Shift + Ctrl + Arrows` az éppen használt ablakot az adott irányban lévő monitorra mozgatja, az általa mutatott munkaterületre, a `Super + Shift + Alt + Arrows` pedig az éppen használt munkaterületet mozgatja át az adott irányban lévő monitorra, ahol ugyanazt a számot veszi fel, ha szabad. A monitor megtartja a munkaterületeit, amikor kihúzod: egy másik képernyőéihez csatlakoznak, a már meglévők után számozva, és visszakerülnek a régi számaik alá, amikor a monitor visszatér.

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, átrendezheted, hol helyezkedik el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

Egy ablakot a `Super + W` vagy a `Super + Q` billentyűkombinációval zársz be (az összes ablakot pedig a `Ctrl + Alt + Delete` billentyűkombinációval).

Teljes képernyőre is válthatsz a `Super + F` billentyűkombinációval, vagy akár csak teljes szélességre (a felső sáv megtartásával) a `Super + Alt + F` billentyűkombinációval, vagy teljes képernyőre egy ablakon belül a `Super + Ctrl + F` billentyűkombinációval (jó a YouTube-hoz!).

### Dwindle kontra görgetős elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkaterületen megnyitott összes ablakodat mindig láthatóan tartja, még ha össze is kell zsugorítania őket.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgetős elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé is teheted, ahol az ablakok szabadon átfedik egymást, és te helyezed el őket.

A `Super + L` megnyomása egyetlen munkaterületet lebegővé tesz, újbóli megnyomása görgetőssé alakítja, harmadik megnyomása pedig visszateszi dwindle módba. A `Super + Alt + L` a másik irányban halad végig rajtuk. Az az ablak, amely egyébként is lebeg — amelyet a `Super + T` billentyűkombinációval pattintottál ki, vagy egy olyan alkalmazás, amely mindig lebegve nyílik meg — lebegve marad, amikor a munkaterület visszavált csempézésre. A felső sáv a használt munkaterületet az elrendezésével jelöli: négyzettel a dwindle, háromszöggel a lebegő és körrel a görgetős esetén. Erre a jelre kattintva szintén végigléptetheted az elrendezéseket, ahogy a kijelzőbillentyű is azokon a laptopokon, amelyeken van ilyen.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A választás munkaterületenként történik, és megmarad. Így az 1. munkaterületet dwindle módban tarthatod böngészéshez, a 2. munkaterületet görgetős módban kódoláshoz, és újraindítás után is így térnek vissza.

Ha a görgetős elrendezést szeretnéd alapértelmezettként használni, azt a `~/.config/hypr/looknfeel.lua` fájlban állíthatod be:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebegő munkaterületek

A lebegő munkaterület hagyományos asztalként működik: az ablakok átfedik egymást, és te mozgatod és méretezed őket. Minden ablak a témád színeiben pompázó címsort kap, gombokkal a minimalizáláshoz, maximalizáláshoz és bezáráshoz. A `Super + M` szintén minimalizálja a fókuszban lévő ablakot. A minimalizált ablak a dokkban várakozik; kattints az alkalmazására, hogy visszahozd. Kattints egy ablakra, hogy előtérbe hozd. Bármelyik széléről vagy sarkáról átméretezheted. Kattints duplán egy címsorra az ablak maximalizálásához, miközben a felső sáv látható marad, és újra a régi méretének visszaszerzéséhez. A Chrome és más Chromium-alapú böngészők, a Disks és a Document Viewer kihagyják a címsort, és helyette a saját fejlécüket használják; a `Super + Alt + F` maximalizálja őket, a `Super + M` pedig minimalizálja őket.

Minden munkaterületnek van dokkja, a rögzített alkalmazásaiddal, minden futó alkalmazással, valamint minden alkalmazás rácsával az alkalmazások gomb mögött, amelyet a `Super + Alt + Space` és az Omarchy menüben az _Apps_ is megnyit. Kattints jobb gombbal egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt az eltávolításához. Kattints egy alkalmazásra a megnyitásához, vagy hogy az ablakát előtérbe hozd; kattints újra, hogy végiglépegess az ablakai között. A Files csak a használt munkaterületről hoz vissza egy ablakot, egyébként újat nyit, a Terminal és az Agent pedig mindig újat indít, bár egy minimalizált ablak jön vissza először. A középső kattintás új ablakot nyit. Húzz egy ikont a dokk mentén az áthelyezéséhez; ha egy futó alkalmazást a többi közé húzol, ott marad. Kattints jobb gombbal, hogy egy alkalmazást a dokkban tarts, kivegyél onnan, vagy kilépj belőle. A dokk kint marad, amíg egy munkaterület üres, és amint a munkaterületen ablak van, elrejtőzik, amíg a mutató el nem éri a szélét. A teljes képernyős ablak teljesen elrejti. Húzd az alkalmazások gombot a képernyő egy másik széle felé, hogy a dokkot oda helyezd. Kattints rá jobb gombbal a _Position_ lehetőségért, egy szél kiválasztásához, a _Layout_ lehetőségért, az alapértelmezett elrendezés beállításához, ahogyan azt az _Appearance > Workspace Layout_ teszi, és a _Visibility_ lehetőségért, hogy a dokkot mindig bekapcsolva tartsd, az első alkalmazás rejtse el, vagy mindig rejtve tartsd. A `omarchy dock visibility always` ezt terminálból állítja be. A pozíció a _Appearance > Dock > Dock Position_ alatt is megtalálható, és az `omarchy dock position left` terminálból állítja be. A dokkban tartott alkalmazások elhalványulnak, amíg nem futnak. Ha a dokkot lebegő munkaterületekre akarod korlátozni, használd az _Appearance > Dock > Dock Only on Floating_ lehetőséget vagy a `omarchy dock tiling off` parancsot.

Az új munkaterületek, és azok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. Az alapértelmezett módosítása minden ablak nélküli munkaterületet visszaállít arra, míg a rajta ablakokkal rendelkező megtartja a meglévő elrendezését. A dokkra minimalizált ablak továbbra is ablaknak számít azon a munkaterületen, amelyet elhagyott. Az _Appearance > Workspace Layout_ alatt választhatod ki: Tiling, Floating vagy Scrolling. A `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

### Ablakok csoportosítása

Az ablakok a `Super + G` billentyűkombinációval csoportosíthatók. Amint egy csoportban vagy, minden ablak, amelyet ennek aktív állapota közben indítasz, a csoporthoz tartozik. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül a csoportosított ablakokhoz léphetsz sorrendben.

Egy ablakot a `Super + Alt + G` billentyűkombinációval mozgathatsz ki a csoportosításból, vagy a teljes csoportot szétszedheted a `Super + G` újbóli megnyomásával. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval mozgathatod be a csoportba.

### Ablakok kipattintása

Egy ablakot a `Super + O` billentyűkombinációval pattinthatsz ki a munkaterület-kiosztásából. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely ráfed arra a munkaterületre, amelyen éppen vagy. A rajta lévőket a `Super + S` billentyűkombinációval érheted el, ablakokat pedig a `Super + Alt + S` billentyűkombinációval helyezhetsz oda.

Jól működik vezérlőkhöz vagy olyan terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely leereszkedik arra a munkaterületre, amelyen éppen vagy. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod be és ki (amerikai kiosztásokon a grave billentyű), ablakot pedig a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda.

Amikor először nyílik meg, elindítja az alapértelmezett agentedet, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként ereszkedik le, ahelyett hogy átérné a képernyőt. Tegyél rá egy második alkalmazást, és visszatér a teljes szélességre, így a kettőnek van helye egymás mellett ülni.

Ha egy ablakot le akarsz mozgatni akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkaterületre például a `Super + Shift + 1` billentyűkombinációval.

### Kell egy kis idő, mire megszokod!

Kell egy kis idő, mire megszokod, hogy így navigálsz az asztalodon, de ha egyszer megszokod, nehéz lesz visszatérni a hagyományos egérvezérelt asztali élményhez!
