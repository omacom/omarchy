# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy hugeuza kuwa usanidi unaolingana kwa kila programu ambayo huipamba. Maadamu mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Kwa kutumia ajenti.** Chagua _Vibe Studios > Theme_ katika paneli ya maajenti, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na ueleze mwonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati ajenti wako anaifanyia kazi. Bofya eneo-kazi ili kuona menyu na paneli, na ubofye tena ili kuona mandharinyuma pekee, badilisha rangi yoyote au mandharinyuma wewe mwenyewe, na ubonyeze _Apply theme_ unapoipenda. Weka tiki kwenye _A full theme_ ili kupata mandhari yenye kila kitu ambayo mandhari inaweza kuwa nacho: ya mwanga na ya giza, pembe za madirisha, mapengo na mipaka, uhuishaji, terminali zinazoonyesha kupitia, menyu, vishale, na nembo. _In this theme_ huonyesha kile mandhari ilicho nacho na huongeza kile inachokosa, ili mandhari rahisi iweze kukua baadaye.
- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha irekebishe upendavyo.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa hukuruhusu kuunda mandhari mpya kwa kutumia GUI nzuri kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### Kinachopambwa na colors.toml

Faili kuu unalopaswa kurekebisha ni `colors.toml`. Huainisha seti ya rangi inayotumika kutengeneza usanidi kwa ajili ya:

- Shell nzima ya Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya uingizaji, na kichagua kushiriki skrini
- Mwangaza wa nyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali ya mwanga

Ikiwa unatengeneza mandhari ya hali ya mwanga, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali ya mwanga kwa programu zote. (Kudondosha faili tupu linaloitwa `light.mode` katika mzizi wa mandhari yako pia hufanya kazi.)

### Skrini za uanzishaji na kuingia

Skrini inayokuomba nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy kwa rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa na `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kupeleka kwa ajili yao, lakini mandhari inaweza: `splash/unlock.png` huchukua nafasi ya nembo, na `splash/shutdown.png` huchukua nafasi ya aikoni ya skrini ya kuzima. Picha ndogo hadi pikseli 320 kwa 200 huchukuliwa kama sanaa ya pikseli na hukuzwa kwa hatua kamili; picha kubwa zaidi huonyeshwa vizuri kwa ubora kamili (hadi 1920 kwa 1200 kwa kufungua na 960 kwa 540 kwa kuzima). Ili kufanya moja isogee, ongeza fremu zake zinazofuata kando yake kama `unlock-2.png`, `unlock-3.png` na kadhalika (au `shutdown-2.png`), hadi 16 za ukubwa sawa: picha ya kufungua huchezwa wakati diski inafunguka, na picha ya kuzima hadi mashine izimike. `unlock.png` au `preview-unlock.png` kando ya `colors.toml` haitumiki. Kwenye Mac za Apple Silicon, skrini ya nenosiri la diski hubaki na mwonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Ili kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, vishale, kiokoa skrini na fonti

Mandhari inaweza kwenda zaidi ya rangi na kuleta yake yenyewe kwa kila moja. Huonekana wakati mandhari yako imewashwa, na kile watu walichokuwa wamechagua wenyewe hurudi na inayofuata:

- `icons/` hushikilia aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md). Ili kutumia seti ambayo Omarchy tayari inayo, itaje katika `theme.toml` badala yake: `name = "Cutout"` chini ya `[icons]`. Ukiwa na vyote viwili, aikoni zako huenda juu ya seti hiyo.
- `cursors/` hushikilia vishale vya kipanya, vilivyopangwa kama seti ya vishale.
- `screensaver/` hushikilia `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` hushikilia fonti kwa ajili ya upau, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo hushikilia mandhari yote na huchukua nafasi ya `colors.toml`. Terminali hubaki na fonti ambayo watu walichagua, isipokuwa `theme.toml` ina `font` chini ya `[terminal]`.

### Kupamba programu ambazo Omarchy haizishughulikii

Ikiwa unatumia programu ambayo haipo katika orodha iliyo hapo juu, unaweza kufundisha Omarchy kuipamba mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` iliyopewa jina la usanidi inaotengeneza pamoja na kiendelezi cha `.tpl`, na uandike usanidi kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` kupitia `{{ color15 }}`, na paleti iliyobaki kama vihifadhi nafasi. Kila unapobadilisha mandhari, faili hutengenezwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` iliyoelezewa kikamilifu katika folda hiyo ya kunakili kutoka kwayo. Huorodhesha kila kigezo unachoweza kutumia, pamoja na virekebishaji vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, kwa hivyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengewa ndani inavyopambwa.

### Kusambaza mandhari yako

Ili kushiriki mandhari yako, iweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina la `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinisha. `[themename]` hiyo inakuwa jina la saraka ya mandhari, kwa hivyo kuna sheria kwa ajili yake:

- Lazima ianze na herufi, tarakimu, au mstari wa chini.
- Sehemu iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Chochote kingine, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hivyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kufanya mandhari yako iongezwe kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Mandhari iliyosakinishwa inaweza kuwa na nini

Kusakinisha mandhari ya mtu kunapaswa kubadilisha jinsi eneo-kazi lako linavyoonekana, kamwe si kile linaloendesha. Kwa hivyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoiandika wewe mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachopenda. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka kwenye hazina ya mtu mwingine** kwa `omarchy theme install` hubaki na kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kile kinachoondolewa kutoka kwenye mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini linaondolewa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo compositor wako huendesha wakati wa kuingia |
| Usanidi wa terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Usanidi wa terminali hutaja programu ambayo terminali yako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kila kitu kingine bado hufanya kazi hasa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, hakiki, na aikoni, vishale, kiokoa skrini na fonti zozote zote hubaki. Ni kile tu kilichoondolewa ndicho hutengenezwa upya kutoka kwenye `colors.toml` kwenye mashine yako. Kwa hivyo ikiwa unasambaza mandhari, usiijenge kuzunguka faili hizo. Weka mwonekano huo huo katika `theme.toml` badala yake, na hufanya kazi kwa kila anayeisakinisha.

Omarchy hutofautisha aina hizo mbili kwa kuangalia ikiwa mandhari ina hazina yake yenyewe ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapofanya clone.

## Faili moja kwa mandhari yote

`theme.toml` inaweza kushikilia kila kitu: rangi, jinsi terminali zinavyoonyesha kupitia, mpangilio wa madirisha, mapengo, pembe, vivuli, uhuishaji, vipau vya vichwa na fremu za picha, upau, menyu na paneli, vishale vya kipanya, na nembo katika About. Inaweza pia kupanga upau, dock na aikoni kwenye eneo-kazi, na mpangilio wako hurudi unapobadilisha kwenda mandhari nyingine. Kisha picha pekee ndizo hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kushikilia toleo la mwanga na la giza la mandhari:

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
