# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda iliyo katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy hugeuza kuwa mipangilio inayolingana kwa kila programu inayoweka mandhari. Kadri mandhari yako yanapokuwa ndani ya folda hiyo, hujumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Kwa wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka katika kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anayafanyia kazi. Bofya eneo-kazi ili kuona menyu na paneli, na tena ili kuona mandharinyuma pekee, badilisha rangi au mandharinyuma yoyote mwenyewe, na ubonyeze _Apply theme_ unapoyapenda. Weka tiki kwenye _A full theme_ ili kupata yenye kila kitu mandhari yanaweza kuwa nacho: mwanga na giza, pembe za dirisha, nafasi na mipaka, uhuishaji, vituo vinavyoonyesha nyuma, menyu, vielelezo, na nembo. _In this theme_ huonyesha kile mandhari yenye nacho na kuongeza kile kinachokosekana, ili rahisi iweze kukua baadaye.
- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha uirekebishe upendavyo.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa hukuruhusu kuunda mandhari mapya kwa kutumia GUI nzuri kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka gridi ya programu kwa `Super + Alt + Space`.

### Kile colors.toml huweka mandhari

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Hutafsiri seti ya rangi inayotumika kuzalisha mipangilio kwa:

- Ganda zima la Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Kituo (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya ingizo, na kichagua kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali ya mwanga

Ikiwa unatengeneza mandhari ya hali ya mwanga, weka `mode = "light"` juu ya `colors.toml` yako. Kisha yataoanishwa kiotomatiki na hali ya mwanga kwa programu zote. (Kudondosha faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayoomba nenosiri la hifadhi wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy katika rangi ya `accent` ya mandhari yako kwenye `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, lakini mandhari yanaweza: `splash/unlock.png` huchukua nafasi ya nembo, na `splash/shutdown.png` aikoni ya skrini ya kuzima. Zichore kama sanaa ya pikseli ya hadi pikseli 320 kwa 200 na rangi 16. Kubwa zaidi hupunguzwa hadi hapo. `unlock.png` au `preview-unlock.png` kando ya `colors.toml` haitumiki. Kwenye Apple Silicon Macs, skrini ya nenosiri la hifadhi hubaki na mwonekano chaguo-msingi wa Omarchy bila kujali mandhari.

### Sauti ya kuanza

Mandhari yanaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uzwashe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Ili kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, vielelezo, kiokoa skrini na fonti

Mandhari yanaweza kwenda zaidi ya rangi na kuleta yake yenyewe kwa kila moja. Huonyesha wakati mandhari yako yamewashwa, na kile watu walichochagua wenyewe hurudi na inayofuata:

- `icons/` huhifadhi aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md).
- `cursors/` huhifadhi vielelezo vya kipanya, vilivyopangwa kama seti ya vielelezo.
- `screensaver/` huhifadhi `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` huhifadhi fonti za upau, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo huhifadhi mandhari yote na kuchukua nafasi ya `colors.toml`. Kituo hubaki na fonti watu waliyoichagua, isipokuwa `theme.toml` ina `font` chini ya `[terminal]`.

### Kuweka mandhari programu ambazo Omarchy haizishughulikii

Ikiwa unatumia programu ambayo haipo katika orodha iliyo hapo juu, unaweza kufundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` iliyopewa jina la mipangilio inayozalisha pamoja na kiendelezi cha `.tpl`, na uandike mipangilio kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vishikilia nafasi. Kila unapobadilisha mandhari, faili huzalishwa upya kwa rangi za mandhari hayo.

Kuna `alacritty.toml.tpl.sample` iliyotolewa maoni kikamilifu katika folda hiyo ya kunakili kutoka kwayo. Huorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako hupewa kipaumbele kuliko vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengwa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, yaweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuyasakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonyesha kwa usahihi kama `[themename]` pekee katika menyu ya kuchagua mandhari baada ya kusakinisha. `[themename]` hiyo huwa jina la saraka ya mandhari, kwa hivyo kuna kanuni zake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Kitu kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kuongeza mandhari yako kwenye [ukurasa wa mandhari ya ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile mandhari yaliyosakinishwa yanaweza kuwa nacho

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe si kile linaloendesha. Kwa hivyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoyaandika mwenyewe** katika `~/.config/omarchy/themes` yanaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari yaliyosakinishwa kutoka hazina ya mtu mwingine** kwa `omarchy theme install` hubaki na kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kile kinachodondoshwa kutoka mandhari yaliyosakinishwa, na kwa nini:

| Faili | Kwa nini hudondoshwa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo kipangaji chako huendesha wakati wa kuingia |
| Mipangilio ya kituo (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Mipangilio ya kituo hutaja programu ambayo kituo chako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari yana `theme.toml`, kila kitu kingine bado hufanya kazi hasa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, hakiki, na aikoni, vielelezo, kiokoa skrini na fonti vyovyote vyote huhifadhiwa. Ni kile tu kilichodondoshwa huzalishwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hivyo ikiwa unasambaza mandhari, usiyajenge kuzunguka faili hizo. Weka mionekano hiyo hiyo katika `theme.toml` badala yake, na hufanya kazi kwa kila mtu anayeyasakinisha.

Omarchy hutofautisha aina mbili kwa kama mandhari yana hazina yake yenyewe ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari yote

`theme.toml` inaweza kuhifadhi kila kitu: rangi, jinsi vituo vinavyoonyesha nyuma, mpangilio wa madirisha, nafasi, pembe, vivuli, uhuishaji, pau za mada na fremu za picha, upau, menyu na paneli, vielelezo vya kipanya, na nembo katika About. Inaweza pia kupanga upau, doki na aikoni kwenye eneo-kazi, na yako hurudi unapobadilisha kwenda mandhari mengine. Kisha picha pekee hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kuhifadhi toleo la mwanga na la giza la mandhari:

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
