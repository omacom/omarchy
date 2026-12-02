# Navigáció

Az Omarchyban minden billentyűzettel történik — _MINDEN!_ Amikor a rendszer először elindul, szó szerint semmit sem tudsz csinálni csak egérrel. De megnyomhatod a `Super + Space` billentyűkombinációt az Omarchy Menu előhívásához, és innen szinte mindent megtehetsz.

De az Omarchy menünek még csak nem is az a rendeltetése, hogy az legyen a rendszer kezelésének fő módja az idő nagy részében. Tudunk ennél gyorsabbak is lenni! Minden legfontosabb alkalmazás közvetlenül külön gyorsbillentyűkhöz van kötve. A terminált a `Super + Return` billentyűkombinációval, a böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld ki az egyiket a másik után, és meglátod a Hyprland csempézésének varázsát működés közben:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymásra rakd őket:

 ![navigation-stacked](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűkombinációt, hogy visszakerüljenek egymás mellé. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt, miközben a böngészőben vagy, az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity monitor elindításához. Ez lebegő ablakként jelenik meg, egy címsorral, amelynél fogva húzhatod, és gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkombinációval (és nyomd meg azt újra, hogy ismét lebegő legyen, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

A `Super + Arrow` billentyűkombinációval navigálsz az aktiválni kívánt ablakok között. Ez átváltja a fókuszt, és a kurzort az új alkalmazás közepére mozgatja. A képernyő szélén továbbmegy az azon az oldalon lévő monitorra.

Ha megnyomod a `Super + Shift + 2` billentyűkombinációt, az aktuálisan fókuszban lévő alkalmazást a második munkaterületre mozgatod. A `Super + Shift + 1` visszateszi. (A `Super + Shift + Alt + 2` pedig az aktuálisan fókuszban lévő alkalmazást a második munkaterületre mozgatja anélkül, hogy átváltana rá).

Több monitor esetén minden monitornak vannak saját, 1-től 10-ig terjedő munkaterületei. A `Super + 2` az aktuális monitor második munkaterületére visz, és minden monitor felső sávja a saját munkaterületeit mutatja, és azt, amelyiket éppen mutatja. A `Super + Tab` az aktuális monitor munkaterületei között lépeget. A `Super + Shift + Ctrl + Arrows` az aktuális ablakot az adott irányban lévő monitorra mozgatja, az ott éppen mutatott munkaterületre, a `Super + Shift + Alt + Arrows` pedig az aktuális munkaterületet mozgatja át az adott irányban lévő monitorra, ahol ugyanazt a számot kapja, ha az szabad. Egy monitor kihúzáskor megtartja a munkaterületeit: azok egy másik képernyő munkaterületeihez csatlakoznak, az ott már meglévők után számozva, és visszakerülnek a régi számaik alá, amikor a monitor visszatér.

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, átrendezheted, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

Egy ablakot a `Super + W` vagy a `Super + Q` billentyűkombinációval zársz be (az összes ablakot pedig a `Ctrl + Alt + Delete` billentyűkombinációval).

Teljes képernyőre is válthatsz a `Super + F` billentyűkombinációval, vagy akár csak teljes szélességre (a felső sáv megtartásával) a `Super + Alt + F` billentyűkombinációval, vagy teljes képernyőre egy ablakon belül a `Super + Ctrl + F` billentyűkombinációval (jó a YouTube-hoz!).

### Dwindle és scrolling elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkaterületen megnyitott összes ablakodat mindig láthatóan tartja, még akkor is, ha ehhez össze kell zsugorítania őket.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet scrolling elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé is teheted, ahol az ablakok szabadon átfedik egymást, és te magad helyezed el őket.

A `Super + L` megnyomása egyetlen munkaterületet lebegővé tesz, újbóli megnyomása scrollinggá alakítja, harmadik megnyomása pedig visszateszi dwindle-be. A `Super + Alt + L` a másik irányban megy végig rajtuk. Az az ablak, amely amúgy is lebeg — amelyet a `Super + T` billentyűkombinációval pattintottál ki, vagy egy olyan alkalmazás, amely mindig lebegve nyílik meg — lebegő marad, amikor a munkaterület visszavált csempézésre. A felső sáv az aktuális munkaterületet az elrendezésével jelöli: négyzet a dwindle, háromszög a lebegő, kör pedig a scrolling esetén. Erre a jelre kattintva szintén lépegethetsz az elrendezések között, és ugyanezt teszi a kijelző gombja is azokon a laptopokon, amelyeken van ilyen.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A választás munkaterületenként érvényes, és megmarad. Így az 1. munkaterületet dwindle-en tarthatod böngészéshez, a 2. munkaterületet scrollingen kódoláshoz, és újraindítás után is így térnek vissza.

Ha a scrolling elrendezést szeretnéd alapértelmezettként használni, ezt a `~/.config/hypr/looknfeel.lua` fájlban állíthatod be:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebegő munkaterületek

Egy lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te magad mozgatod és méretezed őket. Minden ablak a témád színeiben pompázó címsort kap, minimalizáló, maximalizáló, csempéző és bezáró gombokkal. A `Super + M` szintén minimalizálja a fókuszban lévő ablakot. Egy minimalizált ablak a dockban várakozik; kattints az alkalmazására, hogy visszahozd. Kattints egy ablakra, hogy előtérbe hozd. Bármely szélétől vagy sarkától átméretezheted. Kattints duplán egy címsorra az ablak maximalizálásához a felső sáv láthatóságának megtartása mellett, és ismét a régi méretének visszaállításához. A Chrome és más Chromium-alapú böngészők, a Disks és a Document Viewer kihagyják a címsort, és helyette a saját fejlécüket használják; a `Super + Alt + F` maximalizálja őket, a `Super + M` pedig minimalizálja őket.

Minden munkaterületnek van dockja, a rögzített alkalmazásaiddal, mindennel, ami fut, és minden alkalmazás rácsával az alkalmazások gombja mögött, amelyet a `Super + Alt + Space` és az Omarchy menüben az _Apps_ is megnyit. Kattints jobb gombbal egy alkalmazásra a rácsban, vagy nyomd meg a `Delete` billentyűt az eltávolításához. Kattints egy alkalmazásra a megnyitásához, vagy az ablakának előtérbe hozásához; kattints újra az ablakai közötti lépegetéshez. A Files csak az aktuális munkaterületről hoz vissza egy ablakot, egyébként újat nyit, a Terminal és az Agent pedig mindig újabbat indít, bár egy minimalizált ablak jön vissza először. A középső kattintás új ablakot nyit. Húzz egy ikont a dock mentén a mozgatásához; egy futó alkalmazás behúzása a többi közé ott tartja azt. Kattints jobb gombbal, hogy egy alkalmazást a dockban tarts, kivegyél onnan, vagy kilépj belőle. A dock kint marad, amíg egy munkaterület üres, és amint a munkaterületen van egy ablak, elrejtőzik, amíg a mutató el nem éri a szélét. Egy teljes képernyős ablak teljesen elrejti. Húzd az alkalmazások gombját a képernyő egy másik széle felé, hogy a dockot oda mozgazsd. Kattints rá jobb gombbal a _Position_ lehetőségért, egy szél kiválasztásához, a _Layout_ lehetőségért, az alapértelmezett elrendezés beállításához úgy, ahogyan az _Appearance > Workspace Layout_ teszi, és a _Visibility_ lehetőségért, a dock mindig bekapcsolva tartásához, az első alkalmazással való elrejtéséhez, vagy mindig rejtve tartásához. Az `omarchy dock visibility always` terminálból állítja be ezt. Az ikonok üres munkaterületen csupaszon állnak, és egy üveges polcon, amely elhomályosítja, ami mögöttük van, amint a munkaterületen van egy ablak; az ugyanebben a menüben lévő _Background_ ehelyett mindig _Glassy_ vagy _Clear_ értéken tartja őket, ahogyan az _Appearance > Dock > Dock Background_ és az `omarchy dock background glassy` is teszi. A pozíció az _Appearance > Dock > Dock Position_ alatt is megtalálható, és az `omarchy dock position left` terminálból állítja be. A dockban tartott alkalmazások elhalványulnak, amíg nem futnak. A dock kikapcsolásához használd az _Appearance > Dock > Dock Visibility > Disable Dock_ lehetőséget vagy az `omarchy dock visibility off` parancsot.

Az új munkaterületek, és azok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. Az alapértelmezett módosítása minden ablak nélküli munkaterületet visszaállít arra, míg az, amelyiken ablakok vannak, megtartja a meglévő elrendezését. A dockba minimalizált ablak továbbra is az elhagyott munkaterületen lévő ablaknak számít. Válaszd ki az _Appearance > Workspace Layout_ alatt: Tiling, Floating vagy Scrolling. Az `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

### Ablakok csoportosítása

Az ablakok a `Super + G` billentyűkombinációval csoportosíthatók. Amint egy csoportban vagy, minden olyan ablak, amelyet ennek aktív állapotában indítasz, a csoporthoz tartozik. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval mozoghatsz, hogy közvetlenül, sorrendben a csoportosított ablakokra ugorj.

Egy ablakot a `Super + Alt + G` billentyűkombinációval mozgathatsz ki a csoportosításból, vagy a `Super + G` ismételt megnyomásával az egész csoportot feloszlathatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval mozgathatod be a csoportba.

### Ablakok kipattintása

A `Super + O` billentyűkombinációval kipattinthatsz egy ablakot a munkaterület-kiosztásából. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkaterületre is mész. Kiváló videolejátszókhoz és hasonlókhoz.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely az aktuális munkaterület fölé rétegződik. Az azon lévő dolgokat a `Super + S` billentyűkombinációval éred el, és az ablakokat a `Super + Alt + S` billentyűkombinációval helyezed oda.

Jól működik vezérlők vagy egy terminál esetén, amelyekkel gyorsan szeretnél foglalkozni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely az aktuális munkaterület fölött gördül le. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod be és ki (az amerikai kiosztásokon a grave), és a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda egy ablakot.

Amikor először nyílik meg, elindítja az alapértelmezett agentedet, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként gördül le, ahelyett hogy átérné a képernyőt. Tegyél rá egy második alkalmazást, és visszavált a teljes szélességre, így a kettőnek van helye egymás mellett ülni.

Egy ablaknak a scratchpadről vagy a konzolról való elmozgatásához küldd közvetlenül egy másik munkaterületre valami olyasmivel, mint a `Super + Shift + 1`.

### Kell egy kis megszokás!

Kell egy kis idő, amíg megszokod, hogy így navigálj az asztalodon, de ha egyszer megszokod, nehéz lesz visszatérni a hagyományos, egérvezérelt asztali élményhez!
