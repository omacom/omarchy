# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy hugeuza kuwa usanidi unaolingana kwa kila programu inayoiwekea mandhari. Maadamu mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia mbili za kutengeneza moja:

- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha irekebishe upendavyo.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa hukuruhusu kuunda mandhari mpya kwa kutumia GUI nzuri ya kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### Kile `colors.toml` kinachokiwekea mandhari

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kutengeneza usanidi kwa:

- Ganda lote la Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya ingizo, na kichagua kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali ya mwangaza

Ikiwa unatengeneza mandhari ya hali ya mwangaza, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali ya mwangaza kwa programu zote. (Kudondosha faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za kuwasha na za kuingia

Skrini inayoomba nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy kwa rangi ya `accent` ya mandhari yako juu ya `background` yake, huku uga wa nenosiri ukiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, na `unlock.png` au `preview-unlock.png` ya mandhari haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano chaguomsingi wa Omarchy bila kujali mandhari.

### Kuwekea mandhari programu ambazo Omarchy haizishughulikii

Ikiwa unatumia programu ambayo haipo katika orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` iliyopewa jina la usanidi inaoutengeneza pamoja na kiendelezi cha `.tpl`, na uandike usanidi kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na paleti iliyobaki kama vishikilia nafasi. Kila unapobadilisha mandhari, faili hutengenezwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` yenye maoni kamili katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako hupewa kipaumbele kuliko vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengwa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, iweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Sakinisha > Mtindo > Mandhari_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinisha. Hiyo `[themename]` huwa jina la saraka ya mandhari, kwa hivyo kuna sheria kwa ajili yake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Kitu kingine chochote, kama vile nafasi, alama ya nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile mandhari iliyosakinishwa inaweza kuwa nacho

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe si kile linaloendesha. Kwa hivyo Omarchy hushughulikia aina hizo mbili za mandhari kwa njia tofauti:

- **Mandhari unayoiandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye hazina ya mtu mwingine** kwa `omarchy theme install` huweka kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kile kinachoondolewa kutoka kwenye mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini inaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo compositor wako huendesha wakati wa kuingia |
| Usanidi wa terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Usanidi wa terminali hutaja programu ambayo terminali yako huanzisha |
| `vscode.json` | Inataja kiendelezi cha VSCode cha kusakinisha |

Kila kitu kingine bado hufanya kazi haswa jinsi mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma na hakikisho zote huhifadhiwa. Ni kile tu kilichoondolewa ndicho hutengenezwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hivyo ikiwa unasambaza mandhari, usiijenge kuzunguka faili hizo.

Omarchy hutofautisha aina hizo mbili kulingana na kama mandhari ina hazina yake ya git ndani yake, ambacho ndicho `omarchy theme install` huacha nyuma inapokloni.
