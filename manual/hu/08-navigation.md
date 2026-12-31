# Ablakok és munkaterületek

Az Omarchy egy csempéző asztali környezet: az ablakok úgy rendeződnek el, hogy kitöltsék a képernyőt, ahelyett hogy átfednék egymást, és a billentyűzetről mozogsz közöttük, valamint a munkaterületek (virtuális asztalok) között. Az Omarchyban minden a billentyűzeten keresztül történik. _MINDEN!_

A leggyorsabb módja, hogy megtanuld, ha hagyod, hogy Omi megmutassa neked: válaszd a _Learn > Tour with Omi_ lehetőséget az Omarchy menüben, vagy kattints arra az értesítésre, amelyet új telepítéskor kapsz. Megnyit néhány alkalmazást, ide-oda mozgatja őket, majd hagyja, hogy te magad próbáld ki a gyorsbillentyűket. Néhány percet vesz igénybe, bekapcsolja a hangot, ha némítva van, és a `Super + D` billentyűkombinációval áll le.

Amikor a rendszer először elindul, egy üres munkaterületet kapsz a felső sávval és a dockkal, és kattinthatsz egy alkalmazásra a dockban vagy az Omarchy logóra a felső sávban. De a gyors mód az, ha megnyomod a `Super + Space` billentyűkombinációt az Omarchy menü előhívásához, és innen szinte mindent megtehetsz.

![Egy üres munkaterület a felső sávval felül és a rögzített alkalmazások dockjával alul](images/navigation-dock.webp)

De az Omarchy menünek még csak nem is az a rendeltetése, hogy az esetek többségében ez legyen a rendszer kezelésének fő módja. Ennél gyorsabb is lehetsz! Az összes legfontosabb alkalmazás közvetlenül egyedi gyorsbillentyűkhöz van kötve. A terminált a `Super + Return` billentyűkombinációval, a böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld meg az egyiket a másik után megtenni, és látni fogod a Hyprland csempézésének varázsát működés közben:

![Egy böngésző és egy terminál egymás mellé csempézve](images/navigation-browser-terminal.webp)

Ezután megnyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymás fölé rakd őket:

![A böngésző a terminál fölé rakva](images/navigation-stacked.webp)

Nyomd meg ismét a `Super + J` billentyűkombinációt, hogy visszaállítsd őket egymás melletti helyzetükbe. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt a böngészőben az ablakok felcseréléséhez.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity Monitor elindításához. Ez lebegő ablakként jelenik meg, címsorral, amelynél fogva húzhatod, valamint gombokkal a minimalizálásához, maximalizálásához, csempézéséhez és bezárásához. Minden lebegő ablak kap egyet, bárhol is legyen. Csempézheted a csempézés gombjával vagy a `Super + T` billentyűkombinációval (és nyomd meg ismét, hogy újra lebegő legyen, mivel a csempézett ablaknak nincs címsora). Most nyomd meg a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezésed lesz:

![Négy csempézett ablak: böngésző, terminál, tevékenységfigyelő és fájlkezelő](images/navigation-fourway-tiling.webp)

### Közlekedés

Ezek azok a gyorsbillentyűk, amelyeket egész nap használni fogsz. A teljes lista a [gyorsbillentyűk](10-hotkeys.md) között található, és a `Super + K` megjeleníti a képernyőn.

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

### Több monitor esetén

Több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterületei vannak, és minden monitor felső sávja a saját munkaterületeit és azt mutatja, amelyet éppen megjelenít.

- A `Super + 2` annak a monitornak a második munkaterületére visz, amelyen éppen vagy.
- A `Super + Tab` végigléptet annak a monitornak a munkaterületein, amelyen éppen vagy.
- A `Super + Shift + Ctrl + Arrows` áthelyezi azt az ablakot, amelyen éppen vagy, az abban az irányban lévő monitorra, az általa megjelenített munkaterületre.
- A `Super + Shift + Alt + Arrows` áthelyezi azt a munkaterületet, amelyen éppen vagy, az abban az irányban lévő monitorra, ahol ugyanazt a számot veszi fel, ha szabad.

A monitor megtartja a munkaterületeit, amikor kihúzod: azok csatlakoznak egy másik képernyő munkaterületeihez, az ott már meglévők után számozva, és visszakerülnek régi számaik alá, amikor a monitor visszatér.

### Dwindle és görgető elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkaterületen megnyitott összes ablakodat folyamatosan láthatóan tartja, még akkor is, ha ehhez le kell kicsinyítenie őket.

