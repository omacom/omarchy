# Témák

Egy téma egyszerre állítja be az egész rendszer színeit és hátterét. Az Omarchy huszonnyolc gyönyörű témával érkezik. Közöttük a _Megjelenés > Téma > Kiválasztás_ menüpontban választhatsz az Omarchy menüben (`Super + Space`), vagy közvetlenül a témaválasztóhoz ugorhatsz a `Super + Ctrl + T` billentyűkombinációval.

Minden téma formázza az asztalt, a terminált, a Neovimot, az Activity Monitort (btop), a böngésződet (Chrome, Chromium, Edge vagy Brave), és az egész Omarchy felületet: a felső sávot, a menüt, az értesítéseket, a hangerő- és fényerő-felugró ablakokat, valamint a zárolási képernyőt. Az Obsidian esetében kézzel kell kiválasztanod az Omarchy témát az alkalmazáson belüli _Megjelenés > Témák_ menüpontban.

A témákhoz háttérképek készlete tartozik, amelyek között a `Super + Ctrl + W` billentyűkombinációval választhatsz. A saját képek hozzáadásáról lásd a [háttérképek](40-backgrounds.md) oldalt.

A _Vintage Machines_ egy saját kártya a vége felé. Nyomd meg az `Enter` billentyűt a megnyitásához, és válassz az _Omarchy 95_, az _Omadore 64_, az _Omiga Workbench_, az _Omac OS 9_ és az _Omac OS X_ közül, amelyek az egész asztalt egy másik számítógéppé alakítják, saját ikonokkal, mutatókkal, címsorokkal, sávval, képernyővédővel és zárolási képernyővel. Az `Escape` billentyűvel léphetsz vissza.

Az utolsó kártya, a _További témák_, a közösség által készített témákat nyitja meg a [themes.omarchy.org](https://themes.omarchy.org) oldalon. Gépelj a kereséshez, és nyomd meg az `Enter` billentyűt a kiválasztott téma telepítéséhez és az arra való váltáshoz. A _Megjelenés > Téma > Frissítés_ menüpont letölti a legújabb verzióikat. [Saját témát is készíthetsz](43-making-your-own-theme.md).

### Egérkurzorok

Nyisd meg a _Megjelenés > Kurzorok > Kiválasztás_ menüpontot a készletek előnézetéhez az aktuális színeiddel. A **Kite**, az alapértelmezett, hajtogatott mutatóval és forgó gyűrűvel rendelkezik. Az **Arcade** lépcsős éleket és pixel homokórát párosít az Arcade ikonokkal. A **Monolith** a józan választás: farok nélküli ék, egyenes élek és éles sarkok mindenhol, várakozáshoz pedig tömbökből álló gyűrű. Mindhárom követi a színeidet, amikor témát váltasz. Válaszd az **Adwaita** készletet a szokásos kurzorhoz való visszatéréshez.

A magad telepített kurzortémák, csomagból vagy a `~/.local/share/icons` könyvtárba, ugyanabban a választóban jelennek meg, saját előnézettel. Megtartják a saját színeiket.

Futtathatod az `omarchy cursors list`, az `omarchy cursors current` és az `omarchy cursors set Kite` parancsot is. Készletet Git-tárhelyről a _Megjelenés > Kurzorok > Telepítés_ menüpontban vagy az `omarchy cursors install <git-url>` paranccsal telepíthetsz. Eltávolításhoz használd a _Megjelenés > Kurzorok > Eltávolítás_ menüpontot vagy az `omarchy cursors remove <name>` parancsot. Az aktív készlet eltávolítása visszahozza a Kite készletet.

Az asztali mutató azonnal megváltozik. Ha egy ablak továbbra is az előző mutatót mutatja, lépj ki az alkalmazásból, és nyisd meg újra az indítóból. A Qt, Electron, XWayland és Flatpak alkalmazások megtarthatják az induláskor betöltött kurzort. Egy már megnyitott terminál továbbadhatja az előző választást a gyermekeinek.

### Alkalmazásikonok

Az alkalmazásindítóban és a dokkban lévő ikonok a témád színeivel rajzolódnak, így azzal együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választhatsz ki a _Megjelenés > Ikonok > Kiválasztás_ menüpontban, az egyes készletek előnézetei alapján, ugyanúgy, ahogyan témát választasz:

- _Papercraft_ az alapértelmezett: minden, ami telepítve érkezik, egy stílusban rajzolva. A logójukról ismert alkalmazások, mint a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- _Arcade_ ugyanazokat az alkalmazásokat 8 bites pixelgrafikaként rajzolja meg, ahogyan egy régi játékkonzol tenné.
- _Original_ minden alkalmazást azzal az ikonnal mutat, amelyet a készítője adott neki.

#### Ikonkészletek telepítése és készítése

Telepíthetsz más által készített ikonkészletet a _Megjelenés > Ikonok > Telepítés_ menüpontban (vagy az `omarchy icons install <git url>` paranccsal), és újra eltávolíthatod a _Megjelenés > Ikonok > Eltávolítás_ menüpontban. A _Megjelenés > Ikonok > Frissítés_ menüpont letölti a telepített készleteid legújabb verzióját.

Saját készítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` könyvtárba, alkalmazásonként egy fájlt, az alkalmazás `.desktop` fájljának (az indítóbejegyzésének) `Icon=` sora után elnevezve:

- A `.svg` végződésű fájl úgy jelenik meg, ahogyan van.
- A `.svg.tpl` végződésű fájl a téma színeivel rajzolódik: írj `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vagy `{{ icon_orange }}` értéket oda, ahová szín kerül.
- Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban. Enélkül az Omarchy az ikonjaidból rajzol előnézetet.

A `/usr/share/omarchy/icons/papercraft/` könyvtárban lévő alapértelmezett készlet jó kiindulópont. Az alapértelmezett készlet egyetlen ikonjának megváltoztatásához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` könyvtárba.

### Rendszerindítás és bejelentkezés

A számítógép indulásakor a meghajtó jelszavát kérő képernyő és a bejelentkezési képernyő is követi a témát. Minden témaváltáskor átveszik annak hátterét, szöveg-, kiemelő- és piros színeit, és ha van saját képe, azt az Omarchy logó helyett, így nincs külön kiválasztandó feloldási dizájn. Egy témának a leállítási képernyőhöz is lehet képe. Apple Silicon Mac gépeken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.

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
