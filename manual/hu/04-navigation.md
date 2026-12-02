# Navigáció

Minden az Omarchyban billentyűzettel történik — _MINDEN!_ Amikor a rendszer először elindul, egérrel szó szerint semmit sem tudsz csinálni. De megnyomhatod a `Super + Space` billentyűkombinációt az Omarchy menü előhívásához, és innen szinte mindent meg tudsz tenni.

De az Omarchy menünek még csak nem is az a rendeltetése, hogy az idő nagy részében ez legyen a rendszer kezelésének fő módja. Tudunk ennél gyorsabbak is lenni! Minden legfontosabb alkalmazás közvetlenül külön gyorsbillentyűhöz van kötve. A terminált a `Super + Return`, a böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld ki az egyiket a másik után, és meglátod a Hyprland csempézésének varázsát működés közben:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymásra rakd őket:

 ![navigation-stacked](images/navigation-stacked.webp)

Nyomd meg ismét a `Super + J` billentyűkombinációt, hogy visszaállítsd őket az egymás melletti helyzetükbe. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt a böngészőben az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity monitor indításához. Ez lebegő ablakként jelenik meg, címsorral, amelynél fogva elhúzhatod, és gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. Minden lebegő ablak kap egyet, bárhol is legyen. A csempézés gombjával vagy a `Super + T` billentyűkombinációval csempézheted (és ha újra megnyomod, ismét lebegővé válik, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

A `Super + Arrow` billentyűkombinációval navigálhatsz az ablakok között, amelyiket aktívvá akarod tenni. Ez átváltja a fókuszt, és a kurzort az új alkalmazás közepére mozgatja. A képernyő szélén továbbmegy az azon az oldalon lévő monitorra.

Ha megnyomod a `Super + Shift + 2` billentyűkombinációt, az éppen fókuszban lévő alkalmazást a második munkaterületre mozgatod. A `Super + Shift + 1` visszateszi. (A `Super + Shift + Alt + 2` pedig az éppen fókuszban lévő alkalmazást a második munkaterületre mozgatja anélkül, hogy átváltana rá.)

Egynél több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak. A `Super + 2` az éppen használt monitor második munkaterületére visz, és minden monitor felső sávja a saját munkaterületeit mutatja, valamint azt, amelyiket éppen megjeleníti. A `Super + Tab` végigléptet az éppen használt monitor munkaterületein. A `Super + Shift + Ctrl + Arrows` az éppen használt ablakot az adott irányban lévő monitorra, az ott éppen megjelenített munkaterületre mozgatja, a `Super + Shift + Alt + Arrows` pedig az éppen használt munkaterületet mozgatja át az adott irányban lévő monitorra, ahol ugyanazt a számot veszi fel, ha az szabad. A monitor kihúzáskor megtartja a munkaterületeit: azok csatlakoznak egy másik képernyőéhez, az ott már meglévők után számozva, és amikor a monitor visszatér, visszakapják a régi számukat.

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, átrendezheted, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

Egy ablakot a `Super + W` vagy a `Super + Q` billentyűkombinációval zársz be (az összes ablakot pedig a `Ctrl + Alt + Delete` billentyűkombinációval).

Teljes képernyőre is válthatsz a `Super + F` billentyűkombinációval, vagy akár csak teljes szélességre (a felső sáv megtartásával) a `Super + Alt + F` billentyűkombinációval, illetve teljes képernyőre egy ablakon belül a `Super + Ctrl + F` billentyűkombinációval (YouTube-hoz jó!).

### Dwindle kontra görgetős elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkaterületen minden megnyitott ablakot mindig láthatóan tart, még akkor is, ha ehhez össze kell zsugorítania őket.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgetős elrendezésűvé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé is teheted, ahol az ablakok szabadon átfedik egymást, és te magad helyezed el őket.

A `Super + L` megnyomása egyetlen munkaterületet lebegővé alakít, ismételt megnyomása görgetőssé alakítja, egy harmadik megnyomás pedig visszaállítja dwindle-re. A `Super + Alt + L` a másik irányban megy végig rajtuk. Egy ablak, amely amúgy is lebeg — amelyet a `Super + T` billentyűkombinációval pattintottál ki, vagy egy alkalmazás, amely mindig lebegve nyílik meg — lebegő marad, amikor a munkaterület visszavált csempézésre. A felső sáv az éppen használt munkaterületet az elrendezésével jelöli: négyzettel a dwindle-t, háromszöggel a lebegőt és körrel a görgetőst. Erre a jelre kattintva is végigléptethetsz az elrendezésen, és ugyanezt teszi a kijelző gombja is azokon a laptopokon, amelyeken van ilyen.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A választás munkaterületenként történik, és megmarad. Így az 1-es munkaterületet megtarthatod dwindle-ön böngészéshez, a 2-es munkaterületet pedig görgetősön kódoláshoz, és újraindítás után is így térnek vissza.

Ha a görgetős elrendezést kívánod alapértelmezettként használni, ezt a `~/.config/hypr/looknfeel.lua` fájlban állíthatod be:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebegő munkaterületek

Egy lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te magad mozgatod és méretezed őket. Minden ablak a témád színeiben pompázó címsort kap, gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. A `Super + M` az éppen fókuszban lévő ablakot is minimalizálja. A minimalizált ablak a dokkban vár; kattints az alkalmazására, hogy visszahozd. Kattints egy ablakra, hogy előtérbe hozd. Bármelyik szélénél vagy sarkánál átméretezheted. Kattints duplán egy címsorra az ablak maximalizálásához úgy, hogy a felső sáv látható maradjon, és ismét a régi méretének visszakapásához. A Chrome és más Chromium-alapú böngészők, a Disks és a Document Viewer kihagyják a címsort, és helyette a saját fejlécüket használják; a `Super + Alt + F` maximalizálja őket, a `Super + M` pedig minimalizálja őket.

Minden munkaterületnek van dokkja, a rögzített alkalmazásaiddal, mindennel, ami fut, és minden alkalmazás rácsával az alkalmazások gombja mögött, amelyet a `Super + Alt + Space` és az Omarchy menüben az _Apps_ is megnyit. Kattints jobb gombbal egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt az eltávolításához. Kattints egy alkalmazásra a megnyitásához, vagy az ablakának előtérbe hozásához; kattints ismét az ablakai közötti léptetéshez. A Files csak az éppen használt munkaterületről hoz vissza egy ablakot, egyébként újat nyit, a Terminal és az Agent pedig mindig újat indít, bár egy minimalizált ablak jön vissza először. A középső kattintás új ablakot nyit. Húzz egy ikont a dokk mentén az áthelyezéséhez; egy futó alkalmazás behúzása a többi közé ott tartja azt. Kattints jobb gombbal egy alkalmazás dokkban tartásához, onnan való kivételéhez vagy belőle való kilépéshez. A dokk kint marad, amíg egy munkaterület üres, és amint a munkaterületen van egy ablak, elrejtőzik, amíg a mutató el nem éri a szélét. Egy teljes képernyős ablak teljesen elrejti. Húzd az alkalmazások gombját a képernyő egy másik széle felé a dokk oda mozgatásához. Kattints rá jobb gombbal a _Position_ pontért egy szél kiválasztásához, a _Layout_ pontért az alapértelmezett elrendezés beállításához, ahogyan az _Appearance > Workspace Layout_ teszi, és a _Visibility_ pontért, hogy a dokk mindig bekapcsolva maradjon, az első alkalmazás elrejtse, vagy mindig rejtve maradjon. Az `omarchy dock visibility always` terminálból állítja be ezt. Az ikonok csupaszon állnak azon, ami mögöttük van; ugyanabban a menüben a _Backdrop_ elmosott polcot tesz alájuk, ahogyan az _Appearance > Dock > Dock Backdrop_ és az `omarchy dock backdrop on` teszi. A pozíció szintén az _Appearance > Dock > Dock Position_ alatt található, és az `omarchy dock position left` terminálból állítja be. Azok az alkalmazások, amelyeket a dokkban tartasz, elhalványulnak, amíg nem futnak. A dokk kikapcsolásához használd az _Appearance > Dock > Dock Visibility > Disable Dock_ pontot vagy az `omarchy dock visibility off` parancsot.

Az új munkaterületek, és minden olyan, amelynek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. Az alapértelmezett megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg egy ablakokkal rendelkező megtartja a meglévő elrendezését. Egy dokkba minimalizált ablak továbbra is ablaknak számít azon a munkaterületen, amelyet elhagyott. Az _Appearance > Workspace Layout_ alatt választhatod ki: Tiling, Floating vagy Scrolling. Az `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

### Ablakok csoportosítása

Az ablakok a `Super + G` billentyűkombinációval csoportosíthatók. Amint egy csoportban vagy, minden ablak, amelyet ennek aktív állapota közben indítasz, a csoporthoz tartozik. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül a csoportosított ablakokhoz léphetsz sorrendben.

Egy ablakot a `Super + Alt + G` billentyűkombinációval mozgathatsz ki a csoportosításból, vagy a `Super + G` ismételt megnyomásával az egész csoportot szétbonthatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval mozgathatod be a csoportba.

### Ablakok kipattintása

Egy ablakot a `Super + O` billentyűkombinációval kipattinthatsz a munkaterületi elhelyezéséből. Ezzel lebegő ablakként rögzíted, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy különleges, teljes méretű scratchpad munkaterület, amely rárakódik bármelyik éppen használt munkaterületre. A rajta lévőkhöz a `Super + S` billentyűkombinációval férsz hozzá, és a `Super + Alt + S` billentyűkombinációval helyezel oda ablakokat.

Jól működik vezérlőkhöz vagy egy terminálhoz, amellyel gyorsan akarsz interakcióba lépni anélkül, hogy elhagynád az éppen használt munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely leernyőzik bármelyik éppen használt munkaterület fölé. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod ki és be (amerikai kiosztásokon a grave), és a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda egy ablakot.

Amikor először megnyílik, elindítja az alapértelmezett agentedet, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként ereszkedik le, ahelyett hogy átérné a képernyőt. Tégy rá egy második alkalmazást, és visszavált teljes szélességre, így a kettőnek van helye egymás mellett elhelyezkedni.

Egy ablaknak akár a scratchpadről, akár a konzolról való elmozgatásához küldd közvetlenül egy másik munkaterületre valami olyasmivel, mint a `Super + Shift + 1`.

### Kell egy kis megszokás!

Kell egy kis idő, amíg megszokod, hogy így navigálsz az asztalodon, de amint megszokod, nehéz lesz visszatérni egy hagyományos, egérvezérelt asztali élményhez!
