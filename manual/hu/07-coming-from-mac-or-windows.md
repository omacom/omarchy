# Macről vagy Windowsról érkezve

Ha éveket töltöttél macOS-en vagy Windowson, az ujjaid száz dolgot tudnak, amelyekről az agyad már el is felejtette, hogy valaha megtanulta. Ez a fejezet a fordítóréteg: megmutatja, hová kerülnek ezek az ösztönök az Omarchyban. Magukat a funkciókat máshol részletesen tárgyaljuk. Ez csak a térkép.

### A Super mindennek a középpontja

Minden izommemória, amelyet a Cmd vagy a Windows billentyű köré építettél, egyetlen billentyűre száll át: a Superre. Ez a PC-billentyűzeten a Windows billentyű, és szinte minden gyorsbillentyű horgonya az Omarchyban.

A Spotlight-, Raycast- vagy Start menüs reflexedből `Super + Space` lesz. Ez nyitja meg az Omarchy menüt, amely alkalmazásokat indít, beállításokat módosít, szoftvert telepít, képernyőképet készít, és nagyjából minden mást is csinál. A szűréshez csak kezdj el gépelni. A `Super + Alt + Space` minden alkalmazást egyetlen rácson mutat meg, ahogyan a Launchpad teszi. Lásd [ablakok és munkaterületek](08-navigation.md).

### Nincsenek asztali ikonok, és a dock félreáll az útból

