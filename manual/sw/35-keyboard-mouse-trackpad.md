# Kibodi, Kipanya, Trackpad

Mipangilio ya kibodi na lugha za kuingiza huchaguliwa kutoka kwenye menyu ya Omarchy (`Super + Space`), chini ya _Setup > Keyboard_. Kila kitu cha kina zaidi, kama vile kasi ya kurudia vitufe, unyeti wa kielekezi, usogeaji asilia, na ishara za trackpad, huwekwa chini ya _Setup > Input_, ambayo hufungua mipangilio yako ya uingizaji katika kihariri chako. Chochote unachokiweka hapo huchukua nafasi ya chaguo-msingi za Omarchy.

## Mipangilio ya kibodi

Chagua mipangilio unayoandika nayo, kama vile Kiingereza na Kifaransa, chini ya _Setup > Keyboard > Keyboard Inputs_. Chaguo hizo ni zile zile alizotoa kisakinishi. Ukiwa na zaidi ya mmoja, bonyeza `Super + I` kuzunguka kati yake na `Super + Shift + I` kurudi nyuma, au tumia kiashiria cha kibodi kinachoonekana upande wa kulia wa upau wa juu.

## Kurekebisha kibodi, kipanya, na trackpad

Hyprland hukuwezesha kusanidi vifaa vyako vyote vya kuingiza kwa undani mkubwa. Unaweza kubadilisha kurudia kwa kibodi kuwa kwa kasi ya ajabu mno au kufanya trackpad itumie usogeaji asilia. Hapa kuna mfano wa cha kuweka chini ya _Setup > Input_:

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

