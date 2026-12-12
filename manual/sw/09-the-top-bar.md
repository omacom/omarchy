# Upau wa Juu

Ukanda ulio juu ya skrini yako ni upau wa juu. Unaonyesha nafasi zako za kazi, saa, na hali ya sauti, mtandao, betri na mengine, na kila aikoni iliyo juu yake hufungua paneli ambapo unabadilisha vitu hivyo. Ni sehemu pekee ya eneo-kazi ambayo ipo kwenye skrini kila wakati, kwa hivyo inafaa kujua glyphs hizo ndogo zote zinafanya nini.

Upau wa juu ni sehemu ya shell ya Omarchy, programu moja ambayo pia huchora menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Ndiyo maana inalingana kikamilifu na kila kitu kingine na ndiyo maana paneli hufunguka papo hapo badala ya kuanzisha app mpya.

## Kilicho juu yake kwa chaguo-msingi

Upau wa juu una sehemu tatu:

- **Kushoto:** nembo ya Omarchy (ambayo hufungua menyu ya Omarchy) na viashirio vya nafasi za kazi.
- **Katikati:** [viashirio](#indicators) vya hali, saa, Elsewhen (saa ya dunia), hali ya hewa, na beji ya sasisho la Omarchy.
- **Kulia:** trei ya mfumo (aikoni kutoka kwa app zinazoendeshwa), mpangilio wa kibodi, agents, bluetooth, sauti, mtandao, onyesho, na nishati.

![Kushoto kwa upau wa juu: nembo ya Omarchy na nambari za nafasi za kazi](images/top-bar-left.webp)
![Katikati ya upau wa juu: viashirio vya hali, saa, saa ya dunia, na hali ya hewa](images/top-bar-center.webp)

![Kulia kwa upau wa juu: trei, kisha agents, bluetooth, sauti, onyesho, mtandao, na nishati](images/top-bar-right.webp)

Baadhi ya hizo huonekana tu zinapokuwa na jambo la kusema:

- Mpangilio wa kibodi huonekana tu ikiwa umesanidi mpangilio au mbinu ya ingizo zaidi ya moja.
- Beji ya sasisho huonekana tu wakati kuna sasisho la Omarchy linalosubiri.
- Wijeti ya kamera huonekana kulia wakati kamera yako ya wavuti inatumika, ikiwa na gamma, contrast, na saturation kwa picha yake.
- Wijeti ya Shure MV7+ huonekana kulia wakati maikrofoni hiyo imechomekwa.

## Kubofya huku na huko

Karibu kila wijeti hufanya jambo fulani kwa kubofya kushoto, kulia, na katikati, na kadhaa hujibu kusogeza. Hii ni sehemu ambayo watu huikosa: vitufe vya kulia na katikati ndipo vitu vingi vizuri hujificha.

| Wijeti | Kushoto | Kulia | Katikati / kusogeza |
| --- | --- | --- | --- |
| Menu | Menyu ya Omarchy | Terminal mpya | — |
| Workspaces | Lenga nafasi hiyo ya kazi kwenye monita hii | — | Kusogeza: nafasi ya kazi inayofuata/ iliyotangulia |
| Clock | Dirisha ibukizi la kalenda | Zungusha umbizo la lebo | Katikati: kichaguzi cha saa za eneo |
| World clock | Paneli ya saa ya dunia | Onyesha upya | Katikati: onyesha upya |
| Weather | Dirisha ibukizi la utabiri | Hali ya hewa kamili kama arifa | Katikati: onyesha upya |
| Audio | Paneli ya sauti | Nyamazisha | Katikati: paneli · kusogeza: sauti |
| Microphone | Nyamazisha maikrofoni | — | Katikati: paneli ya sauti · kusogeza: sauti ya ingizo |
| Network | Paneli ya mtandao | — | — |
| Bluetooth | Paneli ya Bluetooth | Geuza redio | — |
| Display | Paneli ya onyesho | — | Kusogeza: mwangaza |
| Power | Paneli ya nishati | Geuza asilimia ya betri | — |
| Media | Cheza/sitisha | Dirisha ibukizi la picha ya jalada | Katikati: inayofuata · kusogeza: iliyotangulia/inayofuata |
| Agents | Paneli ya Agents | Zindua agent wako | Katikati: onyesha upya matumizi |
| Tray | Elea ili kufichua droo | Bofya kulia kwenye chevron ili kudhibiti | — |
| Omarchy update | Endesha sasisho | — | — |

Si kila kitu kilicho katika jedwali hilo kipo kwenye upau wako wa juu kikiwa tayari. Wijeti ya media (kinachoenda sasa, ikiwa na wimbo na msanii wanaosogeza) na wijeti ya maikrofoni zote zimejengwa ndani lakini zimezimwa kwa chaguo-msingi. Ziwasilishe ukizitaka, kama ilivyoelezwa chini ya [kupanga upya upau](#rearranging-the-bar).

## Paneli

Kubofya aikoni kwenye upau wa juu hufungua paneli, ambayo ni dirisha ibukizi halisi lenye vitelezi, orodha, na urambazaji wa kibodi badala ya kidokezo. Kila moja pia ina hotkey, kwa hivyo kamwe hulazimiki kulenga glyph ya pikseli 16:

| Hotkey | Paneli |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Geuza paneli ya nth katika sehemu ya kulia |

Paneli si visomaji tu. Ndipo unapofanya jambo lenyewe hasa:

- **Audio** ina kitelezishi kikuu cha sauti, kichaguzi cha kifaa cha kutoa sauti, na kichanganyaji cha kila app, kwa hivyo unaweza kupunguza sauti ya kichupo hicho kimoja cha kivinjari bila kugusa kila kitu kingine.
- **Network** hutafuta Wi-Fi, huonyesha nguvu ya ishara, huunganisha, na hukuruhusu kuchagua mtoa huduma wa DNS.
- **Bluetooth** huorodhesha vifaa vyako vikiwa na kuunganisha/kutenganisha na viwango vya betri. Kuoanisha kifaa kipya kumeelezwa chini ya [sauti na Bluetooth](#sound-and-bluetooth).
- **Power** huonyesha chaji ya betri yako, ukubwa wake, na afya yake, na kiasi cha betri ambacho usingizi wa mwisho ulitumia. Huchora chati ya saa 24 zilizopita za kiwango cha betri na muda ulio kwenye nishati (elea saa moja ili kuona ilichotumia) pamoja na muda wako wa skrini kuwaka. Pia huweka kikomo cha kuchaji ili kuokoa betri (ikiwa na kuijaza mara moja hadi 100% kwa wakati unaposafiri), na hubadilisha wasifu wa nishati (hukumbuka chaguo tofauti kwa betri na AC).
- **Display** huonyesha onyesho moja kwa wakati, likiwa na mwangaza wake, ukubwa wa maandishi, kipimo, azimio, na kasi ya kuonyesha upya. Ukiwa na skrini zaidi ya moja, ramani iliyo chini huonyesha zote kwa ukubwa wao wa kulinganisha: buruta moja karibu na nyingine ili kuzipanga, bofya kulia moja ili kuizungusha, au badilisha usanidi mzima kati ya Extend na Mirror. Tazama [monitors](34-monitors.md) kwa zaidi.
- **Clock** hufungua gridi ya mwezi yenye nambari za wiki za ISO na hatua za mwezi.
- **World clock** huweka safu kwa kila mji, ikiwa na hali yake ya hewa na jinsi siku yake inavyoendelea. Utafutaji hupata miji pamoja na saa za eneo, kwa hivyo Fort Lauderdale ni Fort Lauderdale na si New York. Ikiwa mstari ulio juu unataja mji usio sahihi, ubofye na useme ulipo. Chagua mahali palipo kwenye saa nyingine ya eneo na saa ya mfumo huhamia huko pia, jambo ambalo ni muhimu unaposafiri. Elea mji na ubofye kitufe cha mtu ili kusema ni nani anayeishi huko: majina ya kawaida, au vipini vya GitHub vya `@` ili kuleta nyuso zao pamoja.

Kila paneli huchukua kibodi pamoja na kipanya: mishale husonga, `Return` huamilisha, `Tab` husogea hadi paneli ya jirani, na `Esc` hufunga.

`Super + Ctrl + 1-9` huhesabu paneli kutoka kushoto kwenda kulia katika sehemu ya kulia, ikiruka trei kwa kuwa haina paneli yake yenyewe. Kwa hivyo nambari inalingana na aikoni ambayo ungeilenga.

### Tailscale na Dropbox

Wijeti mbili zaidi huonekana kwenye upau wa juu tu ukishasakinisha huduma inayolingana kutoka _Install > Service_, na zote mbili hufanya zaidi ya kuripoti hali. Tazama [commercial apps & services](22-commercial-apps-services.md) kwa huduma zenyewe.

Paneli ya **Tailscale** huunganisha na kutenganisha tailnet yako (mtandao wa binafsi ambao Tailscale hutengeneza kwa mashine zako), hubadilisha kati ya akaunti, na huchagua exit node, mashine ambayo trafiki yako ya intaneti hutokea kupitia kwayo (mashine zako mwenyewe na maeneo ya Mullvad yote huonekana katika orodha hiyo).

Pia huvinjari mashine zako. Ukiwa umechagua moja, `s` hutuma faili kwake kupitia Taildrop, uhamishaji wa faili wa Tailscale, ambayo ndiyo njia ya haraka zaidi ya kuhamisha faili hadi kwenye simu yako au laptop nyingine. `c` hunakili IP ya mashine, `n` jina lake, na `d` jina lake kamili la DNS. Pia kuna kitufe cha kutuma kwenye kila safu ya mashine, ikiwa ungependa kubofya badala yake. Jambo lile lile kutoka kwenye terminal ni `omarchy tailscale send <machine> [file...]`. Tazama [networking](36-networking.md) kwa zaidi.

Paneli ya **Dropbox** hushughulikia kuingia, huonyesha kiasi cha hifadhi ulichotumia, na huorodhesha faili zilizosawazishwa hivi karibuni.

Kuondoa huduma yoyote kati ya hizo huondoa wijeti yake kutoka kwenye upau wa juu.

## Sauti na Bluetooth

Paneli mbili hushughulikia kila kitu kuhusu unachosikia na kinachokusikia: Audio kwenye `Super + Ctrl + A` na Bluetooth kwenye `Super + Ctrl + B`. Zote mbili pia hufunguka kutoka kwenye aikoni zake katika upau wa juu.

### Kuunganisha vipokea sauti vya masikioni, spika, panya, na kibodi za Bluetooth

1. Weka kifaa katika hali ya kuoanisha. Kwa kawaida hiyo ni kubonyeza kwa muda mrefu kitufe chake cha nishati au Bluetooth hadi taa iwake.
2. Fungua paneli ya Bluetooth kwa `Super + Ctrl + B`. Hutafuta mara tu inapofunguka. Ikiwa Bluetooth imezimwa, iwashe kwenye paneli kwanza.
3. Tafuta kifaa chini ya _AVAILABLE_ na ubofye _Pair_.

Hiyo ndiyo yote. Kifaa husogea juu hadi _CONNECTED_, na kuanzia hapo huunganika tena chenyewe kinapowashwa karibu. Hubaki kwenye paneli chini ya _PAIRED_ wakati kiko mbali, ambapo unaweza kuki_Connect_ kwa mkono, kuki_Disconnect_, au kuki_Forget_ ili kuanza upya.

Ikiwa sauti inaendelea kutoka kwenye laptop baada ya vipokea sauti vya masikioni kuunganika, vichague kama matokeo katika paneli ya Audio.

### Kuchagua sauti inakotoka na inakoingia

Paneli ya Audio ina sehemu tatu:

- _OUTPUT_ ina sauti, na kila mahali ambapo sauti inaweza kwenda: spika za laptop, vipokea sauti vya masikioni, monita kupitia HDMI, spika ya Bluetooth. Bofya moja ili kutuma kila kitu huko, ikijumuisha kinachoendelea kuchezwa tayari.
- _INPUT_ hufanya vivyo hivyo kwa maikrofoni.
- _SOURCES_ huorodhesha kila app inayotengeneza sauti sasa hivi ikiwa na sauti yake yenyewe, kwa hivyo unaweza kupunguza sauti ya kichupo kimoja cha kivinjari au mchezo bila kugusa mengine. Huonekana tu wakati kitu kinachezwa.

Kwenye kibodi, vitufe vya sauti na kunyamazisha hufanya unachotarajia, na `Alt` pamoja na sauti juu au chini husonga kwa hatua ndogo zaidi. `Shift + Mute` huruka hadi matokeo yanayofuata, ambayo ndiyo njia ya haraka ya kubadilishana kati ya spika na vipokea sauti vya masikioni. Kitufe cha kunyamazisha maikrofoni hunyamazisha maikrofoni.

### Kutoka kwenye terminal

| Amri | Inachofanya |
| --- | --- |
| `omarchy bluetooth status` | Ikiwa Bluetooth imewashwa, na kilichounganishwa |
| `omarchy bluetooth on`, `off`, `toggle` | Redio ya Bluetooth, inayokumbukwa baada ya kuwasha upya |
| `omarchy bluetooth scan` | Tafuta vifaa vilivyo karibu |
| `omarchy bluetooth pair "AirPods Pro"` | Oanisha, amini, na unganisha kifaa, kwa jina au anwani |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sawa na vitufe vya paneli |
| `omarchy audio output switch` | Ruka hadi matokeo yanayofuata |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Sauti, au `+1` na `-1` kwa hatua ndogo |
| `omarchy audio input mute` | Nyamazisha au ondoa unyamazishaji wa maikrofoni |

Ikiwa sauti au Bluetooth itaacha kufanya kazi kabisa, tazama [troubleshooting](50-troubleshooting.md).

## Viashirio

Kundi dogo lililo katikati ni wijeti ya viashirio. Hizi ni glyphs za hali kwa modi ulizowasha: usisumbue, mwanga wa usiku, [reminder](13-reminders.md) iliyo kwenye foleni, rekodi ya skrini inayoendelea, na kaa macho, pamoja na maonyo mekundu wakati sudo isiyo na nenosiri au [passwordless login](49-security.md#passwordless-login) imewashwa. Huwaka wakati modi inatumika na vinginevyo hubaki mbali na njia. Elea karibu tu nazo, mahali ambapo zile zisizotumika zingekaa, na hizo huonekana zikiwa zimefifia, kwa hivyo unaweza kubofya moja ili kuiwasha bila kujua hotkey yake. Kubofya iliyowashwa huizima tena. Nyingine moja ni ya hali tu: kipindi cha mbali huwaka nyekundu wakati mtu ameunganishwa kwenye mashine hii kupitia gliff. Modi zenyewe zimeelezwa katika [toggles](16-toggles-idle-screensaver.md).

Ikiwa ungependa ziwe zinaonekana kila wakati, weka `alwaysShow` kuwa `true` kwenye ingizo la `omarchy.indicators` katika [faili ya usanidi](#the-config-file). Na ikiwa unajali baadhi yazo tu, orodhesha unazozitaka katika `items`: `["Dnd", "Reminder", "NightLight"]`. Unaweza kuwa na wijeti za viashirio zaidi ya moja, kwa hivyo sehemu tofauti zinaweza kuonyesha vikundi tofauti.

## Kupanga upya upau

Huhitaji kufungua faili ya usanidi ili kusogeza vitu. Unafanya hivyo kwa kipanya:

- **Sogeza upau.** Kamata eneo tupu la upau karibu na katikati na uburute kuelekea ukingo mwingine wa skrini, na upau husogea huko. Kushoto, kulia, juu, au chini zote hufanya kazi, na kila wijeti hujirekebisha (mipau wima hurudi kwenye maumbo mafupi ya aikoni tu). Kubofya-na-kushikilia huanzisha uburuzaji uo huo.
- **Badilisha mandharinyuma yake.** Bofya kushoto mara mbili kwenye eneo lile lile tupu ili kuzungusha mandharinyuma ya upau kutoka wazi hadi yenye kioo hadi isiyoona kupitia.
- **Sogeza wijeti.** Buruta wijeti yoyote ili kuipanga upya au kuitupa katika sehemu nyingine. Wijeti nyingine huteleza kando ili kutoa nafasi mahali itakapotua.

Katikati ya upau ni kisanduku: chochote kilicho ndani yake hubaki katikati kama kundi moja, na wijeti zilizo pande zote mbili zake huning'inia kwenye kingo zake. Unapoburuta wijeti kisanduku huonekana kama muhtasari, au mstari unaovuka upau wakati ni tupu, na unaweza kutupa ndani yake au karibu nayo. Wakati utupaji ungetua katika kisanduku, kisanduku hukua ili kuchukua wijeti ndani.

Wijeti unayoitaka karibu lakini si kuonekana kila wakati inaweza kwenda katika droo ya trei: iburute hadi kwenye trei, na droo hufunguka ili kuichukua. Hukaa huko baada ya aikoni za app, huonekana wakati wowote droo inapoonekana, na huweka droo yake wazi wakati paneli yake iko juu. Iburute tena hadi kwenye upau ili kuirudisha.

Ikiwa ungependa kuchagua kutoka kwenye menyu, _Appearance > Menu Bar_ ina nafasi, na _Bar Background_ huchagua jinsi upau unavyochorwa: _Opaque Bar_, _Glassy Bar_ (inayoona kupitia, ikiwa na kilicho nyuma yake kimefifishwa), au _Clear Bar_.

Vitu vile vile vina amri, ambazo ndizo unazozitaka kwa usanidi wa [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ili kuongeza au kuondoa wijeti kabisa, tumia amri za plugin. `omarchy plugin list` huchapisha kila wijeti ambayo shell inaijua ikiwa na kitambulisho chake, na kisha:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Kuficha upau

`Super + Shift + Space` hugeuza upau kuzima na kuwasha tena. Paneli na hotkeys huendelea kufanya kazi, unapata pikseli tu zimerudi. Pia ipo kwenye menyu chini ya _Appearance > Menu Bar > Hide Bar_.

## Faili ya usanidi

Yote huhifadhiwa katika `~/.config/omarchy/shell.json`, chini ya ufunguo wa `bar`. Hapa kuna toleo lililofupishwa:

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

Kila wijeti ni ingizo moja katika mojawapo ya safu tano za mpangilio, na mipangilio yake hukaa moja kwa moja kwenye ingizo hilo. Hakuna faili tofauti ya mipangilio na hakuna kitu kidogo cha `config`. `format` ya saa, `formatAlt` (ambayo kubofya kulia huzunguka kwenda kwayo), na `verticalFormat` zote huishi pale pale kwenye `{ "id": "omarchy.clock" }`.

`center` ni kisanduku kilicho katikati ya upau: kila kitu kilicho ndani yake huwekwa katikati ya skrini kama kundi moja. `centerBegin` na `centerEnd` huning'inia pande zote mbili za kisanduku, ambayo ndiyo jinsi saa hubaki katikati hasa hata hali ya hewa na beji ya sasisho zinapokuja na kwenda. Weka wijeti zaidi ya moja katika `center` na huwekwa katikati pamoja; iache tupu na `centerBegin` na `centerEnd` hukutana katikati ya upau.

Kanuni moja inayofaa kuijua kwa moyo: **mara tu unapokuwa na `shell.json` yako mwenyewe, ndiyo inayohesabika**. Hadi utakapoboresha chochote, shell husoma faili chaguo-msingi ya Omarchy. Mara tu unapoburuta wijeti, kuendesha `omarchy bar`, au kuhariri faili mwenyewe, unamiliki hiyo. Omarchy haiunganishi chaguo-msingi zake katika faili yako, kwa hivyo wijeti mpya chaguo-msingi katika matoleo yajayo ya Omarchy hazitaonekana kwenye upau wako kiotomatiki. `omarchy bar defaults` huweka mpangilio uliotolewa tena wakati wowote unapotaka kuanza safi.

Faili hiyo hiyo pia hushikilia muda wako wa kutotenda kazi katika kiwango cha juu, nje ya ufunguo wa `bar`. Tazama [idle](16-toggles-idle-screensaver.md#idle).
