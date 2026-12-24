# Témák

Egy téma egyszerre határozza meg az egész rendszer színeit és hátterét. Az Omarchy huszonhárom gyönyörű témával érkezik. Az Omarchy menüben (`Super + Space`) a _Megjelenés > Téma_ alatt választhatsz közülük, vagy a `Super + Ctrl + T` billentyűkombinációval közvetlenül a témaválasztóhoz ugorhatsz.

Mindegyik téma formálja az asztal, a terminál, a Neovim, az Activity Monitor (btop), a böngésződ (Chrome, Chromium, Edge vagy Brave) és az egész Omarchy felület megjelenését: a felső sávot, a menüt, az értesítéseket, a hangerő- és fényerő-felugró ablakokat, valamint a zárolási képernyőt. Az Obsidian esetén manuálisan kell kiválasztanod az Omarchy témát az alkalmazáson belül a _Megjelenés > Témák_ alatt.

A témákhoz tartozik egy háttérképkészlet, amelyek közül a `Super + Ctrl + W` billentyűkombinációval választhatsz. A saját képeid hozzáadásához lásd a [háttérképek](40-backgrounds.md) részt.

Még több témát találsz a [további témák oldalán](https://omarchy.org/themes/), sőt [elkészítheted a saját témádat](43-making-your-own-theme.md) is.

### Egérkurzorok

Nyisd meg a _Megjelenés > Kurzorok_ menüpontot, hogy az aktuális színeiddel tekintsd meg a készletek előnézetét. A **Kite** összecsukott mutatóval és forgó gyűrűvel rendelkezik. Az **Arcade** lépcsős éleket és pixel homokórát párosít az Arcade ikonokkal. Mindkettő követi a színeidet, amikor témát váltasz. Válaszd az **Adwaita** lehetőséget, ha vissza szeretnél térni a szabványos kurzorhoz.

A magad által telepített kurzortémák, akár csomagból, akár a `~/.local/share/icons` mappába telepítve, ugyanabban a választóban jelennek meg a saját előnézetükkel. Ezek megtartják a saját színeiket.

Futtathatod az `omarchy cursors list`, az `omarchy cursors current` és az `omarchy cursors set Kite` parancsokat is. Telepíts egy készletet egy Git-tárházból a _Telepítés > Stílus > Kurzorok_ alatt, vagy az `omarchy cursors install <git-url>` paranccsal. Egy készlet eltávolításához használd az _Eltávolítás > Kurzorok_ menüpontot vagy az `omarchy cursors remove <name>` parancsot. Az aktív készlet eltávolítása visszaállítja az Adwaita kurzort.

Az asztali mutató azonnal megváltozik. Ha egy ablak még mindig az előző mutatót mutatja, lépj ki az alkalmazásból, és nyisd meg újra az indítóból. A Qt, Electron, XWayland és Flatpak alkalmazások megtarthatják az induláskor betöltött kurzort. Egy már megnyitott terminál továbbadhatja az előző választást a gyermekfolyamatainak.

### Alkalmazásikonok

Az alkalmazásindítóban és a dokkban lévő ikonok a témád színeivel rajzolódnak ki, így azzal együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választasz ki a _Megjelenés > Ikonok_ alatt, az egyes készletek előnézetei alapján, ugyanúgy, ahogyan egy témát választasz:

- A _Papercraft_ az alapértelmezett: minden, ami telepítve érkezik, egyetlen stílusban megrajzolva. A logójukról ismert alkalmazások, mint a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- Az _Arcade_ ugyanazokat az alkalmazásokat 8 bites pixelgrafikaként rajzolja meg, ahogyan egy régi játékkonzol tenné.
- Az _Original_ minden alkalmazást azzal az ikonnal mutat, amelyet a készítője adott neki.

#### Ikonkészletek telepítése és készítése

Telepíthetsz egy más által készített ikonkészletet a _Telepítés > Stílus > Ikonok_ alatt (vagy az `omarchy icons install <git url>` paranccsal), és újra eltávolíthatod az _Eltávolítás > Ikonok_ alatt. A _Frissítés > Extra ikonok_ lekéri a telepített készleteid legújabb verzióját.

A saját készleted elkészítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` mappába, alkalmazásonként egy fájlt, amelyet az alkalmazás `.desktop` fájljának (az indítóbejegyzésének) `Icon=` sora után nevezz el:

- A `.svg` végződésű fájl úgy jelenik meg, ahogy van.
- A `.svg.tpl` végződésű fájl a téma színeivel rajzolódik ki: írj `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vagy `{{ icon_orange }}` értéket oda, ahová szín kerül.
- Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban. Enélkül az Omarchy az ikonjaidból rajzol előnézetet.

Az alapértelmezett készlet a `/usr/share/omarchy/icons/papercraft/` mappában jó kiindulópont. Az alapértelmezett készlet egyetlen ikonjának megváltoztatásához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` mappába.

### Indítás és bejelentkezés

A számítógép indulásakor a meghajtód jelszavát kérő képernyő és a bejelentkezési képernyő szintén követi a témát. Minden alkalommal, amikor témát váltasz, átveszik annak hátterét, szöveg-, kiemelő- és piros színeit, így nincs külön feloldási dizájn, amelyet ki kellene választanod. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

![A meghajtó jelszavát kérő képernyő három témában, mindegyiken az Omarchy logó és a jelszómező az adott téma színeiben](images/themes-login.webp)

### A témák

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
