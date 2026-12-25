# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja la rangi, `colors.toml`, ambalo Omarchy hulibadilisha kuwa mipangilio inayolingana kwa kila programu inayoiwekea mandhari. Ilimradi mandhari yako iko ndani ya folda hiyo, inajumuishwa kwenye menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Ukitumia wakala.** Chagua _Tengeneza kitu kizuri > Mandhari_ kwenye paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze muonekano, hisia, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anaitengeneza. Bofya eneo-kazi kuona mandharinyuma bila madirisha, badilisha rangi au mandharinyuma yoyote mwenyewe, na ubonyeze _Tumia mandhari_ unapoipenda.
- **Kwa mikono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha uirekebishe upendavyo.
- **Ukitumia Aether.** Programu ya Aether iliyojumuishwa inakuwezesha kuunda mandhari mpya ukitumia GUI nzuri ya kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### Kile ambacho colors.toml huwekea mandhari

Faili kuu unalopaswa kurekebisha ni `colors.toml`. Linafafanua seti ya rangi inayotumika kutengeneza mipangilio kwa:

- Ganda zima la Omarchy (baa ya juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya kuingiza data, na kichaguzi cha kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyepesi

Ikiwa unatengeneza mandhari ya hali nyepesi, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali nyepesi kwa programu zote. (Kudondosha faili tupu linaloitwa `light.mode` kwenye mzizi wa mandhari yako pia kunafanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayouliza nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy kwa rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa na `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kupeleka kwa ajili yao, na `unlock.png` au `preview-unlock.png` ya mandhari haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na muonekano chaguo-msingi wa Omarchy bila kujali mandhari.

### Kuwekea mandhari programu ambazo Omarchy haizishughulikii

Ukitumia programu ambayo haipo kwenye orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe ukitumia kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` lililopewa jina la mipangilio inayozalisha pamoja na kiendelezi cha `.tpl`, na uandike mipangilio ukitumia `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vishikilia nafasi. Kila unapobadilisha mandhari, faili huzalishwa upya kwa rangi za mandhari hayo.

Kuna `alacritty.toml.tpl.sample` iliyoelezewa kikamilifu katika folda hiyo ya kunakili kutoka. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengwa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Kushiriki mandhari yako, iweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuisakinisha wakitumia _Muonekano > Mandhari > Sakinisha_ kwenye menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe repo jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu kwenye menyu ya kuchagua mandhari baada ya kusakinisha. `[themename]` hiyo inakuwa jina la saraka ya mandhari, kwa hivyo kuna sheria zake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Kitu kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinisha vizuri.

Unaweza kuongeza mandhari yako kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [repo ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile ambacho mandhari iliyosakinishwa inaweza kuwa nacho

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe si kile linaloendesha. Kwa hivyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoiandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachotaka. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye repo ya mtu mwingine** kwa `omarchy theme install` huhifadhi kila kitu kilicho na rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kinachoondolewa kutoka kwenye mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini inaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo kiunzi chako huendesha wakati wa kuingia |
| Mipangilio ya terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Mipangilio ya terminali hutaja programu ambayo terminali yako huianzisha |
| `vscode.json` | Inataja kiendelezi cha VSCode cha kusakinisha |

Kila kitu kingine bado hufanya kazi hasa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma na hakiki zote huhifadhiwa. Ni kile tu kilichoondolewa huzalishwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hivyo ikiwa unasambaza mandhari, usiijenge kuzunguka faili hizo.

Omarchy hutofautisha aina hizo mbili kwa kuangalia ikiwa mandhari ina repo yake yenyewe ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapofanya kloni.
