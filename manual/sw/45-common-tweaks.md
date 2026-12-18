# Marekebisho ya Kawaida

Haya ni mabadiliko madogo ambayo watu hufanya mara nyingi zaidi kwenye mwonekano wa Omarchy. Kwa mahali faili za usanidi zinapoishi na jinsi zinavyofanya kazi, tazama [faili za usanidi](44-dotfiles.md).

Mara kwa mara sasisho la mfumo hulazimika kurejesha usanidi katika hali yake ya awali. Hili likitokea, mabadiliko yako hayapotei, bali huwekwa kwenye faili ya `.bak.<timestamp>` kando ya faili asili.

Ukiharibu kitu, unaweza kurejesha usanidi mmoja mmoja kupitia _Update > Config_ katika menyu ya Omarchy (`Super + Space`). Ukiharibu kila kitu _kweli kabisa_, tazama [kurejesha kwenye chaguo-msingi](44-dotfiles.md#resetting-to-the-defaults).

### Fichua aikoni zote za trei wakati wote

Kwa chaguo-msingi, aikoni za trei, kama Dropbox, 1Password, au Steam, zimefichwa nyuma ya mshale wa kupanua trei kwenye upau wa juu, ambao huzifichua unapouelewesha juu yake. Kama ungependa ziwe wazi wakati wote, bofya kulia mshale wa kupanua ili kufungua kidhibiti cha aikoni za trei, kisha bandika aikoni unazotaka ziendelee kuonekana. Unaweza pia kuficha zile usizotaka kuziona kamwe.

### Kona za dirisha zilizoviringishwa

Muundo chaguo-msingi wa Omarchy ni wa kona za mraba, lakini kama unapenda kuupunguza ukali huo kidogo, chagua _Appearance > Windows > Window Corners > Rounded Corners_ katika menyu ya Omarchy, au endesha `omarchy hyprland corners rounded`. _Theme Corners_ hurudi kwenye chochote ambacho mandhari hutumia.

Ili kuchagua kipenyo chako mwenyewe, baki kwenye _Theme Corners_ (`omarchy hyprland corners theme`), kwa kuwa Rounded na Sharp hupakia baada ya usanidi wako na kuubatilisha. Kisha ondoa alama ya maoni kwenye rounding katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Ondoa nafasi kati ya madirisha

Kwenye skrini za laptop, baadhi ya watu hupendelea kutopoteza pikseli yoyote kwenye nafasi kati ya madirisha (au hata upau wa juu, ambao unaweza kuuwasha na kuuzima kwa `Super + Shift + Space`). Zima nafasi zote na mipaka yote kwa _Appearance > Windows > Window Gaps Off_ katika menyu ya Omarchy, au `Super + Shift + Backspace`. Zinabaki zimzimwa hadi uziwashe tena.

### Kurahisisha kuona vitu

Omarchy ina mipangilio michache kwa wakati skrini ni ngumu kusoma au ina shughuli nyingi mno:

- **Kuza skrini nzima.** `Super + Ctrl + Z` hukuza mahali kielekezi kilipo, na mwonekano hufuata kielekezi unapokisogeza. Bonyeza tena kwa ukuzaji zaidi, na `Super + Ctrl + Alt + Z` ili kurudi nyuma kabisa.
- **Maandishi makubwa zaidi kila mahali.** Paneli ya onyesho kwenye upau wa juu ina mpangilio wa ukubwa wa maandishi unaokuza maandishi katika menyu na paneli za Omarchy yenyewe, katika programu, na katika terminal, bila kufanya kila kitu kingine kuwa kikubwa zaidi. `omarchy display text size 16` hufanya hivyo kutoka kwenye terminal, na `omarchy display text size reset` hurudisha hali ya awali.
- **Kila kitu kikubwa zaidi.** `Super + /` huongeza ukuzaji wa onyesho hatua kwa hatua na `Super + Alt + /` huupunguza hatua kwa hatua. Tazama [skrini](34-monitors.md).
- **Hakuna mwendo.** _Appearance > Animations Off_ katika menyu ya Omarchy huzima uhuishaji, ukungu, na vivuli.
- **Madirisha yasiyopenyeza mwanga.** _Appearance > Windows > Window Opacity > Opaque Windows_ huzuia chochote kuonekana kupitia nyuma ya kile unachosoma.
- **Kuitamka badala ya kuchapa.** Shikilia `Right Alt` na uzungumze. Tazama [uitamkaji](15-text-extraction-dictation.md).

Omarchy haiji na kisoma skrini, kibodi ya kwenye skrini, wala vitufe vinavyonata.
