# Ablakok és munkaterek

Az Omarchy egy csempéző asztali környezet: az ablakok úgy rendezik el magukat, hogy kitöltsék a képernyőt, ahelyett hogy átfednék egymást, te pedig a billentyűzetről mozogsz közöttük, és ugyanígy a munkaterek (virtuális asztalok) között is. Az Omarchyban minden a billentyűzetről történik. _MINDEN!_

Amikor a rendszer először elindul, egy üres munkateret kapsz a felső sávval és a dockkal, és rákattinthatsz egy alkalmazásra a dockban vagy az Omarchy logóra a felső sávban. De a gyors megoldás az, ha lenyomod a `Super + Space` billentyűkombinációt az Omarchy menü előhívásához, és innen szinte mindent el tudsz intézni.

![Egy üres munkatér a felső sávval fent és a rögzített alkalmazások dockjával lent](images/navigation-dock.webp)

De az Omarchy menünek még csak nem is az a rendeltetése, hogy a legtöbb esetben ez legyen a rendszer kezelésének fő módja. Ennél gyorsabb is lehetsz! Az összes legfontosabb alkalmazás közvetlenül külön gyorsbillentyűkhöz van rendelve. A terminált a `Super + Return`, a böngészőt pedig a `Super + Shift + Return` billentyűkombinációval indítod. Próbáld ki az egyiket a másik után, és meglátod működés közben a Hyprland csempézésének varázsát:

![Egy böngésző és egy terminál egymás mellett csempézve](images/navigation-browser-terminal.webp)

Ezután lenyomhatod a `Super + J` billentyűkombinációt, hogy egymás mellé helyett egymásra rakd őket:

![A böngésző a terminál fölé rakva](images/navigation-stacked.webp)

Nyomd le újra a `Super + J` billentyűkombinációt, hogy visszaálljanak az egymás melletti helyzetükbe. Ezután próbáld ki a `Super + Shift + Arrow Right` billentyűkombinációt, miközben a böngészőben vagy, hogy felcseréld az ablakokat.

Most próbáld ki a `Super + Shift + T` billentyűkombinációt az Activity Monitor elindításához. Ez lebegő ablakként jelenik meg, egy címsorral, amelynél fogva húzhatod, valamint gombokkal a minimalizálásához, maximalizálásához, csempézéséhez és bezárásához. Minden lebegő ablak kap ilyet, bárhol is legyen. A csempézés gombjával vagy a `Super + T` billentyűkombinációval csempézheted (és ha újra lenyomod, ismét lebegő lesz, mivel egy csempézett ablaknak nincs címsora). Most nyomd le a `Super + Shift + F` billentyűkombinációt a fájlkezelő megnyitásához. Szép négyes elrendezést kapsz:

![Négy csempézett ablak: böngésző, terminál, Activity Monitor és fájlkezelő](images/navigation-fourway-tiling.webp)

### Mozgás

Ezeket a gyorsbillentyűket fogod egész nap használni. A teljes lista a [gyorsbillentyűk](10-hotkeys.md) oldalon található, a `Super + K` pedig megjeleníti a képernyőn.

| Gyorsbillentyű | Funkció |
| --- | --- |
| `Super + Arrow` | A fókusz áthelyezése az adott irányban lévő ablakra. A kurzor annak közepére ugrik, és a képernyő szélén a fókusz átkerül az azon az oldalon lévő monitorra |
| `Super + Shift + Arrow` | Az ablak felcserélése az adott irányban lévő ablakkal |
| `Super + 2` | Ugrás a második munkatérre |
| `Super + Shift + 2` | A fókuszban lévő ablak áthelyezése a második munkatérre (a `Super + Shift + 1` visszateszi) |
| `Super + Shift + Alt + 2` | A fókuszban lévő ablak áthelyezése a második munkatérre anélkül, hogy átváltanál rá |
| `Super + W` vagy `Super + Q` | Az ablak bezárása |
| `Ctrl + Alt + Delete` | Az összes ablak bezárása |
| `Super + F` | Teljes képernyő |
| `Super + Alt + F` | Teljes szélesség, a felső sáv megtartásával |
| `Super + Ctrl + F` | Teljes képernyő az ablakon belül (YouTube-hoz jó!) |

