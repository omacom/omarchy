# Gyakori finomhangolások

Ezek azok a kis változtatások, amelyeket az emberek a leggyakrabban végeznek el az Omarchyn. A konfigurációs fájlok helyéről és működéséről a [konfigurációs fájlok](44-dotfiles.md) című részben olvashatsz.

Alkalmanként egy rendszerfrissítésnek vissza kell állítania egy konfigurációs fájlt az eredeti állapotába. Ha ez történik, a változtatásaid nem vesznek el, hanem az eredeti mellé kerülnek egy `.bak.<timestamp>` fájlba.

Ha elrontasz valamit, egy-egy konfigurációs fájlt visszaállíthatsz az Omarchy menü _Frissítés > Konfiguráció_ pontjával (`Super + Space`). Ha *igazán* mindent elrontasz, lásd a [visszaállítás az alapértelmezésekre](44-dotfiles.md#resetting-to-the-defaults) című részt.

### Minden tálcaikon mindig látható legyen

Alapértelmezés szerint a tálcaikonok, például a Dropbox, a 1Password vagy a Steam ikonja a felső sávban a tálcakibontó nyíl mögé rejtőznek, amely akkor fedi fel őket, amikor fölé viszed a mutatót. Ha azt szeretnéd, hogy mindig láthatók legyenek, kattints a jobb gombbal a kibontó nyílra a tálcaikon-kezelő megnyitásához, majd tűzd ki azokat az ikonokat, amelyeket folyamatosan láthatóan szeretnél tartani. El is rejtheted azokat, amelyeket soha nem akarsz látni.

### Lekerekített ablaksarkok

Az Omarchy alapértelmezett dizájnja a szögletes sarkokra épül, de ha szeretnéd ezt egy kicsit lágyítani, válaszd az Omarchy menü _Megjelenés > Ablakok > Sarkok > Lekerekített_ pontját, vagy futtasd az `omarchy hyprland corners rounded` parancsot. A _Téma_ visszavált arra, amit a téma használ.

Ha saját sugarat szeretnél választani, maradj a _Téma_ beállításnál (`omarchy hyprland corners theme`), mert a Lekerekített és a Szögletes a konfigurációd után töltődik be, és felülírja azt. Ezután vedd ki a kommentből a lekerekítést a `~/.config/hypr/looknfeel.lua` fájlban:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Ablakközök eltávolítása

Laptopkijelzőkön egyesek inkább egyetlen pixelt sem pazarolnak ablakközökre (vagy akár a felső sávra sem, amelyet a `Super + Shift + Space` billentyűkombinációval kapcsolhatsz ki). Minden közt és szegélyt kikapcsolhatsz az Omarchy menü _Megjelenés > Ablakok > Közök ki_ pontjával, vagy a `Super + Shift + Backspace` billentyűkombinációval. Kikapcsolva maradnak, amíg vissza nem kapcsolod őket.

### Hogy könnyebb legyen mindent látni

Az Omarchynak van egy maroknyi beállítása arra az esetre, ha a képernyő nehezen olvasható vagy túl zsúfolt:

- **Az egész képernyő nagyítása.** A `Super + Ctrl + Z` oda nagyít, ahol a mutató van, és a nézet követi a mutatót, ahogy mozgatod. Nyomd meg újra a további nagyításhoz, a `Super + Ctrl + Alt + Z` pedig teljesen visszaállítja az eredeti állapotot.
- **Nagyobb szöveg mindenhol.** A felső sáv kijelzőpaneljén van egy szövegméret-beállítás, amely az Omarchy saját menüiben és paneljeiben, az appokban és a terminálokban méretezi a szöveget anélkül, hogy minden mást is nagyobbá tenne. Terminálból az `omarchy display text size 16` teszi ezt, az `omarchy display text size reset` pedig visszaállítja.
- **Nagyobb minden.** A `Super + /` felfelé lépteti a kijelző méretezését, a `Super + Alt + /` pedig lefelé. Lásd a [monitorok](34-monitors.md) című részt.
- **Semmi mozgás.** Az Omarchy menü _Megjelenés > Animációk ki_ pontja kikapcsolja az animációkat, az elmosást és az árnyékokat.
- **Átlátszatlan ablakok.** A _Megjelenés > Ablakok > Átlátszatlanság > Átlátszatlan_ megakadályozza, hogy bármi átüssön annak hátteréből, amit éppen olvasol.
- **Diktálás gépelés helyett.** Tartsd lenyomva a `Right Alt` billentyűt, és beszélj. Lásd a [diktálás](15-text-extraction-dictation.md) című részt.

Az Omarchy nem tartalmaz képernyőolvasót, képernyő-billentyűzetet és beragadó billentyűket sem.

### Nyelv és régió

Az Omarchy 50 nyelven beszél, ugyanazon a készleten, mint az omarchy.org, és az alapértelmezett nyelv az angol. A váltáshoz nyisd meg az Omarchy menüt, és lépj a _Beállítás > Régió > Nyelv_ pontra, vagy futtasd terminálban az `omarchy language <code>` parancsot (az `omarchy language list` megmutatja a kódokat). A menü, az asztal és az Omarchy saját értesítései azonnal nyelvet váltanak, és minden app is követi őket, amelyet ezután nyitsz meg. A már megnyitott appok akkor váltanak, amikor újraindítod őket.

![Az Omarchy menü angol, katalán, görög, lengyel és szingaléz között vált](images/language-menu.webp)

Ha meg szeretnéd tartani a nyelvet, de a dátumokat, időpontokat, számokat, pénzt, mértékegységeket és papírméreteket egy másik régió szokásai szerint szeretnéd írni (például angolt európai dátumokkal és 24 órás órával), válassz egy régiót a _Beállítás > Régió > Formátumok_ alatt, ahol minden lehetőséghez tartozik egy minta, vagy futtasd az `omarchy region formats <code>` parancsot (az `omarchy region formats list` megmutatja a kódokat). A _Ugyanaz, mint a nyelv_ visszaáll a nyelv saját formátumaira. A nyelvváltáshoz hasonlóan ez is az ezután megnyitott appokat éri el.

Az Omarchy két kiadásban érhető el. A kínai kiadás tartalmazza az Omarchy kínai tükreit (azokat a szervereket, amelyekről a frissítések letöltődnek), valamint a Kína szárazföldi részén működő appokat a blokkoltak helyett, azok gyorsbillentyűivel együtt. A globális kiadás minden más. A telepítő a Kína szárazföldi részéhez tartozó időzóna alapján választja ki a kínai kiadást.

A váltáshoz válaszd a _Kína_ vagy a _Globális_ lehetőséget a _Beállítás > Régió > Kiadás_ alatt, vagy futtasd az `omarchy region set cn` vagy az `omarchy region set global` parancsot. Ez azonnal hozzáadja a kiadás appjait és gyorsbillentyűit, és a rendszer a saját tükreiről frissül; a fejlesztői eszközök, például az npm, a pip és a Go a következő újraindításod után követik.
