# Vibadilishaji, Kutotumika na Kihifadhi Skrini

Mengi ya unayobadilisha siku hadi siku si mpangilio hasa. Ni hali unayowasha kwa saa moja kisha unaizima tena: mwanga wa usiku unapofanya kazi hadi usiku wa manane, usinisumbue unapowasilisha, endelea kuwa macho unapotazama kitu. Omarchy huziita vibadilishaji, na vyote hufanya kazi kwa njia ileile: kitufe cha mkato, kipengee cha menyu, na amri, vyote vikigusa swichi ileile.

Sura hii pia inashughulikia kinachotokea unapoondoka: kihifadhi skrini, kufunga kwa kutotumika, na skrini ya kufunga.

### Menyu ya vibadilishaji

`Super + Ctrl + O` hufungua _Trigger > Toggle_ moja kwa moja, au unaweza kufika hapo kutoka menyu ya Omarchy (`Super + Space`). Swichi za jinsi eneo-kazi linavyoonekana ziko karibu nayo, chini ya _Appearance_.

Kutoka kwenye terminali, swichi hizo hizo ni `omarchy toggle <thing>`. Endesha `omarchy toggle` yenyewe ili kuona kundi lote.

| Kibadilishaji | Kitufe cha mkato | Amri |
| ------ | ------ | ------- |
| Mwanga wa usiku | — | `omarchy toggle nightlight` |
| Nyamazisha arifa | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Endelea kuwa macho (hakuna kufunga kwa kutotumika) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kunasa kuanguka kwa programu | — | `omarchy toggle crash-capture` |
| Kihifadhi skrini | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) usawazishaji wa mandhari | — | `omarchy toggle theme sync` |
| Upau wa juu | `Super + Shift + Space` | `omarchy toggle bar` |
| Eneo-kazi la skrini nzima (hakuna upau, hakuna mapengo) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Uhuishaji, ukungu na vivuli | — | `omarchy toggle animations` |
| Touchpad | kitufe cha `Touchpad Toggle` | `omarchy device touchpad` |
| Skrini ya kugusa | — | `omarchy device touchscreen` |
| Sitisha | — | `omarchy toggle suspend` |
| GPU mseto | — | `omarchy device gpu hybrid` |

Swichi za touchpad, skrini ya kugusa, na GPU mseto ziko chini ya _Trigger > Hardware_ (`Super + Ctrl + H`) badala ya chini ya Toggle, kwa kuwa huonekana tu unapokuwa na vifaa hivyo hasa. Touchpad au skrini ya kugusa unayoizima hubaki imezimwa baada ya kuwasha upya.

_Appearance_ hushikilia upau wa juu (chini ya _Menu Bar_) na uhuishaji, pamoja na vitu vichache ambavyo si amri za `omarchy toggle` lakini hufanya kazi vivyo hivyo: asilimia ya betri kwenye upau wa juu, mpangilio chaguomsingi wa eneo la kazi, na chini ya _Windows_, mapengo ya madirisha (`Super + Shift + Backspace`) na uwiano wa mraba wa dirisha 1 (`Super + Ctrl + Backspace`).

Eneo-kazi linapokuwa halina GPU ya kuchora nayo na hulazimika kuchora kwenye CPU badala yake, kama kwenye Mac ambazo GPU yake haijaungwa mkono bado, kwenye mashine pepe nyingi, au kiendeshi cha michoro kinaposhindwa kupakia, Omarchy huzima uhuishaji, ukungu na vivuli kwa kipindi hicho na hukujulisha mara moja kwa arifa. _Appearance > Animations On_ huzirudisha, na Omarchy hukumbuka hilo kwa vipindi vijavyo pia.

Ili kuangalia kibadilishaji kutoka kwenye hati, tumia `omarchy toggle enabled`, ambayo hujibu kwa msimbo wake wa kutoka:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Vibadilishaji vingi ni faili ya bendera chini ya `~/.local/state/omarchy/toggles/`. Bendera hizo zimepewa majina ya hali ya kuzimwa (`screensaver-off`, `suspend-off`, `bar-off`), kwa hivyo kuwepo kwake kunamaanisha kipengele kimezimwa.

### Viashiria kwenye upau wa juu

