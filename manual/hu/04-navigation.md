# Navigáció

Omarchyban minden billentyűzettel történik — _MINDEN!_ Amikor a rendszer először elindul, szó szerint semmit sem tudsz csinálni csak egérrel. De megnyomhatod a `Super + Space` billentyűkombinációt az Omarchy Menu előhívásához, és innen szinte mindent megtehetsz.

De az Omarchy menünek még csak nem is szánták azt, hogy a legtöbb esetben ez legyen a rendszer kezelésének fő módja. Tudunk ennél gyorsabbak lenni! Minden legfontosabb alkalmazás közvetlenül külön gyorsbillentyűkhöz van kötve. A terminált a `Super + Return` és a böngészőt a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld ki egymás után, és meglátod a Hyprland csempézése varázslatát működés közben:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymásra rakd őket:

 ![navigation-stacked](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűkombinációt, hogy visszaállítsd őket egymás melletti helyzetbe. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt a böngészőben az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity monitor elindításához. Ez lebegő ablakként jelenik meg, egy címsorral, amelynél fogva húzhatod, és gombokkal a minimalizálásához, maximalizálásához, csempézéséhez és bezárásához. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkombinációval (és nyomd meg újra, hogy ismét lebegő legyen, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Az ablakok között, amelyek közül az aktívat szeretnéd kiválasztani, a `Super + Arrow` billentyűkombinációval navigálsz. Ez átváltja a fókuszt, és a kurzort az új alkalmazás közepére mozgatja. A képernyő szélén átvisz az azon az oldalon lévő monitorra.

Ha megnyomod a `Super + Shift + 2` billentyűkombinációt, az aktuálisan fókuszált alkalmazást a második munkaterületre mozgatod. A `Super + Shift + 1` visszaviszi. (A `Super + Shift + Alt + 2` pedig az aktuálisan fókuszált alkalmazást a második munkaterületre mozgatja anélkül, hogy átváltana rá).

Egynél több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak. A `Super + 2` az éppen használt monitor második munkaterületére lép, és minden monitor felső sávja a saját munkaterületeit mutatja, és azt, amelyiket éppen megjeleníti. A `Super + Tab` végiglépeget az éppen használt monitor munkaterületei között. A `Super + Shift + Ctrl + Arrows` az éppen használt ablakot abba az irányba lévő monitorra mozgatja, az általa megjelenített munkaterületre, a `Super + Shift + Alt + Arrows` pedig az éppen használt munkaterületet mozgatja át abba az irányba lévő monitorra, ahol ugyanazt a számot veszi fel, ha szabad. Egy monitor megtartja a munkaterületeit, amikor kihúzod: egy másik képernyő munkaterületeihez csatlakoznak, az ott már meglévők után számozva, és régi számaik alá mennek vissza, amikor a monitor visszatér.

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, átrendezheted, hol helyezkedik el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

Egy ablakot a `Super + W` vagy a `Super + Q` billentyűkombinációval zársz be (az összes ablakot pedig a `Ctrl + Alt + Delete` billentyűkombinációval).

Teljes képernyőre is válthatsz a `Super + F` billentyűkombinációval, vagy akár csak teljes szélességre (a felső sáv megtartásával) a `Super + Alt + F` billentyűkombinációval, vagy teljes képernyőre egy ablakon belül a `Super + Ctrl + F` billentyűkombinációval (jó a YouTube-hoz!).

### Dwindle vs scrolling elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkaterületen megnyitott összes ablakodat mindig láthatóan tartja, még akkor is, ha ehhez össze kell zsugorítania őket.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet scrolling elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé teheted, ahol az ablakok szabadon átfedik egymást, és te helyezed el őket.

A `Super + L` megnyomása egyetlen munkaterületet lebegővé alakít, újbóli megnyomása scrollinggá alakítja, egy harmadik megnyomás pedig visszaállítja dwindle-re. A `Super + Alt + L` a másik irányban halad rajtuk végig. Egy ablak, amely amúgy is lebeg — egy olyan, amelyet a `Super + T` billentyűkombinációval pattintottál ki, vagy egy alkalmazás, amely mindig lebegve nyílik meg — lebegve marad, amikor a munkaterület visszamegy csempézésre. A felső sáv a használt munkaterületet az elrendezésével jelöli: egy négyzet a dwindle esetében, egy háromszög a lebegő esetében, és egy kör a scrolling esetében. Erre a jelre kattintva is végiglépegethetsz az elrendezésen, és így tesz a kijelző gomb is azokon a laptopokon, amelyeken van ilyen.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A választás munkaterületenként történik, és megmarad. Így az 1-es munkaterületet dwindle-en tarthatod böngészéshez, a 2-es munkaterületet scrollingen kódoláshoz, és újraindítás után is így térnek vissza.

Ha a scrolling elrendezést szeretnéd alapértelmezettként használni, azt a `~/.config/hypr/looknfeel.lua` fájlban állíthatod be:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebegő munkaterületek

Egy lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te mozgatod és méretezed őket. Minden ablak kap egy címsort a témád színeiben, gombokkal a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz. A `Super + M` a fókuszált ablakot is minimalizálja. Egy minimalizált ablak a dokkban várakozik; kattints az alkalmazására, hogy visszahozd. Kattints egy ablakra, hogy előtérbe hozd. Méretezd át bármelyik széléről vagy sarkáról. Kattints duplán egy címsorra az ablak maximalizálásához, miközben a felső sáv látható marad, és ismét a régi méretének visszakapásához. A Chrome és más Chromium-alapú böngészők, a Disks és a Document Viewer kihagyják a címsort, és helyette a saját fejlécüket használják; a `Super + Alt + F` maximalizálja őket, a `Super + M` pedig minimalizálja őket.

Minden munkaterületnek van egy dokkja, a rögzített alkalmazásaiddal, mindennel, ami fut, és minden alkalmazás rácsával az alkalmazások gombja mögött, amelyet a `Super + Alt + Space` és az Omarchy menüben az _Apps_ is megnyit. Kattints jobb gombbal egy alkalmazásra a rácsban, vagy nyomd meg a `Delete` billentyűt az eltávolításához. Kattints egy alkalmazásra a megnyitásához, vagy az ablakának előtérbe hozásához; kattints újra az ablakai közötti lépegetéshez. A Files csak arról a munkaterületről hoz vissza egy ablakot, amelyen éppen vagy, egyébként újat nyit, a Terminal és az Agent pedig mindig újabbat indít, bár egy minimalizált ablak jön vissza először. A középső kattintás új ablakot nyit. Húzz egy ikont a dokk mentén az áthelyezéséhez; ha egy futó alkalmazást a többi közé húzol, ott marad. Kattints jobb gombbal egy alkalmazás dokkban tartásához, onnan való kivételéhez vagy a kilépéshez belőle. A dokk kint marad, amíg egy munkaterület üres, és amint a munkaterületnek van ablaka, elrejtőzik, amíg a mutató el nem éri a szélét. Egy teljes képernyős ablak teljesen elrejti. Húzd az alkalmazások gombját a képernyő másik szélére, hogy a dokkot oda mozdítsd. Kattints rá jobb gombbal a _Position_ pontért egy szél kiválasztásához, a _Layout_ pontért az alapértelmezett elrendezés beállításához, ahogy az _Appearance > Workspace Layout_ teszi, és a _Visibility_ pontért, hogy a dokk mindig bekapcsolva maradjon, az első alkalmazás elrejtse, vagy mindig rejtve maradjon. Az `omarchy dock visibility always` ezt egy terminálból állítja be. Az ikonok egy üveges polcon állnak, amely elhomályosít mindent mögöttük; ugyanabban a menüben a _Background > Clear_ ehelyett csupaszon hagyja őket, ahogy az _Appearance > Dock > Dock Background > Clear Dock_ és az `omarchy dock background none` is teszi. A pozíció az _Appearance > Dock > Dock Position_ alatt is megtalálható, és az `omarchy dock position left` egy terminálból állítja be. A dokkban megtartott alkalmazások halványak, amíg nem futnak. A dokk kikapcsolásához használd az _Appearance > Dock > Dock Visibility > Disable Dock_ lehetőséget vagy az `omarchy dock visibility off` parancsot.

Az új munkaterületek, és azok, amelyeknek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. Az alapértelmezett megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg egy olyan, amelyen ablakok vannak, megtartja a meglévő elrendezését. Egy dokkba minimalizált ablak továbbra is annak a munkaterületnek az ablakaként számít, amelyet elhagyott. Válaszd ki az _Appearance > Workspace Layout_ alatt: Tiling, Floating vagy Scrolling. Az `omarchy hyprland workspace layout default scrolling` ezt egy terminálból állítja be.

### Ablakok csoportosítása

Az ablakokat a `Super + G` billentyűkombinációval lehet csoportosítani. Amint egy csoportban vagy, minden olyan ablak, amelyet ennek aktív állapotában indítasz, a csoporthoz tartozik. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül a csoportosított ablakokra léphetsz sorrendben.

Egy ablakot a `Super + Alt + G` billentyűkombinációval mozgathatsz ki a csoportosításból, vagy a `Super + G` ismételt megnyomásával az egész csoportot szétbonthatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval mozgathatod be a csoportba.

### Ablakok kipattintása

Egy ablakot a `Super + O` billentyűkombinációval kipattinthatsz a munkaterület-kiosztásából. Ez lebegő ablakként rögzíti, amely követ, bármelyik munkaterületre is mész. Kiváló videolejátszókhoz és hasonlókhoz.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely ráfedi azt a munkaterületet, amelyen éppen vagy. Az azon lévő dolgokat a `Super + S` billentyűkombinációval éred el, és a `Super + Alt + S` billentyűkombinációval helyezel oda ablakokat.

Jól működik vezérlőkhöz vagy egy terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake-konzol

Végül van egy félmagasságú Quake-konzol, amely legördül bármelyik munkaterület fölé, amelyen éppen vagy. A `Super + the key above Tab` billentyűkombinációval kapcsold be és ki (grave az US elrendezéseken), és a `Super + Shift + the key above Tab` billentyűkombinációval helyezz oda egy ablakot.

Amikor először nyílik meg, elindítja az alapértelmezett agented, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tartalmaz, középre helyezett panelként gördül le, ahelyett hogy átérné a képernyőt. Tégy rá egy második alkalmazást, és visszaáll teljes szélességre, hogy a kettőnek legyen helye egymás mellett ülni.

Egy ablaknak akár a scratchpadről, akár a konzolról való elmozdításához küldd közvetlenül egy másik munkaterületre valami olyasmivel, mint a `Super + Shift + 1`.

### Ezt meg kell szokni!

Kicsit eltart egy ideig megszokni, hogy így navigálsz az asztalodon, de ha egyszer megszokod, nehéz lesz visszatérni egy hagyományos, egérrel vezérelt asztali élményhez!
