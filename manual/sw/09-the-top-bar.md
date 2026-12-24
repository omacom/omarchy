# Upau wa Juu

Ukanda ulio kando ya juu ya skrini yako ni upau wa juu. Unaonyesha nafasi zako za kazi, saa, na hali ya sauti, mtandao, betri na mengineyo, na kila aikoni iliyo juu yake hufungua paneli ambapo unabadilisha vitu hivyo. Ni sehemu pekee ya eneo-kazi ambayo iko kwenye skrini kila wakati, kwa hiyo inafaa kujua glyph hizo ndogo zote zinafanya nini.

Upau wa juu ni sehemu ya Omarchy shell, programu moja ambayo pia huchora menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Ndiyo sababu inaendana kikamilifu na kila kitu kingine na ndiyo sababu paneli hufunguka mara moja badala ya kuanzisha programu mpya.

## Kilichopo juu yake kwa chaguo-msingi

Upau wa juu una sehemu tatu:

- **Kushoto:** nembo ya Omarchy (ambayo hufungua menyu ya Omarchy) na viashiria vya nafasi za kazi.
- **Katikati:** [viashiria](#indicators) vya hali, saa, Elsewhen (saa ya dunia), hali ya hewa, na beji ya sasisho la Omarchy.
- **Kulia:** trei ya mfumo (aikoni kutoka programu zinazoendeshwa), mpangilio wa kibodi, mawakala, Bluetooth, sauti, mtandao, onyesho, na nguvu.

![Kushoto kwa upau wa juu: nembo ya Omarchy na namba za nafasi za kazi](images/top-bar-left.webp)
![Katikati kwa upau wa juu: viashiria vya hali, saa, saa ya dunia, na hali ya hewa](images/top-bar-center.webp)

![Kulia kwa upau wa juu: trei, kisha mawakala, Bluetooth, sauti, onyesho, mtandao, na nguvu](images/top-bar-right.webp)

Baadhi ya hizo huonekana tu wakati zina jambo la kusema:

- Mpangilio wa kibodi huonekana tu ikiwa umesanidi mpangilio au mbinu ya ingizo zaidi ya moja.
- Beji ya sasisho huonekana tu wakati kuna sasisho la Omarchy linalosubiri.
- Wijeti ya kamera huonekana upande wa kulia wakati kamera yako ya wavuti inatumika, ikiwa na gamma, utofautishaji, na kueneza rangi kwa picha yake.
- Wijeti ya Shure MV7+ huonekana upande wa kulia wakati maikrofoni hiyo imechomekwa.

## Kubofya huku na huko

Karibu kila wijeti hufanya jambo fulani kwa kubofya kushoto, kulia, na katikati, na kadhaa hujibu kusogeza. Hii ni sehemu ambayo watu huikosa: vitufe vya kulia na katikati ni mahali ambapo mambo mengi mazuri hufichika.

| Wijeti | Kushoto | Kulia | Katikati / kusogeza |
| --- | --- | --- | --- |
| Menyu | Menyu ya Omarchy | Terminal mpya | — |
| Nafasi za kazi | Lenga nafasi hiyo ya kazi kwenye kifuatiliaji hiki | — | Kusogeza: nafasi ya kazi inayofuata/ iliyotangulia |
| Saa | Dirisha ibukizi la kalenda | Zungusha umbizo la lebo | Katikati: kichagua saa za eneo |
| Saa ya dunia | Paneli ya saa ya dunia | Onyesha upya | Katikati: onyesha upya |
| Hali ya hewa | Dirisha ibukizi la utabiri | Hali kamili ya hewa kama arifa | Katikati: onyesha upya |
| Sauti | Paneli ya sauti | Nyamazisha | Katikati: paneli · kusogeza: sauti |
| Maikrofoni | Nyamazisha maikrofoni | — | Katikati: paneli ya sauti · kusogeza: sauti ya ingizo |
| Mtandao | Paneli ya mtandao | — | — |
| Bluetooth | Paneli ya Bluetooth | Geuza redio | — |
| Onyesho | Paneli ya onyesho | — | Kusogeza: mwangaza |
| Nguvu | Paneli ya nguvu | Geuza asilimia ya betri | — |
| Media | Cheza/sitisha | Dirisha ibukizi la sanaa ya jalada | Katikati: inayofuata · kusogeza: iliyotangulia/inayofuata |
| Agents | Paneli ya Agents | Zindua wakala wako | Katikati: onyesha upya matumizi |
| Trei | Elea ili kufichua droo | Bofya kulia kwenye chevron ili kudhibiti | — |
| Sasisho la Omarchy | Endesha sasisho | — | — |

Si kila kitu kilicho katika jedwali hilo kiko kwenye upau wako wa juu kuanzia mwanzo. Wijeti ya media (kinachochezwa sasa, ikiwa na wimbo na msanii vinavyosogeza) na wijeti ya maikrofoni zote zimejengwa ndani lakini zimezimwa kwa chaguo-msingi. Zionegeze ikiwa unazitaka, kama ilivyoelezwa chini ya [kupanga upya upau](#rearranging-the-bar).

## Paneli

Kubofya aikoni kwenye upau wa juu hufungua paneli, ambayo ni dirisha ibukizi halisi lenye vitelezi, orodha, na urambazaji wa kibodi badala ya kidokezo. Kila moja pia ina hotkey, kwa hiyo kamwe huhitaji kulenga glyph ya pikseli 16:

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

Paneli si visomaji tu. Ni mahali ambapo unafanya jambo lenyewe hasa:

- **Audio** ina kitelezi kikuu cha sauti, kichagua kifaa cha towe, na kichanganya cha kila programu, kwa hiyo unaweza kupunguza sauti ya kichupo hicho kimoja cha kivinjari bila kugusa kila kitu kingine.
- **Network** huchanganua Wi-Fi, huonyesha nguvu ya mawimbi, huunganisha, na hukuruhusu kuchagua mtoa huduma wa DNS.
- **Bluetooth** huorodhesha vifaa vyako pamoja na kuunganisha/kutenganisha na viwango vya betri. Kuoanisha kifaa kipya kumeelezwa chini ya [sauti na Bluetooth](#sound-and-bluetooth).
- **Power** huonyesha chaji ya betri yako, ukubwa wake, na afya yake, na ni kiasi gani cha betri ambacho usingizi wa mwisho ulitumia. Huchora saa 24 zilizopita za kiwango cha betri na muda ilipokuwa kwenye nguvu (elea juu ya saa ili kuona ilitumia nini) pamoja na muda wako wa skrini kuwaka. Pia huweka kikomo cha kuchaji ili kuhifadhi betri (ikiwa na kuijaza mara moja hadi 100% kwa wakati unaposafiri), na hubadilisha wasifu wa nguvu (hukumbuka chaguo tofauti kwa betri na AC).
- **Display** huonyesha onyesho moja kwa wakati, pamoja na mwangaza wake, ukubwa wa maandishi, kipimo, azimio, na kasi ya kuonyesha upya. Ukiwa na skrini zaidi ya moja, ramani iliyo chini huonyesha zote kwa ukubwa wao wa kulinganisha: buruta moja karibu na nyingine ili kuzipanga, bofya kulia moja ili kuizungusha, au badilisha usanidi mzima kati ya Extend na Mirror. Tazama [vifuatiliaji](34-monitors.md) kwa zaidi.
- **Clock** hufungua gridi ya mwezi yenye namba za wiki za ISO na kusogeza mwezi.
- **World clock** huweka safu kwa kila mji, pamoja na hali yake ya hewa na jinsi siku yake inavyoendelea. Utafutaji hupata miji pamoja na saa za maeneo, kwa hiyo Fort Lauderdale ni Fort Lauderdale na si New York. Ikiwa mstari ulio juu unataja mji usio sahihi, ubofye na useme uko wapi. Chagua mahali katika eneo lingine la saa na saa ya mfumo huhamia huko pia, jambo ambalo ni rahisi unaposafiri. Elea juu ya mji na ubofye kitufe cha mtu ili kusema ni nani anaishi huko: majina ya kawaida, au vishikizo vya GitHub vya `@` ili kuleta nyuso zao pamoja.

Kila paneli hutumia kibodi pamoja na kipanya: mishale husogeza, `Return` huwezesha, `Tab` husogea hadi paneli ya jirani, na `Esc` hufunga.

`Super + Ctrl + 1-9` huhesabu paneli kutoka kushoto kwenda kulia katika sehemu ya kulia, ikiruka trei kwa kuwa haina paneli yake yenyewe. Kwa hiyo namba inalingana na aikoni ambayo ungeielekezea.

### Tailscale and Dropbox

Wijeti mbili zaidi huonekana kwenye upau wa juu tu mara unaposakinisha huduma inayolingana kutoka _Sakinisha > Huduma_, na zote mbili hufanya zaidi ya kuripoti hali. Tazama [programu na huduma za kibiashara](22-commercial-apps-services.md) kwa huduma zenyewe.

Paneli ya **Tailscale** huunganisha na kutenganisha tailnet yako (mtandao wa faragha ambao Tailscale hutengeneza kwa mashine zako), hubadilisha kati ya akaunti, na huchagua nodi ya kutoka, mashine ambayo trafiki yako ya intaneti hutokea kupitia kwayo (mashine zako mwenyewe na maeneo ya Mullvad yote huonekana katika orodha hiyo).

Pia hupekua mashine zako. Ukiwa na moja iliyochaguliwa, `s` hutuma faili kwake kupitia Taildrop, uhamishaji wa faili wa Tailscale, ambayo ni njia ya haraka zaidi ya kuhamisha faili hadi simu yako au laptop nyingine. `c` hunakili IP ya mashine, `n` jina lake, na `d` jina lake kamili la DNS. Pia kuna kitufe cha kutuma kwenye kila safu ya mashine, ikiwa unapendelea kubofya. Jambo hilohilo kutoka kwenye terminal ni `omarchy tailscale send <machine> [file...]`. Tazama [mtandao](36-networking.md) kwa zaidi.

Paneli ya **Dropbox** hushughulikia kuingia, huonyesha ni kiasi gani cha hifadhi umetumia, na huorodhesha faili zilizosawazishwa hivi karibuni.

Kuondoa huduma yoyote kati ya hizo huondoa wijeti yake kutoka kwenye upau wa juu tena.

## Sauti na Bluetooth

Paneli mbili hushughulikia kila kitu kuhusu unachosikia na kinachokusikia: Audio kwenye `Super + Ctrl + A` na Bluetooth kwenye `Super + Ctrl + B`. Zote mbili pia hufunguka kutoka kwenye aikoni zao katika upau wa juu.

### Kuunganisha vipokea sauti vya masikioni vya Bluetooth, spika, panya, na kibodi

1. Weka kifaa katika hali ya kuoanisha. Hiyo huwa ni kubonyeza kwa muda mrefu kitufe chake cha kuwasha au cha Bluetooth hadi taa inawaka.
2. Fungua paneli ya Bluetooth kwa `Super + Ctrl + B`. Inachanganua mara tu inapofunguka. Ikiwa Bluetooth imezimwa, iwashe kwenye paneli kwanza.
3. Tafuta kifaa chini ya _ZINAZOPATIKANA_ na ubofye _Oanisha_.

Ndiyo hivyo tu. Kifaa husogea juu hadi _ZIMEUNGANISHWA_, na tangu hapo huunganika tena chenyewe kinapowashwa karibu. Kinabaki kwenye paneli chini ya _ZIMEOANISHWA_ wakati kiko mbali, ambapo unaweza _Kuunganisha_ kwa mkono, _Kutenganisha_, au _Kusahau_ ili kuanza upya.

Ikiwa sauti inaendelea kutoka kwenye laptop baada ya vipokea sauti vya masikioni kuunganika, vichague kama towe katika paneli ya Audio.

### Kuchagua mahali sauti inapotoka na inapoingia

Paneli ya Audio ina sehemu tatu:

- _TOWE_ ina sauti, na kila mahali ambapo sauti inaweza kwenda: spika za laptop, vipokea sauti vya masikioni, kifuatiliaji kupitia HDMI, spika ya Bluetooth. Bofya moja ili kutuma kila kitu huko, pamoja na kinachochezwa tayari.
- _INGIZO_ hufanya vivyo hivyo kwa maikrofoni.
- _VYANZO_ huorodhesha kila programu inayotengeneza sauti sasa hivi ikiwa na sauti yake yenyewe, kwa hiyo unaweza kupunguza sauti ya kichupo kimoja cha kivinjari au mchezo bila kugusa mengineyo. Huonekana tu wakati kuna kitu kinachezwa.

Kwenye kibodi, vitufe vya sauti na kunyamazisha hufanya unachotarajia, na `Alt` pamoja na sauti juu au chini husogeza katika hatua ndogo zaidi. `Shift + Mute` huruka hadi towe linalofuata, ambayo ni njia ya haraka ya kupishana kati ya spika na vipokea sauti vya masikioni. Kitufe cha kunyamazisha maikrofoni hunyamazisha maikrofoni.

### Kutoka kwenye terminal

| Amri | Inachofanya |
| --- | --- |
| `omarchy bluetooth status` | Ikiwa Bluetooth imewashwa, na kilichounganishwa |
| `omarchy bluetooth on`, `off`, `toggle` | Redio ya Bluetooth, inayokumbukwa baada ya kuwasha upya |
| `omarchy bluetooth scan` | Tafuta vifaa vya karibu |
| `omarchy bluetooth pair "AirPods Pro"` | Oanisha, amini, na unganisha kifaa, kwa jina au anwani |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sawa na vitufe vya paneli |
| `omarchy audio output switch` | Ruka hadi towe linalofuata |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Sauti, au `+1` na `-1` kwa hatua ndogo |
| `omarchy audio input mute` | Nyamazisha au ondoa unyamazishaji wa maikrofoni |

Ikiwa sauti au Bluetooth zitaacha kufanya kazi kabisa, tazama [utatuzi wa matatizo](50-troubleshooting.md).

## Viashiria

Kundi dogo lililo katikati ni wijeti ya viashiria. Hizi ni glyph za hali kwa modi ulizowasha: usisumbue, mwanga wa usiku, [kikumbusho](13-reminders.md) kilicho kwenye foleni, rekodi ya skrini inayoendelea, na kubaki macho, pamoja na maonyo mekundu wakati sudo isiyo na nenosiri au [kuingia bila nenosiri](49-security.md#passwordless-login) imewashwa. Huwaka wakati modi inatumika na vinginevyo hubaki mbali na njia. Elea karibu tu nazo, mahali ambapo zisizotumika zingekaa, na hizo hufifia ndani zikiwa zimepunguzwa mwanga, kwa hiyo unaweza kubofya moja ili kuiwasha bila kujua hotkey yake. Kubofya iliyo hai huizima tena. Moja zaidi ni ya hali tu: kipindi cha mbali huwaka jekundu wakati mtu ameunganika kwenye mashine hii kupitia gliff. Modi zenyewe zimeelezwa katika [vigeuza](16-toggles-idle-screensaver.md).

Ikiwa unapendelea ziwe zinaonekana kila wakati, weka `alwaysShow` kuwa `true` kwenye ingizo la `omarchy.indicators` katika [faili ya usanidi](#the-config-file). Na ikiwa unajali baadhi tu kati yazo, orodhesha unazozitaka katika `items`: `["Dnd", "Reminder", "NightLight"]`. Unaweza kuwa na wijeti zaidi ya moja ya viashiria, kwa hiyo sehemu tofauti zinaweza kuonyesha seti ndogo tofauti.

## Kupanga upya upau

Sio lazima ufungue faili ya usanidi ili kusogeza vitu. Unaifanya kwa kipanya:

- **Sogeza upau.** Shika sehemu tupu ya upau karibu na katikati na uiburute kuelekea ukingo mwingine wa skrini, na upau huhamia huko. Kushoto, kulia, juu, au chini zote hufanya kazi, na kila wijeti hubadilika (mipau wima hurudi katika maumbo mafupi ya aikoni pekee). Kubofya-na-kushikilia huanzisha uburutaji huo huo.
- **Badilisha usuli wake.** Bofya mara mbili kushoto sehemu hiyo hiyo tupu ili kuzungusha usuli wa upau kutoka wazi hadi wa kioo hadi usioangaza.
- **Sogeza wijeti.** Buruta wijeti yoyote ili kuipanga upya au kuitupa katika sehemu nyingine. Wijeti nyingine hutengana ili kutengeneza nafasi mahali itakapotua.

Katikati ya upau ni kisanduku: chochote kilicho ndani yake hubaki katikati kama kundi moja, na wijeti za pande zote mbili zake hutegemea kingo zake. Wakati unaburuta wijeti kisanduku huonekana kama muhtasari, au mstari kupitia upau wakati kiko tupu, na unaweza kutupa ndani yake au kando yake. Wakati utupaji ungetua katika kisanduku, kisanduku hukua ili kuchukua wijeti ndani.

Wijeti unayoitaka karibu lakini si kuonekana kila wakati inaweza kwenda katika droo ya trei: iburute hadi kwenye trei, na droo hufunguka ili kuichukua. Inakaa huko baada ya aikoni za programu, huonekana wakati wowote droo inapoonekana, na huweka droo yake wazi wakati paneli yake iko juu. Iburute nje tena hadi kwenye upau ili kuirudisha.

Ikiwa unapendelea kuchagua kutoka kwenye menyu, _Mwonekano > Upau wa Menyu_ ina nafasi, na _Usuli_ huchagua jinsi upau unavyochorwa: _Usioangaza_, _Wa kioo_ (unaopitisha mwanga, ukiwa na kilicho nyuma yake kimefifishwa), au _Wazi_.

Mambo hayo hayo yana amri, ambayo ndiyo unayoitaka kwa usanidi wa [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Ili kuongeza au kuondoa wijeti kabisa, tumia amri za plugin. `omarchy plugin list` huchapisha kila wijeti ambayo shell inaijua pamoja na id yake, na kisha:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Kuficha upau

`Super + Shift + Space` hugeuza upau kuzima na kuwasha tena. Paneli na hotkey zinaendelea kufanya kazi, unarudishiwa tu pikseli. Pia iko kwenye menyu chini ya _Mwonekano > Upau wa Menyu > Ficha_.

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

Kila wijeti ni ingizo moja katika mojawapo ya safu tano za mpangilio, na mipangilio yake hukaa ndani ya ingizo hilo. Hakuna faili tofauti ya mipangilio na hakuna kitu kidogo cha `config`. `format` ya saa, `formatAlt` (ambayo kubofya kulia huzungukia), na `verticalFormat` zote huishi pale pale kwenye `{ "id": "omarchy.clock" }`.

`center` ni kisanduku kilicho katikati ya upau: kila kitu kilicho ndani yake kiko katikati ya skrini kama kundi moja. `centerBegin` na `centerEnd` hutegemea pande zote mbili za kisanduku, ambayo ndiyo jinsi saa inavyobaki katikati hasa hata wakati hali ya hewa na beji ya sasisho zinapokuja na kuondoka. Weka wijeti zaidi ya moja katika `center` na ziko katikati pamoja; kiache tupu na `centerBegin` na `centerEnd` hukutana katikati ya upau.

Kanuni moja inayofaa kuijua kwa moyo: **mara tu unapokuwa na `shell.json` yako mwenyewe, ndiyo inayohesabika**. Hadi utakapobinafsisha chochote, shell husoma faili chaguo-msingi ya Omarchy. Mara tu unapoburuta wijeti, kuendesha `omarchy bar`, au kuhariri faili mwenyewe, inakuwa yako. Omarchy haiunganishi chaguo-msingi zake katika faili yako, kwa hiyo wijeti mpya chaguo-msingi katika matoleo yajayo ya Omarchy hazitaonekana kwenye upau wako kiotomatiki. `omarchy bar defaults` hurudisha mpangilio uliotolewa wakati wowote unapotaka kuanza upya kabisa.

Faili hiyo hiyo pia huhifadhi muda wako wa kutotumika katika kiwango cha juu, nje ya ufunguo wa `bar`. Tazama [idle](16-toggles-idle-screensaver.md#idle).
