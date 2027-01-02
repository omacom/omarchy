# Témák

Egy téma egyszerre állítja be az egész rendszer színeit és hátterét. Az Omarchy harminc gyönyörű témával érkezik. Közülük az Omarchy menüben, a _Megjelenés > Téma > Kiválasztás_ alatt választhatsz (`Super + Space`), vagy közvetlenül a témaválasztóhoz ugorhatsz a `Super + Ctrl + T` billentyűkombinációval.

Minden téma formálja az asztalt, a terminált, a Neovimot, az Activity Monitort (btop), a böngésződet (Chrome, Chromium, Edge vagy Brave) és az egész Omarchy felületet: a felső sávot, a menüt, az értesítéseket, a hangerő- és fényerő-felugró ablakokat, valamint a zárolási képernyőt. Az Obsidian esetében kézzel kell kiválasztanod az Omarchy témát az alkalmazáson belül, a _Megjelenés > Témák_ alatt.

A témákhoz háttérképek tartoznak, amelyek közül a `Super + Ctrl + W` billentyűkombinációval választhatsz. A saját képeid hozzáadásához lásd a [háttérképeket](40-backgrounds.md).

A _Vintage Machines_ a vége felé saját kártyát kapott. Nyomd meg az `Enter` billentyűt a megnyitásához, és válassz az _Omarchy 95_, az _Omadore 64_, az _Omiga Workbench_, az _Omac OS 9_, az _Omac OS X_ és az _Omarchy XP_ közül, amelyek az egész asztalt egy másik számítógéppé alakítják, saját ikonokkal, mutatókkal, címsorokkal, sávval, képernyővédővel és zárolási képernyővel. Az `Escape` visszalép.

Az utolsó kártya, a _More themes_, a közösség által készített témákat nyitja meg a [themes.omarchy.org](https://themes.omarchy.org) oldalon. Gépelj a kereséshez, és nyomd meg az `Enter` billentyűt a kiválasztott téma telepítéséhez és az arra való váltáshoz. A _Megjelenés > Téma > Frissítés_ lekéri a legújabb verzióikat. [Elkészítheted a saját témádat](43-making-your-own-theme.md) is.

### Egérkurzorok

Nyisd meg a _Megjelenés > Kurzorok > Kiválasztás_ menüpontot a készletek előnézetéhez az aktuális színeidben. A **Kite**, az alapértelmezett, összehajtott mutatóval és pörgő gyűrűvel rendelkezik. Az **Arcade** lépcsős éleket és pixeles homokórát párosít az Arcade ikonokkal. A **Monolith** a józan darab: farok nélküli ék, egyenes élek és éles sarkok mindenütt, várakozáshoz pedig tömbökből álló gyűrű. Mindhárom követi a színeidet, amikor témát váltasz. Válaszd az **Adwaita** lehetőséget a szokásos kurzorhoz való visszatéréshez.

Az általad telepített kurzortémák, csomagból vagy a `~/.local/share/icons` mappába, ugyanabban a választóban jelennek meg, saját előnézettel. Megtartják a saját színeiket.

Futtathatod az `omarchy cursors list`, az `omarchy cursors current` és az `omarchy cursors set Kite` parancsot is. Telepíts egy készletet Git-tárhelyről a _Megjelenés > Kurzorok > Telepítés_ alatt vagy az `omarchy cursors install <git-url>` paranccsal. Eltávolításához használd a _Megjelenés > Kurzorok > Eltávolítás_ menüpontot vagy az `omarchy cursors remove <name>` parancsot. Az aktív készlet eltávolítása visszaállítja a Kite kurzort.

Az asztali mutató azonnal megváltozik. Ha egy ablak továbbra is az előző mutatót mutatja, lépj ki az alkalmazásból, és nyisd meg újra az indítóból. A Qt, Electron, XWayland és Flatpak alkalmazások megtarthatják az induláskor betöltött kurzort. Egy már nyitva lévő terminál továbbadhatja az előző választást a gyermekeinek.

### Alkalmazásikonok

Az alkalmazásindítóban és a dokkban lévő ikonok a témád színeiben rajzolódnak ki, így azzal együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választasz ki a _Megjelenés > Ikonok > Kiválasztás_ alatt, az egyes készletek előnézetei közül, ugyanúgy, ahogyan témát választasz:

- A _Papercraft_ az alapértelmezett: minden, ami telepítve érkezik, egyetlen stílusban megrajzolva. A logójukról ismert alkalmazások, mint a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- Az _Arcade_ ugyanazokat az alkalmazásokat 8 bites pixelgrafikaként rajzolja meg, ahogyan egy régi játékkonzol tenné.
- A _Cutout_ merész, kézzel vágott nyomatokként rajzolja meg őket, papírszéllel. Ez az a készlet, amellyel a _Bound_ érkezik.
- Az _Original_ minden alkalmazást azzal az ikonnal mutat, amelyet a készítője adott neki.

#### Ikonkészletek telepítése és készítése

Telepíthetsz más által készített ikonkészletet a _Megjelenés > Ikonok > Telepítés_ alatt (vagy az `omarchy icons install <git url>` paranccsal), és a _Megjelenés > Ikonok > Eltávolítás_ alatt távolíthatod el újra. A _Megjelenés > Ikonok > Frissítés_ lekéri a telepített készleteid legújabb verzióját.

Saját készítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` mappába, alkalmazásonként egy fájlt, az alkalmazás `.desktop` fájljának (az indítóbejegyzésének) `Icon=` sora után elnevezve:

- A `.svg` végződésű fájl úgy jelenik meg, ahogy van.
- A `.svg.tpl` végződésű fájl a téma színeiben rajzolódik ki: írd a `{{ icon_main }}`, a `{{ icon_mark }}`, a `{{ icon_paper }}`, a `{{ icon_body }}`, az `{{ icon_edge }}`, az `{{ icon_ink }}`, az `{{ icon_shadow }}`, az `{{ icon_red }}` vagy az `{{ icon_orange }}` valamelyikét oda, ahová szín kerül.
- Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban. Enélkül az Omarchy az ikonjaidból rajzol előnézetet.

Az alapértelmezett készlet a `/usr/share/omarchy/icons/papercraft/` mappában jó kiindulópont. Az alapértelmezett készlet egyetlen ikonjának megváltoztatásához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` mappába.

### Indítás és bejelentkezés

A képernyő, amely a számítógép indulásakor a meghajtód jelszavát kéri, és a bejelentkezési képernyő is követi a témát. Minden témaváltáskor átveszik annak hátterét, szöveg-, kiemelő- és piros színeit, valamint a saját képét az Omarchy logó helyett, ha van ilyen, így nincs külön feloldási dizájn, amelyet ki kellene választanod. Egy témának képe lehet a leállítási képernyőhöz is. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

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
