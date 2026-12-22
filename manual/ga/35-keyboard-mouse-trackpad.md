# Méarchlár, Luch, Ceap Tadhaill

Roghnaítear leagan amach an mhéarchláir agus na teangacha ionchuir ón roghchlár Omarchy (`Super + Space`), faoi _Socruithe > Méarchlár_. Socraítear gach rud níos míne, amhail luas athdhéanamh na n-eochracha, íogaireacht an phointeora, scrolláil nádúrtha, agus gothaí an cheap tadhaill, faoi _Socruithe > Ionchur_, a osclaíonn do shocruithe ionchuir i d'eagarthóir. Tagann aon rud a shocraíonn tú ansin in ionad réamhshocruithe Omarchy.

## Leagan amach méarchláir

Roghnaigh na leagan amach a gclóscríobhann tú leo, amhail Béarla agus Fraincis, faoi _Socruithe > Méarchlár > Ionchuir Mhéarchláir_. Is iad na roghanna na cinn chéanna a thairg an suiteálaí. Má tá níos mó ná ceann amháin agat, brúigh `Super + I` chun dul tríd iad ceann ar cheann agus `Super + Shift + I` chun dul ar ais, nó bain úsáid as an táscaire méarchláir a thaispeántar ar thaobh na láimhe deise den bharra uachtarach.

## Méarchlár, luch agus ceap tadhaill a thiúnáil

Ligeann Hyprland duit d'ionchuir go léir a chumrú go mion. Is féidir leat athdhéanamh an mhéarchláir a dhéanamh thar a bheith tapa nó an ceap tadhaill a chur ag úsáid scrolláil nádúrtha. Seo sampla den mhéid atá le cur faoi _Socruithe > Ionchur_:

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