Ha lenyomva tartod a `Super` billentyűt, és az egérrel egy ablakra kattintasz, át tudod rendezni, hol helyezkedjen el. Ha lenyomva tartod a `Super` billentyűt, és az egér jobb gombját használod, szabadon átméretezheted az ablakot.

### Több monitor

Több monitor esetén minden monitornak saját 1-től 10-ig terjedő munkaterei vannak, és minden monitor felső sávja a saját munkatereit mutatja, valamint azt, amelyiket éppen megjeleníti.

- `Super + 2` az éppen használt monitor második munkaterére visz.
- `Super + Tab` végigléptet az éppen használt monitor munkaterein.
- `Super + Shift + Ctrl + Arrows` az éppen használt ablakot az adott irányban lévő monitorra helyezi át, annak éppen megjelenített munkaterére.
- `Super + Shift + Alt + Arrows` az éppen használt munkateret áthelyezi az adott irányban lévő monitorra, ahol ugyanazt a számot kapja, ha az szabad.

Egy monitor kihúzásakor is megtartja a munkatereit: azok csatlakoznak egy másik képernyő munkatereihez, annak már meglévő munkaterei után számozva, és visszakapják régi számaikat, amikor a monitor visszatér.

### Dwindle kontra görgető elrendezés

Az Omarchy alapértelmezett elrendezését dwindle-nek hívják. Egyetlen munkatér összes megnyitott ablakát folyamatosan láthatóan tartja, még akkor is, ha ehhez össze kell zsugorítania őket.

![A dwindle elrendezés három ablakkal, amelyek egy munkatéren osztoznak](images/navigation-dwindle-layout.webp)

De azt is választhatod, hogy egy munkateret görgető elrendezéssé alakítasz, ahol az ablakok egymás mellett sorakoznak, a kijelző látható szélén túl is. Vagy lebegővé is teheted, ahol az ablakok szabadon átfedik egymást, és te helyezed el őket.

![A görgető elrendezés két teljes magasságú ablakkal és egy értesítéssel, amely szerint a munkatér elrendezése görgetőre van állítva](images/navigation-scrolling-layout.webp)

A `Super + L` lenyomása egyetlen munkateret lebegővé alakít, újbóli lenyomása görgetővé alakítja, egy harmadik lenyomás pedig visszaállítja dwindle elrendezésre. A `Super + Alt + L` fordított irányban halad végig rajtuk.

A felső sáv az éppen használt munkateret az elrendezésével jelöli: egy négyzet a dwindle, egy háromszög a lebegő, és egy kör a görgető elrendezéshez. A jelölésre kattintás is lépteti az elrendezést, akárcsak a kijelzőgomb azokon a laptopokon, amelyeken van ilyen.

A választás munkaterenként érvényes, és megmarad. Így az 1. munkateret dwindle elrendezésen tarthatod böngészéshez, a 2. munkateret görgetőn kódoláshoz, és újraindítás után is így térnek vissza.

Egy olyan ablak, amely amúgy is lebeg (amelyet a `Super + T` billentyűkombinációval pattintottál ki, vagy egy olyan alkalmazás, amely mindig lebegve nyílik meg), lebegő marad, amikor a munkatér visszavált csempézésre.

### Az alapértelmezett elrendezés

Az új munkaterek, és minden olyan munkatér, amelynek nem adtál saját elrendezést a `Super + L` billentyűkombinációval, az alapértelmezett elrendezést használják. A _Megjelenés > Munkatér-elrendezés_ alatt választhatod ki: Csempézés, Lebegő vagy Görgető. Az `omarchy hyprland workspace layout default scrolling` parancs terminálból állítja be.

Az alapértelmezett elrendezés megváltoztatása minden ablak nélküli munkateret visszaállít arra, míg egy olyan munkatér, amelyen ablakok vannak, megtartja a meglévő elrendezését. Egy dockba minimalizált ablak továbbra is az elhagyott munkatéren lévő ablaknak számít.

### Lebegő munkaterek

Egy lebegő munkatér hagyományos asztalként működik: az ablakok átfedik egymást, és te mozgatod és méretezed őket. Minden ablak a témád színeit használó címsort kap, minimalizáló, maximalizáló, csempéző és bezáró gombokkal.

![Egy lebegő munkatér átfedő ablakokkal, mindegyik címsorral és minimalizáló, maximalizáló, csempéző és bezáró gombokkal](images/navigation-floating-workspace.webp)

