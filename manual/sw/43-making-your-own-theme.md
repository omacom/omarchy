# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda iliyo katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy huigeuza kuwa mipangilio inayolingana kwa kila programu inayowekewa mandhari. Ilimradi mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Ukiwa na wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka kwa kianzisha programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hisia, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anaifanyia kazi. Bofya eneo-kazi ili kuona mandhari ya nyuma bila madirisha, badilisha rangi au mandhari ya nyuma yoyote mwenyewe, na ubonyeze _Apply theme_ unapoipenda.
- **Kwa mikono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha urekebishe upendavyo.
- **Ukiwa na Aether.** Programu ya Aether iliyojumuishwa hukuruhusu kuunda mandhari mpya kwa kutumia GUI nzuri ya kucheza na rangi na kutafuta mandhari za nyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### Ni vitu gani vinavyowekewa mandhari na colors.toml

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kuzalisha mipangilio ya:

- Shell nzima ya Omarchy (paa ya juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, ikoni za programu, mbinu ya ingizo, na kichaguzi cha kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali ya mwanga

Ikiwa unatengeneza mandhari ya hali ya mwanga, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali ya mwanga kwa programu zote. (Kuweka faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayoomba nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy kwa rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusambaza kwa ajili yao, na `unlock.png` au `preview-unlock.png` ya mandhari haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano chaguo-msingi wa Omarchy bila kujali mandhari.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Ili kuisikia tena, endesha `omarchy theme startup sound play`.

### Kuwekea mandhari programu ambazo Omarchy haishughulikii

Ikiwa unatumia programu ambayo haipo kwenye orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Weka faili katika `~/.config/omarchy/themed/` iliyopewa jina la mpangilio inayozalisha pamoja na kiendelezi cha `.tpl`, na uandike mpangilio kwa kutumia `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na paleti iliyobaki kama vijaza nafasi. Kila unapobadilisha mandhari, faili huzalishwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` yenye maelezo kamili katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengewa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, iweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinisha. `[themename]` hiyo huwa jina la saraka ya mandhari, kwa hivyo kuna sheria zake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Kitu kingine chochote, kama nafasi, alama ya nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Mandhari iliyosakinishwa inaweza kuwa na nini

Kusakinisha mandhari ya mtu mwingine kunapaswa kubadilisha mwonekano wa eneo-kazi lako, kamwe si kile kinachoendeshwa. Kwa hivyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoiandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachotaka. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye hazina ya mtu mwingine** kwa `omarchy theme install` hubaki na kila kitu kilicho rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kinachoondolewa kutoka kwenye mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini huondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua inayoendeshwa na compositor wako unapoingia |
| Mipangilio ya terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Mpangilio wa terminali hutaja programu ambayo terminali yako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi hasa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandhari za nyuma na hakiki zote huhifadhiwa. Ni kilichoondolewa tu ndicho huzalishwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hivyo ikiwa unasambaza mandhari, usiijenge kuzingatia faili hizo. Weka mionekano hiyo hiyo katika `theme.toml` badala yake, na itafanya kazi kwa kila anayeisakinisha.

Omarchy hutofautisha aina hizo mbili kwa kuangalia ikiwa mandhari ina hazina yake ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kubeba kila kitu: rangi, kiwango cha uwazi wa terminali, mpangilio wa madirisha, mapengo, pembe, vivuli na uhuishaji, paa, menyu na paneli, vikoni vya kipanya, na nembo iliyo katika About. Kisha picha pekee ndizo hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kubeba toleo la mwanga na toleo la giza la mandhari:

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

Badilisha kati yake kwa `omarchy theme mode light` na `omarchy theme mode dark`. [Kila mpangilio umeorodheshwa hapa](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
