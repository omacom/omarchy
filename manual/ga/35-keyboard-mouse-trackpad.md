# Méarchlár, Luch, Ceap Tadhaill

Roghnaítear leagan amach méarchláir agus teangacha ionchuir ó roghchlár Omarchy (`Super + Space`), faoi _Socrú > Méarchlár_. Socraítear gach rud níos míne, amhail luas athdhéanamh na n-eochracha, íogaireacht an phointeora, scrolláil nádúrtha, agus gothaí an cheap tadhaill, faoi _Socrú > Crua-earraí > Ionchur_, a osclaíonn do shocruithe ionchuir i d'eagarthóir. Tagann aon rud a shocraíonn tú ansin in ionad réamhshocruithe Omarchy.

## Leagan amach méarchláir

Roghnaigh na leaganacha amach a gclóscríobhann tú leo, mar shampla Béarla agus Fraincis, faoi _Socrú > Méarchlár > Leaganacha Amach_. Is iad na roghanna na cinn chéanna a thairg an suiteálaí. Le níos mó ná ceann amháin, brúigh `Super + I` chun dul tríd iad ceann ar cheann agus `Super + Shift + I` chun dul ar ais, nó bain úsáid as an táscaire méarchláir a thaispeántar ar thaobh na láimhe deise den bharra uachtarach.

## Méarchlár, luch, agus ceap tadhaill a thiúnadh

Ligeann Hyprland duit d'ionchuir go léir a chumrú go mion. Is féidir leat athdhéanamh an mhéarchláir a dhéanamh thar a bheith gasta nó a chur faoi deara don cheap tadhaill scrolláil nádúrtha a úsáid. Seo sampla de na rudaí atá le cur faoi _Socrú > Crua-earraí > Ionchur_:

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

### An eochair cumadóireachta

