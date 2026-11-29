# Navigáció

Az Omarchyban minden a billentyűzettel történik — _MINDEN!_ Amikor a rendszer először elindul, szó szerint semmit sem tudsz csinálni pusztán az egérrel. De megnyomhatod a `Super + Space` billentyűkombinációt az Omarchy Menu előhívásához, és innen szinte mindent meg tudsz tenni.

De az Omarchy menünek a legtöbb esetben még csak nem is az a rendeltetése, hogy a rendszer kezelésének fő módja legyen. Ennél gyorsabbak is tudunk lenni! Minden legfontosabb alkalmazás közvetlenül egyedi gyorsbillentyűkhöz van kötve. A terminált a `Super + Return`, a böngészőt a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld ki az egyiket a másik után, és látni fogod működés közben a Hyprland csempézésének varázsát:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyezés helyett egymásra halmozd őket:

 ![navigation-stacked](images/navigation-stacked.webp)

Nyomd meg újra a `Super + J` billentyűkombinációt, hogy visszaállítsd őket az egymás melletti helyzetükbe. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt a böngészőben az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity monitor elindításához. Ez lebegő ablakként jelenik meg, egy címsorral, amelynél fogva húzhatod, valamint gombokkal a minimalizálásához, maximalizálásához, csempézéséhez és bezárásához. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkombinációval (és nyomd meg újra, hogy ismét lebegővé tedd, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

A `Super + Arrow` billentyűkombinációval navigálsz az ablakok között, amelyiket aktívvá akarod tenni. Ez átváltja a fókuszt, és a kurzort az új alkalmazás közepére mozgatja. Egy képernyő szélén továbbhalad az azon az oldalon lévő monitorra.

Ha megnyomod a `Super + Shift + 2` billentyűkombinációt, az aktuálisan fókuszban lévő alkalmazást a második munkaterületre mozgatod. A `Super + Shift + 1` visszateszi. (A `Super + Shift + Alt + 2` pedig az aktuálisan fókuszban lévő alkalmazást a második munkaterületre mozgatja anélkül, hogy átváltana rá).

Több monitor esetén minden monitornak megvannak a saját 1-től 10-ig terjedő munkaterületei. A `Super + 2` annak a monitornak a második munkaterületére lép, amelyiken éppen vagy, és minden monitor felső sávja a saját munkaterületeit mutatja, valamint azt, amelyiket éppen megjeleníti. A `Super + Tab` végigléptet annak a monitornak a munkaterületein, amelyiken éppen vagy. A `Super + Shift + Ctrl + Arrows` az ablakot, amelyiken éppen vagy, az adott irányban lévő monitorra mozgatja, az általa éppen megjelenített munkaterületre, a `Super + Shift + Alt + Arrows` pedig a munkaterületet, amelyiken éppen vagy, átteszi az adott irányban lévő monitorra, ahol ugyanazt a számot veszi fel, ha az szabad. Egy monitor megtartja a munkaterületeit, amikor kihúzod: egy másik képernyő munkaterületeihez csatlakoznak, az ott már meglévők után számozva, és visszakapják a régi számaikat, amikor a monitor visszatér.

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, átrendezheted, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

Egy ablakot a `Super + W` vagy a `Super + Q` billentyűkombinációval zársz be (az összes ablakot pedig a `Ctrl + Alt + Delete` billentyűkombinációval).

Teljes képernyőre is válthatsz a `Super + F` billentyűkombinációval, vagy akár csak teljes szélességre (a felső sáv megtartásával) a `Super + Alt + F` billentyűkombinációval, vagy teljes képernyőre egy ablakon belül a `Super + Ctrl + F` billentyűkombinációval (jó a YouTube-hoz!).

### Dwindle kontra görgetős elrendezés

Az Omarchy alapértelmezett elrendezésének neve dwindle. Egyetlen munkaterületen minden megnyitott ablakot folyamatosan láthatóan tart, még akkor is, ha ehhez össze kell zsugorítania őket.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgetős elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé teheted, ahol az ablakok szabadon átfedik egymást, és te magad helyezed el őket.

A `Super + L` megnyomása egyetlen munkaterületet lebegővé tesz, újbóli megnyomása görgetőssé teszi, egy harmadik megnyomás pedig visszaállítja dwindle elrendezésre. A `Super + Alt + L` a másik irányban halad végig rajtuk. Egy ablak, amely amúgy is lebeg — egy olyan, amelyet a `Super + T` billentyűkombinációval pattintottál ki, vagy egy alkalmazás, amely mindig lebegve nyílik meg — lebegve marad, amikor a munkaterület visszatér a csempézéshez. A felső sáv az elrendezésével jelöli a munkaterületet, amelyiken éppen vagy: négyzettel a dwindle, háromszöggel a lebegő és körrel a görgetős elrendezést. Az adott jelre kattintás is végigléptet az elrendezéseken, és ugyanezt teszi a kijelző billentyűje is azokon a laptopokon, amelyeken van ilyen.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A választás munkaterületenként érvényes, és megmarad. Így az 1-es munkaterületet dwindle elrendezésen tarthatod böngészéshez, a 2-est pedig görgetősön kódoláshoz, és újraindítás után is így térnek vissza.

Ha a görgetős elrendezést szeretnéd alapértelmezettként használni, ezt a `~/.config/hypr/looknfeel.lua` fájlban állíthatod be:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Lebegő munkaterületek

Egy lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te magad mozgatod és méretezed őket. Minden ablak a témád színeiben pompázó címsort kap, a minimalizáláshoz, maximalizáláshoz, csempézéshez és bezáráshoz való gombokkal. A `Super + M` szintén minimalizálja a fókuszban lévő ablakot. Egy minimalizált ablak a dokkban vár; kattints az alkalmazására a visszahozásához. Kattints egy ablakra az előtérbe hozásához. Bármelyik szélétől vagy sarkától méretezd át. Kattints duplán egy címsorra az ablak maximalizálásához a felső sáv láthatóan tartása mellett, és ismét a régi méretének visszakapásához. A Chrome és más Chromium-alapú böngészők, a Disks és a Document Viewer kihagyják a címsort, és helyette a saját fejlécüket használják; a `Super + Alt + F` maximalizálja őket, a `Super + M` pedig minimalizálja őket.

Minden munkaterületnek van egy dokkja, a kitűzött alkalmazásaiddal, mindennel, ami fut, valamint minden alkalmazás rácsával az alkalmazások gombja mögött, amelyet a `Super + Alt + Space` és az Omarchy menüben az _Apps_ is megnyit. Kattints jobb gombbal egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt az eltávolításához. Kattints egy alkalmazásra a megnyitásához, vagy az ablakának előtérbe hozásához; kattints újra az ablakai közötti léptetéshez. A Files csak arról a munkaterületről hoz vissza egy ablakot, amelyiken éppen vagy, egyébként újat nyit, a Terminal és az Agent pedig mindig egy másikat indít, bár egy minimalizált ablak jön vissza elsőként. A középső kattintás új ablakot nyit. Húzz egy ikont a dokk mentén az áthelyezéséhez; egy futó alkalmazás behúzása a többi közé ott tartja azt. Kattints jobb gombbal egy alkalmazás dokkban tartásához, kivételéhez vagy kiléptetéséhez. A dokk kint marad, amíg egy munkaterület üres, és amint a munkaterületen van egy ablak, elrejtőzik, amíg a mutató el nem éri a szélét. Egy teljes képernyős ablak teljesen elrejti. Húzd az alkalmazások gombját a képernyő egy másik széle felé a dokk oda mozgatásához. Kattints rá jobb gombbal a _Position_ opcióért egy szél kiválasztásához, a _Layout_ opcióért az alapértelmezett elrendezés beállításához, ahogyan az _Appearance > Workspace Layout_ teszi, és a _Visibility_ opcióért, hogy a dokkot mindig bekapcsolva tartsd, az első alkalmazás rejtse el, vagy mindig rejtve tartsd. A `omarchy dock visibility always` ezt egy terminálból állítja be. A pozíció szintén az _Appearance > Dock > Dock Position_ alatt található, és a `omarchy dock position left` ezt egy terminálból állítja be. A dokkban tartott alkalmazások halványak, amíg nem futnak. Ha a dokkot lebegő munkaterületekre akarod korlátozni, használd az _Appearance > Dock > Dock Only on Floating_ opciót vagy a `omarchy dock tiling off` parancsot.

Az új munkaterületek, valamint minden olyan, amelynek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használja. Az alapértelmezett megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg egy olyan, amelyiken ablakok vannak, megtartja a meglévő elrendezését. Egy dokkba minimalizált ablak továbbra is ablaknak számít azon a munkaterületen, amelyet elhagyott. Válaszd ki az _Appearance > Workspace Layout_ alatt: Tiling, Floating vagy Scrolling. A `omarchy hyprland workspace layout default scrolling` ezt egy terminálból állítja be.

### Ablakok csoportosítása

Az ablakok a `Super + G` billentyűkombinációval csoportosíthatók. Amint egy csoportban vagy, minden ablak, amelyet ennek aktív állapotában indítasz, a csoporthoz fog tartozni. Ezek között a csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül, sorrendben léphetsz a csoportosított ablakokra.

Egy ablakot a `Super + Alt + G` billentyűkombinációval mozgathatsz ki a csoportosításból, vagy a `Super + G` újbóli megnyomásával az egész csoportot feloszlathatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval mozgathatod bele.

### Ablakok kipattintása

Egy ablakot a `Super + O` billentyűkombinációval pattinthatsz ki a munkaterülethez való hozzárendeléséből. Ez lebegő ablakként tűzi ki, amely követ téged, bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely rárakódik arra a munkaterületre, amelyiken éppen vagy. A rajta lévő dolgokat a `Super + S` billentyűkombinációval éred el, és a `Super + Alt + S` billentyűkombinációval helyezel oda ablakokat.

Jól működik olyan vezérlőkhöz vagy egy terminálhoz, amelyekkel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake-konzol

Végül van egy félmagasságú Quake-konzol, amely legördül arra a munkaterületre, amelyiken éppen vagy. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod ki és be (amerikai kiosztásokon a grave billentyűvel), és a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda egy ablakot.

Amikor először nyílik meg, elindítja az alapértelmezett agentedet, vagy megkér, hogy válassz egyet, ha még nem választottál. Amíg a konzol egyetlen ablakot tart, középre igazított panelként gördül le, ahelyett, hogy átfogná a képernyőt. Tegyél rá egy második alkalmazást, és visszavált teljes szélességre, hogy a kettőnek legyen helye egymás mellett elhelyezkedni.

Ha egy ablakot le akarsz mozgatni akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkaterületre, például a `Super + Shift + 1` billentyűkombinációval.

### Ezt meg kell szokni!

Eltart egy kis ideig, amíg megszokod, hogy így navigálj az asztalodon, de ha egyszer megszokod, nehéz lesz visszatérni egy hagyományos, egérvezérelt asztali élményhez!
