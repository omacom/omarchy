# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy huibadilisha kuwa usanidi unaolingana kwa kila programu inayoiwekea mandhari. Ilimradi mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Kwa wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anaifanyia kazi. Bofya eneo-kazi kuona menyu na paneli, na tena kuona mandharinyuma pekee, badilisha rangi au mandharinyuma yoyote mwenyewe, na ubonyeze _Apply theme_ unapoipenda. Tia alama _A full theme_ kupata moja yenye kila kitu mandhari inaweza kuwa nacho: mwanga na giza, pembe za madirisha, mapengo na mipaka, uhuishaji, terminali zinazoonyesha nyuma, menyu, vielekezi, na nembo. _In this theme_ huonyesha kile mandhari ina na huongeza kile inachokosa, kwa hiyo rahisi inaweza kukua baadaye.
- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha urekebishe upendavyo.
- **Kwa Aether.** Programu iliyojumuishwa ya Aether inakuwezesha kuunda mandhari mpya kwa kutumia GUI nzuri kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka gridi ya programu kwenye `Super + Alt + Space`.

### Kile ambacho colors.toml huwekea mandhari

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kuzalisha usanidi kwa:

- Omarchy shell nzima (paa ya juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya uingizaji, na kiteua cha kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali ya mwanga

Ukitengeneza mandhari ya hali ya mwanga, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali ya mwanga kwa programu zote. (Kudondosha faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia inafanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayouliza nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy katika rangi ya `accent` ya mandhari yako kwenye `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, na `unlock.png` au `preview-unlock.png` ya mandhari haitumiki. Kwenye Apple Silicon Macs, skrini ya nenosiri la diski hubaki na mwonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, vielekezi, kihifadhi skrini na fonti

Mandhari inaweza kwenda zaidi ya rangi na kuleta yake mwenyewe ya kila moja. Huonekana wakati mandhari yako imewashwa, na kile watu walichokuwa wamechagua wenyewe hurudi na inayofuata:

- `icons/` hushikilia aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md).
- `cursors/` hushikilia vielekezi vya kipanya, vilivyopangwa kama seti ya vielekezi.
- `screensaver/` hushikilia `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` hushikilia fonti za paa, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo hushikilia mandhari nzima na kuchukua mahali pa `colors.toml`. Terminali hubaki na fonti watu waliyoichagua.

### Kuwekea mandhari programu ambazo Omarchy haizishughulikii

Ukitumia programu ambayo haiko katika orodha iliyo hapo juu, unaweza kuifundisha Omarchy kuiwekea mandhari mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` iliyopewa jina la usanidi inaouzalisha pamoja na kiendelezi cha `.tpl`, na uandike usanidi kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na sehemu iliyobaki ya paleti kama vishikilia nafasi. Kila unapobadilisha mandhari, faili huzalishwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` iliyofafanuliwa kikamilifu katika folda hiyo ya kunakili kutoka. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele juu ya vya Omarchy yenyewe, kwa hiyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengwa ndani inavyowekewa mandhari.

### Kusambaza mandhari yako

Kushiriki mandhari yako, iweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Liite hazina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya usakinishaji. Hiyo `[themename]` inakuwa jina la saraka ya mandhari, kwa hiyo kuna sheria zake:

- Lazima ianze na herufi, tarakimu, au mstari chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa ndogo kwa ajili yako.
- Kitu kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hiyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kile mandhari iliyosakinishwa inaweza kuwa nacho

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe kile linaloendesha. Kwa hiyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka hazina ya mtu mwingine** kwa `omarchy theme install` hubaki na kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kile kinachoondolewa kutoka mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini inaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo compositor yako huendesha wakati wa kuingia |
| Usanidi wa terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Usanidi wa terminali hutaja programu ambayo terminali yako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi haswa kama mwandishi wa mandhari alivyoandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, hakiki, na aikoni, vielekezi, kihifadhi skrini na fonti zozote vyote hubaki. Ni kile tu kilichoondolewa huzalishwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hiyo ukisambaza mandhari, usiijenge kuzunguka faili hizo. Weka mwonekano huo huo katika `theme.toml` badala yake, na hufanya kazi kwa kila mtu anayeisakinisha.

Omarchy hutofautisha aina mbili kwa kuangalia ikiwa mandhari ina hazina yake ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapoklona.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kushikilia kila kitu: rangi, jinsi terminali zinavyoonyesha nyuma, mpangilio wa madirisha, mapengo, pembe, vivuli na uhuishaji, paa, menyu na paneli, vielekezi vya kipanya, na nembo katika About. Kisha picha tu hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kushikilia toleo la mwanga na la giza la mandhari:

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
