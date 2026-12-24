# Méarchlár, Luch, Trackpad

Roghnaítear leagan amach méarchláir agus teangacha ionchuir ó roghchlár Omarchy (`Super + Space`), faoi _Setup > Keyboard_. Socraítear gach rud níos míne, amhail luas athrá eochracha, íogaireacht an phointeora, scrolláil nádúrtha, agus gothaí trackpad, faoi _Setup > Input_, a osclaíonn do shocruithe ionchuir i d'eagarthóir. Tagann aon rud a shocraíonn tú ann in ionad réamhshocruithe Omarchy.

## Leagan amach méarchláir

Roghnaigh na leagan amach a gclóscríobhann tú leo, amhail Béarla agus Fraincis, faoi _Setup > Keyboard > Layouts_. Is iad na roghanna na cinn chéanna a thairg an suiteálaí. Le níos mó ná ceann amháin, brúigh `Super + I` chun dul tríothu ceann ar cheann agus `Super + Shift + I` chun dul ar ais, nó bain úsáid as an táscaire méarchláir a thaispeántar ar thaobh na láimhe deise den bharra uachtarach.

## Méarchlár, luch agus trackpad a thiúnadh

Ligeann Hyprland duit d'ionchuir go léir a chumrú go mion. Is féidir leat athrá an mhéarchláir a dhéanamh thar a bheith gasta nó a chur ar an trackpad scrolláil nádúrtha a úsáid. Seo sampla de na rudaí a chuirfeá faoi _Setup > Input_:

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

