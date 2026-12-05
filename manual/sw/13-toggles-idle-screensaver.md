# Vigeuzi, Kutotenda na Kiokoa Skrini

Sehemu kubwa ya unachobadilisha siku hadi siku si mpangilio hasa. Ni hali unayoiwasha kwa saa moja na kuizima tena: mwanga wa usiku unapofanya kazi hadi usiku sana, usinisumbue unapowasilisha, kaa macho unapotazama kitu. Omarchy huziita hizo vigeuzi, na zote hufanya kazi kwa njia ileile — kitufe cha mkato, kipengee cha menyu, na amri, vyote vikigusa swichi ileile.

### Menyu ya vigeuzi

`Super + Ctrl + O` hufungua _Kianzishi > Kigeuzi_ moja kwa moja, au unaweza kufika huko kupitia menyu ya Omarchy (`Super + Space`). Kila kitu kilicho kwenye orodha hiyo ni swichi unayoweza kuigeuza bila kufikiria mahali hali yake inahifadhiwa. Swichi za jinsi eneo-kazi linavyoonekana ziko karibu nayo, chini ya _Muonekano_.

Kutoka kwenye terminali, swichi zilezile ni `omarchy toggle <thing>`. Endesha `omarchy toggle` peke yake ili kuona kundi lote.

