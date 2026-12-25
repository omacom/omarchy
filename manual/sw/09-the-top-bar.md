# Upau wa Juu

Ukanda ulio juu ya skrini yako ni upau wa juu. Unaonyesha nafasi zako za kazi, saa, na hali ya sauti, mtandao, betri na mengine, na kila aikoni iliyo juu yake hufungua paneli ambapo unabadilisha vitu hivyo. Ni sehemu pekee ya dawati ambayo iko kwenye skrini kila wakati, kwa hiyo inafaa kujua glyph hizo ndogo zote zinafanya nini.

Upau wa juu ni sehemu ya shell ya Omarchy, programu moja ambayo pia huchora menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Ndiyo sababu inaendana kikamilifu kwa mwonekano na kila kitu kingine na ndiyo sababu paneli hufunguka mara moja badala ya kuanzisha programu mpya.

## Kilicho juu yake kwa chaguo-msingi

Upau wa juu una sehemu tatu:

- **Kushoto:** nembo ya Omarchy (ambayo hufungua menyu ya Omarchy) na viashiria vya nafasi za kazi.
- **Katikati:** [viashiria](#indicators) vya hali, saa, Elsewhen (saa ya dunia), hali ya hewa, na beji ya sasisho la Omarchy.
- **Kulia:** trei ya mfumo (aikoni kutoka programu zinazoendeshwa), mpangilio wa kibodi, mawakala, bluetooth, sauti, mtandao, onyesho, na nishati.

![Kushoto kwa upau wa juu: nembo ya Omarchy na nambari za nafasi za kazi](images/top-bar-left.webp)
![Katikati kwa upau wa juu: viashiria vya hali, saa, saa ya dunia, na hali ya hewa](images/top-bar-center.webp)

![Kulia kwa upau wa juu: trei, kisha mawakala, bluetooth, sauti, onyesho, mtandao, na nishati](images/top-bar-right.webp)

Baadhi ya hizo huonekana tu zinapokuwa na jambo la kusema:

- Mpangilio wa kibodi huonekana tu ikiwa umesanidi mpangilio au mbinu ya ingizo zaidi ya moja.
- Beji ya sasisho huonekana tu wakati kuna sasisho la Omarchy linalosubiri.
- Wijeti ya kamera huonekana kulia wakati kamera yako ya wavuti inatumika, ikiwa na gamma, contrast, na saturation kwa picha yake.
- Wijeti ya Shure MV7+ huonekana kulia wakati maikrofoni hiyo imechomekwa.

## Kubofya huku na huko

Takriban kila wijeti hufanya jambo fulani kwa kubofya kushoto, kulia, na katikati, na kadhaa huitikia kusogeza. Hii ndiyo sehemu ambayo watu huikosa: vitufe vya kulia na vya katikati ndipo mengi ya mambo mazuri yamejificha.

| Wijeti | Kushoto | Kulia | Katikati / kusogeza |
| --- | --- | --- | --- |
| Menyu | Menyu ya Omarchy | Terminal mpya | — |
| Nafasi za kazi | Lenga nafasi hiyo ya kazi kwenye kifuatiliaji hiki | — | Sogeza: nafasi ya kazi inayofuata/ilitangulia |
| Saa | Dirisha ibukizi la kalenda | Zungusha muundo wa lebo | Katikati: kichagua eneo la saa |
| Saa ya dunia | Paneli ya saa ya dunia | Onyesha upya | Katikati: onyesha upya |
| Hali ya hewa | Dirisha ibukizi la utabiri | Hali ya hewa kamili kama arifa | Katikati: onyesha upya |
| Sauti | Paneli ya sauti | Nyamazisha | Katikati: paneli · sogeza: sauti |
| Maikrofoni | Nyamazisha maikrofoni | — | Katikati: paneli ya sauti · sogeza: sauti ya ingizo |
| Mtandao | Paneli ya mtandao | — | — |
| Bluetooth | Paneli ya Bluetooth | Washa/zima redio | — |
| Onyesho | Paneli ya onyesho | — | Sogeza: mwangaza |
| Nishati | Paneli ya nishati | Washa/zima asilimia ya betri | — |
| Media | Cheza/sitisha | Dirisha ibukizi la sanaa ya jalada | Katikati: inayofuata · sogeza: iliyopita/inayofuata |
| Mawakala | Paneli ya mawakala | Zindua wakala wako | Katikati: onyesha upya matumizi |
| Trei | Elea ili kufunua droo | Bofya kulia kwenye chevron ili kudhibiti | — |
| Sasisho la Omarchy | Endesha sasisho | — | — |

Si kila kitu kwenye jedwali hilo kiko kwenye upau wako wa juu kikiwa kipya. Wijeti ya media (kinachochezwa sasa, ikiwa na wimbo na msanii vinavyosogeza) na wijeti ya maikrofoni zote zimejengewa ndani lakini zimezimwa kwa chaguo-msingi. Ziwongeze ukizitaka, kama ilivyoelezwa chini ya [kupanga upya upau](#rearranging-the-bar).

## Paneli

Kubofya aikoni kwenye upau wa juu hufungua paneli, ambayo ni dirisha ibukizi halisi lenye vitelezi, orodha, na urambazaji wa kibodi badala ya kidokezo. Kila moja pia ina kitufe cha mkato, kwa hiyo huna lazima kamwe kulenga glyph ya pikseli 16:

| Kitufe cha mkato | Paneli |
| --- | --- |
| `Super + Ctrl + A` | Sauti |
| `Super + Ctrl + N` | Mtandao |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Onyesho |
| `Super + Ctrl + P` | Nishati |
| `Super + Ctrl + Alt + D` | Kalenda |
| `Super + Ctrl + Alt + E` | Saa ya dunia |
| `Super + Ctrl + X` | Mawakala |
| `Super + Ctrl + 1-9` | Washa/zima paneli ya n kwenye sehemu ya kulia |

Bluetooth, Audio, Display, na Power pia ziko kwenye menyu ya Omarchy chini ya _Setup > Hardware_, na Wi-Fi chini ya _Setup > Network_, kila moja kwa muda wote ambao aikoni yake iko kwenye upau.

Paneli si visomo tu. Ndipo unapofanya jambo lenyewe hasa:

- **Audio** ina kitelezi kikuu cha sauti, kichagua kifaa cha kutoa sauti, na mchanganyaji wa kila programu, kwa hiyo unaweza kupunguza sauti ya kichupo hicho kimoja cha kivinjari bila kugusa kila kitu kingine.
- **Network** hutafuta Wi-Fi, huonyesha nguvu ya ishara, huunganisha, na hukuruhusu kuchagua mtoa huduma wa DNS.
- **Bluetooth** huorodhesha vifaa vyako vikiwa na kuunganisha/kutenganisha na viwango vya betri. Kuoanisha kifaa kipya kumeelezwa chini ya [sauti na Bluetooth](#sound-and-bluetooth).
- **Power** huonyesha chaji ya betri yako, ukubwa wake, na afya yake, na kiasi cha betri ambacho usingizi wa mwisho ulitumia. Huchora saa 24 zilizopita za kiwango cha betri na muda kwenye nishati (elea juu ya saa moja kuona ilichotumia) pamoja na muda wako wa skrini kuwaka. Pia huweka kikomo cha kuchaji ili kuokoa betri (ikiwa na kujaza mara moja hadi 100% kwa wakati unaposafiri), na hubadilisha wasifu wa nishati (hukumbuka chaguo tofauti kwa betri na AC).
- **Display** huonyesha onyesho moja kwa wakati mmoja, likiwa na mwangaza wake, ukubwa wa maandishi, scale, resolution, na refresh rate. Ukiwa na skrini zaidi ya moja, ramani iliyo chini huonyesha zote kwa ukubwa wao wa ulinganifu: buruta moja karibu na nyingine ili kuzipanga, bofya kulia moja ili kuizungusha, au badilisha mpangilio wote kati ya Extend na Mirror. Tazama [vifuatiliaji](34-monitors.md) kwa zaidi.
- **Clock** hufungua gridi ya mwezi yenye nambari za wiki za ISO na kusogeza miezi.
- **World clock** huhifadhi safu moja kwa kila jiji, ikiwa na hali yake ya hewa na jinsi siku yake inavyoendelea. Utafutaji hupata miji pamoja na maeneo ya saa, kwa hiyo Fort Lauderdale ni Fort Lauderdale na si New York. Ikiwa mstari ulio juu unataja jiji lisilo sahihi, ubofye na useme uko wapi. Chagua mahali kwenye eneo lingine la saa na saa ya mfumo huhamia huko pia, jambo ambalo ni muhimu unaposafiri. Elea juu ya jiji na ubofye kitufe cha mtu kusema ni nani anayeishi huko: majina ya kawaida, au `@` GitHub handles ili kuleta nyuso zao pamoja.

Kila paneli hutumia kibodi pamoja na panya: mishale husogeza, `Return` huamilisha, `Tab` husogea hadi paneli ya jirani, na `Esc` hufunga.

`Super + Ctrl + 1-9` huhesabu paneli kutoka kushoto kwenda kulia kwenye sehemu ya kulia, ikiruka trei kwa kuwa haina paneli yake yenyewe. Kwa hiyo nambari inalingana na aikoni ambayo ungeielekezea.

### Tailscale na Dropbox

Wijeti mbili zaidi huonekana kwenye upau wa juu tu baada ya kusakinisha huduma inayolingana kutoka _Install > Service_, na zote mbili hufanya zaidi ya kuripoti hali. Tazama [programu na huduma za kibiashara](22-commercial-apps-services.md) kwa huduma zenyewe.

Paneli ya **Tailscale** huunganisha na kutenganisha tailnet yako (mtandao wa faragha ambao Tailscale hutengeneza kwa mashine zako), hubadilisha kati ya akaunti, na huchagua exit node, mashine ambayo trafiki yako ya intaneti hutokea kupitia kwayo (mashine zako mwenyewe na maeneo ya Mullvad yote huonekana kwenye orodha hiyo).

Pia hupitia mashine zako. Moja ikiwa imechaguliwa, `s` hutuma faili kwake kupitia Taildrop, uhamishaji wa faili wa Tailscale, ambayo ndiyo njia ya haraka zaidi ya kuhamisha faili hadi kwenye simu yako au laptop nyingine. `c` hunakili IP ya mashine, `n` jina lake, na `d` jina lake kamili la DNS. Pia kuna kitufe cha kutuma kwenye kila safu ya mashine, ikiwa unapendelea kubofya. Jambo lile lile kutoka kwenye terminal ni `omarchy tailscale send <machine> [file...]`. Tazama [mtandao](36-networking.md) kwa zaidi.

Paneli ya **Dropbox** hushughulikia kuingia, huonyesha ni hifadhi kiasi gani umetumia, na huorodhesha faili zilizosawazishwa hivi karibuni.

Kuondoa huduma yoyote kati ya hizo huirudisha wijeti yake kutoka kwenye upau wa juu.

## Sauti na Bluetooth

Paneli mbili hushughulikia kila kitu kuhusu unachosikia na kinachokusikia: Audio kwenye `Super + Ctrl + A` na Bluetooth kwenye `Super + Ctrl + B`. Zote mbili pia hufunguka kutoka kwenye aikoni zao kwenye upau wa juu.

### Kuunganisha vipokea sauti vya masikioni vya Bluetooth, spika, panya, na kibodi

1. Weka kifaa katika hali ya kuoanisha. Kwa kawaida hilo ni kubonyeza kwa muda mrefu kitufe chake cha nishati au cha Bluetooth hadi taa inawaka na kuzima.
2. Fungua paneli ya Bluetooth kwa `Super + Ctrl + B`. Hutafuta mara tu inapofunguka. Ikiwa Bluetooth imezimwa, iwashe kwenye paneli kwanza.
3. Tafuta kifaa chini ya _AVAILABLE_ na ubofye _Pair_.

Ni hivyo tu. Kifaa husogea juu hadi _CONNECTED_, na kuanzia hapo huunganika tena chenyewe kinapowashwa karibu. Hubaki kwenye paneli chini ya _PAIRED_ kinapokuwa mbali, ambapo unaweza _Connect_ kwa mkono, _Disconnect_, au _Forget_ ili kuanza upya.

Ikiwa sauti inaendelea kutoka kwenye laptop baada ya vipokea sauti vya masikioni kuunganika, vichague kama chanzo cha kutoa sauti kwenye paneli ya Audio.

### Kuchagua mahali sauti inapotoka na inapoingia

Paneli ya Audio ina sehemu tatu:

- _OUTPUT_ ina sauti, na kila mahali ambapo sauti inaweza kwenda: spika za laptop, vipokea sauti vya masikioni, kifuatiliaji kupitia HDMI, spika ya Bluetooth. Bofya moja ili kutuma kila kitu huko, ikijumuisha kinachochezwa tayari.
- _INPUT_ hufanya vivyo hivyo kwa maikrofoni.
- _SOURCES_ huorodhesha kila programu inayotengeneza sauti hivi sasa ikiwa na sauti yake yenyewe, kwa hiyo unaweza kupunguza sauti ya kichupo kimoja cha kivinjari au mchezo bila kugusa mengine. Huonekana tu wakati kuna kitu kinachochezwa.

Kwenye kibodi, vitufe vya sauti na kunyamazisha hufanya unavyotarajia, na `Alt` pamoja na sauti juu au chini husogeza kwa hatua ndogo zaidi. `Shift + Mute` huruka hadi chanzo kinachofuata cha kutoa sauti, ambayo ndiyo njia ya haraka ya kupishana kati ya spika na vipokea sauti vya masikioni. Kitufe cha kunyamazisha maikrofoni hunyamazisha maikrofoni.

### Kutoka kwenye terminal

| Amri | Inachofanya |
| --- | --- |
| `omarchy bluetooth status` | Ikiwa Bluetooth imewashwa, na kilichounganishwa |
| `omarchy bluetooth on`, `off`, `toggle` | Redio ya Bluetooth, inayokumbukwa baada ya kuwasha upya |
| `omarchy bluetooth scan` | Tafuta vifaa vya karibu |
| `omarchy bluetooth pair "AirPods Pro"` | Oanisha, amini, na unganisha kifaa, kwa jina au anwani |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Vivyo hivyo kama vitufe vya paneli |
| `omarchy audio output switch` | Ruka hadi chanzo kinachofuata cha kutoa sauti |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Sauti, au `+1` na `-1` kwa hatua ndogo |
| `omarchy audio input mute` | Nyamazisha au ondoa unyamazishaji wa maikrofoni |

Ikiwa sauti au Bluetooth inacha kufanya kazi kabisa, tazama [utatatuzi wa matatizo](50-troubleshooting.md).

## Viashiria

Kikundi kidogo kilicho katikati ni wijeti ya viashiria. Hizi ni glyph za hali kwa modi ulizowasha: usisumbue, taa ya usiku, [ukumbusho](13-reminders.md) ulio kwenye foleni, rekodi ya skrini inayoendelea, na kubaki macho, pamoja na maonyo mekundu wakati sudo isiyo na nenosiri au [kuingia bila nenosiri](49-security.md#passwordless-login) imewashwa. Huwaka wakati modi inatumika na vinginevyo hubaki mbali na njia. Elea karibu tu nazo, mahali ambapo zisizotumika zingekaa, na hizo huonekana zikiwa zimefifia, kwa hiyo unaweza kubofya moja ili kuiwasha bila kujua kitufe chake cha mkato. Kubofya iliyoamilishwa huizima tena. Nyingine moja ni ya hali tu: kipindi cha mbali huwaka jekundu wakati mtu ameunganishwa kwenye mashine hii kupitia gliff. Modi zenyewe zimeelezwa katika [vigeuzi](16-toggles-idle-screensaver.md).

Ikiwa unapendelea zionekane kila wakati, weka `alwaysShow` kuwa `true` kwenye ingizo la `omarchy.indicators` katika [faili ya usanidi](#the-config-file). Na ikiwa unajali baadhi tu kati yazo, orodhesha unazozitaka katika `items`: `["Dnd", "Reminder", "NightLight"]`. Unaweza kuwa na wijeti zaidi ya moja ya viashiria, kwa hiyo sehemu tofauti zinaweza kuonyesha seti tofauti.

## Kupanga upya upau

Huna lazima kufungua faili ya usanidi ili kusogeza vitu. Unafanya hivyo kwa panya:

- **Sogeza upau.** Shika sehemu tupu ya upau karibu na katikati na uiburute kuelekea ukingo mwingine wa skrini, na upau husogea huko. Kushoto, kulia, juu, au chini zote hufanya kazi, na kila wijeti hubadilika (mipau ya wima hurudi kwenye maumbo fumbifu ya aikoni tu). Kubofya na kushikilia huanzisha uburutaji huo huo.
- **Badilisha mandharinyuma yake.** Bofya kushoto mara mbili kwenye nafasi hiyo tupu ili kuzungusha mandharinyuma ya upau kutoka wazi hadi yenye kioo hadi isiyoona nyuma.
- **Sogeza wijeti.** Buruta wijeti yoyote ili kuipanga upya au kuitupa kwenye sehemu nyingine. Wijeti nyingine huteleza kando ili kutengeneza nafasi mahali itakapotua.

Katikati ya upau ni kisanduku: chochote kilicho ndani yake hubaki katikati kama kikundi kimoja, na wijeti zilizo pande zote mbili huning'inia kwenye kingo zake. Unapoburuta wijeti kisanduku huonekana kama muhtasari, au mstari unaovuka upau kinapokuwa tupu, na unaweza kudondosha ndani yake au karibu nacho. Wakati udondoshaji ungetua kwenye kisanduku, kisanduku hukua ili kuchukua wijeti ndani.

Wijeti unayoitaka karibu lakini si kila wakati ionekane inaweza kwenda kwenye droo ya trei: iburute hadi kwenye trei, na droo hufunguka ili kuichukua. Hukaa huko baada ya aikoni za programu, huonekana wakati wowote droo inapoonekana, na huweka droo yake wazi wakati paneli yake iko juu. Iburute tena nje hadi kwenye upau ili kuirudisha.

Ikiwa unapendelea kuchagua kutoka kwenye menyu, _Appearance > Menu Bar_ ina nafasi, na _Background_ huchagua jinsi upau unavyochorwa: _Opaque_, _Glassy_ (huona nyuma, ikiwa na kilicho nyuma yake kikiwa kimefifishwa), au _Clear_.

Vitu hivyo hivyo vina amri, ambazo ndizo unazozitaka kwa mpangilio wa [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Kuongeza au kuondoa wijeti kabisa, tumia amri za programu-jalizi. `omarchy plugin list` huchapisha kila wijeti ambayo shell inaijua ikiwa na id yake, na kisha:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Kuficha upau

`Super + Shift + Space` huwasha na kuzima upau. Paneli na vitufe vya mkato vinaendelea kufanya kazi, unarudishiwa tu pikseli. Pia iko kwenye menyu chini ya _Appearance > Menu Bar > Hide_.

## Faili ya usanidi

Yote huhifadhiwa katika `~/.config/omarchy/shell.json`, chini ya kitufe cha `bar`. Hapa kuna toleo lililopunguzwa:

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

Kila wijeti ni ingizo moja katika mojawapo ya safu tano za mpangilio, na mipangilio yake hukaa ndani ya ingizo hilo. Hakuna faili tofauti ya mipangilio na hakuna kitu kidogo cha `config`. `format` ya saa, `formatAlt` (ambayo kubofya kulia huzungukia), na `verticalFormat` zote hukaa pale pale kwenye `{ "id": "omarchy.clock" }`.

`center` ni kisanduku kilicho katikati ya upau: kila kitu kilicho ndani yake huwekwa katikati ya skrini kama kikundi kimoja. `centerBegin` na `centerEnd` huning'inia pande zote mbili za kisanduku, ambayo ndiyo jinsi saa inavyobaki katikati hasa hata wakati hali ya hewa na beji ya sasisho zinakuja na kwenda. Weka wijeti zaidi ya moja katika `center` na huwekwa katikati pamoja; kiache tupu na `centerBegin` na `centerEnd` hukutana katikati ya upau.

Kanuni moja inayofaa kuizingatia ndani kabisa: **mara tu unapokuwa na `shell.json` yako mwenyewe, ndiyo inayohesabika**. Hadi unapobadilisha chochote, shell husoma faili chaguo-msingi ya Omarchy. Wakati tu unapoburuta wijeti, kuendesha `omarchy bar`, au kuhariri faili mwenyewe, unakuwa mmiliki wake. Omarchy haiunganishi chaguo-msingi zake kwenye faili yako, kwa hiyo wijeti mpya za chaguo-msingi katika matoleo yajayo ya Omarchy hazitaonekana kwenye upau wako kiotomatiki. `omarchy bar defaults` huweka mpangilio uliotolewa tena wakati wowote unapotaka kuanza upya kisafi.

Faili hiyo hiyo pia huhifadhi muda wako wa kutofanya kazi katika kiwango cha juu, nje ya kitufe cha `bar`. Tazama [muda wa kusubiri](16-toggles-idle-screensaver.md#idle).
