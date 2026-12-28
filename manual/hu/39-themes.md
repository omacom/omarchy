# Témák

Egy téma egyszerre állítja be az egész rendszer színeit és hátterét. Az Omarchy huszonnyolc gyönyörű témával érkezik. Az Omarchy menüben (`Super + Space`) az _Appearance > Theme > Choose_ útvonalon választhatsz közülük, vagy a `Super + Ctrl + T` billentyűkombinációval közvetlenül a témaválasztóhoz ugorhatsz.

Mindegyik téma formálja az asztal, a terminál, a Neovim, az Activity Monitor (btop), a böngésződ (Chrome, Chromium, Edge vagy Brave) és az egész Omarchy felület megjelenését: a felső sávot, a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt. Az Obsidianben kézzel kell kiválasztanod az Omarchy témát az alkalmazáson belüli _Appearance > Themes_ útvonalon.

A témákhoz tartozik egy sor háttérkép, amelyek közül a `Super + Ctrl + W` billentyűkombinációval választhatsz. Saját képek hozzáadásához lásd a [háttérképek](40-backgrounds.md) fejezetet.

A _Vintage Machines_ egy külön kártya a vége felé. Nyomd meg az `Enter` billentyűt a megnyitásához, és válassz az _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ és _Omac OS X_ közül, amelyek az egész asztalt egy másik számítógéppé alakítják, saját ikonokkal, mutatókkal, címsorokkal, sávval és képernyővédővel. Az `Escape` visszavisz.

Az utolsó kártya, a _More themes_, a közösség által készített témákat nyitja meg a [themes.omarchy.org](https://themes.omarchy.org) oldalon. Gépelj a kereséshez, majd nyomd meg az `Enter` billentyűt a kiválasztott téma telepítéséhez és az arra való átváltáshoz. Az _Appearance > Theme > Update_ lekéri a legújabb verzióikat. [Saját témát is készíthetsz](43-making-your-own-theme.md).

### Egérkurzorok

Nyisd meg az _Appearance > Cursors > Choose_ útvonalat, hogy az aktuális színeidben tekintsd meg a készletek előnézetét. A **Kite**, az alapértelmezett, hajtogatott mutatóval és pörgő gyűrűvel rendelkezik. Az **Arcade** lépcsős éleket és pixel homokórát párosít az Arcade ikonokkal. A **Monolith** a józan darab: farok nélküli ék, mindenütt egyenes élek és kemény sarkok, várakozáshoz pedig tömbökből álló gyűrű. Mindhárom követi a színeidet, amikor témát váltasz. Válaszd az **Adwaita** lehetőséget a szokásos kurzorhoz való visszatéréshez.

A saját magad telepített kurzortémák, akár csomagból, akár a `~/.local/share/icons` könyvtárba, ugyanabban a választóban jelennek meg, saját előnézettel. Megtartják a saját színeiket.

Futtathatod az `omarchy cursors list`, `omarchy cursors current` és `omarchy cursors set Kite` parancsokat is. Telepíts egy készletet egy Git-tárházból az _Appearance > Cursors > Install_ útvonalon vagy az `omarchy cursors install <git-url>` paranccsal. Egy készlet eltávolításához használd az _Appearance > Cursors > Remove_ útvonalat vagy az `omarchy cursors remove <name>` parancsot. Az aktív készlet eltávolítása visszahozza a Kite készletet.

Az asztali mutató azonnal megváltozik. Ha egy ablak továbbra is az előző mutatót mutatja, lépj ki az alkalmazásból, és nyisd meg újra az indítóból. A Qt, Electron, XWayland és Flatpak alkalmazások megtarthatják az induláskor betöltött kurzort. Egy már nyitva lévő terminál továbbadhatja az előző választást a gyermekeinek.

### Alkalmazásikonok

Az alkalmazásindítóban és a dockban lévő ikonok a témád színeivel rajzolódnak, így vele együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választasz ki az _Appearance > Icons > Choose_ útvonalon, az egyes készletek előnézetei alapján, ugyanúgy, ahogyan témát választasz:

- A _Papercraft_ az alapértelmezett: minden telepített elem egy stílusban megrajzolva. A logójukról ismert alkalmazások, például a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- Az _Arcade_ ugyanezeket az alkalmazásokat 8 bites pixelgrafikaként rajzolja meg, ahogyan egy régi játékkonzol tenné.
- Az _Original_ minden alkalmazást a készítője által adott ikonnal mutat.

#### Ikonkészletek telepítése és készítése

Telepíthetsz egy más által készített ikonkészletet az _Appearance > Icons > Install_ útvonalon (vagy az `omarchy icons install <git url>` paranccsal), és az _Appearance > Icons > Remove_ útvonalon ismét eltávolíthatod. Az _Appearance > Icons > Update_ lekéri a telepített készleteid legújabb verzióját.

Saját készítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` könyvtárba, alkalmazásonként egy fájlt, az alkalmazás `.desktop` fájljának (az indítóbejegyzésének) `Icon=` sora után elnevezve:

- A `.svg` végződésű fájl úgy jelenik meg, ahogy van.
- A `.svg.tpl` végződésű fájl a téma színeivel rajzolódik: írj `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vagy `{{ icon_orange }}` értéket oda, ahová szín kerül.
- Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban. Enélkül az Omarchy az ikonjaidból rajzol előnézetet.

Az alapértelmezett készlet a `/usr/share/omarchy/icons/papercraft/` könyvtárban jó kiindulópont. Az alapértelmezett készlet egyetlen ikonjának módosításához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` könyvtárba.

### Indítás és bejelentkezés

A képernyő, amely a számítógép indulásakor a meghajtód jelszavát kéri, és a bejelentkezési képernyő is követi a témát. Minden témaváltáskor átveszik annak hátterét, szöveg-, hangsúly- és piros színeit, és a saját képét az Omarchy logó helyett, ha van ilyen, így nincs külön feloldási megjelenés, amelyet ki kellene választanod. Egy témának a leállítási képernyőhöz is lehet képe. Apple Silicon Mac gépeken a meghajtójelszó-képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

![A meghajtójelszó-képernyő három témában, mindegyikben az Omarchy logó és a jelszómező az adott téma színeiben](images/themes-login.webp)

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
