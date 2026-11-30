# Navigáció

Minden az Omarchyban billentyűzettel történik — _MINDEN!_ Amikor a rendszer először elindul, egérrel önmagában szó szerint semmit sem tudsz csinálni. De megnyomhatod a `Super + Space` billentyűket, hogy előhozd az Omarchy Menu menüt, és innen szinte mindent meg tudsz tenni.

De az Omarchy menünek a legtöbb esetben még csak nem is az a rendeltetése, hogy az legyen a rendszer kezelésének fő módja. Ennél gyorsabbak is tudunk lenni! Minden legfontosabb alkalmazás közvetlenül egyedi gyorsbillentyűkhöz van kötve. A terminált a `Super + Return` billentyűkkel, a böngészőt pedig a `Super + Shift + Return` billentyűkkel indítod. Próbáld meg az egyiket a másik után, és meglátod a Hyprland csempézésének varázsát működés közben:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűket, hogy egymás mellé helyett egymásra rakd őket:

 ![navigation-stacked](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűket, hogy visszakerüljenek egymás mellé. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűket a böngészőben, hogy felcseréld az ablakokat.

Most próbáld ki a `Super + Shift + T` billentyűket az Activity monitor indításához. Ez lebegő ablakként jelenik meg, címsorral, amelynél fogva elhúzhatod, valamint gombokkal a minimalizálásához, maximalizálásához, csempézéséhez és bezárásához. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkkel (és nyomd meg újra ugyanezt, hogy ismét lebegő legyen, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűket a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

A `Super + Arrow` billentyűkkel navigálsz az ablakok között, amelyeket aktívvá akarsz tenni. Ez átváltja a fókuszt, és a kurzort az új alkalmazás közepére mozgatja. A képernyő szélén továbbhalad az azon az oldalon lévő monitorra.

Ha megnyomod a `Super + Shift + 2` billentyűket, az éppen fókuszban lévő alkalmazást a második munkaterületre mozgatod. A `Super + Shift + 1` visszateszi. (A `Super + Shift + Alt + 2` pedig a második munkaterületre mozgatja az éppen fókuszban lévő alkalmazást anélkül, hogy átváltana rá).

Több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak. A `Super + 2` az éppen használt monitor második munkaterületére visz, és minden monitor felső sávja a saját munkaterületeit mutatja, valamint azt, amelyiket éppen megjeleníti. A `Super + Tab` végigléptet az éppen használt monitor munkaterületein. A `Super + Shift + Ctrl + Arrows` az éppen használt ablakot abba az irányba lévő monitorra mozgatja, az ott éppen megjelenített munkaterületre, a `Super + Shift + Alt + Arrows` pedig az éppen használt munkaterületet mozgatja át abba az irányba lévő monitorra, ahol ugyanazt a számot kapja, ha az szabad. A monitor megtartja a munkaterületeit, amikor kihúzod: ezek csatlakoznak egy másik képernyő munkaterületeihez, az ott már meglévők után számozva, és régi számaik alá kerülnek vissza, amikor a monitor visszatér.

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, átrendezheted, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

Egy ablakot a `Super + W` vagy a `Super + Q` billentyűkkel zársz be (az összes ablakot pedig a `Ctrl + Alt + Delete` billentyűkkel).

A `Super + F` billentyűkkel teljes képernyőre is válthatsz, vagy akár csak teljes szélességre (a felső sáv megtartásával) a `Super + Alt + F` billentyűkkel, illetve teljes képernyőre egy ablakon belül a `Super + Ctrl + F` billentyűkkel (jó a YouTube-hoz!).

### Dwindle és scrolling elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkaterületen megnyitott összes ablakodat mindig láthatóan tartja, még akkor is, ha ehhez össze kell zsugorítania őket.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet scrolling elrendezésűvé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé teheted, ahol az ablakok szabadon átfedik egymást, és te magad helyezed el őket.

A `Super + L` megnyomása egyetlen munkaterületet lebegővé alakít, újbóli megnyomása scrollinggá alakítja, harmadik megnyomása pedig visszaállítja dwindle-re. A `Super + Alt + L` a másik irányban halad végig rajtuk. Az az ablak, amely amúgy is lebeg — amelyet a `Super + T` billentyűkkel pattintottál ki, vagy egy alkalmazás, amely mindig lebegve nyílik meg — lebegő marad, amikor a munkaterület visszaáll csempézésre. A felső sáv az éppen használt munkaterületet az elrendezésével jelöli: négyzettel a dwindle-t, háromszöggel a lebegőt és körrel a scrollingot. Erre a jelre kattintva is végigléptethetsz az elrendezésen, és ugyanezt teszi a kijelzőgomb is azokon a laptopokon, amelyeken van ilyen.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A választás munkaterületenként történik, és megmarad. Így az 1. munkaterületet dwindle-en tarthatod böngészéshez, a 2. munkaterületet pedig scrollingon kódoláshoz, és újraindítás után is így térnek vissza.

Ha a scrolling elrendezést szeretnéd alapértelmezettként használni, ezt a `~/.config/hypr/looknfeel.lua` fájlban állíthatod be:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebegő munkaterületek

Egy lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te magad mozgatod és méretezed őket. Minden ablak címsort kap a témád színeiben, gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. A `Super + M` az éppen fókuszban lévő ablakot is minimalizálja. A minimalizált ablak a dockban várakozik; kattints az alkalmazására, hogy visszahozd. Kattints egy ablakra, hogy előtérbe hozd. Bármelyik széléről vagy sarkáról átméretezheted. Kattints duplán egy címsorra, hogy maximalizáld az ablakot, miközben a felső sáv látható marad, és kattints duplán újra, hogy visszakapd a régi méretét. A Chrome és más Chromium-alapú böngészők, a Disks és a Document Viewer kihagyják a címsort, és helyette saját fejlécüket használják; a `Super + Alt + F` maximalizálja őket, a `Super + M` pedig minimalizálja őket.

Minden munkaterületnek van dockja, a rögzített alkalmazásaiddal, mindennel, ami éppen fut, és minden alkalmazás rácsával az alkalmazások gomb mögött, amelyet a `Super + Alt + Space` és az Omarchy menüben az _Apps_ is megnyit. Kattints jobb gombbal egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt az eltávolításához. Kattints egy alkalmazásra a megnyitásához, vagy hogy előtérbe hozd az ablakát; kattints újra, hogy végigléptess az ablakain. A Files csak az éppen használt munkaterületről hoz vissza egy ablakot, egyébként újat nyit, a Terminal és az Agent pedig mindig újat indít, bár egy minimalizált ablak jön vissza először. A középső kattintás új ablakot nyit. Húzz egy ikont a dock mentén a mozgatásához; ha egy futó alkalmazást a többi közé húzol, ott marad. Kattints jobb gombbal, hogy egy alkalmazást a dockban tarts, kivegyél onnan, vagy kilépj belőle. A dock kint marad, amíg egy munkaterület üres, és amint a munkaterületen ablak van, elrejtőzik, amíg a mutató el nem éri a szélét. A teljes képernyős ablak teljesen elrejti. Húzd az alkalmazások gombot a képernyő egy másik széle felé, hogy oda mozgasd a dockot. Kattints rá jobb gombbal a _Position_ opcióért, hogy szélt válassz, a _Layout_ opcióért, hogy az alapértelmezett elrendezést úgy állítsd be, ahogyan az _Appearance > Workspace Layout_ teszi, és a _Visibility_ opcióért, hogy a dock mindig bekapcsolva maradjon, az első alkalmazás elrejtse, vagy mindig rejtve maradjon. Az `omarchy dock visibility always` terminálból állítja be ezt. A pozíció az _Appearance > Dock > Dock Position_ alatt is megtalálható, és az `omarchy dock position left` terminálból állítja be. A dockban tartott alkalmazások halványak, amíg nem futnak. A dock kikapcsolásához használd az _Appearance > Dock > Dock Visibility > Disable Dock_ opciót vagy az `omarchy dock visibility off` parancsot.

Az új munkaterületek, és azok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkkel, az alapértelmezett elrendezést használják. Az alapértelmezett megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg az, amelyiken ablakok vannak, megtartja a meglévő elrendezését. A dockba minimalizált ablak továbbra is ablaknak számít azon a munkaterületen, amelyet elhagyott. Válaszd ki az _Appearance > Workspace Layout_ alatt: Tiling, Floating vagy Scrolling. Az `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

### Ablakok csoportosítása

Az ablakok a `Super + G` billentyűkkel csoportosíthatók. Amint egy csoportban vagy, minden ablak, amelyet ennek aktív állapotában indítasz, a csoporthoz fog tartozni. A `Super + Ctrl + Arrow Left/Right` billentyűkkel mozoghatsz e csoportosított ablakok között, vagy a `Super + Alt + 1/2/3/4` billentyűkkel közvetlenül a csoportosított ablakokra léphetsz sorrendben.

Egy ablakot a `Super + Alt + G` billentyűkkel mozgathatsz ki a csoportosításból, vagy a `Super + G` újbóli megnyomásával az egész csoportot feloszlathatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkkel mozgathatod be a csoportba.

### Ablakok kipattintása

A `Super + O` billentyűkkel kipattinthatsz egy ablakot a munkaterülethez rendeltségéből. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely az éppen használt munkaterület fölé rétegződik. A rajta lévő dolgokat a `Super + S` billentyűkkel éred el, ablakokat pedig a `Super + Alt + S` billentyűkkel helyezel oda.

Jól működik vezérlőkhöz vagy egy terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely az éppen használt munkaterület fölé ereszkedik le. A `Super + the key above Tab` billentyűkkel kapcsolhatod be és ki (US kiosztásokon a grave), ablakot pedig a `Super + Shift + the key above Tab` billentyűkkel helyezhetsz oda.

Amikor először nyílik meg, elindítja az alapértelmezett agentedet, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként ereszkedik le, ahelyett, hogy átérné a képernyőt. Tégy rá egy második alkalmazást, és visszanyeri a teljes szélességet, így a kettőnek van helye egymás mellett ülni.

Ahhoz, hogy egy ablakot lemozgass akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkaterületre valamivel, mint a `Super + Shift + 1`.

### Kell egy kis idő, amíg megszokod!

Kell egy kis idő, amíg megszokod, hogy így navigálj az asztalodon, de ha egyszer megszokod, nehéz lesz visszatérni egy hagyományos, egérvezérelt asztali élményhez!
