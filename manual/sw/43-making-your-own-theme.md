# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy hugeuza kuwa usanidi unaolingana kwa kila programu inayopambwa nayo. Kadiri mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Ukiwa na wakala.** Chagua _Vibe Studios > Mandhari_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anaifanyia kazi. Bofya eneo-kazi kuona menyu na paneli, na tena kuona mandharinyuma pekee, badilisha rangi au mandharinyuma yoyote mwenyewe, na ubonyeze _Tumia mandhari_ unapoipenda. Weka tiki kwenye _Mandhari kamili_ kupata moja yenye kila kitu mandhari inaweza kuwa nacho: nyepesi na nyeusi, pembe za madirisha, mapengo na mipaka, michoro ya mwendo, vituo vinavyoona ndani, menyu, vitelezi, na nembo. _Katika mandhari hii_ huonyesha kile mandhari inacho na huongeza inachokosa, hivyo rahisi inaweza kukua baadaye.
- **Kwa mikono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha ubadilishe upendavyo.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa hukuruhusu kuunda mandhari mpya ukitumia GUI maridadi kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### Kile `colors.toml` kinachopamba

Faili kuu unayopaswa kubadilisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kutengeneza usanidi kwa:

- Shell nzima ya Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Kituo (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya ingizo, na kichagua kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyepesi

Ikiwa unatengeneza mandhari ya hali nyepesi, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali nyepesi kwa programu zote. (Kudondosha faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayouliza nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy kwa rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, lakini mandhari inaweza: `splash/unlock.png` huchukua nafasi ya nembo, na `splash/shutdown.png` aikoni ya skrini ya kuzima. Zichore kama sanaa ya pikseli ya hadi pikseli 320 kwa 200 na rangi 16. Kubwa zaidi hupunguzwa hadi hapo. `unlock.png` au `preview-unlock.png` kando ya `colors.toml` haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Mwonekano > Sauti > Kuanza_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, vitelezi, kiokoa skrini na fonti

Mandhari inaweza kwenda zaidi ya rangi na kuleta yake mwenyewe kwa kila moja. Huonyeshwa wakati mandhari yako imewashwa, na kile watu walichochagua wenyewe hurudi na inayofuata:

- `icons/` hushikilia aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md).
- `cursors/` hushikilia vitelezi vya kipanya, vilivyopangwa kama seti ya vitelezi.
- `screensaver/` hushikilia `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` hushikilia fonti za upau, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo hushikilia mandhari nzima na kuchukua nafasi ya `colors.toml`. Kituo hubaki na fonti ambayo watu walichagua, isipokuwa `theme.toml` ina `font` chini ya `[terminal]`.

### Kupamba programu ambazo Omarchy haishughulikii

Ikiwa unatumia programu ambayo haipo kwenye orodha iliyo hapo juu, unaweza kufundisha Omarchy kuipamba mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` iliyopewa jina la usanidi inaotengeneza pamoja na kiendelezi cha `.tpl`, na uandike usanidi kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vishikilia nafasi. Kila unapobadilisha mandhari, faili hutengenezwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` iliyotolewa maoni kikamilifu katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na vibadilishi vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengwa ndani inavyopambwa.

### Kusambaza mandhari yako

Kushiriki mandhari yako, iweke kwenye seva ya umma ya git, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Mwonekano > Mandhari > Sakinisha_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonyeshwa kwa usahihi kama `[themename]` pekee katika menyu ya kuchagua mandhari baada ya usakinishaji. Hiyo `[themename]` inakuwa jina la saraka ya mandhari, hivyo kuna sheria zake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa ndogo kwa ajili yako.
- Kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa usakinishaji.

Hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinishwa vizuri.

Unaweza kuongeza mandhari yako kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile mandhari iliyosakinishwa inaweza kuwa nacho

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe kile linaloendesha. Hivyo Omarchy hutibu aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye hazina ya mtu mwingine** kwa `omarchy theme install` hubaki na kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kile kinachoondolewa kutoka kwenye mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini inaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo compositor yako huendesha wakati wa kuingia |
| Usanidi wa kituo (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Usanidi wa kituo hutaja programu ambayo kituo chako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi haswa kama mwandishi wa mandhari alivyoandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, maonyesho ya hakiki, na aikoni, vitelezi, kiokoa skrini na fonti zozote zote hubaki. Ni kile tu kilichoondolewa ndicho hutengenezwa upya kutoka `colors.toml` kwenye mashine yako. Hivyo ikiwa unasambaza mandhari, usiijenge kuzunguka faili hizo. Weka mwonekano huo huo katika `theme.toml` badala yake, na hufanya kazi kwa kila mtu anayeisakinisha.

Omarchy hutofautisha aina mbili kwa ikiwa mandhari ina hazina yake ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kushikilia kila kitu: rangi, jinsi vituo vinavyoona ndani, mpangilio wa madirisha, mapengo, pembe, vivuli, michoro ya mwendo, pau za vichwa na fremu za picha, upau, menyu na paneli, vitelezi vya kipanya, na nembo katika About. Kisha picha pekee hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kushikilia toleo jepesi na jeusi la mandhari:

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
