# Mandhari

Mandhari huweka rangi na mandharinyuma ya mfumo mzima kwa wakati mmoja. Omarchy huja na mandhari ishirini na tisa nzuri. Unaweza kuchagua kati yazo kupitia _Mwonekano > Mandhari > Chagua_ katika menyu ya Omarchy (`Super + Space`) au ruka moja kwa moja hadi kichagua mandhari kwa kutumia `Super + Ctrl + T`.

Kila mandhari huweka mtindo wa eneo-kazi, terminali, Neovim, Activity Monitor (btop), kivinjari chako (Chrome, Chromium, Edge au Brave), na shell nzima ya Omarchy: upau wa juu, menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Kwa Obsidian, lazima uchague mwenyewe mandhari ya Omarchy kupitia _Mwonekano > Mandhari_ ndani ya programu.

Mandhari zina seti ya picha za mandharinyuma ambazo unaweza kuchagua kati yazo kwa kutumia `Super + Ctrl + W`. Tazama [mandharinyuma](40-backgrounds.md) kwa kuongeza zako mwenyewe.

_Vintage Machines_ ni kadi yake yenyewe karibu na mwisho. Bonyeza `Enter` kuifungua na uchague kutoka _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ na _Omac OS X_, ambazo hubadilisha eneo-kazi lote kuwa kompyuta nyingine, zikiwa na aikoni zao, viashiria, pau za vichwa, upau, kiokoa skrini na skrini ya kufunga. `Escape` hurudi nyuma.

Kadi ya mwisho, _More themes_, hufungua mandhari zilizotengenezwa na jumuiya kwenye [themes.omarchy.org](https://themes.omarchy.org). Andika ili kutafuta, na ubonyeze `Enter` kusakinisha uliyochagua na kubadili uitumie. _Mwonekano > Mandhari > Sasisha_ hupata matoleo yao mapya zaidi. Unaweza pia [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

### Viashiria vya kipanya

Fungua _Mwonekano > Viashiria > Chagua_ ili kuhakiki seti katika rangi zako za sasa. **Kite**, chaguo-msingi, ina kiashiria kilichokunjwa na pete inayozunguka. **Arcade** huoanisha kingo zenye hatua na saa ya mchanga ya pikseli na aikoni za Arcade. **Monolith** ndiyo yenye utulivu: kabari isiyo na mkia, kingo zilizonyooka na pembe ngumu kote, na pete ya vitalu kwa kusubiri. Zote tatu hufuata rangi zako unapobadilisha mandhari. Chagua **Adwaita** kurudi kwenye kiashiria cha kawaida.

Seti za viashiria unazojisakinishia mwenyewe, kutoka kwenye kifurushi au kwenye `~/.local/share/icons`, huonekana katika kichaguzi hicho hicho zikiwa na hakikisho lao. Zinabaki na rangi zao.

Unaweza pia kuendesha `omarchy cursors list`, `omarchy cursors current` na `omarchy cursors set Kite`. Sakinisha seti kutoka kwenye hazina ya Git chini ya _Mwonekano > Viashiria > Sakinisha_ au kwa `omarchy cursors install <git-url>`. Kuondoa moja, tumia _Mwonekano > Viashiria > Ondoa_ au `omarchy cursors remove <name>`. Kuondoa seti inayotumika humrudisha Kite.

Kiashiria cha eneo-kazi hubadilika mara moja. Kama dirisha bado linaonyesha kiashiria cha awali, funga na ufungue tena programu kutoka kwenye kizindua. Programu za Qt, Electron, XWayland na Flatpak zinaweza kubaki na kiashiria walichopakia wakati wa kuanza. Terminali uliyokuwa umeshafungua inaweza kupitisha chaguo la awali kwa watoto wake.

### Aikoni za programu

Aikoni katika kizindua programu na doksi huchorwa kwa rangi za mandhari yako, kwa hiyo hubadilika pamoja nayo. Hutoka kwenye seti ya aikoni, ambayo unaichagua tofauti na mandhari chini ya _Mwonekano > Aikoni > Chagua_, kutoka kwenye hakikisho za kila seti, kwa njia ile ile unavyochagua mandhari:

- _Papercraft_ ndiyo chaguo-msingi: kila kitu kinachokuja kikiwa kimesakinishwa, kimechorwa kwa mtindo mmoja. Programu zinazojulikana kwa nembo yao, kama Chrome, HEY, au YouTube, hubaki na umbo lake na kuchukua rangi za mandhari.
- _Arcade_ huchora programu hizo hizo kama sanaa ya pikseli ya 8-bit, kama kiweko cha zamani cha michezo kingefanya.
- _Original_ huonyesha kila programu ikiwa na aikoni ambayo mtengenezaji wake aliipa.

#### Kusakinisha na kutengeneza seti za aikoni

Unaweza kusakinisha seti ya aikoni ambayo mtu mwingine ametengeneza kwa _Mwonekano > Aikoni > Sakinisha_ (au `omarchy icons install <git url>`), na kuiondoa tena chini ya _Mwonekano > Aikoni > Ondoa_. _Mwonekano > Aikoni > Sasisha_ huleta toleo jipya zaidi la seti ulizosakinisha.

Kutengeneza yako mwenyewe, weka aikoni zako katika `~/.config/omarchy/icons/<name>/`, faili moja kwa kila programu, iliyopewa jina kufuatia mstari wa `Icon=` wa faili ya `.desktop` ya programu (kiingilio chake cha kizindua):

- Faili inayoishia na `.svg` huonyeshwa kama ilivyo.
- Faili inayoishia na `.svg.tpl` huchorwa kwa rangi za mandhari: andika `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` au `{{ icon_orange }}` mahali ambapo rangi huenda.
- Ongeza `preview.png` kuonyesha seti yako katika kichaguzi. Bila moja, Omarchy huchora hakikisho kutoka kwenye aikoni zako.

Seti chaguo-msingi katika `/usr/share/omarchy/icons/papercraft/` ni mahali pazuri pa kuanzia. Kubadilisha aikoni moja ya seti chaguo-msingi, weka toleo lako katika `~/.config/omarchy/icons/papercraft/`.

### Kuwasha na kuingia

Skrini inayokuomba nenosiri la diski yako kompyuta inapoanza, na skrini ya kuingia, pia hufuata mandhari. Kila unapobadilisha mandhari, huchukua mandharinyuma yake, maandishi, rangi ya lafudhi na rangi nyekundu, na picha yake yenyewe badala ya nembo ya Omarchy kama ina moja, kwa hiyo hakuna muundo tofauti wa kufungua wa kuchagua. Mandhari inaweza pia kuwa na picha ya skrini ya kuzima. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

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

 ![bound](../themes/bound/preview.png)
_Bound_
