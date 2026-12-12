# Szoftverek telepítése és eltávolítása

Az Omarchy az Archra épül, amelyhez elképesztő mennyiségű szoftver érhető el csomagként, telepítésre készen. Két forrás van: a hivatalos Arch tárolók és az Arch User Repository (AUR), ahová a közösség csomagol szinte minden mást is.

Minden az Omarchy menün keresztül történik (`Super + Space`):

| Mit szeretnél | Menü | Terminál |
| --- | --- | --- |
| Hivatalos csomag telepítése | _Telepítés > Csomag_ | `omarchy pkg add [package]` |
| Telepítés az AUR-ból | _Telepítés > AUR_ | |
| Csomag eltávolítása | _Eltávolítás > Csomag_ | `omarchy pkg drop [package]` |

Minden menüpont megnyit egy csomaglistát, és gépelés közben fuzzy szűréssel szűkíti azt. Ha olyan alkalmazást távolítanál el, amelyet látsz az alkalmazásrácsban, van erre egy gyorsabb módszer: lásd [alkalmazás eltávolítása](#uninstalling-an-app). Egy csomag eltávolítása eltávolítja az általa telepített rendszerszintű konfigurációs fájlokat is, valamint minden automatikusan telepített függőséget, amelyre más csomagnak már nincs szüksége. A saját beállításaid a saját könyvtáradban megmaradnak.

Csak ne feledd, hogy az AUR-t nem ellenőrzi az Arch csapata. Olyan, mint a RubyGems vagy az npm. Bárki feltölthet.

A _Telepítés_ menü egykattintásos telepítőket is kínál a gyakori választásokhoz, az Omarchyhoz igazítva: lásd [böngészők](18-browsers.md), [fejlesztői eszközök](31-development-tools.md), [AI](32-ai.md), [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md), [webalkalmazások](19-web-apps.md) és [játék](23-gaming.md). Az Omarchyval együtt érkezett szoftverek eltávolításához lásd [a GYIK-et](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Az Omarchy alapból nem állítja be a Flatpakot, mert szinte minden elérhető Arch- vagy AUR-csomagként is, és azokat ugyanaz a frissítés tartja naprakészen, mint a rendszer többi részét. De egyes alkalmazások csak Flatpakként érhetők el, és a hozzáadása egyetlen parancs:

```
omarchy install flatpak
```

Ezután a `flatpak install` ugyanúgy működik, mint bárhol máshol, és az alkalmazások megjelennek az Omarchy menüben és az alkalmazásrácsban minden más mellett. Az Omarchy saját frissítései nem érintik őket, ezért időnként futtasd magad a `flatpak update` parancsot. Az NVIDIA GeForce NOW a _Telepítés > Játék_ alatt Flatpakként érkezik, és ezt be is állítja helyetted.

## AppImage-ek

Az AppImage egyetlen fájl, amely maga az egész alkalmazás. Nincs mit telepíteni: tedd futtathatóvá, és futtasd.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ha a FUSE miatt panaszkodik, futtasd a `--appimage-extract-and-run` hozzáadásával, vagy telepítsd a hiányzó darabot az `omarchy pkg add fuse2` paranccsal.

Nem fog megjelenni az Omarchy menüben vagy az alkalmazásrácsban, és vagy magától frissül, vagy egyáltalán nem. Ha ugyanaz az alkalmazás elérhető az AUR-ban, általában az a jobb út.

## Alkalmazás eltávolítása

Alkalmazást a leggyorsabban az alkalmazásrácsból távolíthatsz el (`Super + Alt + Space`): kattints rá jobb gombbal, vagy válaszd ki, és nyomd meg a `Delete` billentyűt. Ez akkor is működik, ha csomagból érkezett, ha Flatpak, vagy ha a [webalkalmazásaid](19-web-apps.md) egyike.

A _Telepítés_ menün keresztül telepített dolgok többségéhez tartozik egy megfelelő bejegyzés az _Eltávolítás_ alatt, minden másról pedig az _Eltávolítás > Csomag_ gondoskodik.