CapsLock hufanya kazi kama Caps Lock ya kawaida, na `Shift + CapsLock` ni kitufe cha compose, kitufe kinachoanzisha [emoji za haraka](10-hotkeys.md#quick-emojis) na [ukamilishaji mwingine wa haraka](10-hotkeys.md#quick-completions). Ikiwa ungependa kitufe cha compose kiwe mahali pengine, badilisha `omarchy:shift_caps_compose` katika `kb_options`. Kwa mfano, hii huhamisha kitufe cha compose hadi Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Kutumia Alt kama Super

Kwenye baadhi ya kibodi, si rahisi kutumia kitufe cha Windows au Cmd kama Super. Unaweza kuibadilisha na Alt kwa kutumia mabadiliko haya:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Vitufe vya kazi

Safu ya juu ya kibodi ya laptop hutuma vitufe vya midia (sauti, mwangaza na kadhalika) kama chaguo-msingi, na kushikilia `Fn` hutoa F1-F12. `Fn + Esc` huifunga kwa njia ya kinyume hadi utakapoibonyeza tena.

Kibodi nyingi hukumbuka ufungaji huo zenyewe. Laptop za ASUS na kibodi za mtindo wa Apple huachia Linux, ambayo huziwasha kwenye vitufe vya midia kila inapowashwa. Ili ziianze kwenye F1-F12 badala yake, endesha `omarchy device keyboard toprow fnkeys` (na `omarchy device keyboard toprow mediakeys` kurudi nyuma). Kwenye baadhi ya laptop huanza kutumika baada ya kuwashwa upya. Mac za Apple Silicon huhifadhi mipangilio yao wenyewe.

## Ishara za trackpad

Telezesha kidole kwenye trackpad kuzunguka eneo-kazi:

| Ishara | Kitendo |
| --- | --- |
| Vidole vitatu kushoto / kulia | Eneo-kazi lililotangulia / linalofuata, likijumuisha tupu |
| Vidole vitatu juu | Geuza koni ya AI |
| Vidole vitatu chini | Fungua menyu ya Omarchy |
| Vidole vinne kushoto / kulia | Hamisha dirisha linalotumika hadi eneo-kazi lililotangulia / linalofuata |
| Vidole vinne chini | Geuza skrini nzima |

Kubadilisha ishara moja, iondoe chini ya _Setup > Input_ kabla ya kuongeza [ishara yako mwenyewe ya touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), kwa kuwa Hyprland haitakubali ishara mbili kwenye vidole na mwelekeo ule ule:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Kuzima ishara zote za Omarchy, weka `omarchy_default_gestures = false` karibu na juu ya `~/.config/hypr/hyprland.lua`, kabla ya chaguo-msingi za Omarchy kupakiwa.

Kwenye laptop za Dell XPS zilizo na touchpad ya haptic, unaweza pia kuweka nguvu ya kubofya kuwa low, mid, au high chini ya _Trigger > Hardware > Touchpad Haptics_.

## Kuandika kwa Kichina, Kijapani, na Kikorea

Lugha hizi huandikwa kupitia mbinu ya kuingiza: unaandika sauti au michoro kwenye kibodi ya kawaida, na mbinu ya kuingiza huzigeuza kuwa herufi. Omarchy hukuandalia moja na huipa kila lugha vitufe sawa vya mkato vya kubadilisha.

### Kuiweka

Wakati wa kusakinisha, chagua Kijapani, Kikorea, Kichina (Kilichorahisishwa, Pinyin), Taiwan (Zhuyin), au Hong Kong (Cangjie) kisakinishi kinapokuuliza kuhusu kibodi yako. Omarchy husanidi kibodi na mbinu ya kuingiza inayolingana kiotomatiki, ikijumuisha wakati wa usanidi wa kwanza wa kuwasha bila mtandao.

| Chaguo la kisakinishi | Mbinu ya kuingiza |
| --- | --- |
| Kijapani | Mozc |
| Kijapani (kibodi ya US) | Mozc yenye mpangilio wa kibodi ya US |
| Kikorea | Hangul ya seti mbili ya kawaida |
| Kichina (Kilichorahisishwa, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, katika mpangilio wake wa kawaida wa Zhuyin |
| Hong Kong (Cangjie) | Cangjie, yenye maumbo ya herufi ya Hong Kong |

Baada ya kusakinisha, ongeza au ondoa mbinu za kuingiza chini ya _Setup > Keyboard > Input Methods_. Kama _Keyboard Inputs_, kiteuzi hufunguka ndani ya menyu ya Omarchy huku chaguo zako za sasa zikiwa zimealamishwa. Bofya au bonyeza `Enter` kugeuza chaguo, na kila mabadiliko hutumika mara moja. Kutochagua mbinu ya kuingiza huiondoa kwenye mzunguko bila kuisanidua, na mpangilio wa kibodi hubakia kupatikana.

Kuchagua lugha ya kuingiza hakubadilishi lugha ya eneo-kazi. Kinyume chake, kuchagua Kijapani, Kikorea, au Kichina chini ya _Setup > Region > Language_ huongeza mbinu yake ya kuingiza wakati bado huna yoyote.

### Kubadilisha unapoandika

Kuandika huanza katika hali ya Kilatini.

| Kitufe | Kinachofanya |
| --- | --- |
| `Super + I` | Huzunguka hadi mbinu inayofuata ya kuingiza au mpangilio wa kibodi |
| `Super + Shift + I` | Huzunguka nyuma, hivyo ukiwa na tatu zilizosanidiwa unaweza kusonga kati ya majirani wawili |
| Gusa `Shift` peke yake | Hutoka katika mbinu ya kuingiza kama Pinyin hadi kwenye herufi za Kilatini, na kurudi tena unapogusa tena, jinsi Sogou, Microsoft Pinyin, na macOS zinavyofanya. `Shift` pamoja na herufi bado huandika herufi kubwa. |
| 全角/半角 (kibodi za Kijapani) | Hugeuza uingizaji wa Kijapani |
| 変換 / 無変換 (kibodi za Kijapani) | Huwasha / huzima uingizaji wa Kijapani |
| 한/영 (Kikorea) | Huwasha na kuzima Hangul |
| 한자 (Kikorea) | Hugeuza kuwa Hanja |

Ukiwa na Kikorea, 한/영 na 한자 hufanya kazi iwe kibodi yako ina vitufe maalum au hutuma Right Alt na Right Ctrl kwa ajili yake, kama laptop nyingi zinavyofanya. Kwa hiyo Right Alt na Right Ctrl si vibadilishi vya kawaida hapo, na uandikaji wa sauti hugeuzwa kwa `Alt + Space` badala yake.

Kiashiria cha kibodi huonekana upande wa kulia wa upau wa juu mara tu unapokuwa na zaidi ya mpangilio mmoja wa kibodi au mbinu moja ya kuingiza. Kibofye kubadilisha lugha za kuingiza; Kijapani huonyesha あ kwa hiragana. Ikiwa pia una mipangilio mingi ya kibodi, bofya kulia kiashiria kuzunguka kati yake.

Kuchagua kati ya chaguo za herufi za Kijapani, badilisha hadi Kijapani, andika neno kama `nihongo`, kisha bonyeza `Space` mara mbili. Bonyeza `Enter` kukubali chaguo lako.

### Vizuri kujua

- Vitufe vya Hangul, Zhuyin, na Cangjie hubakia katika nafasi zao za kawaida hata unapoandika herufi za Kilatini kwa Dvorak, Colemak, au AZERTY. Ikiwa vyako havifanyi hivyo, kwa sababu uliongeza Hangul au Chewing kwenye toleo la zamani la Omarchy, viondoe kwenye uteuzi na uvichague tena chini ya _Setup > Keyboard > Input Methods_ ili kuhamisha vitufe vyake huko. Omarchy huacha injini ambayo tayari unaandika nayo iendelee kama ilivyo.
- `Ctrl + Space` hubakia kupatikana kwa Tmux na Herdr, na `Shift + CapsLock` hubakia kuwa kitufe cha compose.
- `Super + I` hufanya kazi pamoja na vitufe vyovyote vya kubadilisha vya Fcitx unavyovitumia tayari, na vitufe vyako maalum vya kubadilisha huhifadhiwa. Unaweza kubadilisha kitufe cha mkato chini ya _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy, na Array huja katika kifurushi kimoja na Cangjie na huonekana katika kiteuzi cha _Input Methods_.
- Mbinu za kuingiza na kitufe cha compose vyote huendeshwa kwenye huduma ya [Fcitx5](https://fcitx-im.org/) ambayo tayari inaendeshwa katika kila kipindi. Kwa mipangilio mbadala ya injini au vitufe, sakinisha zana yake ya mipangilio kwa `omarchy pkg add fcitx5-configtool` na uizindue kutoka kwenye terminal.

### Kutoka kwenye terminal

`omarchy setup keyboard` na `omarchy setup input` hufungua viteuzi vile vile kama menyu. Kuongeza lugha moja moja kwa moja, tumia `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, au `cangjie5`.
