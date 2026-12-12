# Gyakori módosítások

Ezek azok az apró változtatások, amelyeket az emberek a leggyakrabban végeznek az Omarchy megjelenésén. Arról, hogy hol találhatók a konfigurációs fájlok és hogyan működnek, lásd: [konfigurációs fájlok](44-dotfiles.md).

Előfordul, hogy egy rendszerfrissítésnek vissza kell állítania egy konfigurációt az eredeti állapotába. Ha ez megtörténik, a módosításaid nem vesznek el, hanem az eredeti mellett egy `.bak.<timestamp>` fájlba kerülnek.

Ha elrontasz valamit, egy-egy konfigurációt visszaállíthatsz az Omarchy menü _Frissítés > Konfiguráció_ pontjában (`Super + Space`). Ha _igazán_ mindent elrontasz, lásd: [visszaállítás az alapértelmezettekre](44-dotfiles.md#resetting-to-the-defaults).

### Az összes tálcaikon megjelenítése mindig

Alapértelmezés szerint a tálcaikonok, például a Dropbox, a 1Password vagy a Steam ikonja, a felső sávban a tálcakibontó nyíl mögött rejtőznek, amely akkor mutatja meg őket, amikor fölé viszed a mutatót. Ha azt szeretnéd, hogy mindig látszódjanak, kattints jobb gombbal a kibontó nyílra a tálcaikon-kezelő megnyitásához, majd rögzítsd azokat az ikonokat, amelyeket folyamatosan láthatóan akarsz tartani. El is rejtheted azokat, amelyeket soha nem akarsz látni.

### Lekerekített ablaksarkok

Az Omarchy alapértelmezett kialakítása a szögletes sarkokra épül, de ha egy kicsit lágyítani szeretnél ezen, válaszd az Omarchy menüben a _Megjelenés > Ablakok > Ablaksarkok > Lekerekített sarkok_ lehetőséget, vagy futtasd a `omarchy hyprland corners rounded` parancsot. A _Témasarkok_ visszaáll arra, amit a téma használ.

Saját sugár választásához maradj a _Témasarkok_ beállításnál (`omarchy hyprland corners theme`), mivel a Lekerekített és az Éles beállítás a konfigurációd után töltődik be, és felülírja azt. Ezután vedd ki a megjegyzésből a lekerekítést a `~/.config/hypr/looknfeel.lua` fájlban:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Az ablakok közötti rések eltávolítása

Laptopkijelzőkön van, aki inkább egyetlen pixelt sem pazarol az ablakok közötti résekre (vagy akár a felső sávra sem, amelyet a `Super + Shift + Space` billentyűkombinációval kapcsolhatsz ki). Az összes rést és szegélyt kikapcsolhatod az Omarchy menüben a _Megjelenés > Ablakok > Ablakrések kikapcsolása_ lehetőséggel, vagy a `Super + Shift + Backspace` billentyűkombinációval. Kikapcsolva maradnak, amíg vissza nem kapcsolod őket.

### Hogy minden könnyebben látható legyen

Az Omarchynak van néhány beállítása arra az esetre, ha a képernyő nehezen olvasható vagy túl zsúfolt:

- **Az egész képernyő nagyítása.** A `Super + Ctrl + Z` oda nagyít, ahol a mutató van, és a nézet követi a mutatót, ahogy mozgatod. Nyomd meg újra a további nagyításhoz, a `Super + Ctrl + Alt + Z` billentyűkombinációval pedig teljesen vissza tudsz kicsinyíteni.
- **Nagyobb szöveg mindenhol.** A felső sávban a kijelzőpanelen van egy szövegméret-beállítás, amely átméretezi a szöveget az Omarchy saját menüiben és paneljeiben, az alkalmazásokban és a terminálokban anélkül, hogy minden mást is nagyobbá tenne. Terminálból a `omarchy display text size 16` parancs csinálja ezt, a `omarchy display text size reset` pedig visszaállítja.
- **Minden nagyobb.** A `Super + /` felfelé lépteti a kijelző méretezését, a `Super + Alt + /` pedig lefelé. Lásd: [monitorok](34-monitors.md).
- **Semmi mozgás.** Az Omarchy menüben a _Megjelenés > Animációk kikapcsolása_ kikapcsolja az animációkat, az elmosást és az árnyékokat.
- **Átlátszatlan ablakok.** A _Megjelenés > Ablakok > Ablakátlátszóság > Átlátszatlan ablakok_ gondoskodik róla, hogy semmi ne látszódjon át az mögül, amit éppen olvasol.
- **Diktálás gépelés helyett.** Tartsd lenyomva a `Right Alt` billentyűt, és beszélj. Lásd: [diktálás](15-text-extraction-dictation.md).

Az Omarchy nem tartalmaz képernyőolvasót, képernyő-billentyűzetet vagy beragadó billentyűket.
