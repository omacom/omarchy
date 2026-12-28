# Þemu

Þema setur liti og bakgrunn alls kerfisins í einu. Omarchy fylgja tuttugu og þrjú falleg þemu. Þú getur valið á milli þeirra í gegnum _Appearance > Theme > Choose_ í Omarchy-valmyndinni (`Super + Space`) eða hoppað beint í þemavalið með `Super + Ctrl + T`.

Hvert þema stílar skjáborðið, terminal, Neovim, Activity Monitor (btop), vafrann þinn (Chrome, Chromium, Edge eða Brave) og alla Omarchy-skelina: efstu stikuna, valmyndina, tilkynningar, sprettiglugga fyrir hljóðstyrk og birtustig og læsiskjáinn. Fyrir Obsidian verður þú að velja Omarchy-þemað handvirkt í gegnum _Appearance > Themes_ inni í forritinu.

Þemu eru með safn bakgrunnsmynda sem þú getur valið á milli með `Super + Ctrl + W`. Sjá [bakgrunna](40-backgrounds.md) til að bæta við þínum eigin.

Síðasta spjaldið, _More themes_, opnar þemun sem samfélagið hefur búið til á [themes.omarchy.org](https://themes.omarchy.org). Sláðu inn til að leita og ýttu á `Enter` til að setja upp það sem þú valdir og skipta yfir í það. _Appearance > Theme > Update_ sækir nýjustu útgáfur þeirra. Þú getur líka [búið til þitt eigið þema](43-making-your-own-theme.md).

### Músarbendlar

Opnaðu _Appearance > Cursors > Choose_ til að forskoða settin í núverandi litum þínum. **Kite**, sjálfgefið, er með brotinn bendil og hring sem snýst. **Arcade** parar þrepóttar brúnir og pixlað stundaglas við Arcade-táknin. **Monolith** er það edrú: halalaus fleygur, beinar brúnir og hvöss horn út í gegn og hringur úr kubbum þegar beðið er. Öll þrjú fylgja litum þínum þegar þú skiptir um þemu. Veldu **Adwaita** til að fara aftur í staðlaða bendilinn.

Bendlaþemu sem þú setur upp sjálfur, úr pakka eða í `~/.local/share/icons`, birtast í sama veljaranum með sinni eigin forskoðun. Þau halda sínum eigin litum.

Þú getur líka keyrt `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Settu upp sett úr Git-geymslu undir _Appearance > Cursors > Install_ eða með `omarchy cursors install <git-url>`. Til að fjarlægja eitt notarðu _Appearance > Cursors > Remove_ eða `omarchy cursors remove <name>`. Þegar virka settið er fjarlægt kemur Kite aftur.

Bendillinn á skjáborðinu breytist strax. Ef gluggi sýnir enn fyrri bendilinn skaltu hætta í forritinu og opna það aftur úr ræsiforritinu. Qt, Electron, XWayland og Flatpak forrit geta haldið bendlinum sem þau hlóðu við ræsingu. Terminal sem þú áttir þegar opinn getur látið fyrra valið ganga áfram til undirferla sinna.

### Tákn forrita

Táknin í ræsiforriti forrita og dokkunni eru teiknuð í litum þemas þíns, svo þau breytast með því. Þau koma úr táknasetti, sem þú velur aðskilið frá þemanu undir _Appearance > Icons > Choose_, úr forskoðunum á hverju setti, á sama hátt og þú velur þema:

- _Papercraft_ er sjálfgefið: allt sem fylgir uppsett, teiknað í einum stíl. Forrit sem þekkjast á merkinu sínu, eins og Chrome, HEY eða YouTube, halda lögun sinni og taka á sig liti þemasins.
- _Arcade_ teiknar sömu forrit sem 8-bita pixlamyndlist, eins og gömul leikjatölva myndi gera.
- _Original_ sýnir hvert forrit með tákninu sem framleiðandi þess gaf því.

#### Að setja upp og búa til táknasett

Þú getur sett upp táknasett sem einhver annar hefur búið til með _Appearance > Icons > Install_ (eða `omarchy icons install <git url>`), og fjarlægt það aftur undir _Appearance > Icons > Remove_. _Appearance > Icons > Update_ sækir nýjustu útgáfu settanna sem þú hefur sett upp.

Til að búa til þitt eigið skaltu setja táknin þín í `~/.config/omarchy/icons/<name>/`, eina skrá fyrir hvert forrit, nefnda eftir `Icon=` línunni í `.desktop` skrá forritsins (ræsipóstur þess):

- Skrá sem endar á `.svg` er sýnd eins og hún er.
- Skrá sem endar á `.svg.tpl` er teiknuð í litum þemasins: skrifaðu `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eða `{{ icon_orange }}` þar sem litur á að fara.
- Bættu við `preview.png` til að sýna settið þitt í veljaranum. Án hennar teiknar Omarchy forskoðun úr táknunum þínum.

Sjálfgefna settið í `/usr/share/omarchy/icons/papercraft/` er góður staður til að byrja út frá. Til að breyta einu tákni í sjálfgefna settinu skaltu setja útgáfuna þína í `~/.config/omarchy/icons/papercraft/`.

### Ræsing og innskráning

Skjárinn sem biður um lykilorð drifsins þegar tölvan ræsist og innskráningarskjárinn fylgja þemanu líka. Í hvert skipti sem þú skiptir um þemu taka þeir upp bakgrunn þess, texta, áherslulit og rauða liti og sína eigin mynd í stað Omarchy-merkisins ef það hefur eina, svo það er ekkert sérstakt aflæsingarútlit að velja. Þema getur líka verið með mynd fyrir slökkvunarskjáinn. Á Apple Silicon Mac-tölvum heldur skjárinn fyrir lykilorð drifsins sjálfgefnu útliti Omarchy, sama hvaða þema er valið.

![Skjárinn fyrir lykilorð drifs í þremur þemum, hvert með Omarchy-merkinu og lykilorðareit í litum þess þema](images/themes-login.webp)

### Þemun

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
