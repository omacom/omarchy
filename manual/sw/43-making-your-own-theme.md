# Kutengeneza Mandhari Yako Mwenyewe

Mandhari ni folda katika `~/.config/omarchy/themes`. Moyo wake ni faili moja ya rangi, `colors.toml`, ambayo Omarchy huigeuza kuwa mipangilio inayolingana kwa kila programu inayopambwa nayo. Mradi mandhari yako iko ndani ya folda hiyo, imejumuishwa katika menyu ya kuchagua mandhari.

Kuna njia tatu za kutengeneza moja:

- **Kwa wakala.** Chagua _Vibe Studios > Theme_ katika paneli ya mawakala, fungua Theme Studio kutoka kwenye kizindua programu, au endesha `omarchy studio theme`, na eleza muonekano, hali, au mahali. Theme Studio huchora mandhari kama eneo-kazi wakati wakala wako anaifanyia kazi. Bofya eneo-kazi ili kuona menyu na paneli, na tena ili kuona mandharinyuma pekee, badilisha rangi au mandharinyuma yoyote mwenyewe, na bonyeza _Apply theme_ unapoipenda. Weka tiki kwenye _A full theme_ ili kupata moja yenye kila kitu mandhari inaweza kuwa nacho: ya mwanga na ya giza, pembe za madirisha, mapengo na mipaka, uhuishaji, terminali zinazoona ndani, menyu, viashiria, na nembo. _In this theme_ huonyesha mandhari ina nini na huongeza inachokosa, ili rahisi iweze kukua baadaye.
- **Kwa mkono.** Nakili moja ya mandhari zilizopo kama msingi (angalia katika `/usr/share/omarchy/themes`), kisha rekebisha upendavyo.
- **Kwa Aether.** Programu ya Aether iliyojumuishwa inakuwezesha kutengeneza mandhari mpya kwa kutumia GUI nzuri kucheza na rangi na kutafuta mandharinyuma. Ianzishe kutoka kwenye gridi ya programu kwa `Super + Alt + Space`.

### `colors.toml` inapamba nini

Faili kuu unayopaswa kurekebisha ni `colors.toml`. Inafafanua seti ya rangi inayotumika kuunda mipangilio kwa:

- Ganda lote la Omarchy (upau wa juu, menyu, arifa, OSD, na skrini ya kufunga) na Hyprland
- Terminali (Foot/Alacritty/Ghostty/Kitty) na btop
- Chrome na vivinjari vingine vya Chromium
- Neovim, Helix, VSCode, na Obsidian
- Programu za Qt, aikoni za programu, mbinu ya kuingiza, na kiteua cha kushiriki skrini
- Mwanganyuma wa kibodi
- Zana kadhaa za AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Hali nyepesi

Ukitengeneza mandhari ya hali nyepesi, weka `mode = "light"` juu ya `colors.toml` yako. Kisha itaoanishwa kiotomatiki na hali nyepesi kwa programu zote. (Kudondosha faili tupu inayoitwa `light.mode` katika mzizi wa mandhari yako pia inafanya kazi.)

### Skrini za kuwasha na kuingia

Skrini inayouliza nenosiri la diski wakati wa kuwasha, na skrini ya kuingia, huchora nembo ya Omarchy kwa rangi ya `accent` ya mandhari yako juu ya `background` yake, huku sehemu ya nenosiri ikiwa katika `foreground` yake na `red` kwa nenosiri lisilo sahihi. Hakuna cha ziada cha kusafirisha kwa ajili yao, lakini mandhari inaweza: `splash/unlock.png` huchukua mahali pa nembo, na `splash/shutdown.png` aikoni ya skrini ya kuzima. Zichore kama sanaa ya pikseli ya hadi pikseli 320 kwa 200 na rangi 16. Kubwa zaidi hupunguzwa hadi hapo. `unlock.png` au `preview-unlock.png` kando ya `colors.toml` haitumiki. Kwenye Apple Silicon Macs, skrini ya nenosiri la diski hubaki na muonekano chaguo-msingi wa Omarchy vyovyote mandhari ilivyo.

### Sauti ya kuanza

Mandhari inaweza kukusalimu kwa sauti unapoingia. Ongeza `startup.mp3`, `startup.ogg` au `startup.wav` ya takribani sekunde mbili kwenye mzizi wa mandhari yako; chochote kinachozidi sekunde mbili na nusu hukatwa. Sauti za kuanza zimezimwa hadi uziwashe chini ya _Appearance > Sounds > Startup_, ambayo pia hucheza sauti ya mandhari ya sasa ili uweze kuisikia. Kuisikia tena, endesha `omarchy theme startup sound play`.

### Aikoni, viashiria, kiokoa skrini na fonti

Mandhari inaweza kwenda zaidi ya rangi na kuleta yake mwenyewe kwa kila moja. Huonekana mandhari yako ikiwa imewashwa, na kile watu walichochagua wenyewe hurudi na inayofuata:

- `icons/` huhifadhi aikoni za programu, zilizopangwa kama [seti ya aikoni](39-themes.md).
- `cursors/` huhifadhi viashiria vya kipanya, vilivyopangwa kama seti ya viashiria.
- `screensaver/` huhifadhi `screensaver.mp4` inayojirudia, au shader ya `screensaver.frag` kwa kadi ya michoro kuchora.
- `fonts/` huhifadhi fonti za upau, menyu na arifa. `family`, jina la fonti, na `file`, faili yake katika folda, huchagua moja: chini ya `[font]` katika `shell.toml` kwa mandhari yenye `colors.toml`, au chini ya `[shell.font]` kwa yenye `theme.toml`, ambayo huhifadhi mandhari yote na kuchukua mahali pa `colors.toml`. Terminali hubaki na fonti watu waliyoichagua.

