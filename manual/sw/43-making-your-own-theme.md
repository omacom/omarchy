# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy hugeuza kuwa usanidi unaolingana kwa kila programu inayoiwekea mandhari. Ilimradi mandhari yako iko ndani ya folda hiyo, inajumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Ukitumia wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka katika kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hisia, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anaitenda kazi. Bofya eneo-kazi ili kuona menyu na paneli, na tena ili kuona mandharinyuma pekee, badilisha rangi au mandharinyuma yoyote mwenyewe, na ubonyeze _Apply theme_ unapoipenda. Weka tiki kwenye _A full theme_ ili kupata yenye kila kitu ambacho mandhari inaweza kuwa nacho: hali nyepesi na nyeusi, pembe za madirisha, nafasi na mipaka, uhuishaji, vituo vinavyoona kupitia, menyu, viashiria, na nembo. _In this theme_ huonyesha kile mandhari inacho na kuongeza kile inachokosa, hivyo rahisi inaweza kukua baadaye.
- **Kwa mikono.** Nakili mojawapo ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha irekebishe upendavyo.
- **Ukitumia Aether.** Programu ya Aether iliyojumuishwa inakuwezesha kuunda mandhari mpya ukitumia GUI maridadi kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka gridi ya programu kwa `Super + Alt + Space`.

### Kile `colors.toml` inachoiwekea mandhari

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kutengeneza usanidi kwa ajili ya:

- Shell nzima ya Omarchy (baa ya juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Kituo (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya ingizo, na kichagua kushiriki skrini
- Mwanga wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyepesi

Ukiwa unatengeneza mandhari ya hali nyepesi, weka `mode = "light"` mwanzoni mwa `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali nyepesi kwa programu zote. (Kudondosha faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia inafanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayokuomba nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy katika rangi ya `accent` ya mandhari yako juu ya `background` yake, huku uga wa nenosiri ukiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, lakini mandhari inaweza: `splash/unlock.png` huchukua nafasi ya nembo, na `splash/shutdown.png` aikoni ya skrini ya kuzima. Picha ndogo hadi pikseli 320 kwa 200 huchukuliwa kama sanaa ya pikseli na kukuziwa kwa hatua kamili; picha kubwa zaidi huonyeshwa vizuri kwa ubora kamili (hadi 1920 kwa 1200 kwa kufungua na 960 kwa 540 kwa kuzima). Ili kuifanya isonge, ongeza fremu zake zinazofuata karibu nayo kama `unlock-2.png`, `unlock-3.png` na kuendelea (au `shutdown-2.png`), hadi 16 za ukubwa ule ule: picha ya kufungua huchezwa wakati diski inafunguka, na picha ya kuzima hadi mashine izimike. `unlock.png` au `preview-unlock.png` karibu na `colors.toml` haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubakia na mwonekano chaguo-msingi wa Omarchy bila kujali mandhari.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili katika mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Ili kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, viashiria, kiokoa skrini na fonti

Mandhari inaweza kwenda zaidi ya rangi na kuleta yake yenyewe kwa kila moja. Huonekana wakati mandhari yako imewashwa, na kile watu walichokuwa wamechagua wenyewe hurudi na inayofuata:

- `icons/` hushikilia aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md). Ili kutumia seti ambayo Omarchy tayari inayo, itaje katika `theme.toml` badala yake: `name = "Cutout"` chini ya `[icons]`.
- `cursors/` hushikilia viashiria vya kipanya, vilivyopangwa kama seti ya viashiria.
- `screensaver/` hushikilia `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa ajili ya kadi ya michoro kuchora.
- `fonts/` hushikilia fonti za baa, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo hushikilia mandhari yote na kuchukua nafasi ya `colors.toml`. Kituo hubakia na fonti ambayo watu walichagua, isipokuwa `theme.toml` ina `font` chini ya `[terminal]`.

### Kuweka mandhari kwa programu ambazo Omarchy haizishughulikii

Ukitumia programu ambayo haipo katika orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` iliyopewa jina la usanidi inaotengeneza pamoja na kiendelezi cha `.tpl`, na uandike usanidi kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vishikilia nafasi. Kila unapobadilisha mandhari, faili hutengenezwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` yenye maelezo kamili katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengwa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, iweke kwenye seva ya umma ya git, kama GitHub. Kisha watu wanaweza kuisakinisha wakitumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya usakinishaji. `[themename]` hiyo inakuwa jina la saraka ya mandhari, hivyo kuna sheria zake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kwako kuwa herufi ndogo.
- Kitu kingine chochote, kama nafasi, alama ya nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa usakinishaji.

Hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kuifanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile mandhari iliyosakinishwa inaweza kuwa nacho

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe kile linaendesha. Hivyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoiandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka hazina ya mtu mwingine** kwa `omarchy theme install` hubakia na kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kile kinachoondolewa kutoka mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini inaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo kiunzi chako huendesha wakati wa kuingia |
| Usanidi wa kituo (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Usanidi wa kituo hutaja programu ambayo kituo chako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi hasa kama mwandishi wa mandhari alivyoiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, hakiki, na aikoni, viashiria, kiokoa skrini na fonti zozote zote huhifadhiwa. Ni kile tu kilichoondolewa hutengenezwa upya kutoka `colors.toml` kwenye mashine yako. Hivyo ukisambaza mandhari, usiijenge kuzunguka faili hizo. Weka mionekano hiyo hiyo katika `theme.toml` badala yake, na hufanya kazi kwa kila anayeisakinisha.

Omarchy hutofautisha aina mbili kwa kuangalia ikiwa mandhari ina hazina yake yenyewe ya git ndani yake, ambayo ndiyo kile `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kushikilia kila kitu: rangi, jinsi vituo vinavyoona kupitia, mpangilio wa madirisha, nafasi, pembe, vivuli, uhuishaji, baa za vichwa na fremu za picha, baa, menyu na paneli, viashiria vya kipanya, na nembo katika About. Inaweza pia kupanga baa, dock na aikoni kwenye eneo-kazi, na zako hurudi unapobadilisha kwenda mandhari nyingine. Kisha picha tu ndizo hukaa karibu nayo, na faili za zamani hupuuzwa. Inaweza pia kushikilia toleo nyepesi na nyeusi la mandhari:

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
