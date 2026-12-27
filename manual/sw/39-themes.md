# Mandhari

Mandhari huweka rangi na mandharinyuma ya mfumo mzima kwa wakati mmoja. Omarchy huja na mandhari ishirini na tatu nzuri. Unaweza kuchagua kati yake kupitia _Muonekano > Mandhari > Chagua_ katika menyu ya Omarchy (`Super + Space`) au kwenda moja kwa moja kwenye kichagua mandhari kwa kutumia `Super + Ctrl + T`.

Kila mandhari hupamba eneo-kazi, terminali, Neovim, Activity Monitor (btop), kivinjari chako (Chrome, Chromium, Edge au Brave), na shell nzima ya Omarchy: upau wa juu, menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Kwa Obsidian, lazima uchague mwenyewe mandhari ya Omarchy kupitia _Muonekano > Mandhari_ ndani ya programu.

Mandhari zina seti ya picha za mandharinyuma ambazo unaweza kuchagua kati yake kwa kutumia `Super + Ctrl + W`. Tazama [mandharinyuma](40-backgrounds.md) kwa kuongeza zako mwenyewe.

Unaweza kupata mandhari zaidi zaidi kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) au hata [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

### Vishale vya kipanya

Fungua _Muonekano > Vishale > Chagua_ ili kuhakiki seti katika rangi zako za sasa. **Kite**, chaguo-msingi, ina kielekezi kilichokunjwa na pete inayozunguka. **Arcade** huoanisha kingo zenye ngazi na hourglass ya pikseli na ikoni za Arcade. **Monolith** ndiyo yenye utulivu: kabari isiyo na mkia, kingo zilizonyooka na pembe ngumu kote, na pete ya vizuizi kwa kusubiri. Zote tatu hufuata rangi zako unapobadilisha mandhari. Chagua **Adwaita** ili kurudi kwenye kishale cha kawaida.

Mandhari za vishale unazojisakinishia mwenyewe, kutoka kwenye kifurushi au kwenye `~/.local/share/icons`, huonekana katika kichaguzi hicho hicho zikiwa na hakikisho lake lenyewe. Huhifadhi rangi zake zenyewe.

Unaweza pia kuendesha `omarchy cursors list`, `omarchy cursors current` na `omarchy cursors set Kite`. Sakinisha seti kutoka kwenye hazina ya Git chini ya _Muonekano > Vishale > Sakinisha_ au kwa `omarchy cursors install <git-url>`. Ili kuondoa moja, tumia _Muonekano > Vishale > Ondoa_ au `omarchy cursors remove <name>`. Kuondoa seti inayotumika hurejesha Kite.

Kielekezi cha eneo-kazi hubadilika mara moja. Kama dirisha bado linaonyesha kielekezi cha awali, funga na ufungue tena programu kutoka kwenye kizindua. Programu za Qt, Electron, XWayland na Flatpak zinaweza kuhifadhi kishale walichopakia wakati wa kuanza. Terminali ambayo tayari ulikuwa umeifungua inaweza kupitisha chaguo la awali kwa michakato yake ya chini.

### Ikoni za programu

Ikoni katika kizindua programu na dock huchorwa kwa rangi za mandhari yako, kwa hiyo hubadilika pamoja nayo. Hutoka kwenye seti ya ikoni, ambayo unaichagua tofauti na mandhari chini ya _Muonekano > Ikoni > Chagua_, kutoka kwenye hakikisho la kila seti, kwa njia ile ile unavyochagua mandhari:

- _Papercraft_ ndiyo chaguo-msingi: kila kitu kinachokuja kimesakinishwa, kimechorwa kwa mtindo mmoja. Programu zinazojulikana kwa nembo yake, kama Chrome, HEY, au YouTube, huhifadhi umbo lake na kuchukua rangi za mandhari.
- _Arcade_ huchora programu hizo hizo kama sanaa ya pikseli ya 8-bit, kama vile kiweko cha zamani cha michezo kingefanya.
- _Original_ huonyesha kila programu ikiwa na ikoni ambayo mtengenezaji wake aliipa.

#### Kusakinisha na kutengeneza seti za ikoni

Unaweza kusakinisha seti ya ikoni ambayo mtu mwingine ametengeneza kwa _Muonekano > Ikoni > Sakinisha_ (au `omarchy icons install <git url>`), na kuiondoa tena chini ya _Muonekano > Ikoni > Ondoa_. _Muonekano > Ikoni > Sasisha_ huleta toleo jipya zaidi la seti ulizosakinisha.

Ili kutengeneza yako mwenyewe, weka ikoni zako katika `~/.config/omarchy/icons/<name>/`, faili moja kwa kila programu, iliyopewa jina kulingana na mstari wa `Icon=` wa faili ya `.desktop` ya programu (kiingilio chake cha kizindua):

- Faili inayoishia na `.svg` huonyeshwa kama ilivyo.
- Faili inayoishia na `.svg.tpl` huchorwa kwa rangi za mandhari: andika `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` au `{{ icon_orange }}` mahali ambapo rangi huenda.
- Ongeza `preview.png` ili kuonyesha seti yako katika kichaguzi. Bila moja, Omarchy huchora hakikisho kutoka kwenye ikoni zako.

Seti chaguo-msingi katika `/usr/share/omarchy/icons/papercraft/` ni mahali pazuri pa kuanzia. Ili kubadilisha ikoni moja ya seti chaguo-msingi, weka toleo lako katika `~/.config/omarchy/icons/papercraft/`.

### Kuwasha na kuingia

Skrini inayokuomba nenosiri la diski yako kompyuta inapoanza, na skrini ya kuingia, hufuata mandhari pia. Kila unapobadilisha mandhari, huchukua mandharinyuma yake, maandishi, lafudhi, na rangi nyekundu, kwa hiyo hakuna muundo tofauti wa kufungua wa kuchagua. Kwenye Apple Silicon Macs, skrini ya nenosiri la diski huhifadhi mwonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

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
