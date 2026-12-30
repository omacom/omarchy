# Þemu

Þema stillir liti og bakgrunn alls kerfisins í einu. Omarchy fylgja tuttugu og átta falleg þemu. Þú getur valið á milli þeirra í gegnum _Útlit > Þema > Velja_ í Omarchy-valmyndinni (`Super + Space`) eða hoppað beint í þemavalið með `Super + Ctrl + T`.

Hvert þema stílsetur skjáborðið, terminal, Neovim, Activity Monitor (btop), vafrann þinn (Chrome, Chromium, Edge eða Brave) og alla Omarchy-skelina: efstu stikuna, valmynd, tilkynningar, sprettiglugga fyrir hljóðstyrk og birtustig og læsiskjáinn. Fyrir Obsidian þarftu að velja Omarchy-þemað handvirkt í gegnum _Útlit > Þemu_ inni í appinu.

Þemu hafa safn bakgrunnsmynda sem þú getur valið á milli með `Super + Ctrl + W`. Sjá [bakgrunna](40-backgrounds.md) til að bæta við þínum eigin.

_Vintage Machines_ er sitt eigið kort nærri endanum. Ýttu á `Enter` til að opna það og velja úr _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ og _Omac OS X_, sem breyta öllu skjáborðinu í aðra tölvu, með eigin táknum, bendilum, titilstikum, stiku, skjáhvílu og læsiskjá. `Escape` fer til baka.

Síðasta kortið, _More themes_, opnar þemun sem samfélagið hefur búið til á [themes.omarchy.org](https://themes.omarchy.org). Skrifaðu til að leita og ýttu á `Enter` til að setja upp það sem þú valdir og skipta yfir í það. _Útlit > Þema > Uppfæra_ sækir nýjustu útgáfur þeirra. Þú getur líka [búið til þitt eigið þema](43-making-your-own-theme.md).

### Músarbendlar

Opnaðu _Útlit > Bendlar > Velja_ til að forskoða settin í núverandi litum þínum. **Kite**, sá sjálfgefni, er með brotinn bendil og snúningshring. **Arcade** parar þrepótta kanta og pixlað stundaglas við Arcade-táknin. **Monolith** er sá látlausi: halalaus fleygur, beinir kantar og hvöss horn í gegn og hringur úr kubbum fyrir bið. Öll þrjú fylgja litum þínum þegar þú skiptir um þemu. Veldu **Adwaita** til að fara aftur í staðlaða bendilinn.

Bendlaþemu sem þú setur upp sjálfur, úr pakka eða í `~/.local/share/icons`, birtast í sama veljara með eigin forskoðun. Þau halda sínum eigin litum.

Þú getur líka keyrt `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Settu upp sett úr Git-geymslu undir _Útlit > Bendlar > Setja upp_ eða með `omarchy cursors install <git-url>`. Til að fjarlægja eitt notarðu _Útlit > Bendlar > Fjarlægja_ eða `omarchy cursors remove <name>`. Að fjarlægja virka settið kemur Kite aftur.

Skjáborðsbendillinn breytist strax. Ef gluggi sýnir enn fyrri bendilinn skaltu hætta í appinu og opna það aftur úr ræsiforritinu. Qt, Electron, XWayland og Flatpak-forrit geta haldið bendlinum sem þau hlóðu við ræsingu. Terminal sem þú áttir þegar opinn getur látið fyrra valið ganga áfram til barnaferla sinna.

### Forritatákn

Táknin í forritaræsinum og bryggjunni eru teiknuð í litum þemas þíns, svo þau breytast með því. Þau koma úr táknasetti, sem þú velur aðskilið frá þemanu undir _Útlit > Tákn > Velja_, úr forskoðunum á hverju setti, á sama hátt og þú velur þema:

- _Papercraft_ er sjálfgefið: allt sem fylgir uppsett, teiknað í einum stíl. Forrit sem þekkjast á merki sínu, eins og Chrome, HEY eða YouTube, halda lögun sinni og taka á sig liti þemans.
- _Arcade_ teiknar sömu forrit sem 8-bita pixlalist, eins og gömul leikjatölva myndi gera.
- _Original_ sýnir hvert forrit með tákninu sem framleiðandi þess gaf því.

#### Að setja upp og búa til táknasett

Þú getur sett upp táknasett sem einhver annar hefur búið til með _Útlit > Tákn > Setja upp_ (eða `omarchy icons install <git url>`), og fjarlægt það aftur undir _Útlit > Tákn > Fjarlægja_. _Útlit > Tákn > Uppfæra_ sækir nýjustu útgáfu settanna sem þú hefur sett upp.

Til að búa til þitt eigið skaltu setja táknin þín í `~/.config/omarchy/icons/<name>/`, eina skrá fyrir hvert forrit, nefnda eftir `Icon=` línunni í `.desktop` skrá forritsins (ræsigagni þess):

- Skrá sem endar á `.svg` er sýnd eins og hún er.
- Skrá sem endar á `.svg.tpl` er teiknuð í litum þemans: skrifaðu `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eða `{{ icon_orange }}` þar sem litur á að vera.
- Bættu við `preview.png` til að sýna settið þitt í veljaranum. Án hennar teiknar Omarchy forskoðun úr táknunum þínum.

Sjálfgefna settið í `/usr/share/omarchy/icons/papercraft/` er góður staður til að byrja á. Til að breyta einu tákni úr sjálfgefna settinu skaltu setja útgáfuna þína í `~/.config/omarchy/icons/papercraft/`.

### Ræsing og innskráning

Skjárinn sem biður um lykilorð disksins þegar tölvan ræsist og innskráningarskjárinn fylgja þemanu líka. Í hvert skipti sem þú skiptir um þema taka þeir upp bakgrunn þess, texta, áherslulit og rauða liti og eigin mynd þess í stað Omarchy-merkisins ef það hefur slíka, svo það er engin sérstök aflæsingarhönnun til að velja. Þema getur líka haft mynd fyrir slökkvunarskjáinn. Á Apple Silicon Mac-tölvum heldur lykilorðaskjár disksins sjálfgefnu útliti Omarchy, sama hvaða þema er valið.

![Lykilorðaskjár disksins í þremur þemum, hver með Omarchy-merkinu og lykilorðareit í litum þess þema](images/themes-login.webp)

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
