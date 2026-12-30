# Mandhari

Mandhari huweka rangi na mandharinyuma ya mfumo mzima kwa wakati mmoja. Omarchy huja na mandhari ishirini na nane nzuri. Unaweza kuchagua kati yake kupitia _Muonekano > Mandhari > Chagua_ kwenye menyu ya Omarchy (`Super + Space`) au kuruka moja kwa moja hadi kwenye kichaguzi cha mandhari kwa kutumia `Super + Ctrl + T`.

Kila mandhari huweka mtindo wa eneo-kazi, terminali, Neovim, Activity Monitor (btop), kivinjari chako (Chrome, Chromium, Edge au Brave), na ganda zima la Omarchy: upau wa juu, menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Kwa Obsidian, lazima uchague mwenyewe mandhari ya Omarchy kupitia _Muonekano > Mandhari_ ndani ya programu.

Mandhari zina seti ya picha za mandharinyuma unazoweza kuchagua kati yake kwa kutumia `Super + Ctrl + W`. Tazama [mandharinyuma](40-backgrounds.md) kwa kuongeza zako mwenyewe.

_Vintage Machines_ ni kadi yake yenyewe karibu na mwisho. Bonyeza `Enter` kuifungua na uchague kutoka _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ na _Omac OS X_, ambazo hugeuza eneo-kazi zima kuwa kompyuta nyingine, zikiwa na ikoni zake, vishale vyake, pau za mada, upau, kiokoa skrini na skrini ya kufunga. `Escape` hurudi nyuma.

Kadi ya mwisho, _Mandhari zaidi_, hufungua mandhari zilizotengenezwa na jumuiya kwenye [themes.omarchy.org](https://themes.omarchy.org). Andika kutafuta, kisha bonyeza `Enter` kusakinisha uliyoichagua na kubadili kwenda kwake. _Muonekano > Mandhari > Sasisha_ hupata matoleo yake mapya zaidi. Unaweza pia [kutengeneza mandhari yako mwenyewe](43-making-your-own-theme.md).

### Vishale vya kipanya

Fungua _Muonekano > Vishale > Chagua_ kuhakiki seti katika rangi zako za sasa. **Kite**, chaguo-msingi, ina kishale kilichokunjwa na duara linalozunguka. **Arcade** huoanisha kingo zenye hatua na saa ya mchanga ya pikseli pamoja na ikoni za Arcade. **Monolith** ndiyo yenye utulivu: kabari isiyo na mkia, kingo zilizonyooka na pembe kali kotekote, na duara la vitalu kwa ajili ya kusubiri. Zote tatu hufuata rangi zako unapobadilisha mandhari. Chagua **Adwaita** kurudi kwenye kishale cha kawaida.

Mandhari za vishale unazojisakinishia mwenyewe, kutoka kwenye kifurushi au kwenye `~/.local/share/icons`, huonekana kwenye kichaguzi hicho hicho zikiwa na hakiki yake yenyewe. Huhifadhi rangi zake zenyewe.

Unaweza pia kuendesha `omarchy cursors list`, `omarchy cursors current` na `omarchy cursors set Kite`. Sakinisha seti kutoka kwenye hazina ya Git chini ya _Muonekano > Vishale > Sakinisha_ au kwa `omarchy cursors install <git-url>`. Kuiondoa, tumia _Muonekano > Vishale > Ondoa_ au `omarchy cursors remove <name>`. Kuondoa seti inayotumika humrejesha Kite.

Kishale cha eneo-kazi hubadilika mara moja. Kama dirisha bado linaonyesha kishale kilichotangulia, funga programu na uifungue tena kutoka kwenye kizindua. Programu za Qt, Electron, XWayland na Flatpak zinaweza kuhifadhi kishale walichokipakia wakati wa kuanza. Terminali uliyokuwa umeifungua tayari inaweza kupitisha chaguo lililotangulia kwa watoto wake.

### Ikoni za programu

Ikoni zilizo kwenye kizindua programu na doki huchorwa kwa rangi za mandhari yako, hivyo hubadilika pamoja nayo. Hutoka kwenye seti ya ikoni, unayoichagua kando na mandhari chini ya _Muonekano > Ikoni > Chagua_, kutoka kwenye hakiki za kila seti, kwa namna ile ile unavyochagua mandhari:

- _Papercraft_ ndiyo chaguo-msingi: kila kitu kilichosakinishwa, kimechorwa kwa mtindo mmoja. Programu zinazojulikana kwa nembo yake, kama Chrome, HEY, au YouTube, huhifadhi umbo lake na kuchukua rangi za mandhari.
- _Arcade_ huchora programu hizo hizo kama sanaa ya pikseli ya 8-bit, kama mashine ya zamani ya michezo ingefanya.
- _Original_ huonyesha kila programu ikiwa na ikoni aliyoiipa mtengenezaji wake.

#### Kusakinisha na kutengeneza seti za ikoni

Unaweza kusakinisha seti ya ikoni aliyoitengeneza mtu mwingine kwa _Muonekano > Ikoni > Sakinisha_ (au `omarchy icons install <git url>`), na kuiondoa tena chini ya _Muonekano > Ikoni > Ondoa_. _Muonekano > Ikoni > Sasisha_ huleta toleo jipya zaidi la seti ulizosakinisha.

Kutengeneza yako mwenyewe, weka ikoni zako katika `~/.config/omarchy/icons/<name>/`, faili moja kwa kila programu, iliyopewa jina kulingana na mstari wa `Icon=` wa faili ya `.desktop` ya programu (kiingilio chake cha kizindua):

- Faili inayoishia na `.svg` huonyeshwa kama ilivyo.
- Faili inayoishia na `.svg.tpl` huchorwa kwa rangi za mandhari: andika `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` au `{{ icon_orange }}` mahali ambapo rangi inapaswa kwenda.
- Ongeza `preview.png` kuonyesha seti yako kwenye kichaguzi. Bila hiyo, Omarchy huchora hakiki kutoka kwenye ikoni zako.

Seti chaguo-msingi iliyo katika `/usr/share/omarchy/icons/papercraft/` ni mahali pazuri pa kuanzia. Kubadilisha ikoni moja ya seti chaguo-msingi, weka toleo lako katika `~/.config/omarchy/icons/papercraft/`.

### Kuwasha na kuingia

Skrini inayokuomba nenosiri la diski yako kompyuta inapoanza, na skrini ya kuingia, hufuata mandhari pia. Kila unapobadilisha mandhari, huchukua mandharinyuma yake, maandishi, rangi ya lafudhi, na rangi nyekundu, na picha yake yenyewe badala ya nembo ya Omarchy kama ina moja, hivyo hakuna muundo tofauti wa kufungua wa kuchagua. Mandhari inaweza pia kuwa na picha kwa ajili ya skrini ya kuzima. Kwenye Mac zenye Apple Silicon, skrini ya nenosiri la diski huhifadhi mwonekano chaguo-msingi wa Omarchy iwe mandhari yoyote.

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