- Kattints egy ablakra, hogy előtérbe hozd.
- Méretezd át bármelyik széléről vagy sarkáról.
- Kattints duplán egy címsorra az ablak maximalizálásához úgy, hogy a felső sáv látható maradjon, és kattints duplán újra a régi méret visszaállításához.
- A `Super + M` a fókuszban lévő ablakot is minimalizálja. Egy minimalizált ablak a dockban várakozik; kattints az alkalmazására, hogy visszahozd.

A Chrome és más Chromium-alapú böngészők ugyanezt a címsort kapják, mert az Omarchy úgy állítja be őket, hogy a rendszer címsorát használják. Egy olyan böngésző, amelyet visszaállítottál a saját keretére, kihagyja a címsort, és helyette a saját fejlécét használja; a `Super + Alt + F` maximalizálja, a `Super + M` pedig minimalizálja.

### A dock

Minden munkatérnek van dockja a rögzített alkalmazásaiddal, mindennel, ami fut, és egy alkalmazások gombbal, amely minden alkalmazás rácsát nyitja meg. A `Super + Alt + Space` billentyűkombináció és az Omarchy menüben az _Alkalmazások_ menüpont is megnyitja ezt a rácsot. A dock kívül marad, amíg egy munkatér üres, és amint a munkatéren ablak van, elrejtőzik, amíg a mutató el nem éri a szélét. Egy teljes képernyős ablak teljesen elrejti.

![A dock két csempézett ablak, a fájlkezelő és a Neovim fölött megjelenítve](images/navigation-dock-windows.webp)

![Az alkalmazásrács egy keresőmezővel és minden telepített alkalmazás ikonjával](images/navigation-apps-grid.webp)

| Ezt tedd | Ehhez |
| --- | --- |
| Kattints egy alkalmazásra | Megnyitása, vagy az ablakának előtérbe hozása. Kattints újra az ablakai közötti léptetéshez |
| Középső kattintás egy alkalmazásra | Új ablak megnyitása |
| Jobb kattintás egy alkalmazásra | A dockban tartása, kivétele a dockból, vagy kilépés belőle |
| Egy ikon húzása a dock mentén | Áthelyezése. Ha egy futó alkalmazást a többi közé húzol, ott marad |
| Az alkalmazások gomb húzása a képernyő egy másik széle felé | A dock áthelyezése oda |
| Jobb kattintás az alkalmazások gombra | A _Pozíció_, az _Elrendezés_, a _Láthatóság_ és a _Háttér_ beállítása |
| Jobb kattintás egy alkalmazásra a rácson, vagy a `Delete` lenyomása | Az alkalmazás eltávolítása |

Néhány alkalmazás máshogy válaszol egy kattintásra. A Files csak az éppen használt munkatérről hoz vissza egy ablakot, egyébként újat nyit. A Terminal és az Agent mindig újabb ablakot indít, bár egy minimalizált ablak tér vissza először. Azok az alkalmazások, amelyeket a dockban tartasz, halványan jelennek meg, amíg nem futnak.

Az alkalmazások gomb menüje, az Omarchy menüben a _Megjelenés_ menüpont és a terminálban kiadott parancsok mind ugyanazokat a beállításokat módosítják:

