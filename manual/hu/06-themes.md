# Témák

Az Omarchy huszonhárom gyönyörű témával érkezik. Választhatsz közülük az Omarchy Menu _Appearance > Theme_ pontjában (`Super + Space`), vagy közvetlenül a témaválasztóhoz ugorhatsz a `Super + Ctrl + T` billentyűkombinációval.

Mindegyik téma meghatározza az asztal, a terminál, a neovim, a tevékenységképernyő (btop), a böngésződ (Chrome, Chromium, Edge vagy Brave) és a teljes Omarchy felület stílusát: a felső sávét, a menüét, az értesítésekét, az OSD-ét és a zárolási képernyőét. (Az Obsidianban kézzel kell kiválasztanod az Omarchy témát az alkalmazáson belül az _Appearance > Themes_ pontban).

A témákhoz tartozik egy sor háttérkép, amelyek közül a `Super + Ctrl + W` billentyűkombinációval választhatsz.

Még több témát találsz [az extra témák oldalán](https://omarchy.org/themes/), vagy akár [elkészítheted a saját témádat is](43-making-your-own-theme.md).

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### Alkalmazásikonok

Az alkalmazásindítóban és a dockban lévő ikonok a témád színeivel jelennek meg, így vele együtt változnak. Egy ikonkészletből származnak, amelyet a témától külön választhatsz ki az _Appearance > Icons_ alatt, az egyes készletek előnézetei alapján, ugyanúgy, ahogy témát választasz:

- _Papercraft_ az alapértelmezett: minden, ami telepítve érkezik, egy stílusban megrajzolva. A logójukról ismert alkalmazások, mint a Chrome, a HEY vagy a YouTube, megtartják az alakjukat, és felveszik a téma színeit.
- _Arcade_ ugyanazokat az alkalmazásokat 8 bites pixel artként rajzolja meg, ahogy egy régi játékkonzol tenné.
- _Original_ minden alkalmazást azzal az ikonnal mutat, amelyet a készítője adott neki.

Telepíthetsz egy más által készített ikonkészletet az _Install > Style > Icons_ ponttal (vagy az `omarchy icons install <git url>` paranccsal), és az _Remove > Icons_ alatt távolíthatod el újra. Az _Update > Extra Icons_ letölti a telepített készleteid legújabb verzióját.

Saját készítéséhez tedd az ikonjaidat a `~/.config/omarchy/icons/<name>/` mappába, alkalmazásonként egy fájlt, az alkalmazás `.desktop` fájljának `Icon=` sora után elnevezve. A `.svg` végződésű fájl úgy jelenik meg, ahogy van. A `.svg.tpl` végződésű fájl a téma színeivel jelenik meg: írj `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` vagy `{{ icon_orange }}` értéket oda, ahová szín kerül. Az alapértelmezett készlet a `/usr/share/omarchy/icons/papercraft/` mappában jó kiindulópont. Adj hozzá egy `preview.png` fájlt, hogy a készleted megjelenjen a választóban; e nélkül az Omarchy az ikonjaidból rajzol előnézetet. Az alapértelmezett készlet egyetlen ikonjának módosításához tedd a saját verziódat a `~/.config/omarchy/icons/papercraft/` mappába.

### Indítás és bejelentkezés

A képernyő, amely a számítógép indulásakor a meghajtód jelszavát kéri, és a bejelentkezési képernyő is követi a témát. Minden témaváltáskor átveszik annak háttér-, szöveg-, hangsúly- és piros színeit, így nincs külön feloldási dizájn, amelyet ki kellene választanod. Apple Silicon Maceken a meghajtó jelszavát kérő képernyő a témától függetlenül megtartja az Omarchy alapértelmezett megjelenését.
