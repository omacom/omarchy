# Mandhari

Mandhari huweka rangi na mandharinyuma ya mfumo mzima kwa wakati mmoja. Omarchy huja na mandhari ishirini na tatu nzuri. Unaweza kuchagua kati yake kupitia _Appearance > Theme_ katika menyu ya Omarchy (`Super + Space`) au kuruka moja kwa moja hadi kwenye kichagua mandhari kwa kutumia `Super + Ctrl + T`.

Kila mandhari hupamba eneo-kazi, terminali, Neovim, Activity Monitor (btop), kivinjari chako (Chrome, Chromium, Edge au Brave), na ganda zima la Omarchy: upau wa juu, menyu, arifa, vidadisi vya sauti na mwangaza, na skrini ya kufunga. Kwa Obsidian, lazima uchague mwenyewe mandhari ya Omarchy kupitia _Appearance > Themes_ ndani ya programu.

Mandhari zina seti ya picha za mandharinyuma unazoweza kuchagua kati yake kwa kutumia `Super + Ctrl + W`. Tazama [mandharinyuma](40-backgrounds.md) ili kuongeza zako mwenyewe.

Unaweza kupata mandhari zaidi zaidi kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) au hata [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

### Vishale vya kipanya

Fungua _Appearance > Cursors_ ili kuhakiki seti katika rangi zako za sasa. **Kite**, chaguo-msingi, ina kishale kilichokunjwa na pete inayozunguka. **Arcade** huoanisha kingo zenye ngazi na hourglass ya pikseli na aikoni za Arcade. Zote mbili hufuata rangi zako unapobadilisha mandhari. Chagua **Adwaita** ili kurudi kwenye kishale cha kawaida.

Mandhari za vishale unazojisakinishia mwenyewe, kutoka kwenye kifurushi au ndani ya `~/.local/share/icons`, huonekana katika kichagua hicho hicho zikiwa na hakiki yake yenyewe. Zinahifadhi rangi zake zenyewe.

Unaweza pia kuendesha `omarchy cursors list`, `omarchy cursors current` na `omarchy cursors set Kite`. Sakinisha seti kutoka kwenye hazina ya Git chini ya _Install > Style > Cursors_ au kwa `omarchy cursors install <git-url>`. Ili kuondoa moja, tumia _Remove > Cursors_ au `omarchy cursors remove <name>`. Kuondoa seti inayotumika kunarudisha Kite.

Kishale cha eneo-kazi hubadilika mara moja. Kama dirisha bado linaonyesha kishale cha awali, funga na ufungue tena programu kutoka kwenye kizindua. Programu za Qt, Electron, XWayland na Flatpak zinaweza kuhifadhi kishale zilichopakia wakati wa kuanza. Terminali ambayo tayari ulikuwa umeifungua inaweza kupitisha chaguo la awali kwa michakato yake ya watoto.

### Aikoni za programu

Aikoni zilizo katika kizindua programu na doki huchorwa kwa rangi za mandhari yako, kwa hivyo hubadilika pamoja nayo. Zinatokana na seti ya aikoni, ambayo unaichagua kando na mandhari chini ya _Appearance > Icons_, kutoka kwenye hakiki za kila seti, kwa njia ile ile unavyochagua mandhari:

- _Papercraft_ ndiyo chaguo-msingi: kila kitu kinachokuja kikiwa kimesakinishwa, kimechorwa kwa mtindo mmoja. Programu zinazojulikana kwa nembo yake, kama Chrome, HEY, au YouTube, huhifadhi umbo lake na kuchukua rangi za mandhari.
- _Arcade_ huchora programu hizo hizo kama sanaa ya pikseli ya 8-bit, kama kiweko cha zamani cha michezo kingefanya.
- _Original_ huonyesha kila programu ikiwa na aikoni ambayo mtengenezaji wake aliipa.

#### Kusakinisha na kutengeneza seti za aikoni

Unaweza kusakinisha seti ya aikoni ambayo mtu mwingine ametengeneza kwa _Install > Style > Icons_ (au `omarchy icons install <git url>`), na kuiondoa tena chini ya _Remove > Icons_. _Update > Extra Icons_ huleta toleo jipya zaidi la seti ulizosakinisha.

Ili kutengeneza yako mwenyewe, weka aikoni zako katika `~/.config/omarchy/icons/<name>/`, faili moja kwa kila programu, iliyopewa jina kulingana na mstari wa `Icon=` wa faili la `.desktop` la programu (kiingilio chake cha kizindua):

- Faili linaloishia na `.svg` huonyeshwa kama lilivyo.
- Faili linaloishia na `.svg.tpl` huchorwa kwa rangi za mandhari: andika `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` au `{{ icon_orange }}` mahali ambapo rangi inapaswa kwenda.
- Ongeza `preview.png` ili kuonyesha seti yako katika kichagua. Bila moja, Omarchy huchora hakiki kutoka kwenye aikoni zako.

Seti chaguo-msingi katika `/usr/share/omarchy/icons/papercraft/` ni mahali pazuri pa kuanzia. Ili kubadilisha aikoni moja ya seti chaguo-msingi, weka toleo lako katika `~/.config/omarchy/icons/papercraft/`.

### Kuwasha na kuingia

Skrini inayokuomba nenosiri la diski yako kompyuta inapoanza, na skrini ya kuingia, hufuata mandhari pia. Kila unapobadilisha mandhari, zinachukua mandharinyuma, maandishi, rangi ya mkazo, na rangi nyekundu zake, kwa hivyo hakuna muundo tofauti wa kufungua wa kuchagua. Kwenye Apple Silicon Macs, skrini ya nenosiri la diski huhifadhi mwonekano chaguo-msingi wa Omarchy bila kujali mandhari.

![Skrini ya nenosiri la diski katika mandhari tatu, kila moja ikiwa na nembo ya Omarchy na sehemu ya nenosiri katika rangi za mandhari hiyo](images/themes-login.webp)

### Mandhari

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
