# Témák

Egy téma egyszerre határozza meg az egész rendszer színeit és hátterét. Az Omarchy harminc gyönyörű témával érkezik. Az Omarchy menüben (`Super + Space`) a _Megjelenés > Téma > Kiválasztás_ útvonalon választhatsz közülük, vagy a `Super + Ctrl + T` billentyűkombinációval közvetlenül a témaválasztóhoz ugorhatsz.

Minden téma formálja az asztal, a terminál, a Neovim, az Activity Monitor (btop), a böngésződ (Chrome, Chromium, Edge vagy Brave) és az egész Omarchy-felület megjelenését: a felső sávot, a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt. Az Obsidian esetében az alkalmazáson belül, a _Megjelenés > Témák_ alatt kell kézzel kiválasztanod az Omarchy témát.

A témákhoz háttérképek készlete tartozik, amelyek közül a `Super + Ctrl + W` billentyűkombinációval választhatsz. Saját képek hozzáadásához lásd a [háttérképeket](40-backgrounds.md).

A _Vintage Machines_ külön kártya a vége felé. Nyomd meg az `Enter` billentyűt a megnyitásához, és válassz az _Omarchy 95_, az _Omadore 64_, az _Omiga Workbench_, az _Omac OS 9_ és az _Omac OS X_ közül; ezek az egész asztalt egy másik számítógéppé alakítják, saját ikonokkal, mutatókkal, címsorokkal, sávval, képernyővédővel és zárolási képernyővel. Az `Escape` visszalép.

Az utolsó kártya, a _More themes_, a közösség által készített témákat nyitja meg a [themes.omarchy.org](https://themes.omarchy.org) oldalon. Gépelj a kereséshez, majd nyomd meg az `Enter` billentyűt a kiválasztott téma telepítéséhez és az arra való váltáshoz. A _Megjelenés > Téma > Frissítés_ lekéri a legújabb verzióikat. [Saját témát is készíthetsz](43-making-your-own-theme.md).

### Egérkurzorok

Nyisd meg a _Megjelenés > Kurzorok > Kiválasztás_ útvonalat a készletek előnézetéhez az aktuális színeiddel. A **Kite**, az alapértelmezett, hajtott mutatóval és forgó gyűrűvel érkezik. Az **Arcade** lépcsős éleket és pixeles homokórát párosít az Arcade ikonokkal. A **Monolith** a józan darab: farok nélküli ék, egyenes élek és kemény sarkok mindenütt, várakozáshoz pedig tömbökből álló gyűrű. Mindhárom követi a színeidet, amikor témát váltasz. Az **Adwaita** kiválasztásával térhetsz vissza a szokásos kurzorhoz.

A saját magad telepített kurzortémák, akár csomagból, akár a `~/.local/share/icons` könyvtárba, ugyanabban a választóban jelennek meg, saját előnézettel. Ezek megtartják a saját színeiket.

Futtathatod az `omarchy cursors list`, az `omarchy cursors current` és az `omarchy cursors set Kite` parancsot is. Készletet Git-tárhelyről a _Megjelenés > Kurzorok > Telepítés_ alatt vagy az `omarchy cursors install <git-url>` paranccsal telepíthetsz. Eltávolításhoz használd a _Megjelenés > Kurzorok > Eltávolítás_ útvonalat vagy az `omarchy cursors remove <name>` parancsot. Az aktív készlet eltávolítása visszahozza a Kite kurzort.

Az asztali mutató azonnal megváltozik. Ha egy ablak továbbra is az előző mutatót mutatja, lépj ki az alkalmazásból, és nyisd meg újra az indítóból. A Qt, Electron, XWayland és Flatpak alkalmazások megtarthatják az induláskor betöltött kurzort. Egy már megnyitott terminál továbbadhatja az előző választást a gyermekfolyamatainak.

### Alkalmazásikonok

Az alkalmazásindítóban és a dokkban lévő ikonok a témád színeivel rajzolódnak ki, így azzal együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választasz ki a _Megjelenés > Ikonok > Kiválasztás_ alatt, az egyes készletek előnézetei alapján, ugyanúgy, ahogy témát választasz:

- A _Papercraft_ az alapértelmezett: minden telepített elem egy stílusban megrajzolva. A logójukról ismert alkalmazások, például a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- Az _Arcade_ ugyanazokat az alkalmazásokat 8 bites pixelgrafikaként rajzolja meg, ahogy egy régi játékkonzol tenné.
- A _Cutout_ merész, kézzel kivágott nyomatokként rajzolja meg őket, papírszéllel. Ezzel a készlettel érkezik a _Bound_.
- Az _Original_ minden alkalmazást azzal az ikonnal mutat, amelyet a készítője adott neki.

#### Ikonkészletek telepítése és készítése

Telepíthetsz más által készített ikonkészletet a _Megjelenés > Ikonok > Telepítés_ alatt (vagy az `omarchy icons install <git url>` paranccsal), és a _Megjelenés > Ikonok > Eltávolítás_ alatt távolíthatod el. A _Megjelenés > Ikonok > Frissítés_ lekéri a telepített készleteid legújabb verzióját.

Saját készítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` könyvtárba, alkalmazásonként egy fájlt, az alkalmazás `.desktop` fájljának (az indítóbejegyzésének) `Icon=` sora után elnevezve:

- Az `.svg` végződésű fájl úgy jelenik meg, ahogy van.
- Az `.svg.tpl` végződésű fájl a téma színeivel rajzolódik ki: írj `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vagy `{{ icon_orange }}` értéket oda, ahová szín kerül.
- Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban. Enélkül az Omarchy az ikonjaidból rajzol előnézetet.

Az alapértelmezett készlet a `/usr/share/omarchy/icons/papercraft/` könyvtárban jó kiindulópont. Az alapértelmezett készlet egyetlen ikonjának megváltoztatásához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` könyvtárba.

### Rendszerindítás és bejelentkezés

A számítógép indulásakor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő szintén követi a témát. Minden témaváltáskor átveszik annak hátterét, szöveg-, kiemelő- és piros színeit, és, ha van ilyen, a saját képét az Omarchy-logó helyett, így nincs külön kiválasztandó feloldási dizájn. Egy témának a leállítási képernyőhöz is lehet képe. Az Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

![A meghajtó jelszavát kérő képernyő három témában, mindegyikben az adott téma színeiben szereplő Omarchy-logóval és jelszómezővel](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
