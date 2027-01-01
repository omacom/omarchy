# Kibodi, Kipanya, Trackpad

Miundo ya kibodi na lugha za kuingiza huchaguliwa kutoka kwenye menyu ya Omarchy (`Super + Space`), chini ya _Setup > Keyboard_. Kila kitu kilicho cha kina zaidi, kama kasi ya kurudia kitufe, unyeti wa kielekezi, usogezaaji wa asili, na ishara za trackpad, huwekwa chini ya _Setup > Hardware > Input_, ambayo hufungua mipangilio yako ya uingizaji katika kihariri chako. Chochote unachoweka hapo hubatilisha chaguo-msingi za Omarchy.

## Miundo ya kibodi

Chagua miundo unayoandika nayo, kama Kiingereza na Kifaransa, chini ya _Setup > Keyboard > Layouts_. Chaguo ni zile zile ambazo kisakinishi kilitoa. Ukiwa na zaidi ya mmoja, bonyeza `Super + I` ili kuzunguka kati yao na `Super + Shift + I` ili kurudi nyuma, au tumia kiashirio cha kibodi kinachoonekana kulia mwa upau wa juu.

## Kurekebisha kibodi, kipanya, na trackpad

Hyprland hukuruhusu kusanidi vyombo vyako vyote vya uingizaji kwa undani mkubwa. Unaweza kubadilisha urudiaji wa kibodi uwe wa kasi ya ajabu sana au kuifanya trackpad itumie usogezaaji wa asili. Hapa kuna mfano wa cha kuweka chini ya _Setup > Hardware > Input_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Unaweza [kuona chaguo zote za uingizaji](https://wiki.hypr.land/Configuring/Basics/Variables/#input) kwenye wiki ya Hyprland.

### Kitufe cha compose

CapsLock hufanya kazi kama Caps Lock ya kawaida, na `Shift + CapsLock` ndicho kitufe cha compose, kitufe kinachoanzisha [emoji za haraka](10-hotkeys.md#quick-emojis) na [ukamilishaji mwingine](10-hotkeys.md#quick-completions). Ikiwa ungependa kitufe cha compose kiwe mahali pengine, badilisha `omarchy:shift_caps_compose` katika `kb_options`. Kwa mfano, hii huhamisha kitufe cha compose kwenda Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Kutumia Alt kama Super

Kwenye kibodi fulani, si rahisi kutumia kitufe cha Windows au Cmd kama Super. Unaweza kuibadilisha na Alt kwa kutumia mabadiliko haya:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Vitufe vya function

Safu ya juu ya kibodi ya laptop hutuma vitufe vya media (sauti, mwangaza na kadhalika) kwa chaguo-msingi, na kushikilia `Fn` hukupa F1-F12. `Fn + Esc` huifunga kwa njia ya kinyume hadi utakapobonyeza tena.

Kibodi nyingi hukumbuka ufungaji huo zenyewe. Laptop za ASUS na kibodi za mtindo wa Apple huachia Linux, ambayo huziwasha zikiwa kwenye vitufe vya media kila inapowashwa. Ili ziwashe zikiwa kwenye F1-F12 badala yake, endesha `omarchy device keyboard toprow fnkeys` (na `omarchy device keyboard toprow mediakeys` ili kurudi). Kwenye laptop fulani huanza kutumika baada ya kuwasha upya. Mac za Apple Silicon huhifadhi mpangilio wao wenyewe.

## Ishara za trackpad

Telezesha kwenye trackpad ili kuzunguka kwenye desktop:

| Ishara | Kitendo |
| --- | --- |
| Vidole vitatu kushoto / kulia | Workspace iliyotangulia / inayofuata, ikiwa ni pamoja na zilizo tupu |
| Vidole vitatu juu | Washa/zima koni ya AI |
| Vidole vitatu chini | Fungua menyu ya Omarchy |
| Vidole vinne kushoto / kulia | Hamisha dirisha linalotumika kwenda workspace iliyotangulia / inayofuata |
| Vidole vinne chini | Washa/zima fullscreen |

Ili kubadilisha moja, iondoe chini ya _Setup > Hardware > Input_ kabla ya kuongeza [ishara yako mwenyewe ya touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), kwa kuwa Hyprland haitakubali ishara mbili kwa vidole na mwelekeo ule ule:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Ili kuzima ishara zote za Omarchy, weka `omarchy_default_gestures = false` karibu na juu ya `~/.config/hypr/hyprland.lua`, kabla ya chaguo-msingi za Omarchy kupakiwa.

Kwenye laptop za Dell XPS zilizo na touchpad ya haptic, unaweza pia kuweka nguvu ya kubofya kuwa low, mid, au high chini ya _Trigger > Hardware > Touchpad Haptics_.

## Kuandika kwa Kichina, Kijapani, na Kikorea

Lugha hizi huandikwa kupitia mbinu ya uingizaji: unaandika sauti au michoro kwenye kibodi ya kawaida, na mbinu ya uingizaji huzibadilisha kuwa herufi. Omarchy hukuandalia moja na huipa kila lugha vitufe vile vile vya haraka vya kubadilisha.

### Kuiandaa

Wakati wa kusakinisha, chagua Kijapani, Kikorea, Kichina (Simplified, Pinyin), Taiwan (Zhuyin), au Hong Kong (Cangjie) kisakinishi kinapokuuliza kibodi yako. Omarchy husanidi kibodi na mbinu ya uingizaji inayolingana kiotomatiki, ikiwa ni pamoja na wakati wa maandalizi ya kwanza ya kuwasha bila mtandao.

| Chaguo la kisakinishi | Mbinu ya uingizaji |
| --- | --- |
| Kijapani | Mozc |
| Kijapani (kibodi ya US) | Mozc yenye mpangilio wa kibodi ya US |
| Kikorea | Hangul ya kawaida ya seti mbili |
| Kichina (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, katika mpangilio wake wa kawaida wa Zhuyin |
| Hong Kong (Cangjie) | Cangjie, yenye maumbo ya herufi za Hong Kong |

Baada ya kusakinisha, ongeza au ondoa mbinu za uingizaji chini ya _Setup > Keyboard > Input Methods_. Kama _Layouts_, kichaguzi hufunguka ndani ya menyu ya Omarchy huku chaguo zako za sasa zikiwa zimealamishwa. Bofya au bonyeza `Enter` ili kuwasha/kuzima chaguo, na kila mabadiliko huanza kutumika mara moja. Kuacha kuchagua mbinu ya uingizaji huiondoa kwenye mzunguko bila kuiondoa kwenye mfumo, na mpangilio wa kibodi hubaki unapatikana.

Kuchagua lugha ya uingizaji hakubadilishi lugha ya desktop. Kwa upande wa kinyume, kuchagua Kijapani, Kikorea, au Kichina chini ya _Setup > Region > Language_ huongeza mbinu yake ya uingizaji ikiwa bado huna yoyote.

### Kubadilisha unapoandika

Kuandika huanza katika hali ya Kilatini.

| Kitufe | Kinachofanya |
| --- | --- |
| `Super + I` | Huzunguka kwenda mbinu inayofuata ya uingizaji au mpangilio wa kibodi |
| `Super + Shift + I` | Huzunguka kurudi nyuma, kwa hivyo ukiwa na tatu zilizosanidiwa unaweza kusogea kati ya majirani wawili |
| Gusa `Shift` yenyewe peke yake | Hutoka katika mbinu ya uingizaji kama Pinyin kwenda kwenye herufi za Kilatini, na kurudi tena unapogusa mara inayofuata, jinsi Sogou, Microsoft Pinyin, na macOS zinavyofanya. `Shift` pamoja na herufi bado huandika herufi kubwa. |
| 全角/半角 (kibodi za Kijapani) | Huwasha/kuzima uingizaji wa Kijapani |
| 変換 / 無変換 (kibodi za Kijapani) | Huwasha / huzima uingizaji wa Kijapani |
| 한/영 (Kikorea) | Huwasha na kuzima Hangul |
| 한자 (Kikorea) | Hubadilisha kwenda Hanja |

Kwa Kikorea, 한/영 na 한자 hufanya kazi iwe kibodi yako ina vitufe maalum au hutuma Right Alt na Right Ctrl kwa ajili yao, kama laptop nyingi zinavyofanya. Kwa hivyo Right Alt na Right Ctrl si virekebishaji vya kawaida hapo, na uamrishaji wa sauti hubadilishwa kwa `Alt + Space` badala yake.

Kiashirio cha kibodi huonekana kulia mwa upau wa juu mara tu unapokuwa na zaidi ya mpangilio mmoja wa kibodi au mbinu moja ya uingizaji. Kibofye ili kubadilisha lugha za uingizaji; Kijapani huonyesha あ kwa hiragana. Ikiwa pia una mipangilio mingi ya kibodi, bofya kulia kiashirio ili kuzunguka kati yake.

Ili kuchagua kati ya chaguo za herufi za Kijapani, badilisha kwenda Kijapani, andika neno kama `nihongo`, kisha bonyeza `Space` mara mbili. Bonyeza `Enter` ili kukubali chaguo lako.

### Vizuri kujua

- Vitufe vya Hangul, Zhuyin, na Cangjie hubaki katika nafasi zao za kawaida hata unapoandika herufi za Kilatini kwa Dvorak, Colemak, au AZERTY. Ikiwa vyako haviko hivyo, kwa sababu uliongeza Hangul au Chewing kwenye toleo la zamani la Omarchy, acha kuichagua na uichague tena chini ya _Setup > Keyboard > Input Methods_ ili kuhamisha vitufe vyake huko. Omarchy huacha injini ambayo tayari unaandika nayo kama ilivyo.
- `Ctrl + Space` hubaki inapatikana kwa Tmux na Herdr, na `Shift + CapsLock` hubaki kuwa kitufe cha compose.
- `Super + I` hufanya kazi pamoja na vitufe vyovyote vya kubadilisha vya Fcitx ambavyo tayari unavitumia, na vitufe vyako maalum vya kubadilisha huhifadhiwa. Unaweza kubatilisha kitufe cha haraka chini ya _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy, na Array huja katika kifurushi kile kile kama Cangjie na huonekana katika kichaguzi cha _Input Methods_.
- Mbinu za uingizaji na kitufe cha compose vyote huendeshwa kwenye huduma ya [Fcitx5](https://fcitx-im.org/) ambayo tayari inaendeshwa katika kila kipindi. Kwa mipangilio au vitufe vingine vya injini, sakinisha zana yake ya mipangilio kwa `omarchy pkg add fcitx5-configtool` na uizindue kutoka kwenye terminal.

### Kutoka kwenye terminal

`omarchy setup keyboard` na `omarchy setup input` hufungua vichaguzi vile vile kama menyu. Ili kuongeza lugha moja moja kwa moja, tumia `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, au `cangjie5`.