| Beállítás | Mit csinál | Az Omarchy menüben | Terminálból |
| --- | --- | --- | --- |
| _Pozíció_ | Kiválasztja, a képernyő melyik szélén helyezkedjen el a dock | _Megjelenés > Dock > Pozíció_ | `omarchy dock position left` |
| _Elrendezés_ | Beállítja [az alapértelmezett elrendezést](#the-default-layout) | _Megjelenés > Munkatér-elrendezés_ | `omarchy hyprland workspace layout default scrolling` |
| _Láthatóság_ | A dockot mindig bekapcsolva tartja, az első alkalmazás elrejti, vagy mindig rejtve tartja | _Megjelenés > Dock > Láthatóság_ | `omarchy dock visibility always` |
| _Háttér_ | Az ikonokat mindig _Glassy_ vagy _Clear_ módban tartja | _Megjelenés > Dock > Háttér_ | `omarchy dock background glassy` |

Hacsak nem állítasz be hátteret, az ikonok egy üres munkatéren csupaszon állnak, egy ablakkal rendelkező munkatéren pedig egy üveges polcon, amely elhomályosítja, ami mögöttük van.

A dock kikapcsolásához használd a _Megjelenés > Dock > Láthatóság > Letiltás_ lehetőséget vagy az `omarchy dock visibility off` parancsot. Ezután csak akkor jön elő, miközben egy ablak minimalizálva van, hogy visszahozhasd azt az ablakot, kivéve, ha a sáv [ablaklistával vagy menüsorral](09-the-top-bar.md#a-taskbar-or-a-menu-bar) rendelkezik.

### Asztali ikonok

Az asztal úgy, ahogy kapod, csupasz. A _Megjelenés > Asztali ikonok_ ikonokat helyez el a bal vagy jobb oldalán a számítógépedhez, a saját mappádhoz, a dokumentumokhoz, a lemezhez, a hálózathoz, a böngészőhöz, a terminálhoz, a beállításokhoz és a kukához. Kattints duplán az egyikre a megnyitásához.

Ha csak néhányat szeretnél közülük, nevezd meg a kívántakat, sorrendben:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Ablakok csoportosítása

Egy csoport több ablak, amelyek egy csempén osztoznak, mint a lapok. Az ablakokat a `Super + G` billentyűkombinációval csoportosítod. Amint egy csoportban vagy, minden ablak, amelyet eközben indítasz, a csoporthoz fog tartozni. A csoportosított ablakok között a `Super + Ctrl + Arrow Left/Right` billentyűkombinációval mozoghatsz, vagy a `Super + Alt + 1/2/3/4` billentyűkombinációval közvetlenül, sorrendben léphetsz a csoportosított ablakokra.

Egy ablakot a `Super + Alt + G` billentyűkombinációval vehetsz ki a csoportosításból, vagy a `Super + G` újbóli lenyomásával az egész csoportot felbonthatod. Végül a csoporton kívüli ablakokat a `Super + Alt + Arrows` billentyűkombinációval helyezheted át a csoportba.

### Ablakok kipattintása

Egy ablakot a `Super + O` billentyűkombinációval pattinthatsz ki a munkatérhez rendelt helyéről. Ez lebegő ablakként rögzíti, amely követ téged, bármelyik munkatérre is mész. Nagyszerű videolejátszókhoz és hasonlókhoz.

![Az Activity Monitor kipattintva és két csempézett ablak fölött lebegve](images/navigation-popped-window.webp)

### Scratchpad-munkatér

Van egy speciális, teljes méretű scratchpad-munkatér, amely rárakódik arra a munkatérre, amelyen éppen vagy. A rajta lévő tartalmat a `Super + S` billentyűkombinációval érheted el, és a `Super + Alt + S` billentyűkombinációval helyezhetsz oda ablakokat.

Jól működik olyan vezérlőkhöz vagy egy terminálhoz, amelyet gyorsan szeretnél használni anélkül, hogy elhagynád az aktuális munkateret.

### Quake-konzol

Végül van egy félmagasságú Quake-konzol, amely legördül arra a munkatérre, amelyen éppen vagy. A `Super + the key above Tab` (az US kiosztásokon a grave) billentyűkombinációval kapcsolhatod be és ki, és a `Super + Shift + the key above Tab` billentyűkombinációval helyezhetsz oda egy ablakot.

Első megnyitásakor egy terminált indít. Ha inkább az alapértelmezett [agent](32-ai.md) lenne ott, válaszd ki a _Beállítás > Billentyűzet > Qconsole_ alatt. Azok a gépek, amelyeket e beállítás létezése előtt telepítettek, az agenten maradnak, amíg meg nem változtatod.

Amíg a konzol egyetlen ablakot tartalmaz, középre igazított panelként gördül le, ahelyett hogy átívelné a képernyőt. Tegyél rá egy második alkalmazást, és visszavált teljes szélességre, így a kettőnek van helye egymás mellett elhelyezkedni.

Ahhoz, hogy egy ablakot lemozgass akár a scratchpadről, akár a konzolról, küldd közvetlenül egy másik munkatérre például a `Super + Shift + 1` billentyűkombinációval.

### Kell egy kis idő, mire megszokod!

Eltart egy kis ideig, mire megszokod, hogy így navigálj az asztalodon, de ha egyszer megszokod, nehéz lesz visszatérni egy hagyományos, egérvezérelt asztali élményhez!
