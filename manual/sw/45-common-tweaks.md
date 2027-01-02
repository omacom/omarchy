# Marekebisho ya Kawaida

Haya ni mabadiliko madogo ambayo watu hufanya mara nyingi zaidi kwenye Omarchy. Kwa mahali faili za usanidi zilipo na jinsi zinavyofanya kazi, angalia [faili za usanidi](44-dotfiles.md).

Mara nyingine sasisho la mfumo hulazimika kurejesha usanidi katika hali yake ya awali. Hili likitokea, mabadiliko yako hayapotei, bali huwekwa kwenye faili ya `.bak.<timestamp>` karibu na ile ya awali.

Ukiboronga kitu, unaweza kurejesha usanidi mmoja mmoja kupitia _Sasisho > Usanidi_ kwenye menyu ya Omarchy (`Super + Space`). Ukiboronga kila kitu _kweli kweli_, angalia [kurejesha chaguomsingi](44-dotfiles.md#resetting-to-the-defaults).

### Onyesha aikoni zote za trei wakati wote

Kwa chaguomsingi, aikoni za trei, kama Dropbox, 1Password, au Steam, zimefichwa nyuma ya mshale wa kupanua trei kwenye upau wa juu, ambao huzionyesha unapouelekezea. Kama unataka zionekane wakati wote, bofya kulia mshale wa kupanua ili kufungua kidhibiti cha aikoni za trei, kisha bandika aikoni unazotaka ziendelee kuonekana. Unaweza pia kuficha zile usizotaka kuziona kamwe.

### Kona za dirisha zilizoviringishwa

Muundo chaguomsingi wa Omarchy una kona za mraba, lakini kama unapenda kuupunguza ukali kidogo, chagua _Mwonekano > Madirisha > Kona > Zilizoviringishwa_ kwenye menyu ya Omarchy, au endesha `omarchy hyprland corners rounded`. _Mandhari_ hurudi kwenye chochote mandhari inachotumia.

Ili kuchagua kipenyo chako mwenyewe, baki kwenye _Mandhari_ (`omarchy hyprland corners theme`), kwa kuwa Zilizoviringishwa na Kali hupakiwa baada ya usanidi wako na kuubatilisha. Kisha ondoa alama ya maoni kwenye uviringishaji katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Ondoa nafasi kati ya madirisha

Kwenye skrini za kompyuta mpakato, baadhi ya watu hupendelea kutopoteza pikseli yoyote kwenye nafasi kati ya madirisha (au hata upau wa juu, ambao unaweza kuuzima na kuuwasha kwa `Super + Shift + Space`). Zima nafasi zote na mipaka kwa _Mwonekano > Madirisha > Zima Nafasi_ kwenye menyu ya Omarchy, au `Super + Shift + Backspace`. Zinabaki zimezimwa hadi uziwashe tena.

### Kurahisisha kuona vitu

Omarchy ina mipangilio michache kwa nyakati ambapo skrini ni ngumu kusoma au ina shughuli nyingi mno:

- **Kuza skrini nzima.** `Super + Ctrl + Z` hukuza pale kielekezi kilipo, na mwonekano hufuata kielekezi unapokisogeza. Bonyeza tena kwa ukuzaji zaidi, na `Super + Ctrl + Alt + Z` ili kurudi nyuma kabisa.
- **Maandishi makubwa zaidi kila mahali.** Paneli ya onyesho kwenye upau wa juu ina mpangilio wa ukubwa wa maandishi unaokuza maandishi kwenye menyu na paneli za Omarchy yenyewe, kwenye programu, na kwenye terminali, bila kufanya kila kitu kingine kuwa kikubwa zaidi. `omarchy display text size 16` hufanya hivyo kutoka kwenye terminali, na `omarchy display text size reset` hurudisha ilivyokuwa.
- **Kila kitu kikubwa zaidi.** `Super + /` huongeza ukuzaji wa onyesho hatua kwa hatua na `Super + Alt + /` huupunguza hatua kwa hatua. Angalia [monita](34-monitors.md).
- **Hakuna mwendo.** _Mwonekano > Zima Uhuishaji_ kwenye menyu ya Omarchy huzima uhuishaji, ukungu na vivuli.
- **Madirisha yasiyopitisha mwanga.** _Mwonekano > Madirisha > Uwazi > Yasiyopitisha Mwanga_ huzuia chochote kuonekana kupitia nyuma ya unachosoma.
- **Kutamka badala ya kuandika.** Shikilia `Right Alt` na ongea. Angalia [kutamka](15-text-extraction-dictation.md).

Omarchy haiji na kisoma skrini, kibodi ya kwenye skrini, wala vitufe vya kubandika.

### Lugha na eneo

Omarchy inazungumza lugha 50, seti ile ile kama ya omarchy.org, na Kiingereza ndicho chaguomsingi. Ili kubadilisha, fungua menyu ya Omarchy na uende _Mipangilio > Eneo > Lugha_, au endesha `omarchy language <code>` kwenye terminali (`omarchy language list` huonyesha misimbo). Menyu, eneo-kazi, na arifa za Omarchy yenyewe hubadilisha lugha mara moja, na kila programu unayofungua baadaye hufuata pia. Programu ambazo tayari zilikuwa wazi hubadilika ukizianzisha upya.

![Menyu ya Omarchy ikibadilisha kati ya Kiingereza, Kikatalani, Kigiriki, Kipolandi, na Kisinhala](images/language-menu.webp)

Ili kubaki na lugha lakini kuandika tarehe, nyakati, nambari, fedha, vipimo na ukubwa wa karatasi kama eneo jingine linavyofanya (Kiingereza chenye tarehe za Ulaya na saa ya saa 24, kwa mfano), chagua eneo chini ya _Mipangilio > Eneo > Miundo_, ambapo kila chaguo huonyesha sampuli, au endesha `omarchy region formats <code>` (`omarchy region formats list` huonyesha misimbo). _Sawa na lugha_ hurudi kwenye miundo ya lugha yenyewe. Kama kubadilisha lugha, hufikia programu unazofungua baadaye.

Omarchy inakuja katika matoleo mawili. Toleo la China lina mirrors za Omarchy za China (seva ambazo sasisho hupakua kutoka kwazo), na programu zinazofanya kazi China bara badala ya zilizozuiwa, pamoja na mikato yake ya vitufe. Toleo la dunia ni kila kitu kingine. Kisakinishi huchagua toleo la China kutoka eneo la saa la China bara.

Ili kubadilisha, chagua _China_ au _Global_ chini ya _Mipangilio > Eneo > Toleo_, au endesha `omarchy region set cn` au `omarchy region set global`. Huongeza programu na mikato ya vitufe ya toleo hilo na kusasisha mfumo kutoka mirrors zake mara moja; zana za wasanidi programu kama npm, pip na Go hufuata baada ya kuwasha upya mara yako ijayo.
