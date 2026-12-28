# Upau wa Juu

Ukanda ulio juu ya skrini yako ni upau wa juu. Unaonyesha nafasi zako za kazi, saa, na hali ya sauti, mtandao, betri na mengineyo, na kila aikoni iliyo juu yake hufungua paneli ambapo unabadilisha vitu hivyo. Ni sehemu pekee ya eneo-kazi ambayo ipo kwenye skrini kila wakati, kwa hiyo inafaa kujua glyph hizo ndogo zote zinafanya nini.

Upau wa juu ni sehemu ya shell ya Omarchy, programu moja ambayo pia huchora menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Ndiyo sababu inaendana kikamilifu na kila kitu kingine na ndiyo sababu paneli hufunguka mara moja badala ya kuwasha programu mpya.

## Kilichopo juu yake kwa chaguo-msingi

Upau wa juu una sehemu tatu:

- **Kushoto:** nembo ya Omarchy (ambayo hufungua menyu ya Omarchy) na viashiria vya nafasi za kazi.
- **Katikati:** [viashiria](#indicators) vya hali, saa, Elsewhen (saa ya dunia), hali ya hewa, na beji ya sasisho la Omarchy.
- **Kulia:** trei ya mfumo (aikoni kutoka kwa programu zinazoendeshwa), mpangilio wa kibodi, mawakala, bluetooth, sauti, mtandao, skrini, na nishati.

![Kushoto kwa upau wa juu: nembo ya Omarchy na nambari za nafasi za kazi](images/top-bar-left.webp)
![Katikati ya upau wa juu: viashiria vya hali, saa, saa ya dunia, na hali ya hewa](images/top-bar-center.webp)

![Kulia kwa upau wa juu: trei, kisha mawakala, bluetooth, sauti, skrini, mtandao, na nishati](images/top-bar-right.webp)

Baadhi ya hizo huonekana tu zinapokuwa na jambo la kusema:

- Mpangilio wa kibodi huonekana tu ikiwa umesanidi mpangilio au mbinu ya ingizo zaidi ya moja.
- Beji ya sasisho huonekana tu kunapokuwa na sasisho la Omarchy linalosubiri.
- Wijeti ya kamera huonekana kulia wakati kamera yako ya wavuti inatumika, ikiwa na gamma, contrast, na saturation kwa picha yake.
- Wijeti ya Shure MV7+ huonekana kulia wakati maikrofoni hiyo imechomekwa.

## Kubofya huku na huko

Karibu kila wijeti hufanya jambo fulani kwa kubofya kushoto, kulia, na katikati, na kadhaa hujibu kusogeza. Hii ndiyo sehemu ambayo watu huikosa: vitufe vya kulia na katikati ndipo vitu vingi vizuri hujificha.

| Wijeti | Kushoto | Kulia | Katikati / sogeza |
| --- | --- | --- | --- |
| Menyu | Menyu ya Omarchy | Terminal mpya | — |
| Nafasi za kazi | Lenga nafasi hiyo ya kazi kwenye monita hii | — | Sogeza: nafasi ya kazi inayofuata/iliyotangulia |
| Saa | Dirisha ibukizi la kalenda | Badilisha umbizo la lebo kwa mzunguko | Katikati: kichagua saa za eneo |
| Saa ya dunia | Paneli ya saa ya dunia | Onyesha upya | Katikati: onyesha upya |
| Hali ya hewa | Dirisha ibukizi la utabiri | Hali ya hewa kamili kama arifa | Katikati: onyesha upya |
| Sauti | Paneli ya sauti | Nyamazisha | Katikati: paneli · sogeza: sauti |
| Maikrofoni | Nyamazisha maikrofoni | — | Katikati: paneli ya sauti · sogeza: sauti ya ingizo |
| Mtandao | Paneli ya mtandao | — | — |
| Bluetooth | Paneli ya Bluetooth | Washa/zima redio | — |
| Skrini | Paneli ya skrini | — | Sogeza: mwangaza |
| Nishati | Paneli ya nishati | Washa/zima asilimia ya betri | — |
| Media | Cheza/sitisha | Dirisha ibukizi la picha ya jalada | Katikati: inayofuata · sogeza: iliyotangulia/inayofuata |
| Mawakala | Paneli ya mawakala | Fungua wakala wako | Katikati: onyesha upya matumizi |
| Trei | Elea ili kufunua droo | Bofya kulia kwenye chevron ili kusimamia | — |
| Sasisho la Omarchy | Endesha sasisho | — | — |

Si kila kitu kilicho kwenye jedwali hilo kipo kwenye upau wako wa juu kuanzia mwanzo. Wijeti ya media (kinachochezwa sasa, ikiwa na wimbo na msanii vinavyosogeza) na wijeti ya maikrofoni zote mbili zimejengwa ndani lakini zimezimwa kwa chaguo-msingi. Ziwongeze ukizitaka, kama ilivyoelezwa chini ya [kupanga upya upau](#rearranging-the-bar).

## Paneli

Kubofya aikoni kwenye upau wa juu hufungua paneli, ambayo ni dirisha ibukizi halisi lenye slaida, orodha, na urambazaji wa kibodi badala ya kidokezo. Kila moja pia ina kitufe cha mkato, kwa hiyo hutawahi kulazimika kulenga glyph ya pikseli 16:

| Kitufe cha mkato | Paneli |
| --- | --- |
| `Super + Ctrl + A` | Sauti |
| `Super + Ctrl + N` | Mtandao |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skrini |
| `Super + Ctrl + P` | Nishati |
| `Super + Ctrl + Alt + D` | Kalenda |
| `Super + Ctrl + Alt + E` | Saa ya dunia |
| `Super + Ctrl + X` | Mawakala |
| `Super + Ctrl + 1-9` | Washa/zima paneli ya n katika sehemu ya kulia |

Bluetooth, Audio, Display, na Power pia zipo kwenye menyu ya Omarchy chini ya _Setup > Hardware_, na Wi-Fi chini ya _Setup > Network_, kila moja kwa muda wote ambao aikoni yake ipo kwenye upau.

Paneli si visomaji tu. Ndipo unapofanya jambo lenyewe hasa:

- **Audio** ina slaida kuu ya sauti, kichagua kifaa cha toweo, na kichanganya cha kila programu, kwa hiyo unaweza kupunguza sauti ya kichupo hicho kimoja cha kivinjari bila kugusa kila kitu kingine.
- **Network** hutafuta Wi-Fi, huonyesha nguvu ya ishara, huunganisha, na hukuruhusu kuchagua mtoa huduma wa DNS.
- **Bluetooth** huorodhesha vifaa vyako vikiwa na unganisha/tenganisha na viwango vya betri. Kuoanisha kifaa kipya kumeelezwa chini ya [sauti na Bluetooth](#sound-and-bluetooth).
- **Power** huonyesha chaji ya betri yako, ukubwa wake, na afya yake, na kiasi cha betri ambacho usingizi wa mwisho ulitumia. Huchora chati ya saa 24 zilizopita za kiwango cha betri na muda uliotumia nishati ya ukutani (elea juu ya saa ili kuona ilichotumia) pamoja na muda wako wa kuwasha skrini. Pia hupunguza kuchaji ili kuhifadhi betri (ikiwa na kujaza mara moja hadi 100% kwa unaposafiri), na hubadilisha profaili za nishati (inakumbuka chaguo tofauti kwa betri na AC).
- **Display** huonyesha skrini moja kwa wakati, ikiwa na mwangaza wake, ukubwa wa maandishi, scale, resolution, na refresh rate. Ukiwa na skrini zaidi ya moja, ramani iliyo chini huonyesha zote kwa ukubwa wao wa jamaa: buruta moja karibu na nyingine ili kuzipanga, bofya kulia moja ili kuizungusha, au badilisha mpangilio mzima kati ya Extend na Mirror. Tazama [monita](34-monitors.md) kwa zaidi.
- **Clock** hufungua gridi ya mwezi yenye nambari za wiki za ISO na hatua za kusogeza mwezi.
- **World clock** huweka safu kwa kila jiji, ikiwa na hali yake ya hewa na jinsi siku yake inavyoendelea. Utafutaji hupata miji pamoja na saa za eneo, kwa hiyo Fort Lauderdale ni Fort Lauderdale na si New York. Ikiwa mstari ulio juu unataja jiji lisilo sahihi, ubofye na useme ulipo. Chagua mahali katika saa nyingine ya eneo na saa ya mfumo huhamia huko pia, jambo ambalo ni muhimu unaposafiri. Elea juu ya jiji na ubofye kitufe cha mtu ili kusema ni nani anayeishi huko: majina ya kawaida, au vitambulisho vya GitHub vya `@` ili kuleta nyuso zao pamoja nayo.

Kila paneli hutumia kibodi pamoja na kipanya: mishale husogeza, `Return` huwasha, `Tab` husogea hadi paneli ya jirani, na `Esc` hufunga.

`Super + Ctrl + 1-9` huhesabu paneli kutoka kushoto kwenda kulia katika sehemu ya kulia, ikiruka trei kwa kuwa haina paneli yake yenyewe. Kwa hiyo nambari inaendana na aikoni ambayo ungeilenga.

### Tailscale na Dropbox

Wijeti mbili zaidi huonekana kwenye upau wa juu tu baada ya kusakinisha huduma inayolingana kutoka _Install > Service_, na zote mbili hufanya zaidi ya kuripoti hali. Tazama [programu na huduma za kibiashara](22-commercial-apps-services.md) kwa huduma zenyewe.

Paneli ya **Tailscale** huunganisha na kutenganisha tailnet yako (mtandao wa faragha ambao Tailscale huutengeneza kwa mashine zako), hubadilisha kati ya akaunti, na huchagua exit node, mashine ambayo trafiki yako ya intaneti hutokea kupitia kwayo (mashine zako mwenyewe na maeneo ya Mullvad yote huonekana kwenye orodha hiyo).

Pia huvinjari mashine zako. Ukiwa umechagua moja, `s` huitumia faili kupitia Taildrop, uhamishaji wa faili wa Tailscale, ambayo ndiyo njia ya haraka zaidi ya kusogeza faili hadi kwenye simu yako au laptop nyingine. `c` hunakili IP ya mashine, `n` jina lake, na `d` jina lake kamili la DNS. Pia kuna kitufe cha kutuma kwenye kila safu ya mashine, ikiwa unapendelea kubofya. Jambo hilohilo kutoka kwenye terminal ni `omarchy tailscale send <machine> [file...]`. Tazama [mtandao](36-networking.md) kwa zaidi.

Paneli ya **Dropbox** hushughulikia kuingia, huonyesha ni kiasi gani cha hifadhi umetumia, na huorodhesha faili zilizosawazishwa hivi karibuni.

Kuondoa huduma yoyote kati ya hizo huirudisha wijeti yake kutoka kwenye upau wa juu.

## Sauti na Bluetooth

Paneli mbili hushughulikia kila kitu kuhusu unachosikia na kinachokusikia: Audio kwa `Super + Ctrl + A` na Bluetooth kwa `Super + Ctrl + B`. Zote mbili pia hufunguka kutoka kwenye aikoni zao kwenye upau wa juu.

### Kuunganisha vipokea sauti vya masikioni, spika, vipanya, na kibodi za Bluetooth

1. Weka kifaa katika hali ya kuoanisha. Hiyo kwa kawaida ni kubonyeza kwa muda mrefu kitufe chake cha kuwasha au cha Bluetooth hadi taa inawaka.
2. Fungua paneli ya Bluetooth kwa `Super + Ctrl + B`. Inatafuta mara tu inapofunguka. Ikiwa Bluetooth imezimwa, iwashe kwenye paneli kwanza.
3. Tafuta kifaa chini ya _AVAILABLE_ na ubonyeze _Pair_.

Hiyo ndiyo yote. Kifaa husogea juu hadi _CONNECTED_, na kuanzia hapo huunganika tena chenyewe kinapowashwa karibu. Kinabaki kwenye paneli chini ya _PAIRED_ wakati kiko mbali, ambapo unaweza _Connect_ kwa mkono, _Disconnect_, au _Forget_ ili kuanza upya.

Ikiwa sauti inaendelea kutoka kwenye laptop baada ya vipokea sauti vya masikioni kuunganika, vichague kama toweo kwenye paneli ya Audio.

### Kuchagua mahali sauti inapotoka na inapoingia

Paneli ya Audio ina sehemu tatu:

- _OUTPUT_ ina sauti, na kila mahali ambapo sauti inaweza kwenda: spika za laptop, vipokea sauti vya masikioni, monita kupitia HDMI, spika ya Bluetooth. Bofya moja ili kutuma kila kitu huko, ikijumuisha kinachochezwa tayari. AirPods zenye kughairi kelele pia huonyesha betri yao na hali tatu za kusikiliza hapa: _Noiseless_ huzuia dunia ya nje, _Adaptive_ hujirekebisha kulingana nayo, na _Transparent_ huiruhusu kuingia.
- _INPUT_ hufanya hilohilo kwa maikrofoni.
- _SOURCES_ huorodhesha kila programu inayotengeneza sauti hivi sasa ikiwa na sauti yake yenyewe, kwa hiyo unaweza kupunguza kichupo kimoja cha kivinjari au mchezo bila kugusa mengineyo. Huonekana tu wakati kuna kitu kinachochezwa.

Kwenye kibodi, vitufe vya sauti na kunyamazisha hufanya unachotarajia, na `Alt` pamoja na sauti juu au chini husogeza kwa hatua ndogo zaidi. `Shift + Mute` huruka hadi toweo linalofuata, ambayo ndiyo njia ya haraka ya kubadilisha kati ya spika na vipokea sauti vya masikioni. Kitufe cha kunyamazisha maikrofoni hunyamazisha maikrofoni.

### Kutoka kwenye terminal

| Amri | Inafanya nini |
| --- | --- |
| `omarchy bluetooth status` | Ikiwa Bluetooth imewashwa, na kilichounganishwa |
| `omarchy bluetooth on`, `off`, `toggle` | Redio ya Bluetooth, inayokumbukwa baada ya kuwasha upya |
| `omarchy bluetooth scan` | Tafuta vifaa vya karibu |
| `omarchy bluetooth pair "AirPods Pro"` | Oanisha, amini, na unganisha kifaa, kwa jina au anwani |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sawa na vitufe vya paneli |
| `omarchy audio output switch` | Ruka hadi toweo linalofuata |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Sauti, au `+1` na `-1` kwa hatua ndogo |
| `omarchy audio input mute` | Nyamazisha au ondoa unyamazishaji wa maikrofoni |

Ikiwa sauti au Bluetooth zitaacha kufanya kazi kabisa, tazama [utatuzi wa matatizo](50-troubleshooting.md).

## Viashiria

Kikundi kidogo katikati ni wijeti ya viashiria. Hizi ni glyph za hali kwa modi ulizowasha: usisumbue, mwanga wa usiku, [kikumbusho](13-reminders.md) kilichopangwa kwenye foleni, rekodi ya skrini inayoendelea, na kaa macho, pamoja na maonyo, mekundu katika mandhari mengi, wakati sudo isiyo na nenosiri au [kuingia bila nenosiri](49-security.md#passwordless-login) imewashwa. Huwaka wakati modi inafanya kazi na vinginevyo hubaki mbali na njia. Elea pembeni mwao tu, mahali ambapo zisizofanya kazi zingekaa, na hizo huonekana zikiwa zimefifia, kwa hiyo unaweza kubofya moja ili kuiwasha bila kujua kitufe chake cha mkato. Kubofya inayofanya kazi huizima tena. Nyingine moja ni ya hali tu: kipindi cha mbali huwaka chekundu wakati mtu ameunganishwa na mashine hii kupitia gliff. Modi zenyewe zimeelezwa katika [vigeuza](16-toggles-idle-screensaver.md).

Wakati [Omarchy Dictation](15-text-extraction-dictation.md) inasikiliza, maikrofoni huonekana kwenye upau. Ibofye ili kusimamisha kurekodi na kubandika maandishi.

Ikiwa unapendelea ziwe zinaonekana kila wakati, weka `alwaysShow` kuwa `true` kwenye ingizo la `omarchy.indicators` katika [faili ya usanidi](#the-config-file). Na ikiwa unajali baadhi tu kati yazo, orodhesha unazozitaka katika `items`: `["Dnd", "Reminder", "NightLight"]`. Unaweza kuwa na wijeti ya viashiria zaidi ya moja, kwa hiyo sehemu tofauti zinaweza kuonyesha vikundi tofauti vidogo.

## Kupanga upya upau

Hulazimiki kufungua faili ya usanidi ili kusogeza vitu. Unafanya hivyo kwa kipanya:

- **Sogeza upau.** Kamata sehemu tupu ya upau karibu na katikati na uiburute kuelekea ukingo mwingine wa skrini, na upau husogea huko. Kushoto, kulia, juu, au chini zote hufanya kazi, na kila wijeti hujirekebisha (mipau wima hurudi kwenye maumbo mafupi ya aikoni pekee). Kubofya-na-kushikilia huanzisha buruta hilohilo.
- **Badilisha mandharinyuma yake.** Bofya kushoto mara mbili kwenye nafasi hilohilo tupu ili kuzungusha mandharinyuma ya upau kutoka clear hadi glassy hadi opaque.
- **Sogeza wijeti.** Buruta wijeti yoyote ili kuipanga upya au kuitupa katika sehemu nyingine. Wijeti nyingine huteleza kando ili kufanya nafasi mahali itakapotua.

Katikati ya upau ni kisanduku: chochote kilicho ndani yake hubaki katikati kama kikundi kimoja, na wijeti zilizo pande zote mbili zake huning'inia kutoka kwenye kingo zake. Wakati unaburuta wijeti kisanduku huonekana kama muhtasari, au mstari unaovuka upau wakati kiko tupu, na unaweza kutupa ndani yake au pembeni mwake. Wakati tupa lingetua kwenye kisanduku, kisanduku hukua ili kuichukua wijeti ndani.

Wijeti unayoitaka karibu lakini si kila wakati ionekane inaweza kwenda kwenye droo ya trei: iburute hadi kwenye trei, na droo hufunguka ili kuichukua. Inakaa huko baada ya aikoni za programu, huonekana wakati wowote droo inapoonekana, na huweka droo yake wazi wakati paneli yake iko juu. Iburute tena nje hadi kwenye upau ili kuirudisha.

Ikiwa unapendelea kuchagua kutoka kwenye menyu, _Appearance > Menu Bar_ ina nafasi, na _Background_ huchagua jinsi upau unavyochorwa: _Opaque_, _Glassy_ (inayoona kupitia, ikiwa na kilicho nyuma yake kikiwa kimefifishwa), au _Clear_.

Vitu hivihivyo vina amri, ambayo ndiyo unayoitaka kwa mpangilio wa [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Kuongeza au kuondoa wijeti kabisa, tumia amri za plugin. `omarchy plugin list` huchapisha kila wijeti ambayo shell inaijua ikiwa na id yake, na kisha:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Upau wa kazi au upau wa menyu

Wijeti nyingine tatu zimejengwa ndani na zimezimwa kwa chaguo-msingi, kwa upau unaofanya kazi kama ule wa kwenye kompyuta uliyotoka. Huonekana kwenye upau ulio juu au chini.

| Wijeti | Ni nini | Iwashe |
| --- | --- | --- |
| Orodha ya madirisha | Madirisha ya nafasi ya kazi kwa aikoni na kichwa. Bofya moja ili kuilenga, au kupunguza uliyo ndani yake; bofya katikati huifunga | `omarchy plugin enable omarchy.window-list` |
| Upau wa menyu | Menyu za programu uliyo ndani yake na madirisha yake, na moja ya mfumo wakati menyu ya Omarchy haipo kwenye upau | `omarchy plugin enable omarchy.menu-bar` |
| Kichwa cha skrini | Toleo la Omarchy na kumbukumbu iliyo wazi | `omarchy plugin enable omarchy.screen-title` |

Orodha ya madirisha na upau wa menyu pia hurudisha madirisha yaliyopunguzwa. Bila mojawapo, dock iliyozimwa hutoka wakati dirisha limepunguzwa.

Menyu ya Omarchy inaweza kubeba neno pembeni mwa nembo yake, kama vile Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Kuficha upau

`Super + Shift + Space` huwasha na kuzima upau. Paneli na vitufe vya mkato vinaendelea kufanya kazi, unarudishiwa tu pikseli. Pia ipo kwenye menyu chini ya _Appearance > Menu Bar > Hide_.

## Faili ya usanidi

Yote huhifadhiwa katika `~/.config/omarchy/shell.json`, chini ya ufunguo wa `bar`. Hapa kuna toleo lililopunguzwa:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Kila wijeti ni ingizo moja katika mojawapo ya safu tano za mpangilio, na mipangilio yake hukaa ndani ya ingizo hilo. Hakuna faili tofauti ya mipangilio na hakuna kitu kidogo cha `config`. `format` ya saa, `formatAlt` (ambayo kubofya kulia huzungusha hadi kwayo), na `verticalFormat` zote huishi pale pale kwenye `{ "id": "omarchy.clock" }`.

`center` ni kisanduku kilicho katikati ya upau: kila kitu kilicho ndani yake kimewekwa katikati ya skrini kama kikundi kimoja. `centerBegin` na `centerEnd` huning'inia pande zote mbili za kisanduku, ambayo ndiyo jinsi saa inavyobaki katikati hasa hata hali ya hewa na beji ya sasisho zinapokuja na kwenda. Weka wijeti zaidi ya moja katika `center` na huwekwa katikati pamoja; kiache tupu na `centerBegin` na `centerEnd` hukutana katikati ya upau.

Kanuni moja inayofaa kuijua kwa moyo: **mara tu unapokuwa na `shell.json` yako mwenyewe, ndiyo inayohesabika**. Hadi unapobinafsisha kitu chochote, shell husoma faili chaguo-msingi ya Omarchy. Wakati tu unapoburuta wijeti, kuendesha `omarchy bar`, au kuhariri faili mwenyewe, inakuwa yako. Omarchy haiunganishi chaguo-msingi zake katika faili yako, kwa hiyo wijeti mpya chaguo-msingi katika matoleo yajayo ya Omarchy hazitaonekana kwenye upau wako kiotomatiki. `omarchy bar defaults` hurudisha mpangilio uliotolewa wakati wowote unapotaka kuanza upya kabisa.

Faili hilihilo pia hushikilia muda wako wa kutofanya kazi katika kiwango cha juu, nje ya ufunguo wa `bar`. Tazama [muda wa kutofanya kazi](16-toggles-idle-screensaver.md#idle).
