# Szoftverek telepítése és eltávolítása

Az Omarchy az Archra épül, amely elképesztően sok szoftvert kínál becsomagolva, telepítésre készen. Két forrás van: a hivatalos Arch-tárolók, és az Arch User Repository (AUR), ahová a közösség csomagol be szinte mindent mást.

Minden az Omarchy menün keresztül történik (`Super + Space`):

| Mit szeretnél | Menü | Terminál |
| --- | --- | --- |
| Hivatalos csomag telepítése | _Install > Package_ | `omarchy pkg add [package]` |
| Telepítés az AUR-ból | _Install > AUR_ | |
| Csomag eltávolítása | _Remove > Package_ | `omarchy pkg drop [package]` |

Minden menüpont megnyit egy csomaglistát, és gépelés közben fuzzy szűréssel szűkíti azt. Ha el szeretnél távolítani egy alkalmazást, amelyet látsz az alkalmazásrácsban, arra van egy gyorsabb mód is: lásd [alkalmazás eltávolítása](#uninstalling-an-app). Egy csomag eltávolítása eltávolítja a rendszerszintű konfigurációs fájlokat is, amelyeket a csomag telepített, és minden automatikusan telepített függőséget, amelyre más csomagnak már nincs szüksége. A hozzá tartozó saját beállításaid a saját könyvtáradban megmaradnak.

Csak ne feledd, hogy az AUR-t nem ellenőrzi az Arch csapata. Olyan, mint a RubyGems vagy az npm. Bárki feltölthet oda.

Az _Install_ menüben egykattintásos telepítők is vannak a gyakori választásokhoz, az Omarchyhoz igazítva: lásd [böngészők](18-browsers.md), [fejlesztői eszközök](31-development-tools.md), [AI](32-ai.md), [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md), [webalkalmazások](19-web-apps.md) és [játék](23-gaming.md). Az Omarchyval együtt érkezett szoftverek kipucolásához lásd [a GYIK-et](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Az Omarchy alapból nem állítja be a Flatpakot, mert szinte minden elérhető már Arch- vagy AUR-csomagként, és azokat ugyanaz a frissítés tartja naprakészen, mint a rendszer többi részét. De egyes alkalmazások csak Flatpak formájában érhetők el, és a hozzáadásához egyetlen parancs kell:

```
omarchy install flatpak
```

Ezután a `flatpak install` ugyanúgy működik, mint bárhol máshol, és az alkalmazások megjelennek az Omarchy menüben és az alkalmazásrácsban minden más mellett. Az Omarchy saját frissítései nem nyúlnak hozzájuk, ezért időnként futtasd magad a `flatpak update` parancsot. Az NVIDIA GeForce NOW az _Install > Gaming_ alatt Flatpak formájában érkezik, és ezt beállítja helyetted.

## AppImages

Az AppImage egyetlen fájl, amely maga az egész alkalmazás. Nincs mit telepíteni: tedd futtathatóvá, és futtasd.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ha a FUSE-ra panaszkodik, futtasd a `--appimage-extract-and-run` hozzáadásával, vagy telepítsd a hiányzó részt az `omarchy pkg add fuse2` paranccsal.

Nem lesz ott az Omarchy menüben vagy az alkalmazásrácsban, és vagy frissíti magát, vagy egyáltalán nem frissül. Ha ugyanaz az alkalmazás elérhető az AUR-ban, általában az a jobb út.

## Alkalmazás eltávolítása

Egy alkalmazás eltávolításának leggyorsabb módja az alkalmazásrács (`Super + Alt + Space`): kattints jobb gombbal az alkalmazásra, vagy válaszd ki, és nyomd meg a `Delete` billentyűt. Ez akkor is működik, ha csomagból érkezett, Flatpak, vagy az egyik [webalkalmazásod](19-web-apps.md).

A legtöbb dolognak, amelyet az _Install_ menün keresztül telepítesz, van megfelelő bejegyzése a _Remove_ alatt, a _Remove > Package_ pedig elintéz minden mást. Egy alkalmazás eltávolítása a jelszavadat kéri, és szól, amikor az alkalmazás eltűnt.
