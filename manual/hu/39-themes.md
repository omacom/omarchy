# Témák

Egy téma egyszerre határozza meg az egész rendszer színeit és hátterét. Az Omarchy harminc gyönyörű témával érkezik. Közöttük az Omarchy menüben (`Super + Space`) az _Appearance > Theme > Choose_ menüponttal választhatsz, vagy a `Super + Ctrl + T` billentyűkombinációval közvetlenül a témaválasztóhoz ugorhatsz.

Minden téma az asztal, a terminál, a Neovim, az Activity Monitor (btop), a böngésződ (Chrome, Chromium, Edge vagy Brave) és az egész Omarchy felület megjelenését is meghatározza: a felső sávét, a menüét, az értesítésekét, a hangerő- és fényerő-felugró ablakokét, valamint a zárolási képernyőét. Az Obsidianben kézzel kell kiválasztanod az Omarchy témát az alkalmazáson belül az _Appearance > Themes_ menüpontban.

A témákhoz egy csomó háttérkép is tartozik, amelyek közül a `Super + Ctrl + W` billentyűkombinációval választhatsz. Saját képek hozzáadásáról lásd a [háttérképek](40-backgrounds.md) oldalt.

A _Vintage Machines_ külön kártya a vége felé. Nyomd meg az `Enter` billentyűt a megnyitásához, és válassz az _Omarchy 95_, az _Omadore 64_, az _Omiga Workbench_, az _Omac OS 9_ és az _Omac OS X_ közül, amelyek az egész asztalt egy másik számítógéppé alakítják, saját ikonokkal, mutatókkal, címsorokkal, sávval, képernyővédővel és zárolási képernyővel. Az `Escape` visszavisz.

Az utolsó kártya, a _More themes_, a közösség által készített témákat nyitja meg a [themes.omarchy.org](https://themes.omarchy.org) oldalon. Kezdj el gépelni a kereséshez, majd nyomd meg az `Enter` billentyűt a kiválasztott téma telepítéséhez és az arra való átváltáshoz. Az _Appearance > Theme > Update_ letölti a legújabb verzióikat. [Saját témát is készíthetsz](43-making-your-own-theme.md).

### Egérmutatók

Nyisd meg az _Appearance > Cursors > Choose_ menüpontot, hogy az aktuális színeiddel tekinthesd meg az egyes készletek előnézetét. A **Kite**, az alapértelmezett, hajtott mutatóval és pörgő gyűrűvel rendelkezik. Az **Arcade** a lépcsős éleket és a pixeles homokórát az Arcade ikonokkal párosítja. A **Monolith** a józan darab: farkatlan ék, egyenes élek és éles sarkok mindenütt, várakozáshoz pedig tömbökből álló gyűrű. Mindhárom követi a színeidet, amikor témát váltasz. Válaszd az **Adwaita** készletet, ha vissza akarsz térni a szokásos mutatóhoz.

Az általad telepített mutatótémák, akár csomagból, akár a `~/.local/share/icons` könyvtárba, ugyanabban a választóban jelennek meg, saját előnézettel. Ezek megtartják a saját színeiket.

Futtathatod az `omarchy cursors list`, az `omarchy cursors current` és az `omarchy cursors set Kite` parancsokat is. Készletet Git-tárhelyről az _Appearance > Cursors > Install_ menüpontban vagy az `omarchy cursors install <git-url>` paranccsal telepíthetsz. Egy készlet eltávolításához használd az _Appearance > Cursors > Remove_ menüpontot vagy az `omarchy cursors remove <name>` parancsot. Az aktív készlet eltávolítása visszaállítja a Kite készletet.

Az asztali mutató azonnal megváltozik. Ha egy ablak továbbra is az előző mutatót mutatja, lépj ki az alkalmazásból, és nyisd meg újra az indítóból. A Qt, Electron, XWayland és Flatpak alkalmazások megtarthatják az induláskor betöltött mutatót. Egy már nyitva lévő terminál továbbadhatja az előző választást a gyermekeinek.

### Alkalmazásikonok

Az alkalmazásindítóban és a dokkban látható ikonok a témád színeivel rajzolódnak ki, így azzal együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választhatsz ki az _Appearance > Icons > Choose_ menüpontban, az egyes készletek előnézetei alapján, ugyanúgy, ahogyan témát választasz:

- A _Papercraft_ az alapértelmezett: minden, ami telepítve érkezik, egységes stílusban megrajzolva. A logójukról ismert alkalmazások, például a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- Az _Arcade_ ugyanezeket az alkalmazásokat 8 bites pixelgrafikaként rajzolja meg, ahogyan egy régi játékkonzol tenné.
- Az _Original_ minden alkalmazást azzal az ikonnal mutat, amelyet a készítője adott neki.

#### Ikonkészletek telepítése és készítése

Más által készített ikonkészletet az _Appearance > Icons > Install_ menüponttal (vagy az `omarchy icons install <git url>` paranccsal) telepíthetsz, és az _Appearance > Icons > Remove_ menüpontban távolíthatod el újra. Az _Appearance > Icons > Update_ letölti a telepített készleteid legújabb verzióját.

Saját készítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` könyvtárba, alkalmazásonként egy fájlt, az alkalmazás `.desktop` fájljának (az indítóbejegyzésének) `Icon=` sora után elnevezve:

- A `.svg` végződésű fájl úgy jelenik meg, ahogyan van.
- A `.svg.tpl` végződésű fájl a téma színeivel rajzolódik ki: írj `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vagy `{{ icon_orange }}` értéket oda, ahová szín kerül.
- Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban. Enélkül az Omarchy az ikonjaidból rajzol előnézetet.

Az alapértelmezett készlet a `/usr/share/omarchy/icons/papercraft/` könyvtárban jó kiindulópont. Az alapértelmezett készlet egyetlen ikonjának megváltoztatásához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` könyvtárba.

### Indító- és bejelentkezési képernyő

A számítógép indulásakor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő szintén a témát követi. Minden témaváltáskor átveszik annak hátterét, szöveg-, kiemelő- és piros színeit, és ha van saját képe, azt az Omarchy logó helyett, így nincs külön kiválasztandó feloldási dizájn. Egy témának a leállítási képernyőhöz is lehet képe. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

![A meghajtó jelszavát kérő képernyő három témában, mindegyikben az Omarchy logó és a jelszómező az adott téma színeiben](images/themes-login.webp)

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
