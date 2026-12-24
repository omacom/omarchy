# Vigeuzi, Hali ya Kutofanya Kazi na Kihifadhi Skrini

Mengi unayoyabadilisha kila siku si mpangilio hasa. Ni hali unayoiwasha kwa saa moja kisha kuizima tena: mwanga wa usiku unapofanya kazi hadi usiku wa manane, usinisumbue unapowasilisha, endelea kuwa macho unapotazama kitu. Omarchy huziita vigeuzi, na vyote hufanya kazi kwa njia ile ile: kitufe cha haraka, kiingilio cha menyu, na amri, vyote vikigusa swichi ile ile.

Sura hii pia inahusu kinachotokea unapoondoka: kihifadhi skrini, kufunga kwa kutofanya kazi, na skrini ya kufunga.

### Menyu ya vigeuzi

`Super + Ctrl + O` hufungua _Trigger > Toggle_ moja kwa moja, au unaweza kutembea huko kutoka kwenye menyu ya Omarchy (`Super + Space`). Swichi za jinsi eneo-kazi linavyoonekana ziko karibu nayo, chini ya _Appearance_.

Kutoka kwenye terminali, swichi hizo hizo ni `omarchy toggle <thing>`. Endesha `omarchy toggle` peke yake ili kuona kikundi chote.