### Kupamba programu ambazo Omarchy haizishughulikii

Ukitumia programu ambayo haipo katika orodha iliyo hapo juu, unaweza kufundisha Omarchy kuipamba mwenyewe kwa kiolezo. Dondosha faili katika `~/.config/omarchy/themed/` iliyopewa jina la mipangilio inayounda pamoja na kiendelezi cha `.tpl`, na andika mipangilio kwa `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hadi `{{ color15 }}`, na paleti iliyobaki kama vishikilia nafasi. Kila unapobadilisha mandhari, faili huundwa upya kwa rangi za mandhari hiyo.

Kuna `alacritty.toml.tpl.sample` yenye maoni kamili katika folda hiyo ya kunakili kutoka. Inaorodhesha kila kigezo unachoweza kutumia, pamoja na vikolezo vya `_strip` na `_rgb` kwa programu zinazotaka rangi zao bila `#` au kama RGB ya desimali. Violezo vyako huchukua kipaumbele kuliko vya Omarchy yenyewe, kwa hiyo unaweza pia kutumia hii kubatilisha jinsi programu iliyojengewa ndani inavyopambwa.

### Kusambaza mandhari yako

Kushiriki mandhari yako, iweke kwenye seva ya git ya umma, kama GitHub. Kisha watu wanaweza kuisakinisha kwa kutumia _Appearance > Theme > Install_ katika menyu ya Omarchy (`Super + Space`) kwa URL hiyo.

Ipe hazina jina `omarchy-[themename]-theme`, na mandhari huonekana kwa usahihi kama `[themename]` tu katika menyu ya kuchagua mandhari baada ya kusakinisha. Hiyo `[themename]` inakuwa jina la saraka ya mandhari, kwa hiyo kuna sheria zake:

- Lazima ianze na herufi, tarakimu, au mstari chini.
- Iliyobaki inaweza kuwa na herufi, tarakimu, `.`, `_`, `+`, na `-`.
- Herufi kubwa hubadilishwa kuwa herufi ndogo kwa ajili yako.
- Kingine chochote, kama nafasi, nukuu, au herufi isiyo ya Kiingereza, hukataliwa wakati wa kusakinisha.

Kwa hiyo `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, na `omarchy-c++-theme` zote husakinika vizuri.

Unaweza kuongeza mandhari yako kwenye [ukurasa wa mandhari za ziada](https://omarchy.org/themes/) kwa kutuma pull request kwenye [hazina ya omarchy-site](https://github.com/omacom-io/omarchy-site).

### Mandhari iliyosakinishwa inaweza kuwa na nini

Kusakinisha mandhari ya mtu kunapaswa kubadilisha eneo-kazi lako linavyoonekana, kamwe si linaloendesha nini. Kwa hiyo Omarchy hushughulikia aina mbili za mandhari kwa njia tofauti:

- **Mandhari unayoiandika mwenyewe** katika `~/.config/omarchy/themes` inaweza kuwa na chochote unachotaka. Ni mashine yako na faili yako, na Omarchy hutumia yote.
- **Mandhari iliyosakinishwa kutoka hazina ya mtu mwingine** kwa `omarchy theme install` huhifadhi kila kitu ambacho ni rangi, na hupoteza faili chache ambazo zingeendesha msimbo kwenye mashine yako.

Kinachodondoshwa kutoka mandhari iliyosakinishwa, na kwa nini:

| Faili | Kwa nini inadondoshwa |
| --- | --- |
| Faili yoyote ya `.lua` | `hyprland.lua` ya mandhari ni Lua ambayo compositor yako huendesha wakati wa kuingia |
| Mipangilio ya terminali (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Mipangilio ya terminali hutaja programu ambayo terminali yako huanzisha |
| `vscode.json` | Hutaja kiendelezi cha VSCode cha kusakinisha |

Isipokuwa mandhari ina `theme.toml`, kingine chote bado hufanya kazi hasa kama mwandishi wa mandhari alivyokiandika: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mandharinyuma, maonyesho ya awali, na aikoni, viashiria, kiokoa skrini na fonti vyovyote vyote huhifadhiwa. Ni kilichodondoshwa tu ndicho huundwa upya kutoka `colors.toml` kwenye mashine yako. Kwa hiyo ukisambaza mandhari, usiijenge kuzunguka faili hizo. Weka muonekano huo huo katika `theme.toml` badala yake, na hufanya kazi kwa kila anayeisakinisha.

Omarchy hutofautisha aina mbili kwa kama mandhari ina hazina yake ya git ndani yake, ambayo ndiyo `omarchy theme install` huacha nyuma inapo-clone.

## Faili moja kwa mandhari nzima

`theme.toml` inaweza kuhifadhi kila kitu: rangi, jinsi terminali zinavyoona ndani, mpangilio wa madirisha, mapengo, pembe, vivuli, uhuishaji, vipau vya vichwa na fremu za picha, upau, menyu na paneli, viashiria vya kipanya, na nembo katika About. Kisha picha pekee hukaa kando yake, na faili za zamani hupuuzwa. Inaweza pia kuhifadhi toleo nyepesi na toleo nyeusi la mandhari:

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
