# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda iliyo katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy huibadilisha kuwa usanidi unaolingana kwa kila programu inayoweka mandhari. Ilimradi mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Ukiwa na wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anaifanyia kazi. Bofya eneo-kazi ili kuona mandhari ya ukutani bila madirisha, badilisha rangi au mandhari yoyote ya ukutani mwenyewe, na ubonyeze _Apply theme_ unapoipenda.
- **Kwa mikono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha irekebishe upendavyo.
- **Ukiwa na Aether.** Programu ya Aether iliyojumuishwa inakuwezesha kuunda mandhari mapya ukitumia GUI nzuri ya kucheza na rangi na kutafuta mandhari za nyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### `colors.toml` huweka mandhari kwa nini

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kutengeneza usanidi kwa ajili ya:

- Ganda zima la Omarchy (baa ya juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya uingizaji, na kichaguzi cha kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali ya mwanga

Ukitengeneza mandhari ya hali ya mwanga, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali ya mwanga kwa programu zote. (Kuweka faili tupu linaloitwa `light.mode` kwenye mzizi wa mandhari yako pia inafanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayouliza nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy katika rangi ya `accent` ya mandhari yako juu ya `background` yake, huku uga wa nenosiri ukiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kutuma kwa ajili yao, na `unlock.png` au `preview-unlock.png` ya mandhari haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Kuweka mandhari kwa programu ambazo Omarchy haizishughulikii

Ukitumia programu ambayo haipo kwenye orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe kwa kutumia kiolezo. Weka faili katika `~/.config/omarchy/themed/` iliyopewa jina la usanidi inaoutengeneza pamoja na kiendelezi cha `.tpl`, na uandike usanidi ukitumia `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kupitia `{{ color15 }}`, na paleti iliyobaki kama vishikilia nafasi. Kila unapobadilisha mandhari, faili hutengenezwa upya kwa rangi za mandhari hayo.

Kuna `alacritty.toml.tpl.sample` iliyoelezwa kikamilifu katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengewa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, yaweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuyasakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinishwa. Hiyo `[themename]` inakuwa jina la saraka ya mandhari, kwa hivyo kuna sheria kwa ajili yake:

- Lazima ianze na herufi, tarakimu, au alama ya mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Kitu kingine chochote, kama nafasi, alama ya nukuu, au kibambo kisicho cha Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinishwa vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Mandhari iliyosakinishwa inaweza kuwa na nini

Kusakinisha mandhari ya mtu mwingine kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe si kile linaloendesha. Kwa hivyo Omarchy hushughulikia aina hizo mbili za mandhari kwa njia tofauti:

- **Mandhari unayoyaandika mwenyewe** katika `~/.config/omarchy/themes` yanaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari yaliyosakinishwa kutoka kwenye hazina ya mtu mwingine** kwa `omarchy theme install` hubaki na kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kinachoondolewa kutoka kwenye mandhari yaliyosakinishwa, na kwa nini:

| Faili | Kwa nini inaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo kitungaji chako huendesha wakati wa kuingia |
| Usanidi wa terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Usanidi wa terminali hutaja programu ambayo terminali yako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Kila kitu kingine bado hufanya kazi hasa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandhari za nyuma na hakiki zote huhifadhiwa. Ni kile tu kilichoondolewa ndicho hutengenezwa upya kutoka kwenye `colors.toml` kwenye mashine yako. Kwa hivyo ukisambaza mandhari, usiyajenge kuzunguka faili hizo.

Omarchy hutofautisha aina hizo mbili kwa kuangalia kama mandhari yana hazina yake ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapokloni.
