# Upau wa Juu

Ukanda ulio juu ya skrini yako ni upau wa juu. Unaonyesha maeneo yako ya kazi, saa, na hali ya sauti, mtandao, betri na mengineyo, na kila aikoni iliyo juu yake hufungua paneli ambapo unabadilisha mambo hayo. Ni kipande pekee cha eneo-kazi kinachobaki skrini kila wakati, kwa hiyo inafaa kujua glyph hizo ndogo zote zinafanya nini.

Upau wa juu ni sehemu ya shell ya Omarchy, programu moja ambayo pia huchora menyu, arifa, madirisha ibukizi ya sauti na mwangaza, na skrini ya kufunga. Ndiyo maana inaambatana kimtindo kikamilifu na kila kitu kingine na ndiyo maana paneli hufunguka papo hapo badala ya kuanzisha programu mpya.

## Kilicho juu yake kwa chaguo-msingi

Upau wa juu una sehemu tatu:

- **Kushoto:** nembo ya Omarchy (ambayo hufungua menyu ya Omarchy) na viashiria vya eneo la kazi.
- **Katikati:** [viashiria](#indicators) vya hali, saa, Elsewhen (saa ya dunia), hali ya hewa, na beji ya sasisho la Omarchy.
- **Kulia:** trei ya mfumo (aikoni kutoka programu zinazoendeshwa), mpangilio wa kibodi, mawakala, bluetooth, sauti, mtandao, onyesho, na nishati.

![Kushoto kwa upau wa juu: nembo ya Omarchy na namba za maeneo ya kazi](images/top-bar-left.webp)
![Katikati kwa upau wa juu: viashiria vya hali, saa, saa ya dunia, na hali ya hewa](images/top-bar-center.webp)

![Kulia kwa upau wa juu: trei, kisha mawakala, bluetooth, sauti, onyesho, mtandao, na nishati](images/top-bar-right.webp)

Baadhi ya hizo huonekana tu zinapokuwa na jambo la kusema:

- Mpangilio wa kibodi huonekana tu ikiwa umesanidi mpangilio au mbinu ya uingizaji zaidi ya moja.
- Beji ya sasisho huonekana tu kunapokuwa na sasisho la Omarchy linalosubiri.
- Wijeti ya kamera huonekana kulia kamera yako ya wavuti inapotumika, ikiwa na gamma, utofautishaji, na kujaa rangi kwa picha yake.
- Wijeti ya Shure MV7+ huonekana kulia maikrofoni hiyo inapochomekwa.

## Kubofya huku na kule

Karibu kila wijeti hufanya jambo kwa kubofya kushoto, kulia, na katikati, na kadhaa huitikia kusogeza. Hii ndiyo sehemu watu huikosa: vitufe vya kulia na katikati ndipo vitu vizuri vingi hujificha.

| Wijeti | Kushoto | Kulia | Katikati / kusogeza |
| --- | --- | --- | --- |
| Menyu | Menyu ya Omarchy | Terminali mpya | — |
| Maeneo ya kazi | Lenga eneo hilo la kazi kwenye kifuatiliaji hiki | — | Sogeza: eneo la kazi lifuatalo/lililotangulia |
| Saa | Dirisha ibukizi la kalenda | Zungusha umbizo la lebo | Katikati: kichagua saa za eneo |
| Saa ya dunia | Paneli ya saa ya dunia | Onyesha upya | Katikati: onyesha upya |
| Hali ya hewa | Dirisha ibukizi la utabiri | Hali kamili ya hewa kama arifa | Katikati: onyesha upya |
| Sauti | Paneli ya sauti | Nyamazisha | Katikati: paneli · sogeza: sauti |
| Maikrofoni | Nyamazisha maikrofoni | — | Katikati: paneli ya sauti · sogeza: sauti ya uingizaji |
| Mtandao | Paneli ya mtandao | — | — |
| Bluetooth | Paneli ya Bluetooth | Geuza redio | — |
| Onyesho | Paneli ya onyesho | — | Sogeza: mwangaza |
| Nishati | Paneli ya nishati | Geuza asilimia ya betri | — |
| Midia | Cheza/sitisha | Dirisha ibukizi la sanaa ya jalada | Katikati: ifuatayo · sogeza: iliyotangulia/ifuatao |
| Mawakala | Paneli ya mawakala | Zindua wakala wako | Katikati: onyesha upya matumizi |
| Trei | Elea ili kufichua droo | Bofya kulia kwenye chevron ili kudhibiti | — |
| Sasisho la Omarchy | Endesha sasisho | — | — |

Si kila kitu kilicho kwenye jedwali hilo kiko kwenye upau wako wa juu kuanzia mwanzo. Wijeti ya midia (kinachochezwa sasa, ikiwa na wimbo na msanii wanaosogeza) na wijeti ya maikrofoni zote zimejengwa ndani lakini zimezimwa kwa chaguo-msingi. Ziongeze ukizitaka, kama ilivyoelezwa chini ya [kupangilia upau](#rearranging-the-bar).

## Paneli

Kubofya aikoni kwenye upau wa juu hufungua paneli, ambayo ni dirisha ibukizi halisi lenye vitelezi, orodha, na urambazaji wa kibodi badala ya kidokezo. Kila moja pia ina hotkey, kwa hiyo huhitaji kamwe kulenga glyph ya pikseli 16:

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

Bluetooth, Audio, Display, na Power pia ziko kwenye menyu ya Omarchy chini ya _Setup > Hardware_, na Wi-Fi chini ya _Setup > Network_, kila moja kwa muda wote aikoni yake iko kwenye upau.

Paneli si visomaji tu. Ndipo unapofanya jambo lenyewe:

- **Audio** ina kitelezi kikuu cha sauti, kichagua kifaa cha kutoa sauti, na kichanganya cha kila programu, kwa hiyo unaweza kupunguza sauti ya kichupo kile kimoja cha kivinjari bila kugusa kila kitu kingine.
- **Network** hutafuta Wi-Fi, huonyesha nguvu ya ishara, huunganisha, na hukuruhusu kuchagua mtoa DNS.
- **Bluetooth** huorodhesha vifaa vyako vikiwa na kuunganisha/kutenganisha na viwango vya betri. Kuoanisha kifaa kipya kumeelezwa chini ya [sauti na Bluetooth](#sound-and-bluetooth).
- **Power** huonyesha chaji ya betri yako, ukubwa, na afya, na kiwango cha betri ambacho usingizi wa mwisho ulitumia. Huchora saa 24 zilizopita za kiwango cha betri na muda kwenye nishati (elea juu ya saa ili kuona ilichotumia) pamoja na muda wako wa skrini kuwaka. Pia huweka kikomo cha kuchaji ili kuhifadhi betri (ikiwa na kuijaza mara moja hadi 100% kwa unaposafiri), na hubadilisha wasifu wa nishati (hukumbuka chaguo tofauti kwa betri na AC).
- **Display** huonyesha onyesho moja kwa wakati, likiwa na mwangaza wake, ukubwa wa maandishi, kipimo, azimio, na kiwango cha kuonyesha upya. Ukiwa na skrini zaidi ya moja, ramani iliyo chini huonyesha zote kwa ukubwa wao wa kulingana: buruta moja karibu na nyingine ili kuzipanga, bofya kulia moja ili kuizungusha, au badilisha usanidi mzima kati ya Extend na Mirror. Tazama [vifuatiliaji](34-monitors.md) kwa zaidi.
- **Clock** hufungua gridi ya mwezi ikiwa na namba za wiki za ISO na kusogeza mwezi.
- **World clock** huweka safu kwa kila jiji, ikiwa na hali yake ya hewa na jinsi siku yake inavyoendelea. Utafutaji hupata miji pamoja na saa za maeneo, kwa hiyo Fort Lauderdale ni Fort Lauderdale na si New York. Ikiwa mstari ulio juu unataja jiji lisilo sahihi, ubofye na useme ulipo. Chagua mahali kwenye saa nyingine ya eneo na saa ya mfumo huhamia huko pia, jambo ambalo linafaa unaposafiri. Elea juu ya jiji na ubofye kitufe cha mtu ili kusema nani anaishi huko: majina tupu, au `@` GitHub handles ili kuleta nyuso zao pamoja.

Kila paneli hutumia kibodi pamoja na kipanya: mishale husogeza, `Return` huamilisha, `Tab` husogea hadi paneli ya jirani, na `Esc` hufunga.

`Super + Ctrl + 1-9` huhesabu paneli kutoka kushoto kwenda kulia katika sehemu ya kulia, ikiruka trei kwa kuwa haina paneli yake yenyewe. Kwa hiyo namba inalingana na aikoni ambayo ungeielekezea.

### Tailscale na Dropbox

Wijeti mbili zaidi huonekana kwenye upau wa juu tu baada ya kusakinisha huduma inayolingana kutoka _Install > Service_, na zote mbili hufanya zaidi ya kuripoti hali. Tazama [programu na huduma za kibiashara](22-commercial-apps-services.md) kwa huduma zenyewe.

Paneli ya **Tailscale** huunganisha na kutenganisha tailnet yako (mtandao wa faragha ambao Tailscale hutengeneza kwa mashine zako), hubadilisha kati ya akaunti, na huchagua nodi ya kutoka, mashine ambayo trafiki yako ya intaneti hutokea kupitia kwayo (mashine zako mwenyewe na maeneo ya Mullvad yote huonekana kwenye orodha hiyo).

Pia hupekua mashine zako. Moja ikiwa imechaguliwa, `s` hutuma faili kwake kupitia Taildrop, uhamishaji wa faili wa Tailscale, ambayo ndiyo njia ya haraka zaidi ya kusogeza faili hadi kwenye simu yako au laptop nyingine. `c` hunakili IP ya mashine, `n` jina lake, na `d` jina lake kamili la DNS. Pia kuna kitufe cha kutuma kwenye kila safu ya mashine, ikiwa ungependa kubofya badala yake. Jambo hilo hilo kutoka kwenye terminali ni `omarchy tailscale send <machine> [file...]`. Tazama [mtandao](36-networking.md) kwa zaidi.

Paneli ya **Dropbox** hushughulikia kuingia, huonyesha kiasi cha hifadhi ulichotumia, na huorodhesha faili zilizosawazishwa hivi karibuni.

Kuondoa huduma yoyote kati ya hizo huiondoa wijeti yake kutoka kwenye upau wa juu.

## Sauti na Bluetooth

Paneli mbili hushughulikia kila kitu kuhusu unachosikia na kinachokusikia: Audio kwenye `Super + Ctrl + A` na Bluetooth kwenye `Super + Ctrl + B`. Zote mbili pia hufunguka kutoka kwenye aikoni zake kwenye upau wa juu.

### Kuunganisha vipokea sauti vya Bluetooth, spika, vipanya, na kibodi

1. Weka kifaa katika hali ya kuoanisha. Kwa kawaida hiyo ni kubonyeza kwa muda mrefu kitufe chake cha nishati au cha Bluetooth hadi taa iwake na kuzima.
2. Fungua paneli ya Bluetooth kwa `Super + Ctrl + B`. Hutafuta mara tu inapofunguka. Ikiwa Bluetooth imezimwa, iwashe kwenye paneli kwanza.
3. Tafuta kifaa chini ya _AVAILABLE_ na ubonyeze _Pair_.

Ni hivyo tu. Kifaa husogea juu hadi _CONNECTED_, na kuanzia hapo huunganika tena chenyewe kinapowashwa karibu. Hubaki kwenye paneli chini ya _PAIRED_ kikiwa mbali, ambapo unaweza _Connect_ kwa mkono, _Disconnect_, au _Forget_ ili kuanza upya.

Ikiwa sauti inaendelea kutoka kwenye laptop baada ya vipokea sauti kuunganika, vichague kama towe kwenye paneli ya Audio.

### Kuchagua sauti inakotoka na inakoingia

Paneli ya Audio ina sehemu tatu:

- _OUTPUT_ ina sauti, na kila mahali sauti inaweza kwenda: spika za laptop, vipokea sauti, kifuatiliaji kupitia HDMI, spika ya Bluetooth. Bofya moja ili kutuma kila kitu huko, ikijumuisha kinachochezwa tayari. AirPods zenye kughairi kelele pia huonyesha betri yao na hali tatu za kusikiliza hapa: _Noiseless_ huzuia dunia ya nje, _Adaptive_ hujirekebisha kulingana nayo, na _Transparent_ huiruhusu iingie.
- _INPUT_ hufanya jambo hilo hilo kwa maikrofoni.
- _SOURCES_ huorodhesha kila programu inayotengeneza sauti sasa hivi ikiwa na sauti yake yenyewe, kwa hiyo unaweza kupunguza sauti ya kichupo kimoja cha kivinjari au mchezo bila kugusa mengineyo. Huonekana tu wakati kitu kinachezwa.

Kwenye kibodi, vitufe vya sauti na kunyamazisha hufanya unachotarajia, na `Alt` pamoja na sauti juu au chini husogea kwa hatua ndogo zaidi. `Shift + Mute` huruka hadi towe linalofuata, ambayo ndiyo njia ya haraka ya kupishana kati ya spika na vipokea sauti. Kitufe cha kunyamazisha maikrofoni hunyamazisha maikrofoni.

### Kutoka kwenye terminali

| Amri | Inachofanya |
| --- | --- |
| `omarchy bluetooth status` | Ikiwa Bluetooth imewashwa, na kilichounganishwa |
| `omarchy bluetooth on`, `off`, `toggle` | Redio ya Bluetooth, inayokumbukwa baada ya kuwasha upya |
| `omarchy bluetooth scan` | Tafuta vifaa vya karibu |
| `omarchy bluetooth pair "AirPods Pro"` | Oanisha, amini, na unganisha kifaa, kwa jina au anwani |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Sawa na vitufe vya paneli |
| `omarchy audio output switch` | Ruka hadi towe linalofuata |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Sauti, au `+1` na `-1` kwa hatua ndogo |
| `omarchy audio input mute` | Nyamazisha au acha kunyamazisha maikrofoni |

Ikiwa sauti au Bluetooth itaacha kufanya kazi kabisa, tazama [utatuzi wa matatizo](50-troubleshooting.md).

## Viashiria

Kundi dogo lililo katikati ni wijeti ya viashiria. Hizi ni glyph za hali kwa hali ulizowasha: usisumbue, mwanga wa usiku, [kikumbusho](13-reminders.md) kilicho kwenye foleni, rekodi ya skrini inayoendelea, na kubaki macho, pamoja na maonyo, mekundu katika mandhari nyingi, wakati sudo isiyo na nenosiri au [kuingia bila nenosiri](49-security.md#passwordless-login) imewashwa. Huwaka wakati hali inatumika na vinginevyo hubaki mbali na njia. Elea karibu tu nazo, mahali ambapo zisizotumika zinge keti, na hizo huonekana zikiwa zimefifia, kwa hiyo unaweza kubofya moja ili kuiwasha bila kujua hotkey yake. Kubofya iliyo hai huizima tena. Nyingine moja ni ya hali tu: kipindi cha mbali huwaka jekundu wakati mtu ameunganishwa kwenye mashine hii kupitia gliff. Hali zenyewe zimeelezwa katika [geuza](16-toggles-idle-screensaver.md).

Wakati [Omarchy Dictation](15-text-extraction-dictation.md) inasikiliza, maikrofoni huonekana kwenye upau. Ibofye ili kusimamisha kurekodi na kubandika maandishi.

Ikiwa ungependa zingekuwa zinaonekana kila wakati, weka `alwaysShow` kuwa `true` kwenye kiingilio cha `omarchy.indicators` katika [faili ya usanidi](#the-config-file). Na ikiwa unajali baadhi tu kati yazo, orodhesha unazozitaka katika `items`: `["Dnd", "Reminder", "NightLight"]`. Unaweza kuwa na wijeti ya viashiria zaidi ya moja, kwa hiyo sehemu tofauti zinaweza kuonyesha vikundi vidogo tofauti.

## Kupangilia upau

Huhitaji kufungua faili ya usanidi ili kusogeza mambo. Unafanya hivyo kwa kipanya:

- **Sogeza upau.** Shika eneo tupu la upau karibu na katikati na uliburute kuelekea ukingo mwingine wa skrini, na upau husogea huko. Kushoto, kulia, juu, au chini zote hufanya kazi, na kila wijeti hubadilika (mipau wima hurudi kwenye maumbo mafupi ya aikoni pekee). Kubofya-na-kushikilia huanzisha ubururaji huo huo.
- **Badilisha mandharinyuma yake.** Bofya kushoto mara mbili kwenye eneo hilo hilo tupu ili kuzungusha mandharinyuma ya upau kutoka angavu hadi ya kioo hadi thabiti.
- **Sogeza wijeti.** Buruta wijeti yoyote ili kuipanga upya au kuitupa kwenye sehemu nyingine. Wijeti nyingine hujitenga ili kutengeneza nafasi mahali itakapotua.

Katikati ya upau ni kisanduku: chochote kilicho ndani yake hubaki katikati kama kundi moja, na wijeti zilizo pande zote mbili huning'inia kutoka kwenye kingo zake. Unapoburuta wijeti kisanduku huonekana kama muhtasari, au mstari unaovuka upau kikiwa tupu, na unaweza kuimwaga ndani yake au kando yake. Wakati mwago ungetua kwenye kisanduku, kisanduku hukua ili kuingiza wijeti.

Wijeti unayoitaka karibu lakini si kila wakati ionekane inaweza kwenda kwenye droo ya trei: iburute hadi kwenye trei, na droo hufunguka ili kuichukua. Huketi huko baada ya aikoni za programu, huonekana wakati wowote droo inapoonekana, na huweka droo yake wazi wakati paneli yake iko juu. Iburute tena nje hadi kwenye upau ili kuirejesha.

Ikiwa ungependa kuchagua kutoka kwenye menyu, _Appearance > Menu Bar_ ina nafasi, na _Background_ huchagua jinsi upau unavyochorwa: _Opaque_, _Glassy_ (inayoonekana ndani, ikiwa na kilicho nyuma yake kimefifishwa), au _Clear_.

Mambo hayo hayo yana amri, ambazo ndizo unazozitaka kwa usanidi wa [dotfiles](44-dotfiles.md):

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

Wijeti tatu zaidi zimejengwa ndani na zimezimwa kwa chaguo-msingi, kwa upau unaofanya kazi kama ule ulio kwenye kompyuta uliyotoka. Huonekana kwenye upau ulio juu au chini.

| Wijeti | Ni nini | Iwashe |
| --- | --- | --- |
| Window list | Madirisha ya eneo la kazi kwa aikoni na kichwa. Bofya moja ili kuilenga, au kupunguza uliyo ndani yake; bofya katikati huifunga | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Menyu za programu uliyo ndani yake na madirisha yake, na moja ya mfumo wakati menyu ya Omarchy haiko kwenye upau | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Toleo la Omarchy na kumbukumbu iliyo wazi | `omarchy plugin enable omarchy.screen-title` |

Orodha ya madirisha na upau wa menyu pia hurejesha madirisha yaliyopunguzwa. Bila mojawapo, dock iliyozimwa hutokea wakati dirisha limepunguzwa.

Menyu ya Omarchy inaweza kubeba neno kando ya nembo yake, kama vile Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menyu hufunguka katikati ya skrini. Ili ifunguke dhidi ya kitufe chake badala yake, kama menyu ya kuanza inavyofanya:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Kuficha upau

`Super + Shift + Space` hugeuza upau kuzima na kuwasha tena. Paneli na hotkey zinaendelea kufanya kazi, unarudishiwa pikseli tu. Pia iko kwenye menyu chini ya _Appearance > Menu Bar > Hide_.

## Faili ya usanidi

Yote huhifadhiwa katika `~/.config/omarchy/shell.json`, chini ya ufunguo wa `bar`. Hii hapa ni toleo lililopunguzwa:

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

Kila wijeti ni kiingilio kimoja katika mojawapo ya safu tano za mpangilio, na mipangilio yake huketi ndani ya kiingilio hicho. Hakuna faili tofauti ya mipangilio na hakuna kitu kidogo cha `config`. `format` ya saa, `formatAlt` (ambayo kubofya kulia huzunguka hadi kwayo), na `verticalFormat` zote huishi pale pale kwenye `{ "id": "omarchy.clock" }`.

`center` ni kisanduku kilicho katikati ya upau: kila kitu kilicho ndani yake kimewekwa katikati ya skrini kama kundi moja. `centerBegin` na `centerEnd` huning'inia kutoka pande zote mbili za kisanduku, ambayo ndiyo jinsi saa inavyobaki katikati kabisa hata hali ya hewa na beji ya sasisho zinapokuja na kuondoka. Weka wijeti zaidi ya moja katika `center` na huwekwa katikati pamoja; kiache tupu na `centerBegin` na `centerEnd` hukutana katikati ya upau.

Kanuni moja inayofaa kuijua kwa moyo: **pindi tu unapokuwa na `shell.json` yako mwenyewe, ndiyo inayohesabika**. Hadi unapobinafsisha chochote, shell husoma faili chaguo-msingi ya Omarchy. Wakati unapoburuta wijeti, kuendesha `omarchy bar`, au kuhariri faili mwenyewe, unamiliki. Omarchy haiunganishi chaguo-msingi zake kwenye faili yako, kwa hiyo wijeti mpya za chaguo-msingi katika matoleo yajayo ya Omarchy hazitaonekana kwenye upau wako kiotomatiki. `omarchy bar defaults` huweka mpangilio uliotolewa tena wakati wowote unapotaka kuanza na ukurasa safi.

Faili hiyo hiyo pia hushikilia nyakati zako za kutotenda kwenye kiwango cha juu, nje ya ufunguo wa `bar`. Tazama [kutotenda](16-toggles-idle-screensaver.md#idle).
