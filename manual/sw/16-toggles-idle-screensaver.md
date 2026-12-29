# Vigeuzi, Kutotenda & Kiokoa Skrini

Mengi ya unayobadilisha siku hadi siku si mpangilio hasa. Ni hali unayoiwasha kwa saa moja kisha kuizima tena: mwanga wa usiku unapofanya kazi hadi usiku wa manane, usinisumbue unapowasilisha, kaa macho unapotazama kitu. Omarchy huziita vigeuzi, na vyote hufanya kazi kwa njia moja: kitufe cha haraka, kiingilio cha menyu, na amri, vyote vikigusa swichi moja.

Sura hii pia inashughulikia kinachotokea unapoondoka: kiokoa skrini, kufunga kwa kutotenda, na skrini ya kufunga.

### Menyu ya vigeuzi

`Super + Ctrl + O` hufungua _Trigger > Toggle_ moja kwa moja, au unaweza kwenda huko kutoka menyu ya Omarchy (`Super + Space`). Swichi za jinsi eneo-kazi linavyoonekana ziko karibu nayo, chini ya _Appearance_.

Kutoka kwenye terminal, swichi zile zile ni `omarchy toggle <thing>`. Endesha `omarchy toggle` peke yake kuona kikundi kizima.

| Kigeuzi | Kitufe cha haraka | Amri |
| ------ | ------ | ------- |
| Mwanga wa usiku | — | `omarchy toggle nightlight` |
| Nyamazisha arifa | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Kaa macho (hakuna kufunga kwa kutotenda) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kunasa kuanguka | — | `omarchy toggle crash-capture` |
| Kiokoa skrini | — | `omarchy toggle screensaver` |
| Usawazishaji wa mandhari wa [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Upau wa juu | `Super + Shift + Space` | `omarchy toggle bar` |
| Eneo-kazi la skrini nzima (hakuna upau, hakuna mapengo) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animisheni, ukungu na vivuli | — | `omarchy toggle animations` |
| Padi ya mguso | Kitufe cha `Touchpad Toggle` | `omarchy device touchpad` |
| Skrini ya mguso | — | `omarchy device touchscreen` |
| Sitisha | — | `omarchy toggle suspend` |
| GPU mseto | — | `omarchy device gpu hybrid` |

Swichi za padi ya mguso, skrini ya mguso, na GPU mseto huishi chini ya _Trigger > Hardware_ (`Super + Ctrl + H`) badala ya chini ya Toggle, kwa kuwa huonekana tu unapokuwa kweli na vifaa hivyo. Padi ya mguso au skrini ya mguso unayoizima hubaki imezimwa baada ya kuwasha upya.

_Appearance_ hushikilia upau wa juu (chini ya _Menu Bar_) na animisheni, pamoja na vitu vichache ambavyo si amri za `omarchy toggle` lakini hutenda vivyo hivyo: asilimia ya betri kwenye upau wa juu, mpangilio chaguo-msingi wa eneo la kazi, na chini ya _Windows_, mapengo ya madirisha (`Super + Shift + Backspace`) na uwiano wa mraba wa dirisha 1 (`Super + Ctrl + Backspace`).

Eneo-kazi linapokuwa halina GPU ya kuchora nayo na hulazimika kuchora kwenye CPU badala yake, kama kwenye Mac ambazo GPU yake haijaungwa mkono bado, kwenye mashine pepe nyingi, au kiendeshi cha grafiki kinaposhindwa kupakia, Omarchy huzima animisheni, ukungu na vivuli kwa kipindi hicho na kukuambia mara moja kwa arifa. _Appearance > Animations On_ huzirejesha, na Omarchy hukumbuka hilo kwa vipindi vijavyo pia.

Kuangalia kigeuzi kutoka kwenye script, tumia `omarchy toggle enabled`, ambayo hujibu kwa msimbo wake wa kutoka:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Vigeuzi vingi ni faili ya bendera chini ya `~/.local/state/omarchy/toggles/`. Bendera hizo zimepewa majina ya hali ya kuzimwa (`screensaver-off`, `suspend-off`, `bar-off`), kwa hiyo kuwepo kwake kunamaanisha kipengele kimezimwa.

### Viashiria kwenye upau wa juu

Hali inapowashwa, unapata glifu ndogo katikati ya upau wa juu karibu na saa. Ibofye kurudisha hali hiyo kuzimwa. Tazama [viashiria](09-the-top-bar.md#indicators) kwa maana ya kila kimoja na jinsi ya kuviweka vionekane daima.

### Mwanga wa usiku

Mwanga wa usiku hupasha skrini joto hadi 4000K, na kuugeuza tena huirudisha hadi 6500K. Uwashe kutoka menyu ya vigeuzi (`Super + Ctrl + O`) au kwa `omarchy toggle nightlight`. Unaendeshwa na programu inayoitwa hyprsunset, ambayo kigeuzi hukuanzishia ikiwa haijaanza tayari.

Kwa chaguo-msingi, skrini hubaki haijaguswa hadi uombe joto. Ikiwa ungependa ibadilike kwa saa, fungua _Setup > Config > Hyprsunset_ na ubadilishe wasifu na wasifu wa muda:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kisha anzisha hyprsunset unapoingia kwa kuongeza `o.launch_on_start("hyprsunset")` kwenye `~/.config/hypr/autostart.lua`. Jozi ya 4000K/6500K inayotumiwa na kigeuzi ni thabiti, kwa hiyo _Setup > Config > Hyprsunset_ pia ndipo pa kwenda ikiwa unataka joto tofauti.

### Usinisumbue

`Super + Ctrl + Alt + ,` hunyamazisha arifa, na kiashiria cha kengele iliyokatwa hukaa kwenye upau wa juu ikiwa imewashwa. Hakuna kinachopotea: arifa zilizonyamazishwa hushikiliwa, na `Super + Shift + Alt + ,` hurudisha chache za mwisho kwenye skrini. Tazama [kunyamazisha arifa](12-notices.md#silencing-notifications) kwa kinachoendelea kupita.

### Kutotenda

Unapoacha kutumia mashine, kiokoa skrini huanza baada ya dakika mbili na nusu na skrini hujifunga baada ya tano. Muda huo ni block ya kiwango cha juu ya `idle` katika `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Namba zote mbili ni sekunde zinazohesabiwa kutoka wakati ulipoacha kutenda, si kutoka kwa kila moja. Kwa hiyo kwa chaguo-msingi, skrini ya kufunga huchukua nafasi baada ya dakika tano, iwe kiokoa skrini kiliendeshwa au la. Hifadhi faili na shell huchukua muda mpya mara moja.

Ukiondoa kiokoa skrini kabla ya tarehe ya mwisho ya kufunga, hiyo huhesabika kama shughuli na kufunga kunakosubiri hubatilishwa. Hufungiwi nje kwa kuangalia mashine yako mara moja.

Kuacha kufunga kwa kutotenda kabisa, `Super + Ctrl + I` (au `omarchy toggle idle`) huwasha kaa macho, na kiashiria cha kikombe cha kahawa huonekana kwenye upau wa juu. Hicho ndicho cha kubofya kabla ya wasilisho refu au build unayotaka kutazama. Kibofye tena kurudi kawaida. `omarchy toggle idle status` huchapisha hali ya sasa kama JSON ikiwa unaihitaji kutoka kwenye script.

Hii ni kuhusu kufunga na kiokoa skrini, si nishati. Usitishaji na hibernation zina usanidi wao wenyewe katika [usingizi wa mfumo](37-system-sleep.md).

### Kiokoa skrini

Kiokoa skrini cha Omarchy ni sanaa ya ASCII inayoendeshwa kupitia athari za maandishi za nasibu, mfano mmoja kwa kila kifuatiliaji. Kitufe chochote, kubofya, kusogeza au mwendo wa kipanya huifunga.

Unaweza kukianzisha unapotaka kutoka _System > Screensaver_ (`Super + Esc` hufungua menyu ya System), ambayo hukilazimisha kupanda hata kama umezima kiokoa skrini cha kutotenda. Hakina kitufe chake cha haraka kwa chaguo-msingi.

`omarchy toggle screensaver` ndicho kinachozima cha kutotenda, ikiwa ungependa kwenda moja kwa moja kutoka kufanya kazi hadi kufungiwa.

Nembo inayochora ni yako kubadilisha, chini ya _Appearance > Branding > Screensaver_. Pakia png au svg na Omarchy huibadilisha kuwa ASCII. Tazama [chapa](42-branding.md).

Hicho kinaitwa Terminal Effects, na ndicho chaguo-msingi, lakini si chenyewe pekee. Chagua _Medusa_ chini ya _Appearance > Screensaver_ kwa medusa wenye uwazi wanaoogelea kuelekea kwenye mwanga, kwa rangi za mandhari yako. Kuchagua kimoja hukionyesha mara moja.

_Install_ chini ya orodha huongeza kimoja kutoka hazina ya git (`omarchy screensaver install <url>`), na _Update_ na _Remove_ huonekana ukishakuwa na vyako mwenyewe. Au mwache wakala wako atengeneze kimoja kutoka mwanzo: omba tosta zinazoruka, uwanja wa nyota, au chochote unachokikumbuka kwa upendo, na ujuzi wa omarchy-make-screensaver huchukua kutoka hapo. Kiokoa skrini kilichotengenezwa na mtu mwingine ni msimbo unaoendeshwa kwenye mashine yako, kama [programu-jalizi](46-shell-plugins.md), kwa hiyo sakinisha kutoka kwa watu unaowaamini. Kwenye mashine isiyo na GPU ya kuchora nayo, kama mashine pepe nyingi, Omarchy huonyesha Terminal Effects chochote ulichochagua.

### Skrini ya kufunga

`Super + Ctrl + L` hufunga mashine. Hiyo huendesha skrini ya kufunga kutoka shell ya Omarchy, huzima onyesho, huweka upya mpangilio wa kibodi yako kuwa wa kwanza ili usiandike nenosiri lako kwa alfabeti isiyo sahihi, na, ikiwa unaiendesha, hufunga 1Password njiani kutoka.

Skrini ya kufunga huchukua nenosiri, na itachukua alama ya kidole pia ukishaweka moja. Hilo, na njia nyingine za kujithibitisha, zimefafanuliwa katika [uthibitishaji wa vifaa](38-hardware-authentication.md).

`omarchy lock screen layout` huchagua jinsi inavyoonekana: `field` kwa uwanja wa nenosiri pekee, `clock` kwa saa kubwa juu yake, `corner` kwa saa ndogo kwenye kona, au `splash` kwa skrini ile ile inayofungua kiendeshi chako. `omarchy lock screen blur off` huacha mandhari ya nyuma makali, na `omarchy-shell lock preview` huonyesha matokeo bila kufunga. Baadhi ya mandhari huja na skrini yao ya kufunga, na yako hurudi unapobadili kwenda mandhari inayofuata.
