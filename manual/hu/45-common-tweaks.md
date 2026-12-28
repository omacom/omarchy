# Gyakori finomhangolások

Ezek azok az apró módosítások, amelyeket az emberek a leggyakrabban végeznek el Omarchy megjelenésén. A konfigurációs fájlok helyéről és működéséről lásd: [konfigurációs fájlok](44-dotfiles.md).

Néha egy rendszerfrissítésnek vissza kell állítania egy konfigurációt az eredeti állapotába. Ha ez történik, a módosításaid nem vesznek el, hanem az eredeti mellé kerülnek egy `.bak.<timestamp>` fájlba.

Ha valamit elrontasz, egy-egy konfigurációt az Omarchy menü _Update > Config_ pontján keresztül állíthatsz vissza (`Super + Space`). Ha _igazán_ mindent elrontasz, lásd: [visszaállítás az alapértelmezésekre](44-dotfiles.md#resetting-to-the-defaults).

### Az összes tálcaikon folyamatos megjelenítése

Alapértelmezés szerint a tálcaikonok, például a Dropbox, a 1Password vagy a Steam ikonja, a felső sávban a tálcakibontó nyíl mögött rejtőznek, amely akkor mutatja meg őket, amikor fölé viszed a mutatót. Ha szeretnéd, hogy mindig látszódjanak, kattints a jobb gombbal a kibontó nyílra a tálcaikon-kezelő megnyitásához, majd rögzítsd azokat az ikonokat, amelyeket folyamatosan láthatóan akarsz tartani. Azokat is elrejtheted, amelyeket soha nem akarsz látni.

### Lekerekített ablaksarkok

Omarchy alapértelmezett kialakítása szögletes sarkokat használ, de ha szeretnéd ezt egy kicsit lágyítani, válaszd az _Appearance > Windows > Corners > Rounded_ lehetőséget az Omarchy menüben, vagy futtasd az `omarchy hyprland corners rounded` parancsot. A _Theme_ visszaáll arra, amit a téma használ.

Ha saját sugarat szeretnél választani, maradj a _Theme_ beállításnál (`omarchy hyprland corners theme`), mivel a Rounded és a Sharp a konfigurációd után töltődik be, és felülírja azt. Ezután vedd ki a megjegyzésből a rounding beállítást a `~/.config/hypr/looknfeel.lua` fájlban:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Az ablakok közötti rések eltávolítása

Laptopkijelzőkön egyesek szívesebben nem pazarolnak egyetlen pixelt sem az ablakok közötti résekre (vagy akár a felső sávra sem, amelyet a `Super + Shift + Space` billentyűkombinációval kapcsolhatsz ki). Az összes rést és szegélyt az Omarchy menü _Appearance > Windows > Gaps Off_ pontjával, vagy a `Super + Shift + Backspace` billentyűkombinációval kapcsolhatod ki. Kikapcsolva maradnak, amíg vissza nem kapcsolod őket.

### A dolgok könnyebben láthatóvá tétele

Omarchy néhány beállítást kínál arra az esetre, ha a képernyőt nehéz olvasni, vagy túl zsúfolt:

- **Az egész képernyő nagyítása.** A `Super + Ctrl + Z` oda nagyít, ahol a mutató van, és a nézet követi a mutatót, ahogy mozgatod. Nyomd meg újra a további nagyításhoz, a `Super + Ctrl + Alt + Z` pedig teljesen visszaállítja a nézetet.
- **Nagyobb szöveg mindenhol.** A felső sávban lévő kijelzőpanelen van egy szövegméret-beállítás, amely átméretezi a szöveget Omarchy saját menüiben és paneljeiben, az alkalmazásokban és a terminálokban, anélkül, hogy minden mást is nagyobbá tenne. Terminálból az `omarchy display text size 16` parancs teszi ezt meg, az `omarchy display text size reset` pedig visszaállítja.
- **Minden nagyobb.** A `Super + /` növeli a kijelző méretezését, a `Super + Alt + /` pedig csökkenti. Lásd: [monitorok](34-monitors.md).
- **Semmi mozgás.** Az Omarchy menü _Appearance > Animations Off_ pontja kikapcsolja az animációkat, az elmosást és az árnyékokat.
- **Tömör ablakok.** Az _Appearance > Windows > Opacity > Opaque_ beállítás megakadályozza, hogy bármi átlátszódjon, miközben olvasol valamit.
- **Diktálás gépelés helyett.** Tartsd lenyomva a `Right Alt` billentyűt, és beszélj. Lásd: [diktálás](15-text-extraction-dictation.md).

Omarchy nem tartalmaz képernyőolvasót, képernyő-billentyűzetet vagy ragadós billentyűket.
