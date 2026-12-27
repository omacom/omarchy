# Þemu

Þema stillir liti og bakgrunn alls kerfisins í einu. Omarchy kemur með tuttugu og þrjú falleg þemu. Þú getur valið á milli þeirra í gegnum _Útlit > Þema > Velja_ í Omarchy-valmyndinni (`Super + Space`) eða farið beint í þemavalið með `Super + Ctrl + T`.

Hvert þema stílar skjáborðið, útstöðina, Neovim, Activity Monitor (btop), vafrann þinn (Chrome, Chromium, Edge eða Brave) og alla Omarchy-skelina: efstu stikuna, valmyndina, tilkynningar, sprettiglugga fyrir hljóðstyrk og birtustig og læsiskjáinn. Fyrir Obsidian þarftu að velja Omarchy-þemað handvirkt í gegnum _Útlit > Þemu_ inni í forritinu.

Þemu eru með safn bakgrunnsmynda sem þú getur valið á milli með `Super + Ctrl + W`. Sjá [bakgrunnar](40-backgrounds.md) til að bæta við þínum eigin.

Þú finnur enn fleiri þemu á [síðunni með aukaþemum](https://omarchy.org/themes/) eða jafnvel [búið til þitt eigið þema](43-making-your-own-theme.md).

### Músarbendlar

Opnaðu _Útlit > Bendlar > Velja_ til að forskoða settin í núverandi litum þínum. **Kite**, sjálfgefni, er með samanbrotinn bendil og snúningshring. **Arcade** parar þrepóttar brúnir og pixlað stundaglas við Arcade-táknin. **Monolith** er hið hófsama: halalaus fleygur, beinar brúnir og hörð horn alls staðar, og hringur úr kubbum fyrir bið. Öll þrjú fylgja litunum þínum þegar þú skiptir um þemu. Veldu **Adwaita** til að fara aftur í staðlaða bendilinn.

Bendlaþemu sem þú setur upp sjálfur, úr pakka eða í `~/.local/share/icons`, birtast í sama veljaranum með sinni eigin forskoðun. Þau halda sínum eigin litum.

Þú getur líka keyrt `omarchy cursors list`, `omarchy cursors current` og `omarchy cursors set Kite`. Settu upp sett úr Git-geymslu undir _Útlit > Bendlar > Setja upp_ eða með `omarchy cursors install <git-url>`. Til að fjarlægja eitt notarðu _Útlit > Bendlar > Fjarlægja_ eða `omarchy cursors remove <name>`. Ef virka settið er fjarlægt kemur Kite aftur.

Bendillinn á skjáborðinu breytist strax. Ef gluggi sýnir enn fyrri bendilinn skaltu hætta í forritinu og opna það aftur úr ræsinum. Qt-, Electron-, XWayland- og Flatpak-forrit geta haldið bendlinum sem þau hlóðu við ræsingu. Útstöð sem þú hafðir þegar opin getur látið fyrra valið ganga áfram til barnaferla sinna.

### Forritatákn

Táknin í forritaræsinum og bryggjunni eru teiknuð í litum þemasins þíns, svo þau breytast með því. Þau koma úr táknasetri, sem þú velur aðskilið frá þemanu undir _Útlit > Tákn > Velja_, úr forskoðunum á hverju setti, á sama hátt og þú velur þema:

- _Papercraft_ er sjálfgefið: allt sem kemur uppsett, teiknað í einum stíl. Forrit sem þekkjast á merkinu sínu, eins og Chrome, HEY eða YouTube, halda lögun sinni og taka á sig liti þemasins.
- _Arcade_ teiknar sömu forrit sem 8-bita pixlamyndir, eins og gömul leikjatölva myndi gera.
- _Original_ sýnir hvert forrit með tákninu sem framleiðandi þess gaf því.

#### Að setja upp og búa til táknasett

Þú getur sett upp táknasett sem einhver annar hefur búið til með _Útlit > Tákn > Setja upp_ (eða `omarchy icons install <git url>`), og fjarlægt það aftur undir _Útlit > Tákn > Fjarlægja_. _Útlit > Tákn > Uppfæra_ sækir nýjustu útgáfuna af settunum sem þú hefur sett upp.

Til að búa til þitt eigið skaltu setja táknin þín í `~/.config/omarchy/icons/<name>/`, eina skrá fyrir hvert forrit, nefnda eftir `Icon=`-línunni í `.desktop`-skrá forritsins (færslunni þess í ræsinum):

- Skrá sem endar á `.svg` er sýnd eins og hún er.
- Skrá sem endar á `.svg.tpl` er teiknuð í litum þemasins: skrifaðu `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eða `{{ icon_orange }}` þar sem litur á að vera.
- Bættu við `preview.png` til að sýna settið þitt í veljaranum. Án hennar teiknar Omarchy forskoðun úr táknunum þínum.

Sjálfgefna settið í `/usr/share/omarchy/icons/papercraft/` er góður staður til að byrja á. Til að breyta einu tákni í sjálfgefna settinu skaltu setja útgáfuna þína í `~/.config/omarchy/icons/papercraft/`.

### Ræsing og innskráning

Skjárinn sem biður um lykilorð drifsins þegar tölvan ræsist, og innskráningarskjárinn, fylgja þemanu líka. Í hvert skipti sem þú skiptir um þemu taka þeir upp bakgrunn, texta, áherslulit og rauða liti þess, svo það er engin sérstök aflæsingarhönnun til að velja. Á Apple Silicon Mac-tölvum heldur lykilorðsskjár drifsins sjálfgefnu útliti Omarchy, sama hvert þemað er.

![Lykilorðsskjár drifsins í þremur þemum, hver með merki Omarchy og lykilorðsreit í litum viðkomandi þema](images/themes-login.webp)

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
