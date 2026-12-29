# Vigeugeuzi, Kutofanya Kazi & Kihifadhi Skrini

Mengi ya unayobadilisha kila siku si mpangilio hasa. Ni hali unayowasha kwa saa moja kisha unaizima tena: mwanga wa usiku unapofanya kazi hadi usiku wa manane, usinisumbue unapowasilisha, endelea kuwa macho unapotazama kitu. Omarchy inaviita vigeugeuzi, na vyote vinafanya kazi kwa njia moja: kitufe cha mkato, ingizo la menyu, na amri, vyote vinagonga swichi moja.

Sura hii pia inashughulikia kinachotokea unapoondoka: kihifadhi skrini, kufunga kwa kutofanya kazi, na skrini ya kufunga.

### Menyu ya vigeugeuzi

`Super + Ctrl + O` inafungua _Trigger > Toggle_ moja kwa moja, au unaweza kutembea huko kutoka kwenye menyu ya Omarchy (`Super + Space`). Swichi za jinsi eneo-kazi linavyoonekana ziko karibu nayo, chini ya _Appearance_.

Kutoka kwenye terminali, swichi hizo hizo ni `omarchy toggle <thing>`. Tekeleza `omarchy toggle` peke yake ili kuona kundi lote.

| Kigeugeuzi | Kitufe cha mkato | Amri |
| ------ | ------ | ------- |
| Mwanga wa usiku | — | `omarchy toggle nightlight` |
| Nyamazisha arifa | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Endelea kuwa macho (hakuna kufunga kwa kutofanya kazi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kunasa kuanguka kwa programu | — | `omarchy toggle crash-capture` |
| Kihifadhi skrini | — | `omarchy toggle screensaver` |
| Ulinganishaji wa mandhari wa [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Upau wa juu | `Super + Shift + Space` | `omarchy toggle bar` |
| Eneo-kazi la skrini nzima (hakuna upau, hakuna mapengo) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Uhuishaji, ukungu na vivuli | — | `omarchy toggle animations` |
| Padi ya kugusa | kitufe cha `Touchpad Toggle` | `omarchy device touchpad` |
| Skrini ya kugusa | — | `omarchy device touchscreen` |
| Kusitisha | — | `omarchy toggle suspend` |
| GPU mseto | — | `omarchy device gpu hybrid` |

Swichi za padi ya kugusa, skrini ya kugusa, na GPU mseto ziko chini ya _Trigger > Hardware_ (`Super + Ctrl + H`) badala ya chini ya Toggle, kwa kuwa zinaonekana tu unapokuwa kweli na vifaa hivyo. Padi ya kugusa au skrini ya kugusa unayoizima inabaki imezimwa baada ya kuwasha upya.

_Appearance_ inashikilia upau wa juu (chini ya _Menu Bar_) na uhuishaji, pamoja na vitu vichache ambavyo si amri za `omarchy toggle` lakini vinatenda vivyo hivyo: asilimia ya betri kwenye upau wa juu, mpangilio chaguomsingi wa nafasi ya kazi, na chini ya _Windows_, mapengo ya madirisha (`Super + Shift + Backspace`) na uwiano wa mraba wa dirisha 1 (`Super + Ctrl + Backspace`).

Eneo-kazi linapokuwa halina GPU ya kuchora nayo na linapaswa kuchora kwa CPU badala yake, kama kwenye Mac ambazo GPU yake haijaungwa mkono bado, kwenye mashine pepe nyingi, au kiendeshi cha michoro kinaposhindwa kupakia, Omarchy huzima uhuishaji, ukungu na vivuli kwa kipindi hicho na hukuarifu mara moja kwa arifa. _Appearance > Animations On_ huvirudisha, na Omarchy hukumbuka hilo kwa vipindi vijavyo pia.

Ili kukagua kigeugeuzi kutoka kwenye skripti, tumia `omarchy toggle enabled`, ambayo hujibu kwa msimbo wake wa kutoka:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Vigeugeuzi vingi ni faili ya bendera chini ya `~/.local/state/omarchy/toggles/`. Bendera zimepewa majina ya hali ya kuzimwa (`screensaver-off`, `suspend-off`, `bar-off`), kwa hivyo uwepo wao unamaanisha kipengele kimezimwa.

### Viashiria kwenye upau wa juu

Hali inapowashwa, unapata glifu ndogo katikati ya upau wa juu karibu na saa. Ibofye ili kuzima hali hiyo tena. Tazama [viashiria](09-the-top-bar.md#indicators) ili kujua kila moja inamaanisha nini na jinsi ya kuziweka zionekane kila wakati.

### Mwanga wa usiku

Mwanga wa usiku huipa skrini joto hadi 4000K, na kuugeuza tena huirudisha hadi 6500K. Uwashe kutoka kwenye menyu ya vigeugeuzi (`Super + Ctrl + O`) au kwa `omarchy toggle nightlight`. Unaendeshwa na programu inayoitwa hyprsunset, ambayo kigeugeuzi hukuanzishia ikiwa haijaanza tayari.

Kwa chaguomsingi, skrini inabaki bila kuguswa hadi uombe joto. Ikiwa ungependa ibadilike kulingana na saa, fungua _Setup > Config > Hyprsunset_ na ubadilishe wasifu na wasifu wa muda:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kisha anzisha hyprsunset unapoingia kwa kuongeza `o.launch_on_start("hyprsunset")` kwenye `~/.config/hypr/autostart.lua`. Jozi ya 4000K/6500K inayotumiwa na kigeugeuzi ni isiyobadilika, kwa hivyo _Setup > Config > Hyprsunset_ ndipo pia unapoenda ikiwa unataka halijoto tofauti.

### Usinisumbue

`Super + Ctrl + Alt + ,` hinyamazisha arifa, na kiashiria cha kengele iliyokatwa hukaa kwenye upau wa juu ikiwa imewashwa. Hakuna kinachopotea: arifa zilizonyamazishwa hushikiliwa, na `Super + Shift + Alt + ,` hurudisha chache za mwisho kwenye skrini. Tazama [kunyamazisha arifa](12-notices.md#silencing-notifications) ili kujua ni nini bado hupenya.

### Kutofanya kazi

Unapoacha kutumia mashine, kihifadhi skrini huanza baada ya dakika mbili na nusu na skrini hufunga baada ya dakika tano. Muda umewekwa katika kizuizi cha kiwango cha juu cha `idle` katika `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Nambari zote mbili ni sekunde zinazohesabiwa kutoka wakati ulipoacha kufanya kazi, si kutoka kwa kila mmoja. Kwa hivyo kwa chaguomsingi, skrini ya kufunga huchukua nafasi baada ya dakika tano, iwe kihifadhi skrini kilifanya kazi au la. Hifadhi faili na shell huchukua muda mpya mara moja.

Ukiondoa kihifadhi skrini kabla ya muda wa mwisho wa kufunga, hilo huhesabiwa kama shughuli na kufunga kunakosubiri hubatilishwa. Hutofungiwa nje kwa kuangalia mashine yako mara moja.

Ili kuacha kufunga kwa kutofanya kazi kabisa, `Super + Ctrl + I` (au `omarchy toggle idle`) huwasha endelea kuwa macho, na kiashiria cha kikombe cha kahawa huonekana kwenye upau wa juu. Hicho ndicho cha kubofya kabla ya wasilisho refu au ujenzi unaotaka kutazama. Kibofye tena ili kurudi kawaida. `omarchy toggle idle status` huchapisha hali ya sasa kama JSON ikiwa unaihitaji kutoka kwenye skripti.

Hii inahusu kufunga na kihifadhi skrini, si nishati. Kusitisha na hibernation vina usanidi wao wenyewe katika [kulala kwa mfumo](37-system-sleep.md).

### Kihifadhi skrini

Kihifadhi skrini cha Omarchy ni sanaa ya ASCII inayopitia athari za maandishi za nasibu, mfano mmoja kwa kila kifuatiliaji. Kitufe chochote, kubofya, kusogeza au kusogeza kipanya huifunga.

Unaweza kukianzisha unapokihitaji kutoka _System > Screensaver_ (`Super + Esc` hufungua menyu ya System), ambayo hukilazimisha kuonekana hata kama umezima kihifadhi skrini cha kutofanya kazi. Hakina kitufe chake cha mkato kwa chaguomsingi.

`omarchy toggle screensaver` ndiyo inayozima cha kutofanya kazi, ikiwa ungependa kwenda moja kwa moja kutoka kufanya kazi hadi kufungiwa.

Nembo inayochora ni yako kubadilisha, chini ya _Appearance > Branding > Screensaver_. Pakia png au svg na Omarchy huibadilisha kuwa ASCII. Tazama [kuweka chapa](42-branding.md).

Hiyo inaitwa Terminal Effects, na ndiyo chaguomsingi, lakini siyo pekee. Chagua _Medusa_ chini ya _Appearance > Screensaver_ kwa nguruwe wa baharini wenye uwazi nusu wanaoogelea kuelekea kwenye mwanga, katika rangi za mandhari yako. Kuchagua moja huionyesha mara moja.

_Install_ chini ya orodha huongeza moja kutoka kwenye hazina ya git (`omarchy screensaver install <url>`), na _Update_ na _Remove_ huonekana mara unapokuwa na zako mwenyewe. Au mruhusu wakala wako atengeneze moja kutoka mwanzo: omba toasters zinazopaa, uwanja wa nyota, au chochote unachokikumbuka kwa upendo, na ujuzi wa omarchy-make-screensaver huichukua kutoka hapo. Kihifadhi skrini kilichotengenezwa na mtu mwingine ni msimbo unaofanya kazi kwenye mashine yako, kama [programu-jalizi](46-shell-plugins.md), kwa hivyo sakinisha kutoka kwa watu unaowaamini. Kwenye mashine isiyo na GPU ya kuchora nayo, kama mashine pepe nyingi, Omarchy huonyesha Terminal Effects chochote ulichochagua.

### Skrini ya kufunga

`Super + Ctrl + L` hufunga mashine. Hiyo huendesha skrini ya kufunga kutoka kwenye shell ya Omarchy, huzima onyesho, huweka upya mpangilio wako wa kibodi hadi wa kwanza ili usiandike nenosiri lako kwa alfabeti isiyo sahihi, na, ikiwa unaiendesha, hufunga 1Password wakati wa kutoka.

Skrini ya kufunga huchukua nenosiri, na pia itachukua alama ya kidole mara tu unapoiweka. Hilo, na njia nyingine za kujithibitisha, zimefafanuliwa katika [uthibitishaji wa vifaa](38-hardware-authentication.md).

`omarchy lock screen layout` huchagua jinsi inavyoonekana: `field` kwa uwanja wa nenosiri pekee, `clock` kwa saa kubwa juu yake, `corner` kwa saa ndogo kwenye kona, au `splash` kwa skrini ile ile inayofungua kiendeshi chako. `omarchy lock screen blur off` huacha mandharinyuma makali, na `omarchy-shell lock preview` huonyesha matokeo bila kufunga. Baadhi ya mandhari huja na skrini yao ya kufunga, na yako hurudi unapobadilisha hadi mandhari inayofuata. Ukichagua mwonekano mwingine juu yake, `omarchy lock screen layout theme` hurudi kwa ya mandhari.
