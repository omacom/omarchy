# Témák

Egy téma egyszerre állítja be az egész rendszer színeit és hátterét. Az Omarchy huszonhárom gyönyörű témával érkezik. Közöttük az Omarchy menüben (`Super + Space`) az _Appearance > Theme > Choose_ útvonalon választhatsz, vagy közvetlenül a témaválasztóhoz ugorhatsz a `Super + Ctrl + T` billentyűkombinációval.

Minden téma formázza az asztalt, a terminált, a Neovimot, az Activity Monitort (btop), a böngésződet (Chrome, Chromium, Edge vagy Brave), és a teljes Omarchy felületet: a felső sávot, a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt. Az Obsidian esetében kézzel kell kiválasztanod az Omarchy témát az alkalmazáson belül az _Appearance > Themes_ alatt.

A témákhoz háttérképek készlete tartozik, amelyek közül a `Super + Ctrl + W` billentyűkombinációval választhatsz. A saját képeid hozzáadásához lásd a [háttérképek](40-backgrounds.md) részt.

Az utolsó kártya, a _More themes_, megnyitja a közösség által készített témákat a [themes.omarchy.org](https://themes.omarchy.org) oldalon. Gépelj a kereséshez, majd nyomd meg az `Enter` billentyűt a kiválasztott téma telepítéséhez és az arra való váltáshoz. Az _Appearance > Theme > Update_ letölti a legújabb verzióikat. [Saját témát is készíthetsz](43-making-your-own-theme.md).

### Egérkurzorok

Nyisd meg az _Appearance > Cursors > Choose_ menüpontot, hogy az aktuális színeiddel tekinthesd meg a készletek előnézetét. A **Kite**, az alapértelmezett, hajtott mutatóval és pörgő gyűrűvel rendelkezik. Az **Arcade** lépcsős éleket és pixeles homokórát párosít az Arcade ikonokkal. A **Monolith** a józan darab: farok nélküli ék, egyenes élek és éles sarkok mindenütt, várakozáshoz pedig tömbökből álló gyűrű. Mindhárom követi a színeidet, amikor témát váltasz. Válaszd az **Adwaita** lehetőséget, hogy visszatérj a szokásos kurzorhoz.

Az általad telepített kurzortémák, csomagból vagy a `~/.local/share/icons` mappába, ugyanabban a választóban jelennek meg, saját előnézettel. Megtartják a saját színeiket.

Futtathatod az `omarchy cursors list`, az `omarchy cursors current` és az `omarchy cursors set Kite` parancsot is. Telepíts egy készletet egy Git-tárhelyből az _Appearance > Cursors > Install_ alatt, vagy az `omarchy cursors install <git-url>` paranccsal. Eltávolításához használd az _Appearance > Cursors > Remove_ lehetőséget vagy az `omarchy cursors remove <name>` parancsot. Az aktív készlet eltávolítása visszahozza a Kite-ot.

Az asztali mutató azonnal megváltozik. Ha egy ablak továbbra is az előző mutatót mutatja, lépj ki az alkalmazásból, és nyisd meg újra az indítóból. A Qt, Electron, XWayland és Flatpak alkalmazások megtarthatják az induláskor betöltött kurzort. Egy már megnyitott terminál továbbadhatja az előző választást a gyermekfolyamatainak.

### Alkalmazásikonok

Az alkalmazásindítóban és a dokkban lévő ikonok a témád színeivel rajzolódnak ki, így azzal együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választasz ki az _Appearance > Icons > Choose_ alatt, az egyes készletek előnézetei alapján, ugyanúgy, ahogy témát választasz:

- _Papercraft_ az alapértelmezett: minden, ami telepítve érkezik, egyetlen stílusban megrajzolva. A logójukról ismert alkalmazások, például a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- _Arcade_ ugyanazokat az alkalmazásokat 8 bites pixelgrafikaként rajzolja meg, ahogyan egy régi játékkonzol tenné.
- _Original_ minden alkalmazást azzal az ikonnal mutat, amelyet a készítője adott neki.

#### Ikonkészletek telepítése és készítése

Telepíthetsz más által készített ikonkészletet az _Appearance > Icons > Install_ alatt (vagy az `omarchy icons install <git url>` paranccsal), és újra el is távolíthatod az _Appearance > Icons > Remove_ alatt. Az _Appearance > Icons > Update_ letölti a telepített készleteid legújabb verzióját.

Saját készítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` mappába, alkalmazásonként egy fájlt, amelyet az alkalmazás `.desktop` fájljának (az indítóbejegyzésének) `Icon=` sora után nevezz el:

- Az `.svg` végződésű fájl úgy jelenik meg, ahogy van.
- Az `.svg.tpl` végződésű fájl a téma színeivel rajzolódik ki: írj `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vagy `{{ icon_orange }}` értéket oda, ahová szín kerül.
- Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban. Enélkül az Omarchy az ikonjaidból rajzol előnézetet.

Az alapértelmezett készlet a `/usr/share/omarchy/icons/papercraft/` mappában jó kiindulópont. Az alapértelmezett készlet egyetlen ikonjának megváltoztatásához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` mappába.

### Indítás és bejelentkezés

A képernyő, amely a számítógép indulásakor a meghajtód jelszavát kéri, és a bejelentkezési képernyő is követi a témát. Minden témaváltáskor felveszik annak hátterét, szöveg-, hangsúly- és piros színeit, és ha van saját képe, azt az Omarchy logó helyett, így nincs külön feloldási dizájn, amelyet ki kellene választanod. Egy témának a leállítási képernyőhöz is lehet képe. Apple Silicon Mac gépeken a meghajtójelszó-képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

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