| Kigeuzi | Kitufe cha Haraka | Amri |
| ------ | ------ | ------- |
| Mwanga wa usiku | — | `omarchy toggle nightlight` |
| Nyamazisha arifa | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Endelea kuwa macho (hakuna kufunga kwa kutofanya kazi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kunasa kuanguka | — | `omarchy toggle crash-capture` |
| Kihifadhi skrini | — | `omarchy toggle screensaver` |
| [Usawazishaji wa mandhari wa Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Upau wa juu | `Super + Shift + Space` | `omarchy toggle bar` |
| Eneo-kazi la skrini nzima (hakuna upau, hakuna mapengo) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Michoro inayosonga, ukungu na vivuli | — | `omarchy toggle animations` |
| Touchpad | kitufe cha `Touchpad Toggle` | `omarchy device touchpad` |
| Skrini ya kugusa | — | `omarchy device touchscreen` |
| Sitisha | — | `omarchy toggle suspend` |
| GPU mseto | — | `omarchy device gpu hybrid` |

Swichi za touchpad, skrini ya kugusa, na GPU mseto huishi chini ya _Trigger > Hardware_ (`Super + Ctrl + H`) badala ya chini ya Toggle, kwa kuwa huonekana tu unapokuwa kweli na vifaa hivyo. Touchpad au skrini ya kugusa utakayoizima hubaki imezimwa baada ya kuwasha upya.

_Appearance_ inashikilia upau wa juu (chini ya _Menu Bar_) na michoro inayosonga, pamoja na vitu vichache ambavyo si amri za `omarchy toggle` lakini hufanya kazi vivyo hivyo: asilimia ya betri kwenye upau wa juu, mpangilio chaguo-msingi wa eneo la kazi, na chini ya _Windows_, mapengo ya madirisha (`Super + Shift + Backspace`) na uwiano wa mraba wa dirisha 1 (`Super + Ctrl + Backspace`).

Wakati eneo-kazi halina GPU ya kuchora nayo na linapaswa kuchora kwenye CPU badala yake, kama kwenye Mac ambazo GPU yake haijaungwa mkono bado, kwenye mashine pepe nyingi, au wakati kiendeshi cha michoro kinashindwa kupakia, Omarchy huzima michoro inayosonga, ukungu na vivuli kwa kipindi hicho na kukuarifu hivyo mara moja kwa arifa. _Appearance > Animations On_ huzirejesha, na Omarchy hukumbuka hilo kwa vipindi vijavyo pia.

Ili kuangalia kigeuzi kutoka kwenye hati, tumia `omarchy toggle enabled`, ambayo hujibu kwa msimbo wake wa kutoka:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Vigeuzi vingi ni faili ya bendera chini ya `~/.local/state/omarchy/toggles/`. Bendera hizo zimepewa majina ya hali ya kuzimwa (`screensaver-off`, `suspend-off`, `bar-off`), hivyo uwepo wao unamaanisha kipengele kimezimwa.

### Viashiria kwenye upau wa juu

Hali ikiwa imewashwa, unapata glifu ndogo katikati ya upau wa juu karibu na saa. Ibofye ili kuzima hali hiyo tena. Tazama [viashiria](09-the-top-bar.md#indicators) kwa maana ya kila kimoja na jinsi ya kuvifanya vionekane daima.

### Mwanga wa usiku

Mwanga wa usiku huipa skrini joto hadi 4000K, na kuugeuza tena huirejesha hadi 6500K. Ugeuze kutoka kwenye menyu ya vigeuzi (`Super + Ctrl + O`) au kwa `omarchy toggle nightlight`. Unaendeshwa na programu inayoitwa hyprsunset, ambayo kigeuzi hukuanzishia ikiwa tayari haifanyi kazi.

Kwa chaguo-msingi, skrini hubaki haijaguswa hadi uombe joto. Ikiwa ungependa ibadilike kulingana na saa, fungua _Setup > Config > Hyprsunset_ na ubadilishe wasifu na wasifu wa muda:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kisha anzisha hyprsunset wakati wa kuingia kwa kuongeza `o.launch_on_start("hyprsunset")` kwenye `~/.config/hypr/autostart.lua`. Jozi ya 4000K/6500K inayotumiwa na kigeuzi ni thabiti, hivyo _Setup > Config > Hyprsunset_ pia ndipo unapoenda ikiwa unataka halijoto tofauti.

### Usinisumbue

`Super + Ctrl + Alt + ,` hunyamazisha arifa, na kiashiria cha kengele iliyokatwa hukaa kwenye upau wa juu ikiwa imewashwa. Hakuna kinachopotea: arifa zilizonyamazishwa hushikiliwa, na `Super + Shift + Alt + ,` huweka chache za mwisho tena kwenye skrini. Tazama [kunyamazisha arifa](12-notices.md#silencing-notifications) kwa kinachoendelea kupita.

### Hali ya kutofanya kazi

Unapoacha kutumia mashine, kihifadhi skrini huanza baada ya dakika mbili na nusu na skrini hufunga baada ya dakika tano. Muda huo ni kizuizi cha kiwango cha juu cha `idle` katika `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Nambari zote mbili ni sekunde zinazohesabiwa kuanzia wakati ulipoacha kufanya kazi, si kutoka kwa kila moja. Hivyo kwa chaguo-msingi, skrini ya kufunga huchukua nafasi baada ya dakika tano, iwe kihifadhi skrini kilifanya kazi au hakikufanya kazi. Hifadhi faili na ganda huchukua muda mpya mara moja.

Ukiondoa kihifadhi skrini kabla ya mwisho wa muda wa kufunga, hiyo huhesabika kama shughuli na kufunga kunakosubiri hubatilishwa. Hufungiwi nje kwa kuangalia mashine yako kwa haraka.

Ili kuacha kufunga kwa kutofanya kazi kabisa, `Super + Ctrl + I` (au `omarchy toggle idle`) hugeuza endelea kuwa macho, na kiashiria cha kikombe cha kahawa huonekana kwenye upau wa juu. Hiyo ndiyo ya kubofya kabla ya wasilisho refu au ujenzi unaotaka kuutazama. Ibofye tena ili kurudi katika hali ya kawaida. `omarchy toggle idle status` huchapisha hali ya sasa kama JSON ikiwa unaihitaji kutoka kwenye hati.

Hii inahusu kufunga na kihifadhi skrini, si nishati. Usitishaji na hibernation vina usanidi wake wenyewe katika [usingizi wa mfumo](37-system-sleep.md).

### Kihifadhi skrini

Kihifadhi skrini cha Omarchy ni sanaa ya ASCII inayopitia athari za maandishi nasibu, mfano mmoja kwa kila kifuatiliaji. Kitufe chochote, kubofya, kusogeza au kusogeza kipanya huifunga.

Unaweza kuianzisha unapoitaka kutoka _System > Screensaver_ (`Super + Esc` hufungua menyu ya System), ambayo huilazimisha kupanda hata kama umezima kihifadhi skrini cha kutofanya kazi. Haina kitufe chake cha haraka kwa chaguo-msingi.

`omarchy toggle screensaver` ndicho kinachozima ile ya kutofanya kazi, ikiwa ungependa kwenda moja kwa moja kutoka kufanya kazi hadi kufungiwa.

Nembo inayochora ni yako kubadilisha, chini ya _Appearance > Branding > Screensaver_. Pakia png au svg na Omarchy huibadilisha kuwa ASCII. Tazama [uwekaji chapa](42-branding.md).

### Skrini ya kufunga

`Super + Ctrl + L` huifunga mashine. Hiyo huendesha skrini ya kufunga kutoka kwenye ganda la Omarchy, huifanya skrini kuwa tupu, huweka upya mpangilio wa kibodi yako kuwa wa kwanza ili usiwe unaandika nenosiri lako kwa alfabeti isiyo sahihi, na, ikiwa unaiendesha, hufunga 1Password wakati wa kutoka.

Skrini ya kufunga huchukua nenosiri, na itachukua alama ya kidole pia ukishaweka moja. Hilo, na njia nyingine za kujithibitisha, zimefafanuliwa katika [uthibitishaji wa vifaa](38-hardware-authentication.md).