Oibríonn CapsLock mar ghnáth-Caps Lock, agus is é `Shift + CapsLock` an eochair chumadóireachta, an eochair a thosaíonn [emojianna gasta](10-hotkeys.md#quick-emojis) agus [comhlánuithe eile](10-hotkeys.md#quick-completions). Dá mb'fhearr leat an eochair chumadóireachta a bheith in áit eile, cuir rud eile in ionad `omarchy:shift_caps_compose` in `kb_options`. Mar shampla, bogann sé seo an eochair chumadóireachta go dtí Right Alt:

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

Seolann an tsraith uachtarach de mhéarchlár ríomhaire glúine na heochracha meán (toirt, gile agus mar sin de) de réir réamhshocraithe, agus tugann coinneáil `Fn` F1-F12 duit. Glasálann `Fn + Esc` é an bealach eile timpeall go dtí go mbrúnn tú arís é.

Cuimhníonn formhór na méarchlár an glas sin iad féin. Fágann ríomhairí glúine ASUS agus méarchláir ar stíl Apple faoi Linux é, a thosaíonn iad ar na heochracha meán ag gach tosú. Chun go dtosóidh siad ar F1-F12 ina ionad sin, rith `omarchy device keyboard toprow fnkeys` (agus `omarchy device keyboard toprow mediakeys` chun dul ar ais). Ar roinnt ríomhairí glúine, tagann sé i bhfeidhm tar éis atosaigh. Coinníonn Macanna Apple Silicon a socrú féin.

## Gothaí an cheap tadhaill

Svaidhp ar an gceap tadhaill chun bogadh timpeall an deisce:

| Gotha | Gníomh |
| --- | --- |
| Trí mhéar ar chlé / ar dheis | An spás oibre roimhe seo / an chéad spás oibre eile, lena n-áirítear cinn fholmha |
| Trí mhéar suas | Scoránaigh an consól AI |
| Trí mhéar síos | Oscail an roghchlár Omarchy |
| Ceithre mhéar ar chlé / ar dheis | Bog an fhuinneog ghníomhach chuig an spás oibre roimhe seo / an chéad spás oibre eile |
| Ceithre mhéar síos | Scoránaigh lánscáileán |

Chun ceann a athrú, díshocraigh é faoi _Socruithe > Ionchur_ sula gcuireann tú do [ghotha cheap tadhaill](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) féin leis, óir ní ghlacfaidh Hyprland le dhá ghotha ar na méara céanna agus sa treo céanna:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Chun gothaí Omarchy go léir a mhúchadh, socraigh `omarchy_default_gestures = false` gar do bharr `~/.config/hypr/hyprland.lua`, sula luchtóidh réamhshocruithe Omarchy.

Ar ríomhairí glúine Dell XPS a bhfuil ceap tadhaill háipteach acu, is féidir leat neart an chliceáil a shocrú go híseal, go meánach, nó go hard faoi _Truicear > Crua-earraí > Háipteacha an Cheap Tadhaill_.

## Clóscríobh i Sínis, i Seapáinis, agus i gCóiréis

Clóscríobhtar na teangacha seo trí mhodh ionchuir: clóscríobhann tú fuaimeanna nó stríoca ar ghnáthmhéarchlár, agus déanann an modh ionchuir carachtair astu. Socraíonn Omarchy ceann duit agus tugann sé na heochracha teo aistrithe céanna do gach teanga.

### É a shocrú

Ag an tsuiteáil, roghnaigh Seapáinis, Cóiréis, Sínis (Simplithe, Pinyin), Téaván (Zhuyin), nó Hong Cong (Cangjie) nuair a iarrann an suiteálaí ort do mhéarchlár a roghnú. Cumraíonn Omarchy an méarchlár agus an modh ionchuir meaitseála go huathoibríoch, lena n-áirítear le linn socrú chéad-tosaithe as líne.

| Rogha an tsuiteálaí | Modh ionchuir |
| --- | --- |
| Seapáinis | Mozc |
| Seapáinis (méarchlár US) | Mozc le leagan amach méarchláir US |
| Cóiréis | Hangul dhá thacar caighdeánach |
| Sínis (Simplithe, Pinyin) | Pinyin |
| Téaván (Zhuyin) | Chewing, ina shocrú caighdeánach Zhuyin |
| Hong Cong (Cangjie) | Cangjie, le foirmeacha carachtar Hong Cong |

Tar éis na suiteála, cuir modhanna ionchuir leis nó bain iad faoi _Socruithe > Méarchlár > Modhanna Ionchuir_. Cosúil le _Ionchuir Mhéarchláir_, osclaíonn an roghnóir taobh istigh de roghchlár Omarchy agus do roghanna reatha marcáilte. Cliceáil nó brúigh `Enter` chun rogha a scoránú, agus tagann gach athrú i bhfeidhm láithreach. Má dhíroghnaíonn tú modh ionchuir, baintear ón timthriall é gan é a dhíshuiteáil, agus fanann leagan amach an mhéarchláir ar fáil.

Ní athraíonn roghnú teanga ionchuir teanga an deisce. An bealach eile timpeall, má roghnaíonn tú Seapáinis, Cóiréis, nó Sínis faoi _Socruithe > Réigiún > Teanga_, cuirtear a modh ionchuir leis nuair nach bhfuil ceann agat fós.

### Aistriú agus tú ag clóscríobh

Tosaíonn clóscríobh i mód Laidineach.

| Eochair | An méid a dhéanann sí |
| --- | --- |
| `Super + I` | Téann sé chuig an gcéad mhodh ionchuir nó leagan amach méarchláir eile |
| `Super + Shift + I` | Téann sé ar ais, mar sin le trí cinn cumraithe is féidir leat bogadh idir dhá chomharsa |
| Tapáil `Shift` leis féin | Céimníonn sé amach as modh ionchuir amhail Pinyin isteach i litreacha Laidineacha, agus ar ais arís ar an gcéad tapáil eile, ar an mbealach a oibríonn Sogou, Microsoft Pinyin, agus macOS. Clóscríobhann `Shift` móide litir ceannlitir fós. |
| 全角/半角 (méarchláir Seapánacha) | Scoránaíonn sé ionchur Seapáinise |
| 変換 / 無変換 (méarchláir Seapánacha) | Cuireann sé ionchur Seapáinise ar siúl / as |
| 한/영 (Cóiréach) | Cuireann sé Hangul ar siúl agus as |
| 한자 (Cóiréach) | Tiontaíonn sé go Hanja |

Leis an gCóiréis, oibríonn 한/영 agus 한자 cibé acu an bhfuil eochracha tiomnaithe ag do mhéarchlár nó an seolann sé Right Alt agus Right Ctrl dóibh, mar a dhéanann go leor ríomhairí glúine. Mar sin ní modhnóirí simplí iad Right Alt agus Right Ctrl ansin, agus scoránaíonn deachtú le `Alt + Space` ina ionad sin.

Taispeántar an táscaire méarchláir ar thaobh na láimhe deise den bharra uachtarach a luaithe a bhíonn níos mó ná leagan amach méarchláir amháin nó modh ionchuir amháin agat. Cliceáil é chun teangacha ionchuir a aistriú; taispeánann an tSeapáinis あ do hiragana. Má tá leagan amach iolracha méarchláir agat freisin, deaschliceáil an táscaire chun dul tríd iad siúd.

Chun roghnú idir roghanna carachtar Seapánacha, aistrigh go Seapáinis, clóscríobh focal amhail `nihongo`, ansin brúigh `Space` faoi dhó. Brúigh `Enter` chun do rogha a ghlacadh.

### Maith a fhios

- Fanann eochracha Hangul, Zhuyin, agus Cangjie ina suíomhanna caighdeánacha fiú nuair a chlóscríobhann tú litreacha Laidineacha le Dvorak, Colemak, nó AZERTY. Mura bhfanann do chuid féin, toisc gur chuir tú Hangul nó Chewing leis ar leagan níos sine de Omarchy, díroghnaigh agus athroghnaigh é faoi _Socruithe > Méarchlár > Modhanna Ionchuir_ chun a chuid eochracha a bhogadh ansin. Fágann Omarchy inneall a chlóscríobhann tú leis cheana féin mar atá sé.
- Fanann `Ctrl + Space` ar fáil do Tmux agus Herdr, agus fanann `Shift + CapsLock` mar an eochair chumadóireachta.
- Oibríonn `Super + I` in éineacht le haon eochracha aistrithe Fcitx a úsáideann tú cheana féin, agus caomhnaítear do chuid eochracha aistrithe saincheaptha. Is féidir leat an eochair the a shárú faoi _Socruithe > Méarchlár > Ceangail Eochracha_.
- Tagann Quick, Boshiamy, agus Array sa phacáiste céanna le Cangjie agus taispeántar iad sa roghnóir _Modhanna Ionchuir_.
- Ritheann modhanna ionchuir agus an eochair chumadóireachta araon ar an tseirbhís [Fcitx5](https://fcitx-im.org/) atá ar siúl cheana féin i ngach seisiún. Le haghaidh leagan amach nó eochracha innill malartacha, suiteáil a huirlis socruithe le `omarchy pkg add fcitx5-configtool` agus lainseáil ó theirminéal í.

### Ón teirminéal

Osclaíonn `omarchy setup keyboard` agus `omarchy setup input` na roghnóirí céanna leis an roghchlár. Chun teanga amháin a chur leis go díreach, bain úsáid as `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, nó `cangjie5`.
