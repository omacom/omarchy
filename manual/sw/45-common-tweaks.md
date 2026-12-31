# Marekebisho ya Kawaida

Haya ni mabadiliko madogo ambayo watu hufanya mara nyingi zaidi kwenye mwonekano wa Omarchy. Kwa mahali faili za usanidi zinapoishi na jinsi zinavyofanya kazi, angalia [faili za usanidi](44-dotfiles.md).

Mara kwa mara sasisho la mfumo hulazimika kurejesha usanidi katika hali yake ya asili. Hili likitokea, mabadiliko yako hayapotei, bali huwekwa kwenye faili ya `.bak.<timestamp>` kando ya faili asili.

Ukiharibu kitu, unaweza kurejesha usanidi mmoja mmoja kupitia _Sasisha > Usanidi_ kwenye menyu ya Omarchy (`Super + Space`). Kama _kweli_ umeharibu kila kitu, angalia [kurejesha kwenye chaguo-msingi](44-dotfiles.md#resetting-to-the-defaults).

### Onyesha aikoni zote za trei wakati wote

Kwa chaguo-msingi, aikoni za trei, kama Dropbox, 1Password, au Steam, zimefichwa nyuma ya mshale wa kupanua trei kwenye upau wa juu, ambao huzionyesha unapouelemea. Kama ungependa zionekane wakati wote, bofya kulia mshale wa kupanua ili kufungua kidhibiti cha aikoni za trei, kisha bandika aikoni unazotaka ziendelee kuonekana. Unaweza pia kuficha zile usizotaka kuziona kamwe.

### Pembe za dirisha zilizoviringishwa

Muundo chaguo-msingi wa Omarchy ni wa pembe za mraba, lakini kama unapenda kuupunguza ukali kidogo, chagua _Mwonekano > Madirisha > Pembe > Zilizoviringishwa_ kwenye menyu ya Omarchy, au endesha `omarchy hyprland corners rounded`. _Mandhari_ hurudi kwenye chochote ambacho mandhari hutumia.

Ili kuchagua kipenyo chako mwenyewe, baki kwenye _Mandhari_ (`omarchy hyprland corners theme`), kwa kuwa Zilizoviringishwa na Kali hupakia baada ya usanidi wako na kuubatilisha. Kisha ondoa alama ya maoni kwenye rounding kwenye `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Ondoa mapengo ya madirisha

Kwenye skrini za kompyuta mpakato, baadhi ya watu hupendelea kutopoteza pikseli yoyote kwenye mapengo ya madirisha (au hata upau wa juu, ambao unaweza kuuzima kwa `Super + Shift + Space`). Zima mapengo na mipaka yote kwa _Mwonekano > Madirisha > Zima Mapengo_ kwenye menyu ya Omarchy, au `Super + Shift + Backspace`. Zinabaki zimwe hadi utakapozirudisha.

### Kufanya vitu vionekane kwa urahisi zaidi

Omarchy ina mipangilio michache kwa nyakati ambapo skrini ni ngumu kusoma au ina mambo mengi kupita kiasi:

- **Kuza skrini nzima.** `Super + Ctrl + Z` hukuza mahali kiashiria kilipo, na mwonekano hufuata kiashiria unapokisogeza. Kibonyeze tena kwa ukuzaji zaidi, na `Super + Ctrl + Alt + Z` ili kurudi nyuma kabisa.
- **Maandishi makubwa zaidi kila mahali.** Paneli ya onyesho kwenye upau wa juu ina mpangilio wa ukubwa wa maandishi unaokuza maandishi kwenye menyu na paneli za Omarchy yenyewe, kwenye programu, na kwenye terminali, bila kufanya kila kitu kingine kuwa kikubwa zaidi. `omarchy display text size 16` hufanya hivyo kutoka kwenye terminali, na `omarchy display text size reset` hurudisha hali ya awali.
- **Kila kitu kikubwa zaidi.** `Super + /` huongeza ukuzaji wa onyesho hatua moja na `Super + Alt + /` huupunguza hatua moja. Angalia [monita](34-monitors.md).
- **Hakuna mwendo.** _Mwonekano > Zima Uhuishaji_ kwenye menyu ya Omarchy huzima uhuishaji, ukungu, na vivuli.
- **Madirisha imara.** _Mwonekano > Madirisha > Uwazi > Imara_ huzuia chochote kuonekana kupitia nyuma ya kile unachosoma.
- **Kuandika kwa kutamka badala ya kupiga chapa.** Shikilia `Right Alt` na ongea. Angalia [kuandika kwa kutamka](15-text-extraction-dictation.md).

Omarchy haiji na kisoma skrini, kibodi ya kwenye skrini, wala vitufe vinavyonata.
