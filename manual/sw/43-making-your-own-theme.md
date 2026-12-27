# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy huibadilisha kuwa mipangilio inayolingana kwa kila programu anayoiwekea mandhari. Ilimradi mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Kwa wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anaifanyia kazi. Bofya eneo-kazi kuona mandharinyuma bila madirisha, badilisha rangi au mandharinyuma yoyote mwenyewe, na ubonyeze _Apply theme_ unapoipenda.
- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha urekebishe upendavyo.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa inakuruhusu kuunda mandhari mpya kwa kutumia GUI nzuri ya kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### Kile `colors.toml` inachokiwekea mandhari

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inaainisha seti ya rangi inayotumika kutengeneza mipangilio kwa:

- Shell nzima ya Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya uingizaji, na kichaguzi cha kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyepesi

Ukitengeneza mandhari ya hali nyepesi, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali nyepesi kwa programu zote. (Kuweka faili tupu iitwayo `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayokuomba nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy kwa rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kutuma kwa ajili yao, na `unlock.png` au `preview-unlock.png` ya mandhari haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Kuwekea mandhari programu ambazo Omarchy haizishughulikii

Ukitumia programu ambayo haiko katika orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Weka faili katika `~/.config/omarchy/themed/` iliyopewa jina la mipangilio inayotengeneza pamoja na kiendelezi cha `.tpl`, na uandike mipangilio kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vishikilia nafasi. Kila unapobadilisha mandhari, faili hutengenezwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` iliyoelezewa kikamilifu katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, kwa hiyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengewa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, iweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinisha. `[themename]` hiyo inakuwa jina la saraka ya mandhari, kwa hiyo kuna sheria zake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kwako kuwa herufi ndogo.
- Kitu kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile mandhari iliyosakinishwa inaweza kuwa nacho

Kusakinisha mandhari ya mtu mwingine kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe si kile linachoendesha. Kwa hiyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayojiandikia mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye hazina ya mtu mwingine** kwa `omarchy theme install` huhifadhi kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kinachoondolewa kwenye mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini huondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo compositor wako huendesha wakati wa kuingia |
| Mipangilio ya terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Mipangilio ya terminali hutaja programu ambayo terminali yako huianzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi haswa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma na picha za hakiki zote huhifadhiwa. Ni kile tu kilichoondolewa ndicho hutengenezwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hiyo ukisambaza mandhari, usiijenge karibu na faili hizo. Weka mwonekano ule ule katika `theme.toml` badala yake, nao utafanya kazi kwa kila mtu anayeisakinisha.

Omarchy hutofautisha aina mbili kwa kuangalia ikiwa mandhari ina hazina yake ya git ndani yake, ambacho ndicho `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kubeba kila kitu: rangi, jinsi terminali zinavyoonekana kupitia, mpangilio wa madirisha, mapengo, pembe, vivuli na uhuishaji, upau, menyu na paneli, vielekezi vya kipanya, na nembo katika About. Kisha ni picha tu ndizo hukaa karibu nayo, na faili za zamani hupuuzwa. Inaweza pia kubeba toleo jepesi na toleo la giza la mandhari:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Badilisha kati yao kwa `omarchy theme mode light` na `omarchy theme mode dark`. [Kila mpangilio umeorodheshwa hapa](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
