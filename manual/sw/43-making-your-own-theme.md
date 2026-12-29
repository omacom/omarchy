# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja la rangi, `colors.toml`, ambalo Omarchy huligeuza kuwa mipangilio inayolingana kwa kila programu inayoweka mandhari. Ilimradi mandhari yako yamo ndani ya folda hiyo, yamejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Na wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama desktop wakati wakala wako anayafanyia kazi. Bofya desktop kuona menyu na paneli, na tena kuona mandhari ya ukutani pekee, badilisha rangi au mandhari yoyote ya ukutani mwenyewe, na ubonyeze _Apply theme_ unapoipenda. Weka tiki kwenye _A full theme_ kupata moja yenye kila kitu mandhari yanaweza kuwa nacho: nyepesi na nyeusi, pembe za madirisha, mapengo na mipaka, uhuishaji, terminali zinazopitisha kuona nyuma, menyu, kasa, na nembo. _In this theme_ huonyesha mandhari yana nini na huongeza yasiyokuwa nayo, kwa hivyo rahisi yanaweza kukua baadaye.
- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha irekebishe upendavyo.
- **Na Aether.** Programu ya Aether iliyojumuishwa hukuruhusu kuunda mandhari mapya ukitumia GUI nzuri kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### `colors.toml` huweka mandhari kwa nini

Faili kuu unalopaswa kurekebisha ni `colors.toml`. Hufafanua seti ya rangi inayotumika kuzalisha mipangilio kwa:

- Shell nzima ya Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, ikoni za programu, mbinu ya uingizaji, na kichagua kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyepesi

Ukitengeneza mandhari ya hali nyepesi, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali nyepesi kwa programu zote. (Kudondosha faili tupu linaloitwa `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayoomba nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy katika rangi ya `accent` ya mandhari yako kwenye `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, lakini mandhari yanaweza: `splash/unlock.png` huchukua nafasi ya nembo, na `splash/shutdown.png` ikoni ya skrini ya kuzima. Picha ndogo hadi pikseli 320 kwa 200 huchukuliwa kama sanaa ya pikseli na hupanuliwa kwa hatua kamili; picha kubwa zaidi huonyeshwa vizuri katika azimio kamili (hadi 1920 kwa 1200 kwa kufungua na 960 kwa 540 kwa kuzima). `unlock.png` au `preview-unlock.png` kando ya `colors.toml` haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski huhifadhi mwonekano chaguo-msingi wa Omarchy vyovyote mandhari yalivyo.

### Sauti ya kuanza

Mandhari yanaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Kuisikia tena, endesha `omarchy theme startup sound play`.

### Ikoni, kasa, kiokoa skrini na fonti

Mandhari yanaweza kwenda zaidi ya rangi na kuleta yake yenyewe ya kila moja. Huonyeshwa wakati mandhari yako yamewashwa, na yale watu waliyokuwa wamechagua wenyewe hurudi na yanayofuata:

- `icons/` huwa na ikoni za programu, zilizopangwa kama [seti ya ikoni](39-themes.md).
- `cursors/` huwa na kasa za kipanya, zilizopangwa kama seti ya kasa.
- `screensaver/` huwa na `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` huwa na fonti za upau, menyu na arifa. `family`, jina la fonti, na `file`, faili lake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo huwa na mandhari yote na huchukua nafasi ya `colors.toml`. Terminali huhifadhi fonti watu waliyoichagua, isipokuwa `theme.toml` ina `font` chini ya `[terminal]`.

### Kuweka mandhari kwa programu ambazo Omarchy haizishughulikii

Ukitumia programu ambayo haipo katika orodha iliyo hapo juu, unaweza kufundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` lililopewa jina la mpangilio unaozalisha pamoja na kiendelezi cha `.tpl`, na uandike mpangilio ukitumia `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na paleti iliyobaki kama vishikilia nafasi. Kila unapobadilisha mandhari, faili huzalishwa upya kwa rangi za mandhari hayo.

Kuna `alacritty.toml.tpl.sample` iliyoelezewa kikamilifu katika folda hiyo ya kunakili kutoka. Huorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengewa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Kushiriki mandhari yako, yaweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuyasakinisha wakitumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonyeshwa ipasavyo kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinisha. `[themename]` hiyo huwa jina la saraka ya mandhari, kwa hivyo kuna sheria kwa ajili yake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa ndogo kwa ajili yako.
- Kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako yaongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Mandhari yaliyosakinishwa yanaweza kuwa na nini

Kusakinisha mandhari ya mtu kunapaswa kubadilisha desktop yako inavyoonekana, kamwe si inachoendesha. Kwa hivyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayojiandikia mwenyewe** katika `~/.config/omarchy/themes` yanaweza kuwa na chochote unachopenda. Ni mashine yako na faili lako, na Omarchy hutumia yote.
- **Mandhari yaliyosakinishwa kutoka kwenye hazina ya mtu mwingine** kwa `omarchy theme install` huhifadhi kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kinachoondolewa kutoka kwenye mandhari yaliyosakinishwa, na kwa nini:

| File | Why it's dropped |
| --- | --- |
| Faili lolote la `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo kikusanya madirisha chako huendesha unapoingia |
| Mipangilio ya terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Mpangilio wa terminali hutaja programu terminali yako inayoanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari yana `theme.toml`, kila kitu kingine bado hufanya kazi haswa kama mwandishi wa mandhari alivyoandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, hakiki, na ikoni, kasa, kiokoa skrini na fonti zozote zote huhifadhiwa. Ni kilichoondolewa pekee ndicho huzalishwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hivyo ukisambaza mandhari, usiyajenge karibu na faili hizo. Weka mwonekano huo huo katika `theme.toml` badala yake, na hufanya kazi kwa kila anayeisakinisha.

Omarchy hutofautisha aina mbili kwa kama mandhari yana hazina yake yenyewe ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari yote

`theme.toml` inaweza kuwa na kila kitu: rangi, jinsi terminali zinavyopitisha kuona nyuma, mpangilio wa madirisha, mapengo, pembe, vivuli, uhuishaji, pau za mada na fremu za picha, upau, menyu na paneli, kasa za kipanya, na nembo katika About. Inaweza pia kupanga upau, dock na ikoni kwenye desktop, na zako hurudi unapobadilisha kwenda mandhari mengine. Kisha ni picha pekee ndizo hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kuwa na toleo jepesi na jeusi la mandhari:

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
