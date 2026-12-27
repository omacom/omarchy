# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy hugeuza kuwa mipangilio inayolingana kwa kila programu inayowekea mandhari. Mradi mandhari yako iko ndani ya folda hiyo, inajumuishwa kwenye menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Kwa kutumia wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi huku wakala wako akiifanyia kazi. Bofya eneo-kazi ili kuona menyu na paneli, na ubofye tena ili kuona mandharinyuma pekee, badilisha rangi au mandharinyuma yoyote mwenyewe, na ubonyeze _Apply theme_ unapoipenda. Tiki _A full theme_ ili kupata mandhari yenye kila kitu ambacho mandhari inaweza kuwa nacho: nyepesi na nyeusi, pembe za madirisha, nafasi na mipaka, uhuishaji, vituo vya amri vinavyoonyesha nyuma kwa kiasi, menyu, vitelezo, na nembo. _In this theme_ inaonyesha mandhari ina nini na kuongeza kinachokosekana, hivyo mandhari rahisi inaweza kukua baadaye.
- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha urekebishe unavyopenda.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa hukuruhusu kuunda mandhari mpya kwa kutumia GUI nzuri kuchezea rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### `colors.toml` inawekea mandhari nini

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kutengeneza mipangilio kwa:

- Shell nzima ya Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Kituo cha amri (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya kuingiza, na kichaguzi cha kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyepesi

Ikiwa unatengeneza mandhari ya hali nyepesi, weka `mode = "light"` mwanzoni mwa `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali nyepesi kwa programu zote. (Kuweka faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayokuomba nenosiri la kiendeshi wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy katika rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, lakini mandhari inaweza: `splash/unlock.png` huchukua nafasi ya nembo, na `splash/shutdown.png` huchukua nafasi ya aikoni ya skrini ya kuzima. Zichore kama sanaa ya pikseli ya hadi pikseli 320 kwa 200 na rangi 16. Kubwa zaidi hupunguzwa hadi ukubwa huo. `unlock.png` au `preview-unlock.png` iliyo kando ya `colors.toml` haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la kiendeshi hubaki na mwonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uz washe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Ili kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, vitelezo, kiokoa skrini na fonti

Mandhari inaweza kupita rangi na kuleta vyake vyenyewe vya kila moja. Huonekana wakati mandhari yako imewashwa, na kile watu walichokuwa wamechagua wenyewe hurudi na mandhari inayofuata:

- `icons/` hushikilia aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md).
- `cursors/` hushikilia vitelezo vya kipanya, vilivyopangwa kama seti ya vitelezo.
- `screensaver/` hushikilia `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` hushikilia fonti za upau, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo hushikilia mandhari nzima na kuchukua nafasi ya `colors.toml`. Kituo cha amri hubaki na fonti ambayo watu walichagua.

### Kuwekea mandhari programu ambazo Omarchy haizishughulikii

Ikiwa unatumia programu ambayo haipo kwenye orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Weka faili katika `~/.config/omarchy/themed/` iliyopewa jina la usanidi inayozalisha pamoja na kiendelezi cha `.tpl`, na uandike usanidi kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vishikilia nafasi. Kila unapobadilisha mandhari, faili hutengenezwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` yenye maelezo kamili katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako hupewa kipaumbele kuliko vya Omarchy yenyewe, hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengwa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, iweke kwenye seva ya umma ya git, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe repo jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya usakinishaji. `[themename]` hiyo huwa jina la saraka ya mandhari, hivyo kuna sheria kwa ajili yake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwa [repo ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Mandhari iliyosakinishwa inaweza kuwa na nini

Kusakinisha mandhari ya mtu kunapaswa kubadilisha eneo-kazi lako linavyoonekana, kamwe si kile linaloendesha. Hivyo Omarchy hushughulikia aina hizo mbili za mandhari kwa njia tofauti:

- **Mandhari unayojiandikia mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye repo ya mtu mwingine** kwa `omarchy theme install` huhifadhi kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kinachotupwa kutoka kwenye mandhari iliyosakinishwa, na kwa nini:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi hasa kama mwandishi wa mandhari alivyoandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, hakiki, na aikoni, vitelezo, kiokoa skrini na fonti zozote vyote huhifadhiwa. Ni kilichotupwa pekee ndicho huzalishwa upya kutoka `colors.toml` kwenye mashine yako. Hivyo ikiwa unasambaza mandhari, usiijenge kuzunguka faili hizo. Weka mwonekano ule ule katika `theme.toml` badala yake, nao utafanya kazi kwa kila mtu anayeisakinisha.

Omarchy hutofautisha aina hizo mbili kwa kama mandhari ina repo yake yenyewe ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kushikilia kila kitu: rangi, vituo vya amri vinavyoonyesha nyuma kwa kiasi gani, mpangilio wa madirisha, nafasi, pembe, vivuli na uhuishaji, upau, menyu na paneli, vitelezo vya kipanya, na nembo katika About. Kisha picha pekee hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kushikilia toleo nyepesi na toleo nyeusi la mandhari:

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
