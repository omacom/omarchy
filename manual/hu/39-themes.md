# Témák

Egy téma egyszerre állítja be az egész rendszer színeit és hátterét. Az Omarchy huszonhárom gyönyörű témával érkezik. Közülük az Omarchy menüben (`Super + Space`) a _Megjelenés > Téma > Kiválasztás_ útvonalon választhatsz, vagy a `Super + Ctrl + T` billentyűkombinációval közvetlenül a témaválasztóhoz ugorhatsz.

Minden téma meghatározza az asztal, a terminál, a Neovim, az Activity Monitor (btop), a böngésződ (Chrome, Chromium, Edge vagy Brave) és a teljes Omarchy shell megjelenését: a felső sávot, a menüt, az értesítéseket, a hangerő- és fényerő-felugrókat, valamint a zárolási képernyőt. Az Obsidianban kézzel kell kiválasztanod az Omarchy témát az alkalmazáson belül a _Megjelenés > Témák_ útvonalon.

A témákhoz háttérképek készlete tartozik, amelyek közül a `Super + Ctrl + W` billentyűkombinációval választhatsz. A saját képeid hozzáadásához lásd a [háttérképek](40-backgrounds.md) részt.

Még több témát találsz a [további témák oldalán](https://omarchy.org/themes/), sőt [saját témát is készíthetsz](43-making-your-own-theme.md).

### Egérkurzorok

Nyisd meg a _Megjelenés > Kurzorok > Kiválasztás_ pontot, hogy az aktuális színeidben tekintsd meg a készletek előnézetét. A **Kite**, az alapértelmezett, hajtott mutatóval és forgó gyűrűvel rendelkezik. Az **Arcade** lépcsős éleket és pixeles homokórát párosít az Arcade ikonokkal. A **Monolith** a józan darab: farok nélküli ék, végig egyenes élek és kemény sarkok, várakozáshoz pedig tömbökből álló gyűrű. Mindhárom követi a színeidet, amikor témát váltasz. Az **Adwaita** kiválasztásával térhetsz vissza a szokásos kurzorhoz.

A saját magad telepített kurzortémák, csomagból vagy a `~/.local/share/icons` mappába, ugyanabban a választóban jelennek meg, saját előnézettel. Megtartják a saját színeiket.

Futtathatod az `omarchy cursors list`, az `omarchy cursors current` és az `omarchy cursors set Kite` parancsot is. Készletet Git-tárhelyből a _Megjelenés > Kurzorok > Telepítés_ pontban vagy az `omarchy cursors install <git-url>` paranccsal telepíthetsz. Eltávolításhoz használd a _Megjelenés > Kurzorok > Eltávolítás_ pontot vagy az `omarchy cursors remove <name>` parancsot. Az aktív készlet eltávolítása visszaállítja a Kite készletet.

Az asztali mutató azonnal megváltozik. Ha egy ablak továbbra is az előző mutatót mutatja, lépj ki az alkalmazásból, majd nyisd meg újra az indítóból. A Qt, Electron, XWayland és Flatpak alkalmazások megtarthatják az induláskor betöltött kurzort. Egy már megnyitott terminál továbbadhatja az előző választást a gyermekfolyamatainak.

### Alkalmazásikonok

Az alkalmazásindítóban és a dokkban látható ikonok a témád színeivel készülnek, ezért azzal együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választhatsz ki a _Megjelenés > Ikonok > Kiválasztás_ pontban, az egyes készletek előnézetei alapján, ugyanúgy, ahogyan témát választasz:

- A _Papercraft_ az alapértelmezett: minden telepített elem egységes stílusban megrajzolva. A logójukról ismert alkalmazások, mint a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- Az _Arcade_ ugyanezeket az alkalmazásokat 8 bites pixelgrafikaként rajzolja meg, ahogyan egy régi játékkonzol tenné.
- Az _Original_ minden alkalmazást azzal az ikonnal mutat, amelyet a készítője adott neki.

#### Ikonkészletek telepítése és készítése

Telepíthetsz más által készített ikonkészletet a _Megjelenés > Ikonok > Telepítés_ pontban (vagy az `omarchy icons install <git url>` paranccsal), és a _Megjelenés > Ikonok > Eltávolítás_ pontban távolíthatod el újra. A _Megjelenés > Ikonok > Frissítés_ letölti a telepített készleteid legújabb verzióját.

Saját készítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` mappába, alkalmazásonként egy fájlt, az alkalmazás `.desktop` fájljának (az indítóbejegyzésének) `Icon=` sora után elnevezve:

- A `.svg` végződésű fájl úgy jelenik meg, ahogy van.
- A `.svg.tpl` végződésű fájl a téma színeivel készül: írd a `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vagy `{{ icon_orange }}` kódot oda, ahová szín kerül.
- Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban. Enélkül az Omarchy az ikonjaidból rajzol előnézetet.

Az alapértelmezett készlet a `/usr/share/omarchy/icons/papercraft/` mappában jó kiindulópont. Az alapértelmezett készlet egyetlen ikonjának módosításához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` mappába.

### Rendszerindítás és bejelentkezés

A meghajtó jelszavát kérő képernyő a számítógép indulásakor, valamint a bejelentkezési képernyő is követi a témát. Minden témaváltáskor átveszik annak háttér-, szöveg-, hangsúly- és piros színeit, és ha van saját képe, azt az Omarchy logó helyett, így nem kell külön feloldási megjelenést választanod. Egy témának a leállítási képernyőhöz is lehet saját képe. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

![A meghajtó jelszavát kérő képernyő három témában, mindegyikben az adott téma színeiben látható Omarchy logóval és jelszómezővel](images/themes-login.webp)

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
