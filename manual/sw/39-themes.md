# Mandhari

Mandhari huweka rangi na mandharinyuma ya mfumo mzima kwa mara moja. Omarchy huja na mandhari thelathini nzuri. Unaweza kuchagua kati yake kupitia _Appearance > Theme > Choose_ katika menyu ya Omarchy (`Super + Space`) au ruka moja kwa moja hadi kwenye kichagua mandhari kwa kutumia `Super + Ctrl + T`.

Kila mandhari hupamba eneo-kazi, terminal, Neovim, Activity Monitor (btop), kivinjari chako (Chrome, Chromium, Edge au Brave), na ganda lote la Omarchy: upau wa juu, menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Kwa Obsidian, lazima uchague mwenyewe mandhari ya Omarchy kupitia _Appearance > Themes_ ndani ya programu.

Mandhari zina seti ya picha za mandharinyuma ambazo unaweza kuchagua kati yake kwa kutumia `Super + Ctrl + W`. Angalia [mandharinyuma](40-backgrounds.md) kwa kuongeza zako mwenyewe.

_Vintage Machines_ ni kadi yake yenyewe karibu na mwisho. Bonyeza `Enter` ili kuifungua na uchague kutoka _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ na _Omarchy XP_, ambazo hugeuza eneo-kazi lote kuwa kompyuta nyingine, zikiwa na aikoni zake, viashiria, pau za vichwa, upau, kinga-skrini na skrini ya kufunga. `Escape` hurudi nyuma.

Kadi ya mwisho, _More themes_, hufungua mandhari zilizotengenezwa na jumuiya katika [themes.omarchy.org](https://themes.omarchy.org). Andika ili kutafuta, na bonyeza `Enter` ili kusakinisha uliyoichagua na ubadili kwenda kwake. _Appearance > Theme > Update_ hupata matoleo yake mapya zaidi. Unaweza pia [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

### Viashiria vya panya

Fungua _Appearance > Cursors > Choose_ ili kuhakiki seti katika rangi zako za sasa. **Kite**, ya chaguo-msingi, ina kishale kilichokunjwa na pete inayozunguka. **Arcade** huoanisha kingo zenye hatua na saa ya mchanga ya pikseli na aikoni za Arcade. **Monolith** ndiyo yenye kiasi: kabari isiyo na mkia, kingo zilizonyooka na pembe ngumu kote, na pete ya vitalu kwa ajili ya kusubiri. Zote tatu hufuata rangi zako unapobadilisha mandhari. Chagua **Adwaita** ili kurudi kwenye kishale cha kawaida.

Mandhari za kishale unazojisakinishia mwenyewe, kutoka kwenye kifurushi au ndani ya `~/.local/share/icons`, huonekana katika kichaguzi hicho hicho zikiwa na hakiki yake yenyewe. Zinabaki na rangi zake zenyewe.

Unaweza pia kuendesha `omarchy cursors list`, `omarchy cursors current` na `omarchy cursors set Kite`. Sakinisha seti kutoka kwenye hazina ya Git chini ya _Appearance > Cursors > Install_ au kwa `omarchy cursors install <git-url>`. Ili kuondoa moja, tumia _Appearance > Cursors > Remove_ au `omarchy cursors remove <name>`. Kuondoa seti inayotumika hurudisha Kite.

Kishale cha eneo-kazi hubadilika mara moja. Ikiwa dirisha bado linaonyesha kishale cha awali, funga na ufungue tena programu kutoka kwenye kizindua. Programu za Qt, Electron, XWayland na Flatpak zinaweza kubaki na kishale walichopakia wakati wa kuanza. Terminal ambayo tayari ulikuwa umeifungua inaweza kupitisha chaguo la awali kwa watoto wake.

### Aikoni za programu

Aikoni katika kizindua programu na dock huchorwa kwa rangi za mandhari yako, kwa hivyo hubadilika pamoja nayo. Hutoka kwenye seti ya aikoni, ambayo unaichagua tofauti na mandhari chini ya _Appearance > Icons > Choose_, kutoka kwenye hakiki za kila seti, kwa njia ile ile unavyochagua mandhari:

- _Papercraft_ ndiyo ya chaguo-msingi: kila kitu kilichokuja kimesakinishwa, kimechorwa kwa mtindo mmoja. Programu zinazojulikana kwa nembo yake, kama Chrome, HEY, au YouTube, hubaki na umbo lake na huchukua rangi za mandhari.
- _Arcade_ huchora programu hizo hizo kama sanaa ya pikseli ya 8-bit, kama console ya zamani ya mchezo ingefanya.
- _Cutout_ huzichora kama chapa nzito zilizokatwa kwa mkono zenye ukingo wa karatasi. Ndiyo seti ambayo _Bound_ huja nayo.
- _Original_ huonyesha kila programu ikiwa na aikoni ambayo mtengenezaji wake aliipa.

#### Kusakinisha na kutengeneza seti za aikoni

Unaweza kusakinisha seti ya aikoni ambayo mtu mwingine ametengeneza kwa _Appearance > Icons > Install_ (au `omarchy icons install <git url>`), na kuiondoa tena chini ya _Appearance > Icons > Remove_. _Appearance > Icons > Update_ huleta toleo jipya zaidi la seti ulizosakinisha.

Ili kutengeneza yako mwenyewe, weka aikoni zako katika `~/.config/omarchy/icons/<name>/`, faili moja kwa kila programu, iliyopewa jina kufuatia mstari wa `Icon=` wa faili ya `.desktop` ya programu (kiingilio chake cha kizindua):

- Faili inayoishia na `.svg` huonyeshwa kama ilivyo.
- Faili inayoishia na `.svg.tpl` huchorwa kwa rangi za mandhari: andika `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` au `{{ icon_orange }}` mahali ambapo rangi huenda.
- Ongeza `preview.png` ili kuonyesha seti yako katika kichaguzi. Bila moja, Omarchy huchora hakiki kutoka kwenye aikoni zako.

Seti ya chaguo-msingi katika `/usr/share/omarchy/icons/papercraft/` ni mahali pazuri pa kuanzia. Ili kubadilisha aikoni moja ya seti ya chaguo-msingi, weka toleo lako katika `~/.config/omarchy/icons/papercraft/`.

### Kuwasha na kuingia

Skrini inayokuomba nenosiri la diski yako kompyuta inapoanza, na skrini ya kuingia, hufuata mandhari pia. Kila unapobadilisha mandhari, huchukua mandharinyuma yake, maandishi, lafudhi, na rangi nyekundu, na picha yake yenyewe badala ya nembo ya Omarchy ikiwa ina moja, kwa hivyo hakuna muundo tofauti wa kufungua wa kuchagua. Mandhari inaweza pia kuwa na picha kwa ajili ya skrini ya kuzima. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano wa chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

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

 ![giants](../themes/giants/preview.png)
_Giants_
