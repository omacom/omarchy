# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda iliyo katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy huibadilisha kuwa mipangilio inayolingana kwa kila programu inayoweka mandhari. Ilimradi mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Kwa wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anayafanyia kazi. Bofya eneo-kazi ili kuona menyu na paneli, na tena ili kuona tu mandhari ya ukutani, badilisha rangi yoyote au mandhari ya ukutani mwenyewe, na ubonyeze _Apply theme_ unapoipenda. Weka tiki kwenye _A full theme_ ili kupata moja yenye kila kitu mandhari inaweza kuwa nacho: nyeupe na nyeusi, pembe za madirisha, nafasi na mipaka, uhuishaji, terminali zinazoonyesha kupitia, menyu, vitelezi, na nembo. _In this theme_ huonyesha kile mandhari ina na huongeza kile inachokosa, ili rahisi iweze kukua baadaye.
- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha urekebishe upendavyo.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa hukuruhusu kuunda mandhari mpya kwa kutumia GUI nzuri kucheza na rangi na kutafuta mandhari za nyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### Kile colors.toml huweka mandhari

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kutengeneza mipangilio ya:

- Shell nzima ya Omarchy (baa ya juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya kuingiza, na kiteua cha kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyeupe

Ikiwa unatengeneza mandhari ya hali nyeupe, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali nyeupe kwa programu zote. (Kudondosha faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayoomba nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy katika rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lililokosewa. Hakuna cha ziada cha kusafirisha kwa ajili yao, lakini mandhari inaweza: `splash/unlock.png` huchukua nafasi ya nembo, na `splash/shutdown.png` aikoni ya skrini ya kuzima. Picha ndogo hadi pikseli 320 kwa 200 huchukuliwa kama sanaa ya pikseli na hupanuliwa kwa hatua kamili; picha kubwa huonyeshwa vizuri kwa ubora kamili (hadi 1920 kwa 1200 kwa kufungua na 960 kwa 540 kwa kuzima). Ili kuifanya isogee, ongeza fremu zake zinazofuata kando yake kama `unlock-2.png`, `unlock-3.png` na kadhalika (au `shutdown-2.png`), hadi 16 za ukubwa ule ule: picha ya kufungua hucheza wakati diski inafunguka, na picha ya kuzima hadi mashine izime. `unlock.png` au `preview-unlock.png` kando ya `colors.toml` haitumiki. Kwenye Apple Silicon Macs, skrini ya nenosiri la diski huhifadhi mwonekano wa chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Ili kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, vitelezi, kiokoa skrini na fonti

Mandhari inaweza kwenda zaidi ya rangi na kuleta yake yenyewe ya kila moja. Huonyeshwa wakati mandhari yako imewashwa, na kile watu walichochagua wenyewe hurudi na inayofuata:

- `icons/` huhifadhi aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md).
- `cursors/` huhifadhi vitelezi vya kipanya, vilivyopangwa kama seti ya vitelezi.
- `screensaver/` huhifadhi `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` huhifadhi fonti za baa, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo huhifadhi mandhari nzima na huchukua nafasi ya `colors.toml`. Terminali huhifadhi fonti watu waliyoichagua, isipokuwa `theme.toml` ina `font` chini ya `[terminal]`.

### Kuweka mandhari kwa programu ambazo Omarchy haizishughulikii

Ikiwa unatumia programu ambayo haipo katika orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` iliyopewa jina la mipangilio inayozalisha pamoja na kiendelezi cha `.tpl`, na uandike mipangilio kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vishikilia nafasi. Kila unapobadilisha mandhari, faili huzalishwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` iliyoelezewa kikamilifu katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na vibadilishi vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako hupewa kipaumbele kuliko vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengewa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, iweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonyeshwa kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinisha. `[themename]` hiyo inakuwa jina la saraka ya mandhari, kwa hivyo kuna sheria zake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Kitu kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwa [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile mandhari iliyosakinishwa inaweza kuwa nacho

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe si kile linaloendesha. Kwa hivyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoiandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye hazina ya mtu mwingine** kwa `omarchy theme install` huhifadhi kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kile kinachoondolewa kutoka kwenye mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini inaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo kitungaji chako huendesha wakati wa kuingia |
| Mipangilio ya terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Mipangilio ya terminali hutaja programu ambayo terminali yako huanzisha |
| `vscode.json` | Inataja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi haswa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandhari za nyuma, hakiki, na aikoni, vitelezi, kiokoa skrini na fonti vyovyote vyote huhifadhiwa. Ni kile tu kilichoondolewa ndicho huzalishwa upya kutoka kwenye `colors.toml` kwenye mashine yako. Kwa hivyo ikiwa unasambaza mandhari, usiijenge kuzunguka faili hizo. Weka mionekano hiyo hiyo katika `theme.toml` badala yake, na inafanya kazi kwa kila mtu anayeisakinisha.

Omarchy hutofautisha aina hizo mbili kwa kuangalia kama mandhari ina hazina yake yenyewe ya git ndani yake, ambayo ndiyo kile `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kuhifadhi kila kitu: rangi, jinsi terminali zinavyoonyesha kupitia, mpangilio wa madirisha, nafasi, pembe, vivuli, uhuishaji, baa za vichwa na fremu za picha, baa, menyu na paneli, vitelezi vya kipanya, na nembo katika About. Inaweza pia kupanga baa, doki na aikoni kwenye eneo-kazi, na zako hurudi unapobadilisha kwenda mandhari nyingine. Kisha picha tu ndizo hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kuhifadhi toleo nyeupe na nyeusi la mandhari:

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