| Kigeuzi | Kitufe cha Mkato | Amri |
| ------ | ------ | ------- |
| Mwanga wa usiku | — | `omarchy toggle nightlight` |
| Nyamazisha arifa | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Kaa macho (hakuna kufunga kwa kutotenda) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kukamata hitilafu | — | `omarchy toggle crash-capture` |
| Kiokoa Skrini | — | `omarchy toggle screensaver` |
| Usawazishaji wa mandhari wa [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Upau wa menyu | `Super + Shift + Space` | `omarchy toggle bar` |
| Eneo-kazi la skrini nzima (hakuna upau, hakuna mapengo) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Uhuishaji, ukungu na vivuli | — | `omarchy toggle animations` |
| Padi ya mguso | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Skrini ya mguso | — | `omarchy device touchscreen` |
| Sitisha | — | `omarchy toggle suspend` |
| GPU mseto | — | `omarchy device gpu hybrid` |

Swichi za padi ya mguso, skrini ya mguso, na GPU mseto ziko chini ya _Kianzishi > Vifaa_ (`Super + Ctrl + H`) badala ya chini ya Kigeuzi, kwa kuwa huonekana tu unapokuwa kweli na vifaa hivyo. Za padi ya mguso na skrini ya mguso hudumu baada ya Hyprland kupakiwa upya — jina la kifaa kilichozimwa huhifadhiwa kwenye faili ndogo ya hali ambayo Hyprland huisoma wakati wa kuanza ili kukizima tena.

_Muonekano_ hushikilia upau wa menyu na uhuishaji, pamoja na vitu vichache ambavyo si amri za `omarchy toggle` lakini hufanya kazi vivyo hivyo: asilimia ya betri kwenye upau, mpangilio chaguomsingi wa eneo la kazi, na chini ya _Madirisha_, mapengo ya madirisha (`Super + Shift + Backspace`) na uwiano wa mraba wa dirisha 1 (`Super + Ctrl + Backspace`).

Hyprland inapokosa GPU ya kuchora nayo na badala yake huchora kwa CPU (llvmpipe), kama kwenye Mac ambazo GPU yake haijaungwa mkono bado, kwenye mashine pepe nyingi, au kiendeshi cha michoro kinaposhindwa kupakiwa, Omarchy huzima uhuishaji, ukungu na vivuli kwa kipindi hicho na kukuambia hivyo mara moja kwa arifa. _Muonekano > Uhuishaji Umewashwa_ huvirudisha, na Omarchy hukumbuka hilo kwa vipindi vijavyo pia.

Nyingi kati ya hizi ni faili tu ya bendera chini ya `~/.local/state/omarchy/toggles/`. Ukitaka kuamua kulingana na mojawapo kwenye hati, `omarchy-toggle-enabled` hukupa msimbo wa kutoka badala ya kukulazimisha kwenda kuitafuta:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Bendera hizo zimepewa majina ya hali ya kuzimwa — `screensaver-off`, `suspend-off`, `bar-off` — kwa hivyo kuwapo kwake kunamaanisha kipengele kimezimwa.

### Viashiria kwenye upau

Hali inapowashwa, unapata ishara ndogo katikati ya upau wa juu karibu na saa. Hiyo ndiyo wijeti ya viashiria, na hubeba kurekodi skrini, vikumbusho vinavyosubiri, mwanga wa usiku, usinisumbue, na kaa macho, pamoja na maonyo wakati sudo isiyo na nenosiri au kuingia bila nenosiri kumewashwa, au mtu ameunganishwa kwenye kipindi cha mbali.

Viashiria visivyofanya kazi vimefichwa. Elekeza kipanya karibu tu na vile vinavyofanya kazi, mahali ambapo vilivyofichwa vingekaa, na huonekana vikiwa vimefifia, ili uweze kubofya kimoja kuwasha bila kujua kitufe chake cha mkato. Kubofya kinachofanya kazi huzima tena. Ukitaka kuona vyote kila wakati, weka `alwaysShow` kuwa `true` kwenye kipengee cha `omarchy.indicators` katika `~/.config/omarchy/shell.json` — tazama [upau wa juu](05-the-top-bar.md) kwa jinsi wijeti za upau zinavyosanidiwa.

### Mwanga wa usiku

Mwanga wa usiku hufanya skrini kuwa na joto la 4000K, na kuugeuza tena huirudisha kwenye 6500K. Ugeuze kutoka kwenye menyu ya vigeuzi (`Super + Ctrl + O`) au kwa `omarchy toggle nightlight`. Unaendeshwa na hyprsunset, ambayo kigeuzi hukuanzishia ikiwa tayari haifanyi kazi.

Kwa chaguomsingi hyprsunset haifanyi chochote kwenye skrini yako kabisa. `~/.config/hypr/hyprsunset.conf` huja na wasifu wa utambulisho hasa ili onyesho libaki bila kuguswa hadi uombe joto. Ukitaka ibadilike kulingana na saa, badilisha hiyo na wasifu wa muda:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kisha anzisha hyprsunset wakati wa kuingia kwa kuongeza `o.launch_on_start("hyprsunset")` kwenye `~/.config/hypr/autostart.lua`. Jozi ya 4000K/6500K inayotumiwa na kigeuzi ni thabiti, kwa hivyo faili ya usanidi ndipo unapoenda ukitaka joto tofauti.

### Usinisumbue

`Super + Ctrl + Alt + ,` hunyamazisha arifa. Hakuna arifa ibukizi zinazojitokeza inapowashwa, na kiashiria cha kengele iliyokatwa hukaa kwenye upau kukukumbusha kwa nini eneo-kazi limekuwa kimya.

Hakuna kinachopotea, hata hivyo. Arifa zilizonyamazishwa huhifadhiwa: zirudishe chache za mwisho kwenye skrini kwa `Super + Shift + Alt + ,`. Tazama [arifa](10-notices.md) kwa mengine.

Aina tatu za ujumbe bado hupenya: arifa za uthibitisho za Omarchy zenyewe kwa kitu ulichofanya hivi punde ("Mandhari yamebadilika", "Picha ya skrini imehifadhiwa"), arifa muhimu zinazotumwa kutoka kwenye mstari wa amri, na misimbo ya uthibitishaji. Programu za mazungumzo zinazoashiria kila kitu kuwa muhimu ili kujilazimisha mbele yako hazistahili.

### Kutotenda

Ganda la Omarchy humiliki tabia ya kutotenda, na muda wake ni kizuizi cha kiwango cha juu cha `idle` katika `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Namba zote mbili ni sekunde zinazohesabika kutoka wakati ulipoanza kutotenda — si kutoka kwa nyingine. Kwa hivyo kwa chaguomsingi, kiokoa skrini huja baada ya dakika mbili na nusu na skrini ya kufunga huchukua nafasi baada ya dakika tano, iwe kiokoa skrini kilifanya kazi au hakikufanya. Hifadhi faili na ganda huchukua muda mpya mara moja.

Ukiondoa kiokoa skrini kabla ya muda wa mwisho wa kufunga, hiyo huhesabika kama shughuli na ufungaji unaosubiri hubatilishwa. Hufungiwi nje kwa kuangalia mashine yako kwa haraka.

Ili kuacha kabisa kufunga wakati wa kutotenda, `Super + Ctrl + I` — au `omarchy toggle idle` — huwasha kaa macho, na kiashiria cha kikombe cha kahawa huonekana kwenye upau. Hicho ndicho cha kubonyeza kabla ya wasilisho refu au ujenzi unaotaka kutazama. Kibonyeze tena kurudi kwenye hali ya kawaida. `omarchy toggle idle status` huchapisha hali ya sasa kama JSON ukiitaji kutoka kwenye hati.

Hii inahusu kufunga na kiokoa skrini, si nishati. Kusitisha na kulaza kabisa vina usanidi wake wenyewe katika [usingizi wa mfumo](36-system-sleep.md).

### Kiokoa skrini

Kiokoa skrini cha Omarchy ni sanaa ya ASCII inayopitia athari za maandishi nasibu, nakala moja kwa kila kioo. Kitufe chochote au mwendo wa kipanya huiondoa.

Unaweza kuianzisha unapoitaka kutoka _Mfumo > Kiokoa Skrini_ (`Super + Esc`), ambayo huilazimisha kuja hata kama umezima kiokoa skrini cha kutotenda. Hakuna kitufe cha mkato kilichofungwa kwake kwa chaguomsingi.

`omarchy toggle screensaver` ndicho kinachozima cha kutotenda, ukipendelea kwenda moja kwa moja kutoka kufanya kazi hadi kufungwa. Kitufe chochote, kubofya, kusogeza au mwendo wa kipanya huifunga.

Nembo inayochora ni yako kubadilisha, chini ya _Muonekano > Utambulisho wa Chapa > Kiokoa Skrini_. Pakia png au svg na Omarchy huigeuza kuwa ASCII. Tazama [utambulisho wa chapa](41-branding.md).

### Skrini ya kufunga

`Super + Ctrl + L` hufunga mashine. Hiyo huendesha skrini ya kufunga kutoka kwenye ganda la Omarchy, huzima onyesho, huweka upya mpangilio wa kibodi yako kwenye wa kwanza ili usiandike nenosiri lako kwa alfabeti isiyo sahihi, na — ikiwa unaifanya kazi — hufunga 1Password wakati wa kutoka.

Skrini ya kufunga huchukua nenosiri, na itachukua alama ya kidole pia mara utakapoiweka. Hiyo, na njia nyingine za kuthibitisha, zimeelezwa katika [uthibitishaji wa vifaa](37-hardware-authentication.md).
