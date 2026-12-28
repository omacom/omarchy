# Mandhari

Mandhari huweka rangi na mandharinyuma ya mfumo mzima kwa wakati mmoja. Omarchy huja na mandhari ishirini na tatu nzuri. Unaweza kuchagua kati yake kupitia _Appearance > Theme > Choose_ katika menyu ya Omarchy (`Super + Space`) au ruka moja kwa moja hadi kichagua mandhari kwa kutumia `Super + Ctrl + T`.

Kila mandhari hupamba eneo-kazi, terminali, Neovim, Activity Monitor (btop), kivinjari chako (Chrome, Chromium, Edge au Brave), na shell nzima ya Omarchy: upau wa juu, menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Kwa Obsidian, lazima uchague mwenyewe mandhari ya Omarchy kupitia _Appearance > Themes_ ndani ya programu.

Mandhari zina mkusanyo wa picha za mandharinyuma ambazo unaweza kuchagua kati yake kwa kutumia `Super + Ctrl + W`. Tazama [mandharinyuma](40-backgrounds.md) kwa kuongeza zako mwenyewe.

Kadi ya mwisho, _More themes_, hufungua mandhari zilizotengenezwa na jumuiya kwenye [themes.omarchy.org](https://themes.omarchy.org). Andika kutafuta, na ubonyeze `Enter` kusakinisha uliyochagua na kubadili uitumie. _Appearance > Theme > Update_ hupata matoleo yake mapya zaidi. Unaweza pia [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

### Vishale vya panya

Fungua _Appearance > Cursors > Choose_ ili kuona mapema seti katika rangi zako za sasa. **Kite**, ya chaguomsingi, ina kionyeshi kilichokunjwa na duara linalozunguka. **Arcade** huoanisha kingo zenye ngazi na hourglass ya pikseli na aikoni za Arcade. **Monolith** ndiyo yenye utulivu: kabari isiyo na mkia, kingo zilizonyooka na pembe kali kote, na duara la vitalu kwa kusubiri. Zote tatu hufuata rangi zako unapobadilisha mandhari. Chagua **Adwaita** kurudi kwenye kionyeshi cha kawaida.

Mandhari za vionyeshi unazojisakinishia mwenyewe, kutoka kwenye kifurushi au ndani ya `~/.local/share/icons`, huonekana kwenye kichaguzi hicho hicho zikiwa na onyesho lao la mapema. Zinabaki na rangi zao wenyewe.

Unaweza pia kuendesha `omarchy cursors list`, `omarchy cursors current` na `omarchy cursors set Kite`. Sakinisha seti kutoka kwenye hazina ya Git chini ya _Appearance > Cursors > Install_ au kwa `omarchy cursors install <git-url>`. Kuondoa moja, tumia _Appearance > Cursors > Remove_ au `omarchy cursors remove <name>`. Kuondoa seti inayotumika humrudisha Kite.

Kionyeshi cha eneo-kazi hubadilika mara moja. Kama dirisha bado linaonyesha kionyeshi cha awali, funga na ufungue tena programu kutoka kwenye kizindua. Programu za Qt, Electron, XWayland na Flatpak zinaweza kubaki na kionyeshi walichopakia wakati wa kuanza. Terminali ambayo tayari ilikuwa imefunguliwa inaweza kupitisha chaguo la awali kwa programu zake tanzu.

### Aikoni za programu

Aikoni zilizo kwenye kizindua programu na kizinda huchorwa katika rangi za mandhari yako, hivyo hubadilika pamoja nayo. Hutoka kwenye seti ya aikoni, ambayo unaichagua tofauti na mandhari chini ya _Appearance > Icons > Choose_, kupitia maonyesho ya mapema ya kila seti, kwa njia ile ile unavyochagua mandhari:

- _Papercraft_ ndiyo ya chaguomsingi: kila kitu kinachokuja kikiwa kimesakinishwa, kimechorwa kwa mtindo mmoja. Programu zinazojulikana kwa nembo yake, kama Chrome, HEY, au YouTube, hubaki na umbo lake na kuchukua rangi za mandhari.
- _Arcade_ huchora programu hizo hizo kama sanaa ya pikseli ya 8-bit, kama kiweko cha zamani cha michezo kingefanya.
- _Original_ huonyesha kila programu ikiwa na aikoni ambayo mtengenezaji wake aliipa.

#### Kusakinisha na kutengeneza seti za aikoni

Unaweza kusakinisha seti ya aikoni ambayo mtu mwingine ametengeneza kwa _Appearance > Icons > Install_ (au `omarchy icons install <git url>`), na kuiondoa tena chini ya _Appearance > Icons > Remove_. _Appearance > Icons > Update_ huleta toleo jipya zaidi la seti ulizosakinisha.

Kutengeneza yako mwenyewe, weka aikoni zako katika `~/.config/omarchy/icons/<name>/`, faili moja kwa kila programu, iliyopewa jina kulingana na mstari wa `Icon=` wa faili ya `.desktop` ya programu (kiingilio chake cha kizindua):

- Faili inayoishia na `.svg` huonyeshwa kama ilivyo.
- Faili inayoishia na `.svg.tpl` huchorwa kwa rangi za mandhari: andika `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` au `{{ icon_orange }}` pale ambapo rangi inapaswa kuwa.
- Ongeza `preview.png` ili kuonyesha seti yako kwenye kichaguzi. Bila hiyo, Omarchy huchora onyesho la mapema kutokana na aikoni zako.

Seti ya chaguomsingi katika `/usr/share/omarchy/icons/papercraft/` ni mahali pazuri pa kuanzia. Kubadilisha aikoni moja ya seti ya chaguomsingi, weka toleo lako katika `~/.config/omarchy/icons/papercraft/`.

### Kuwasha na kuingia

Skrini inayokuomba nenosiri la diski yako wakati kompyuta inaanza, na skrini ya kuingia, hufuata mandhari pia. Kila unapobadilisha mandhari, huchukua mandharinyuma yake, maandishi, lafudhi, na rangi nyekundu, na picha yake mwenyewe badala ya nembo ya Omarchy kama ina hiyo, hivyo hakuna muundo tofauti wa kufungua wa kuchagua. Mandhari pia inaweza kuwa na picha kwa ajili ya skrini ya kuzima. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano wa chaguomsingi wa Omarchy iwe mandhari ipi.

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