Oibríonn CapsLock mar ghnáth-eochair Caps Lock, agus is é `Shift + CapsLock` an eochair cumadóireachta, an eochair a thosaíonn [mearemojis](10-hotkeys.md#quick-emojis) agus [críochnuithe meara eile](10-hotkeys.md#quick-completions). Más fearr leat an eochair cumadóireachta a bheith in áit eile, cuir rud eile in ionad `omarchy:shift_caps_compose` in `kb_options`. Mar shampla, bogann sé seo an eochair cumadóireachta go dtí Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt a úsáid mar Super

Ar roinnt méarchlár, ní áisiúil an eochair Windows nó Cmd a úsáid mar Super. Is féidir leat í a mhalartú le Alt tríd an athrú seo:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Eochracha feidhme

Seolann an tsraith uachtarach de mhéarchlár ríomhaire glúine na heochracha meán (toirt, gile, agus mar sin de) de réir réamhshocraithe, agus tugann `Fn` a choinneáil síos F1-F12 duit. Glasálann `Fn + Esc` é sa treo eile go dtí go mbrúnn tú arís é.

Is cuimhin le formhór na méarchlár an glas sin iad féin. Fágann ríomhairí glúine ASUS agus méarchláir ar stíl Apple faoi Linux é, a thosaíonn iad ar na heochracha meán ag gach tosú. Chun go dtosóidh siad ar F1-F12 ina ionad sin, rith `omarchy device keyboard toprow fnkeys` (agus `omarchy device keyboard toprow mediakeys` chun dul ar ais). Ar roinnt ríomhairí glúine ní thiocfaidh sé i bhfeidhm go dtí tar éis atosaigh. Coinníonn ríomhairí Apple Silicon Mac a socrú féin.

## Gothaí an cheap tadhaill

Svaidhpeáil ar an gceap tadhaill chun bogadh timpeall na deisce:

| Gotha | Gníomh |
| --- | --- |
| Trí mhéar ar chlé / ar dheis | An spás oibre roimhe seo / an chéad spás oibre eile, cinn fholmha san áireamh |
| Trí mhéar suas | Consól AI a scoránú |
| Trí mhéar síos | Roghchlár Omarchy a oscailt |
| Ceithre mhéar ar chlé / ar dheis | An fhuinneog ghníomhach a bhogadh go dtí an spás oibre roimhe seo / an chéad spás oibre eile |
| Ceithre mhéar síos | Lánscáileán a scoránú |

Chun ceann a athrú, díshocraigh é faoi _Socrú > Crua-earraí > Ionchur_ sula gcuireann tú do [ghotha ceap tadhaill](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) féin leis, óir ní ghlacfaidh Hyprland le dhá ghotha ar na méara agus sa treo céanna:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Chun gothaí Omarchy go léir a mhúchadh, socraigh `omarchy_default_gestures = false` gar do bharr `~/.config/hypr/hyprland.lua`, sula luchtófar réamhshocruithe Omarchy.

Ar ríomhairí glúine Dell XPS a bhfuil ceap tadhaill haptach acu, is féidir leat neart an chliceáil a shocrú go híseal, go meánach, nó go hard freisin faoi _Trigger > Crua-earraí > Hapatacha an Cheap Tadhaill_.

## Ag clóscríobh i Sínis, i Seapáinis, agus i gCóiréis

Clóscríobhtar na teangacha seo trí mhodh ionchuir: clóscríobhann tú fuaimeanna nó stríoca ar ghnáth-mhéarchlár, agus déanann an modh ionchuir carachtair astu. Socraíonn Omarchy ceann duit agus tugann sé na heochracha teo malartaithe céanna do gach teanga.

### É a shocrú

Ag an tsuiteáil, roghnaigh Seapáinis, Cóiréis, Sínis (Simplithe, Pinyin), An Téaváin (Zhuyin), nó Hong Cong (Cangjie) nuair a iarrann an suiteálaí ort do mhéarchlár a roghnú. Cumraíonn Omarchy an méarchlár agus an modh ionchuir comhfhreagrach go huathoibríoch, le linn socrú chéad-tosaithe as líne san áireamh.

| Rogha an tsuiteálaí | Modh ionchuir |
| --- | --- |
| Seapáinis | Mozc |
| Seapáinis (méarchlár SAM) | Mozc le leagan amach méarchláir SAM |
| Cóiréis | Hangul caighdeánach dhá thacar |
| Sínis (Simplithe, Pinyin) | Pinyin |
| An Téaváin (Zhuyin) | Chewing, ina shocrú caighdeánach Zhuyin |
| Hong Cong (Cangjie) | Cangjie, le foirmeacha carachtar Hong Cong |

Tar éis na suiteála, cuir modhanna ionchuir leis nó bain iad faoi _Socrú > Méarchlár > Modhanna Ionchuir_. Cosúil le _Leaganacha Amach_, osclaíonn an roghnóir taobh istigh de roghchlár Omarchy agus do roghanna reatha marcáilte. Cliceáil nó brúigh `Enter` chun rogha a scoránú, agus tagann gach athrú i bhfeidhm láithreach. Má dhíroghnaíonn tú modh ionchuir baintear den timthriall é gan é a dhíshuiteáil, agus fanann leagan amach an mhéarchláir ar fáil.

Ní athraíonn roghnú teanga ionchuir teanga na deisce. Sa treo eile, má roghnaíonn tú Seapáinis, Cóiréis, nó Sínis faoi _Socrú > Réigiún > Teanga_ cuirtear a modh ionchuir leis nuair nach bhfuil ceann ar bith agat go fóill.

### Ag malartú agus tú ag clóscríobh

Tosaíonn clóscríobh i mód Laidineach.

| Eochair | Cad a dhéanann sí |
| --- | --- |
| `Super + I` | Téann ar aghaidh go dtí an chéad mhodh ionchuir nó leagan amach méarchláir eile |
| `Super + Shift + I` | Téann ar ais, ionas gur féidir leat bogadh idir dhá chomharsa le trí cinn cumraithe |
| Tapáil `Shift` ina haonar | Céimníonn amach as modh ionchuir ar nós Pinyin isteach i litreacha Laidineacha, agus ar ais arís ar an gcéad tapáil eile, mar a oibríonn Sogou, Microsoft Pinyin, agus macOS. Clóscríobhann `Shift` móide litir ceannlitir fós. |
| 全角/半角 (méarchláir Seapánacha) | Ionchur Seapáinise a scoránú |
| 変換 / 無変換 (méarchláir Seapánacha) | Ionchur Seapáinise a chasadh air / as |
| 한/영 (Cóiréach) | Hangul a chasadh air agus as |
| 한자 (Cóiréach) | Tiontú go Hanja |

Le Cóiréis, oibríonn 한/영 agus 한자 is cuma an bhfuil eochracha tiomnaithe ag do mhéarchlár nó an seolann sé Right Alt agus Right Ctrl ina n-ionad, mar a dhéanann go leor ríomhairí glúine. Mar sin ní gnáthmhodhnóirí iad Right Alt agus Right Ctrl ansin, agus scoránaíonn deachtú le `Alt + Space` ina ionad sin.

Taispeántar an táscaire méarchláir ar thaobh na láimhe deise den bharra uachtarach a luaithe a bhíonn níos mó ná leagan amach méarchláir amháin nó modh ionchuir amháin agat. Cliceáil é chun teangacha ionchuir a mhalartú; taispeánann Seapáinis あ do hiragana. Má tá leaganacha amach méarchláir iolracha agat freisin, deaschliceáil an táscaire chun dul tríothu.

Chun roghnú idir roghanna carachtar Seapánacha, malartaigh go Seapáinis, clóscríobh focal ar nós `nihongo`, ansin brúigh `Space` faoi dhó. Brúigh `Enter` chun do rogha a ghlacadh.

### Maith a fhios

- Fanann eochracha Hangul, Zhuyin, agus Cangjie ina suíomhanna caighdeánacha fiú nuair a chlóscríobhann tú litreacha Laidineacha le Dvorak, Colemak, nó AZERTY. Mura bhfanann do chuidse, toisc gur chuir tú Hangul nó Chewing leis ar leagan níos sine de Omarchy, díroghnaigh agus athroghnaigh é faoi _Socrú > Méarchlár > Modhanna Ionchuir_ chun a eochracha a bhogadh ansin. Fágann Omarchy inneall a gclóscríobhann tú leis cheana féin mar atá sé.
- Fanann `Ctrl + Space` ar fáil do Tmux agus Herdr, agus fanann `Shift + CapsLock` mar an eochair cumadóireachta.
- Oibríonn `Super + I` in éineacht le haon eochracha malartaithe Fcitx a úsáideann tú cheana féin, agus caomhnaítear d'eochracha malartaithe saincheaptha. Is féidir leat an eochair theo a shárú faoi _Socrú > Méarchlár > Ceangail Eochracha_.
- Tagann Quick, Boshiamy, agus Array sa phacáiste céanna le Cangjie agus taispeántar iad sa roghnóir _Modhanna Ionchuir_.
- Ritheann modhanna ionchuir agus an eochair cumadóireachta araon ar an tseirbhís [Fcitx5](https://fcitx-im.org/) atá ar siúl cheana féin i ngach seisiún. Le haghaidh leaganacha amach nó eochracha innill malartacha, suiteáil a uirlis socruithe le `omarchy pkg add fcitx5-configtool` agus lainseáil ó theirminéal í.

### Ón teirminéal

Osclaíonn `omarchy setup keyboard` agus `omarchy setup input` na roghnóirí céanna leis an roghchlár. Chun teanga amháin a chur leis go díreach, bain úsáid as `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, nó `cangjie5`.