Is féidir leat [na roghanna ionchuir go léir a fheiceáil](https://wiki.hypr.land/Configuring/Basics/Variables/#input) ar wiki Hyprland.

### An eochair chumadóireachta

Oibríonn CapsLock mar Caps Lock gnáth, agus is é `Shift + CapsLock` an eochair chumadóireachta, an eochair a thosaíonn [emoji gasta](10-hotkeys.md#quick-emojis) agus [críochnuithe eile](10-hotkeys.md#quick-completions). Más fearr leat an eochair chumadóireachta a bheith in áit eile, cuir rud eile in ionad `omarchy:shift_caps_compose` in `kb_options`. Mar shampla, bogann sé seo an eochair chumadóireachta go dtí Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt a úsáid mar Super

Ar roinnt méarchlár, níl sé áisiúil an eochair Windows nó Cmd a úsáid mar Super. Is féidir leat é a mhalartú le Alt leis an athrú seo:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Eochracha feidhme

Seolann an tsraith uachtarach de mhéarchlár ríomhaire glúine na heochracha meán (toirt, gile agus mar sin de) de réir réamhshocraithe, agus tugann `Fn` a choinneáil síos F1-F12 duit. Glasálann `Fn + Esc` é sa treo eile go dtí go mbrúnn tú arís é.

Cuimhníonn formhór na méarchlár an glas sin iad féin. Fágann ríomhairí glúine ASUS agus méarchláir de stíl Apple faoi Linux é, a thosaíonn ar na heochracha meán iad ag gach tosú. Chun go dtosóidh siad ar F1-F12 ina ionad sin, rith `omarchy device keyboard toprow fnkeys` (agus `omarchy device keyboard toprow mediakeys` chun dul ar ais). Ar roinnt ríomhairí glúine, ní thagann sé i bhfeidhm go dtí tar éis atosaigh. Coinníonn Macanna Apple Silicon a socrú féin.

## Gothaí trackpad

Svaidheáil ar an trackpad chun bogadh timpeall na deisce:

| Gotha | Gníomh |
| --- | --- |
| Trí mhéar ar chlé / ar dheis | An spás oibre roimhe / an chéad spás oibre eile, cinn fholmha san áireamh |
| Trí mhéar suas | An consól AI a scoráil |
| Trí mhéar síos | Roghchlár Omarchy a oscailt |
| Ceithre mhéar ar chlé / ar dheis | An fhuinneog ghníomhach a bhogadh go dtí an spás oibre roimhe / an chéad spás oibre eile |
| Ceithre mhéar síos | Lánscáileán a scoráil |

Chun ceann a athrú, díshocraigh faoi _Setup > Input_ é sula gcuireann tú do [ghotha tadhaill](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) féin leis, mar ní ghlacfaidh Hyprland le dhá ghotha ar na méara agus an treo céanna:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Chun gothaí Omarchy go léir a mhúchadh, socraigh `omarchy_default_gestures = false` gar do bharr `~/.config/hypr/hyprland.lua`, sula lódálann réamhshocruithe Omarchy.

Ar ríomhairí glúine Dell XPS a bhfuil ceap tadhaill haptach acu, is féidir leat neart an chlic a shocrú go híseal, meánach, nó ard faoi _Trigger > Hardware > Touchpad Haptics_ freisin.

## Clóscríobh i Sínis, i Seapáinis agus i Cóiréis

Clóscríobhtar na teangacha seo trí mhodh ionchuir: clóscríobhann tú fuaimeanna nó stríoca ar ghnáth-mhéarchlár, agus déanann an modh ionchuir carachtair díobh. Socraíonn Omarchy ceann duit agus tugann sé na hotkeys malartaithe céanna do gach teanga.

### É a shocrú

Ag an tsuiteáil, roghnaigh Seapáinis, Cóiréis, Sínis (Simplithe, Pinyin), Taiwan (Zhuyin), nó Hong Kong (Cangjie) nuair a iarrann an suiteálaí do mhéarchlár ort. Cumraíonn Omarchy an méarchlár agus an modh ionchuir comhfhreagrach go huathoibríoch, le linn socrú an chéad tosaithe as líne san áireamh.

| Rogha an tsuiteálaí | Modh ionchuir |
| --- | --- |
| Seapáinis | Mozc |
| Seapáinis (méarchlár US) | Mozc le leagan amach méarchláir US |
| Cóiréis | Hangul caighdeánach dhá thacar |
| Sínis (Simplithe, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, ina leagan caighdeánach Zhuyin |
| Hong Kong (Cangjie) | Cangjie, le foirmeacha carachtar Hong Kong |

Tar éis na suiteála, cuir modhanna ionchuir leis nó bain iad faoi _Setup > Keyboard > Input Methods_. Cosúil le _Layouts_, osclaíonn an roghnóir taobh istigh de roghchlár Omarchy agus do roghanna reatha marcáilte. Cliceáil nó brúigh `Enter` chun rogha a scoráil, agus tagann gach athrú i bhfeidhm láithreach. Má dhíroghnaíonn tú modh ionchuir, baintear as an timthriall é gan é a dhíshuiteáil, agus fanann leagan amach an mhéarchláir ar fáil.

Ní athraíonn roghnú teanga ionchuir teanga na deisce. Sa treo eile, má roghnaíonn tú Seapáinis, Cóiréis, nó Sínis faoi _Setup > Region > Language_, cuirtear a modh ionchuir leis nuair nach bhfuil ceann agat fós.

### Malartú agus tú ag clóscríobh

Tosaíonn an clóscríobh i mód Laidineach.

| Eochair | A ndéanann sé |
| --- | --- |
| `Super + I` | Téann sé ar aghaidh go dtí an chéad mhodh ionchuir nó leagan amach méarchláir eile |
| `Super + Shift + I` | Téann sé ar ais, mar sin le trí cinn cumraithe is féidir leat bogadh idir dhá chomharsa |
| Buail `Shift` leis féin | Céimníonn sé amach as modh ionchuir amhail Pinyin isteach i litreacha Laidineacha, agus ar ais arís ar an gcéad bhuille eile, mar a oibríonn Sogou, Microsoft Pinyin, agus macOS. Clóscríobhann `Shift` móide litir ceannlitir fós. |
| 全角/半角 (méarchláir Sheapánacha) | Scorálann sé ionchur Seapáinise |
| 変換 / 無変換 (méarchláir Sheapánacha) | Casann sé ionchur Seapáinise air / as |
| 한/영 (Cóiréach) | Casann sé Hangul air agus as |
| 한자 (Cóiréach) | Tiontaíonn sé go Hanja |

Le Cóiréis, oibríonn 한/영 agus 한자 is cuma an bhfuil eochracha tiomnaithe ag do mhéarchlár nó an seolann sé Right Alt agus Right Ctrl dóibh, mar a dhéanann go leor ríomhairí glúine. Mar sin, ní gnáth-mhodhnóirí iad Right Alt agus Right Ctrl ansin, agus scorálann deachtú le `Alt + Space` ina ionad.

Taispeántar an táscaire méarchláir ar thaobh na láimhe deise den bharra uachtarach a luaithe a bhíonn níos mó ná leagan amach méarchláir amháin nó modh ionchuir amháin agat. Cliceáil é chun teangacha ionchuir a mhalartú; taispeánann Seapáinis あ do hiragana. Má tá leagan amach iolracha méarchláir agat freisin, deaschliceáil an táscaire chun dul tríothu siúd ceann ar cheann.

Chun roghnú idir roghanna carachtar Seapánacha, malartaigh go Seapáinis, clóscríobh focal amhail `nihongo`, ansin brúigh `Space` faoi dhó. Brúigh `Enter` chun glacadh le do rogha.

### Maith a fhios

- Fanann eochracha Hangul, Zhuyin, agus Cangjie ina suíomhanna caighdeánacha fiú nuair a chlóscríobhann tú litreacha Laidineacha le Dvorak, Colemak, nó AZERTY. Mura bhfanann do chuidsa, mar gur chuir tú Hangul nó Chewing leis ar leagan níos sine de Omarchy, díroghnaigh agus atroghnaigh faoi _Setup > Keyboard > Input Methods_ é chun a eochracha a bhogadh ann. Fágann Omarchy inneall a gclóscríobhann tú leis cheana ina aonar.
- Fanann `Ctrl + Space` ar fáil do Tmux agus Herdr, agus fanann `Shift + CapsLock` mar an eochair chumadóireachta.
- Oibríonn `Super + I` taobh le haon eochracha malartaithe Fcitx a úsáideann tú cheana, agus caomhnaítear d'eochracha malartaithe saincheaptha. Is féidir leat an hotkey a shárú faoi _Setup > Keyboard > Keybindings_.
- Tagann Quick, Boshiamy, agus Array sa phacáiste céanna le Cangjie agus taispeántar iad sa roghnóir _Input Methods_.
- Ritheann modhanna ionchuir agus an eochair chumadóireachta araon ar an tseirbhís [Fcitx5](https://fcitx-im.org/) atá ar siúl cheana i ngach seisiún. Le haghaidh leagan amach nó eochracha innill eile, suiteáil a uirlis socruithe le `omarchy pkg add fcitx5-configtool` agus lainseáil ó theirminéal í.

### Ón teirminéal

Osclaíonn `omarchy setup keyboard` agus `omarchy setup input` na roghnóirí céanna leis an roghchlár. Chun teanga amháin a chur leis go díreach, bain úsáid as `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, nó `cangjie5`.
