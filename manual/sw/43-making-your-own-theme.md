# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy hugeuza kuwa mipangilio inayolingana kwa kila programu inayowekewa mandhari. Kadri mandhari yako inavyokuwa ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Kwa kutumia wakala.** Chagua _Vibe Studios > Mandhari_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze muonekano, hisia, au mahali. Theme Studio huchora mandhari kama dawati huku wakala wako akiifanyia kazi. Ibadili kati ya madirisha, menyu na paneli, na mandharinyuma pekee, badilisha rangi au mandharinyuma yoyote mwenyewe, na ubonyeze _Tumia mandhari_ unapoipenda. Chagua _Mandhari kamili_ ili kupata moja yenye kila kitu ambacho mandhari inaweza kuwa nacho: nyepesi na nyeusi, pembe za madirisha, mapengo na mipaka, uhuishaji, terminal zinazoonekana kupitia, menyu, visa, na nembo. _Ongeza kwenye mandhari hii_ huongeza kile ambacho mandhari haina, kwa hivyo moja rahisi inaweza kukua baadaye.
- **Kwa mikono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha uirekebishe upendavyo.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa inakuruhusu kuunda mandhari mpya kwa kutumia GUI nzuri ya kuchezea rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### Kinachowekewa mandhari na colors.toml

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inaeleza seti ya rangi inayotumika kutengeneza mipangilio kwa ajili ya:

- Gamba zima la Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya kuingiza, na kichagua kushiriki skrini
- Mwanga wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyepesi

Ikiwa unatengeneza mandhari ya hali nyepesi, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaunganishwa kiotomatiki na hali nyepesi kwa programu zote. (Kuweka faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia inafanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayoomba nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy katika rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, lakini mandhari inaweza: `splash/unlock.png` huchukua nafasi ya nembo, na `splash/shutdown.png` aikoni ya skrini ya kuzima. Picha ndogo hadi pikseli 320 kwa 200 hutibiwa kama sanaa ya pikseli na hupanuliwa kwa hatua kamili; picha kubwa huonyeshwa vizuri kwa ubora kamili (hadi 1920 kwa 1200 kwa kufungua na 960 kwa 540 kwa kuzima). Ili kufanya moja isogee, ongeza fremu zake zinazofuata karibu nayo kama `unlock-2.png`, `unlock-3.png` na kadhalika (au `shutdown-2.png`), hadi 16 za ukubwa ule ule: picha ya kufungua hucheza wakati diski inafunguka, na picha ya kuzima hadi mashine izimike. `unlock.png` au `preview-unlock.png` karibu na `colors.toml` haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na muonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Muonekano > Sauti > Sauti ya kuanza_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Ili kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, visa, kihifadhi skrini na fonti

Mandhari inaweza kwenda zaidi ya rangi na kuleta yake yenyewe ya kila moja. Huonekana wakati mandhari yako imewashwa, na kile ambacho watu walikuwa wamechagua wenyewe hurudi na inayofuata:

- `icons/` hushikilia aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md). Ili kutumia seti ambayo Omarchy tayari inayo, itaje katika `theme.toml` badala yake: `name = "Cutout"` chini ya `[icons]`. Ukiwa na zote mbili, aikoni zako huenda juu ya seti hiyo.
- `cursors/` hushikilia visa vya kipanya, vilivyopangwa kama seti ya visa.
- `screensaver/` hushikilia `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` hushikilia fonti za upau, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo hushikilia mandhari nzima na kuchukua nafasi ya `colors.toml`. Terminal hubaki na fonti ambayo watu walichagua, isipokuwa `theme.toml` ina `font` chini ya `[terminal]`.

### Kuwekea mandhari programu ambazo Omarchy haizishughulikii

Ikiwa unatumia programu ambayo haipo katika orodha iliyo juu, unaweza kufundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Weka faili katika `~/.config/omarchy/themed/` iliyopewa jina la mipangilio inayozalisha pamoja na kiendelezi cha `.tpl`, na uandike mipangilio kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vihifadhi nafasi. Kila unapobadilisha mandhari, faili huzalishwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` iliyoelezewa kikamilifu katika folda hiyo ya kunakili kutoka kwayo. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na vibadilishi vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele juu ya vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengewa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, iweke kwenye seva ya umma ya git, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Muonekano > Mandhari > Sakinisha_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe repo jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinisha. `[themename]` hiyo inakuwa jina la saraka ya mandhari, kwa hivyo kuna sheria kwa ajili yake:

- Lazima ianze na herufi, tarakimu, au mstari chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa ndogo kwa ajili yako.
- Chochote kingine, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [repo ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile ambacho mandhari iliyosakinishwa inaweza kuwa nacho

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi dawati lako linavyoonekana, kamwe kile linaloendesha. Kwa hivyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoiandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye repo ya mtu mwingine** kwa `omarchy theme install` hubaki na kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kile kinachoondolewa kutoka kwenye mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini inaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo compositor yako huendesha unapoingia |
| Mipangilio ya terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Mipangilio ya terminal hutaja programu ambayo terminal yako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi haswa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, maonyesho ya awali, na aikoni, visa, kihifadhi skrini na fonti vyovyote vyote huhifadhiwa. Ni kile tu kilichoondolewa ndicho huzalishwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hivyo ikiwa unasambaza mandhari, usiijenge kuzunguka faili hizo. Weka muonekano ule ule katika `theme.toml` badala yake, na hufanya kazi kwa kila mtu anayeisakinisha.

Omarchy hutofautisha aina mbili kwa ikiwa mandhari ina repo yake yenyewe ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapokloni.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kushikilia kila kitu: rangi, jinsi terminal zinavyoonekana kupitia, mpangilio wa madirisha, mapengo, pembe, vivuli, uhuishaji, pau za vichwa na fremu za picha, upau, menyu na paneli, visa vya kipanya, na nembo katika About. Inaweza pia kupanga upau, doki na aikoni kwenye dawati, na zako hurudi unapobadilisha kwenda mandhari nyingine. Kisha picha pekee hukaa karibu nayo, na faili za zamani hupuuzwa. Inaweza pia kushikilia toleo nyepesi na nyeusi la mandhari pia:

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