![A dwindle elrendezés három ablakkal, amelyek egy munkaterületen osztoznak](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkaterületet görgető elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl. Vagy lebegővé teheted, ahol az ablakok szabadon átfedik egymást, és te magad helyezed el őket.

![A görgető elrendezés két teljes magasságú ablakkal és egy értesítéssel, amely szerint a munkaterület elrendezése görgetőre van állítva](images/navigation-scrolling-layout.webp)

A `Super + L` megnyomása egyetlen munkaterületet lebegővé alakít, ismételt megnyomása görgetővé teszi, harmadik megnyomása pedig visszaviszi dwindle elrendezésbe. A `Super + Alt + L` a másik irányban halad végig rajtuk.

A felső sáv az elrendezésével jelöli azt a munkaterületet, amelyen éppen vagy: négyzettel a dwindle, háromszöggel a lebegő és körrel a görgető elrendezést. Erre a jelre kattintva szintén végigléptetheted az elrendezést, akárcsak a kijelző gombjával azokon a laptopokon, amelyeken van ilyen.

A választás munkaterületenként történik, és megmarad. Így az 1. munkaterületet dwindle elrendezésen tarthatod böngészéshez, a 2. munkaterületet pedig görgetőn kódoláshoz, és újraindítás után is így térnek vissza.

Az az ablak, amely egyébként is lebeg (amelyet a `Super + T` billentyűkombinációval emeltél ki, vagy egy olyan alkalmazás, amely mindig lebegve nyílik meg), lebegve marad, amikor a munkaterület visszavált csempézésre.

### Az alapértelmezett elrendezés

Az új munkaterületek, és minden olyan, amelynek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. Válaszd ki az _Appearance > Workspace Layout_ alatt: Tiling, Floating vagy Scrolling. A `omarchy hyprland workspace layout default scrolling` terminálból állítja be.

Az alapértelmezés megváltoztatása minden ablak nélküli munkaterületet visszaállít arra, míg az, amelyiken ablakok vannak, megtartja a meglévő elrendezését. A dockba minimalizált ablak továbbra is annak a munkaterületnek az ablakaként számít, amelyet elhagyott.

### Lebegő munkaterületek

A lebegő munkaterület úgy működik, mint egy hagyományos asztal: az ablakok átfedik egymást, és te magad mozgatod és méretezed őket. Minden ablak a témád színeiben pompázó címsort kap, minimalizálás, maximalizálás, csempézés és bezárás gombokkal.

![Egy lebegő munkaterület átfedő ablakokkal, mindegyik címsorral, valamint minimalizálás, maximalizálás, csempézés és bezárás gombokkal](images/navigation-floating-workspace.webp)

- Kattints egy ablakra, hogy előtérbe hozd.
- Méretezd át bármelyik éléről vagy sarkáról.
- Kattints duplán egy címsorra az ablak maximalizálásához, miközben a felső sáv látható marad, és ismét a régi méretének visszaállításához.
- A `Super + M` szintén minimalizálja a fókuszban lévő ablakot. A minimalizált ablak a dockban várakozik; kattints az alkalmazására, hogy visszahozd.

A Chrome és más Chromium-alapú böngészők ugyanezt a címsort kapják, mert az Omarchy úgy állítja be őket, hogy a rendszer címsorát használják. Az a böngésző, amelyet visszaállítottál a saját keretére, kihagyja a címsort, és helyette a saját fejlécét használja; a `Super + Alt + F` maximalizálja, a `Super + M` pedig minimalizálja.

### A dock

Minden munkaterületnek van egy dockja a rögzített alkalmazásaiddal, mindennel, ami fut, és egy alkalmazások gombbal, amely minden alkalmazás rácsát megnyitja. A `Super + Alt + Space` és az Omarchy menüben az _Apps_ szintén megnyitja ezt a rácsot. A dock kint marad, amíg a munkaterület üres, és amint a munkaterületen ablak van, elrejtőzik, amíg a mutató el nem éri a szélét. A teljes képernyős ablak teljesen elrejti.

![A dock két csempézett ablak, a fájlkezelő és a Neovim fölött megjelenítve](images/navigation-dock-windows.webp)

![Az alkalmazások rácsa keresőmezővel és minden telepített alkalmazás ikonjával](images/navigation-apps-grid.webp)

| Tedd ezt | Ehhez |
| --- | --- |
| Kattints egy alkalmazásra | Nyisd meg, vagy hozd előtérbe az ablakát. Kattints ismét az ablakai közötti léptetéshez |
| Középső kattintás egy alkalmazásra | Nyiss meg egy új ablakot |
| Jobb kattintás egy alkalmazásra | Tartsd a dockban, vedd ki belőle, vagy lépj ki belőle |
| Húzz egy ikont a dock mentén | Mozgasd. Ha egy futó alkalmazást a többi közé húzol, ott marad |
| Húzd az alkalmazások gombot a képernyő egy másik széle felé | Mozgasd oda a dockot |
| Jobb kattintás az alkalmazások gombra | Állítsd be a _Position_, _Layout_, _Visibility_ és _Background_ értékeket |
| Jobb kattintás egy alkalmazásra a rácson, vagy nyomd meg a `Delete` billentyűt | Távolítsd el |

Néhány alkalmazás máshogy válaszol egy kattintásra. A Files csak arról a munkaterületről hoz vissza egy ablakot, amelyen éppen vagy, egyébként újat nyit. A Terminal és az Agent mindig újabb ablakot indít, bár egy minimalizált ablak jön vissza előbb. Azok az alkalmazások, amelyeket a dockban tartasz, elhalványulnak, amíg nem futnak.

Az alkalmazások gomb menüje, az Omarchy menüben az _Appearance_, és a terminálban kiadott parancsok mind ugyanazokat a beállításokat módosítják:

| Beállítás | Mit csinál | Az Omarchy menüben | Terminálból |
| --- | --- | --- | --- |
| _Position_ | Kiválasztja, a képernyő melyik szélén üljön a dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Beállítja [az alapértelmezett elrendezést](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | A dockot mindig bekapcsolva tartja, az első alkalmazással elrejti, vagy mindig rejtve tartja | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Az ikonokat mindig _Glassy_ vagy _Clear_ állapotban tartja | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Hacsak nem állítasz be hátteret, az ikonok csupaszon állnak egy üres munkaterületen, és egy üveges polcon, amely elhomályosítja, ami mögöttük van, amint a munkaterületen ablak van.

A dock kikapcsolásához használd az _Appearance > Dock > Visibility > Disable_ lehetőséget vagy a `omarchy dock visibility off` parancsot. Ezután csak akkor jön elő, amíg egy ablak minimalizálva van, hogy visszahozhasd azt az ablakot, hacsak a sávnak nincs [ablaklistája vagy menüsora](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Asztali ikonok

Az asztal alapból csupasz. Az _Appearance > Desktop Icons_ ikonokat helyez le annak bal vagy jobb oldalára a számítógépedhez, a saját mappádhoz, a dokumentumokhoz, a lemezhez, a hálózathoz, a böngészőhöz, a terminálhoz, a beállításokhoz és a kukához. Kattints duplán egyre a megnyitásához.

Ha csak néhányat szeretnél közülük, nevezd meg sorrendben azokat, amelyeket szeretnél:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Ablakok csoportosítása

A csoport több ablak, amelyek egyetlen csempén osztoznak, mint a fülek. Az ablakokat a `Super + G` billentyűkombinációval csoportosítod. Amint egy csoportban vagy, minden ablak, amelyet ennek aktív állapota alatt indítasz, a csoporthoz fog tartozni. E csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül sorrendben léphetsz a csoportosított ablakokra.

Egy ablakot a `Super + Alt + G` billentyűkombinációval mozgathatsz ki a csoportosításból, vagy a `Super + G` ismételt megnyomásával az egész csoportot szétbonthatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval mozgathatod be a csoportba.

### Ablakok kiemelése

Egy ablakot a `Super + O` billentyűkombinációval emelhetsz ki a munkaterület-kiosztásából. Ez rögzíti lebegő ablakként, amely követ téged bármelyik munkaterületre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

![A tevékenységfigyelő kiemelve és két csempézett ablak fölött lebegve](images/navigation-popped-window.webp)

### Scratchpad munkaterület

Van egy speciális, teljes méretű scratchpad munkaterület, amely rárakódik bármelyik munkaterületre, amelyen éppen vagy. Azon, ami rajta van, a `Super + S` billentyűkombinációval férsz hozzá, és a `Super + Alt + S` billentyűkombinációval helyezel oda ablakokat.

Jól működik vezérlőkhöz vagy egy terminálhoz, amellyel gyorsan szeretnél interakcióba lépni anélkül, hogy elhagynád az aktuális munkaterületet.

### Quake konzol

Végül van egy félmagasságú Quake konzol, amely legördül bármelyik munkaterület fölé, amelyen éppen vagy. A `Super + the key above Tab` billentyűkombinációval kapcsolhatod be és ki (US kiosztásokon a grave), és a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda egy ablakot.

Amikor először megnyílik, egy terminált indít. Ha inkább az alapértelmezett [agent](32-ai.md) lenne ott, válaszd ki a _Setup > Keyboard > Qconsole_ alatt. Azok a gépek, amelyeket azelőtt telepítettek, hogy ez a beállítás létezett volna, az agenten maradnak, amíg meg nem változtatod.

Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként gördül le, ahelyett hogy átívelne a képernyőn. Tégy rá egy második alkalmazást, és visszamegy teljes szélességre, hogy a kettőnek legyen helye egymás mellett ülni.

Ha egy ablakot le szeretnél mozgatni akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkaterületre valami olyasmivel, mint a `Super + Shift + 1`.

### Kell egy kis megszokás!

Kell egy kis idő, amíg megszokod, hogy így navigálj az asztalodon, de amint megszokod, nehéz lesz visszatérni a hagyományos, egérvezérelt asztali élményhez!