Hali inapokuwa imewashwa, unapata glifu ndogo katikati ya upau wa juu karibu na saa. Ibofye ili kuzima hali hiyo tena. Tazama [viashiria](09-the-top-bar.md#indicators) ili kujua kila moja inamaanisha nini na jinsi ya kuzifanya zionekane kila wakati.

### Mwanga wa usiku

Mwanga wa usiku hufanya skrini kuwa na joto la 4000K, na kukibadilisha tena huirudisha hadi 6500K. Kibadilishe kutoka kwenye menyu ya vibadilishaji (`Super + Ctrl + O`) au kwa `omarchy toggle nightlight`. Huendeshwa na programu inayoitwa hyprsunset, ambayo kibadilishaji hukuanzishia ikiwa haifanyi kazi tayari.

Kwa chaguomsingi, skrini hubaki bila kuguswa hadi uombe joto. Ikiwa ungependa ibadilike kulingana na saa, fungua _Setup > Config > Hyprsunset_ na ubadilishe wasifu na wasifu wa muda:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kisha anzisha hyprsunset wakati wa kuingia kwa kuongeza `o.launch_on_start("hyprsunset")` kwenye `~/.config/hypr/autostart.lua`. Jozi ya 4000K/6500K inayotumiwa na kibadilishaji imewekwa, kwa hivyo _Setup > Config > Hyprsunset_ pia ndipo unapoenda ikiwa unataka joto tofauti.

### Usinisumbue

`Super + Ctrl + Alt + ,` hunyamazisha arifa, na kiashiria cha kengele iliyokatwa hubaki kwenye upau wa juu wakati kimewashwa. Hakuna kinachopotea: arifa zilizonyamazishwa huhifadhiwa, na `Super + Shift + Alt + ,` hurudisha chache za mwisho kwenye skrini. Tazama [kunyamazisha arifa](12-notices.md#silencing-notifications) ili kujua ni nini bado hupita.

### Kutotumika

Unapoacha kutumia mashine, kihifadhi skrini huanza baada ya dakika mbili na nusu na skrini hujifunga baada ya dakika tano. Muda huo ni kizuizi cha kiwango cha juu cha `idle` katika `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Namba zote mbili ni sekunde zinazohesabiwa kuanzia wakati ulipoacha kutumia, si kutoka kwa kila moja. Kwa hivyo kwa chaguomsingi, skrini ya kufunga huchukua nafasi baada ya dakika tano, iwe kihifadhi skrini kilifanya kazi au la. Hifadhi faili na shell huchukua muda mpya mara moja.

Ukiiondoa kihifadhi skrini kabla ya muda wa mwisho wa kufunga, hilo huhesabika kama shughuli na kufunga kunakosubiri hubatilishwa. Hutafungiwa nje kwa kuitazama mashine yako kwa haraka.

Ili kuacha kabisa kufunga wakati wa kutotumika, `Super + Ctrl + I` (au `omarchy toggle idle`) huwasha endelea kuwa macho, na kiashiria cha kikombe cha kahawa huonekana kwenye upau wa juu. Hiyo ndiyo ya kubonyeza kabla ya wasilisho refu au ujenzi unaotaka kuutazama. Ibonyeze tena ili kurudi kawaida. `omarchy toggle idle status` huchapisha hali ya sasa kama JSON ikiwa unaihitaji kutoka kwenye hati.

Hii ni kuhusu kufunga na kihifadhi skrini, si nishati. Kusitisha na kulala kwa kina vina usanidi wake katika [usingizi wa mfumo](37-system-sleep.md).

### Kihifadhi skrini

Kihifadhi skrini cha Omarchy ni sanaa ya ASCII inayopitia athari za maandishi za nasibu, nakala moja kwa kila kifuatiliaji. Kitufe chochote, kubofya, kusogeza au kusogeza kipanya huifunga.

Unaweza kukianzisha unapokihitaji kutoka _System > Screensaver_ (`Super + Esc` hufungua menyu ya System), ambayo hukilazimisha kuonekana hata kama umezima kihifadhi skrini cha kutotumika. Hakina kitufe chake cha mkato kwa chaguomsingi.

`omarchy toggle screensaver` ndicho kinachozima kile cha kutotumika, ikiwa ungependa kwenda moja kwa moja kutoka kufanya kazi hadi kufungiwa.

Nembo inayochora ni yako kubadilisha, chini ya _Appearance > Branding > Screensaver_. Pakia png au svg na Omarchy huibadilisha kuwa ASCII. Tazama [utambulisho wa chapa](42-branding.md).

Kile kinaitwa Terminal Effects, na ndicho chaguomsingi, lakini siyo pekee. Chagua _Medusa_ chini ya _Appearance > Screensaver_ kwa jeli-fishi wenye uwazi wanaoogelea kuelekea kwenye mwanga, katika rangi za mandhari yako. Kuchagua moja huionyesha mara moja.

_Install_ chini ya orodha huongeza moja kutoka kwenye hifadhi ya git (`omarchy screensaver install <url>`), na _Update_ na _Remove_ huonekana ukishakuwa na zako mwenyewe. Au mruhusu wakala wako atengeneze moja kuanzia mwanzo: omba toasters zinazoruka, uwanja wa nyota, au chochote unachokikumbuka kwa furaha, na ujuzi wa omarchy-make-screensaver huendelea kutoka hapo. Kihifadhi skrini kilichotengenezwa na mtu mwingine ni msimbo unaofanya kazi kwenye mashine yako, kama [plugin](46-shell-plugins.md), kwa hivyo sakinisha kutoka kwa watu unaowaamini. Kwenye mashine isiyo na GPU ya kuchora nayo, kama mashine pepe nyingi, Omarchy huonyesha Terminal Effects chochote ulichochagua.

### Skrini ya kufunga

`Super + Ctrl + L` huifunga mashine. Hiyo huendesha skrini ya kufunga kutoka kwenye shell ya Omarchy, huzima onyesho, huweka upya mpangilio wa kibodi yako hadi wa kwanza ili usiandike nenosiri lako kwa alfabeti isiyo sahihi, na, ikiwa unaifanya ifanye kazi, huifunga 1Password wakati wa kutoka.

Skrini ya kufunga huchukua nenosiri, na pia itachukua alama ya kidole ukishaweka moja. Hilo, na njia nyingine za kuthibitisha, zimefafanuliwa katika [uthibitishaji wa vifaa](38-hardware-authentication.md).