Nincsenek ikonok, amelyeket az asztalon kellene rendezgetned. Van dock, de elrejtőzik, amint egy munkaterületen ablak van, amíg a mutatót a képernyő széléhez nem tolod (az alsóhoz, hacsak át nem helyezed). Lásd [a dock](08-navigation.md#the-dock).

Alkalmazásokat gyorsbillentyűvel vagy a menüből indítasz: `Super + Return` a terminálhoz, `Super + Shift + Return` a böngészőhöz, és `Super + K` minden hozzárendelés listájához.

Az egyetlen állandó felületelem [a felső sáv](09-the-top-bar.md), amely ellátja azt, amit korábban a menüsor, a rendszertálca és a Notification Center tett érted. Szinte minden widget rajta csinál valamit bal, jobb és középső kattintásra.

### Az ablakok maguktól elhelyezkednek

A legnagyobb szemléletváltás: nem húzkodod az ablakokat, és nem pattintod őket a képernyő feleire. Megnyitsz egy ablakot, és elfoglalja az egész képernyőt. Megnyitsz egy másodikat, és megosztoznak rajta. Soha nem kell egy ablakot egy másik alól kihalásznod, mert az ablakok nem fedik egymást.

Amikor tényleg lebegő ablakra van szükséged, a `Super + T` ki- és bekapcsolja az aktív ablakot a csempézésből (és vissza). De előbb adj a csempézésnek egy igazi esélyt. Ez az egész szíve. Az [Ablakok és munkaterületek](08-navigation.md) végigvezet rajta.

A munkaterületek ismerősnek fognak tűnni: olyanok, mint a macOS Spaces vagy a Windows virtuális asztalai, azzal a különbséggel, hogy ezeket tényleg használni is fogod, mert a `Super + 1/2/3/4` egyenesen az egyikre ugrik, a `Super + Shift + 1/2/3/4` pedig odaküldi az aktív ablakot. Nincs animációs késleltetés, csak azonnali ugrások. Ez azt jelenti, hogy talán több monitorra sem lesz szükséged, ha korábban ahhoz szoktál.

### A másolás és beillesztés egyszerűen működik

Macen mindenhol Cmd + C volt. Windowson mindenhol Ctrl + C volt, kivéve a terminált, ahol kilövi a programodat. Az Omarchy a `Super + C`, `Super + X` és `Super + V` kombinációkat adja, és ezek mindenhol működnek, a terminált is beleértve. Nem kell külön reflexet megtanulnod a shellhez.

Windowsosok: a Win + V vágólaptörténeted a `Super + Ctrl + V` alatt él, és képeket is tárol, nem csak szöveget. Lásd [vágólap](11-unified-clipboard-history.md).

### A fordítótáblázat

| Amiért nyúlsz | Az Omarchyban |
| ------------- | ---------- |
| Spotlight / Raycast / Start menü | `Super + Space`, az Omarchy menü |
| AirDrop | LocalSend, a `Super + Ctrl + S` segítségével. Lásd [asztali alkalmazások](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` vagy `Print Screen`. Lásd [képernyőképek és rögzítés](14-screenshots-recording.md) |
| Képernyő megosztása hívásban | Indítsd el a hívásból, majd válassz képernyőt, ablakot vagy régiót. Lásd [képernyőmegosztás](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Nyomtatók és szkennerek | _Print Settings_ az alkalmazásrácson (`Super + Alt + Space`). Lásd [hogyan adok hozzá nyomtatót?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Értesítési előzmények a `Super + Shift + Alt + ,` alatt |
| Time Machine (a rendszerhez) | Automatikus [rendszer-pillanatfelvételek](48-system-snapshots.md) minden frissítéskor |
| App Store / telepítő letöltése | _Install_ a menüben, vagy `omarchy pkg add`. Lásd [egyéb csomagok](17-other-packages.md) |
| Rendszerbeállítások / Vezérlőpult | _Setup_ a menüben, amely sima konfigurációs fájlokat szerkeszt. Lásd [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, a `Super + Shift + F` alatt. Lásd [asztali alkalmazások](20-guis.md#files) |
| Safari / Edge | Google Chrome a `Super + Shift + Return` alatt; válassz másikat a _Setup > Defaults > Browser_ alatt. Lásd [böngészők](18-browsers.md) |
| Preview / Photos | Omaview képekhez, videóhoz és zenéhez, Document Viewer PDF-ekhez. Lásd [asztali alkalmazások](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, a `Super + Shift + N` alatt; válassz másikat a _Setup > Defaults > Editor_ alatt |

### Néhány dolog tényleg más

Sok beállítás szöveges fájlokban él, amelyeket te szerkesztesz, nem paneleken, amelyeken végigkattintgatsz. Ez primitívnek hangzik, amíg rá nem jössz, hogy így minden finomhangolás látható, átmásolható a következő gépedre, és verziókövetés alá tehető. A _Setup_ menü egyenesen a megfelelő fájlba dob, és újraindítja, amit újra kell indítani, amikor végeztél.

A frissítések egyetlen parancson, az _Update > Omarchy_ parancson keresztül érkeznek, amely frissíti magát az Omarchyt és a rendszer minden csomagját, előtte pillanatfelvételt készítve. Nincsenek véletlenszerűen zaklató, alkalmazásonkénti frissítők. Lásd [frissítések](47-updates.md).

A szoftver csomagkezelőből érkezik, nem letöltött telepítőkből. Lásd [egyéb csomagok](17-other-packages.md).

És amikor bezársz egy ablakot, az alkalmazás tényleg kilép. Nincs macOS-es limbo, ahol a program ablakok nélkül tovább fut. A `Super + W` (vagy `Super + Q`, ha ezzel az ujjmemóriával érkeztél) azt jelenti: vége.

### Mac hardveren

Az Omarchy jól fut Intel Maceken, valamint M1, M2 és M3 Maceken az Omarchy for Apple Silicon segítségével. Lásd [Mac-támogatás](05-mac-support.md). És a billentyűzet kedves hozzád: az Omarchy semmit nem rendel át, a Linux pedig a Command billentyűt Superként kezeli, így a Super pontosan ott ül, ahol a Cmd mindig is volt. A hüvelykujjad észre sem veszi a költözést.

### Adj neki két hetet

Az ösztönök gyorsabban átjönnek, mint gondolnád. Fuss át egyszer a [gyorsbillentyűk](10-hotkeys.md) fejezeten, és amikor nem jut eszedbe egy hozzárendelés, üsd le a `Super + K` kombinációt. Megmutatja az összeset. Ez az egyetlen gyorsbillentyű, amelyet tényleg meg kell jegyezned.
