# Viongezi vya Shell

Karibu kila kitu unachokiona kwenye eneo-kazi la Omarchy ni kiongezi: upau wa juu na kila wijeti iliyoko juu yake, paneli zinazoshuka kutoka juu yake, viwekeleo vya skrini nzima kama vile kiteua emoji na kisimamizi cha ubao wa kunakili, menyu yenyewe ya Omarchy, skrini ya kufunga, na huduma za chinichini zinazofuatilia betri yako na kuipasha skrini yako joto usiku. Zote zinaendeshwa ndani ya programu moja inayoishi kwa muda mrefu inayoitwa `omarchy-shell`, iliyojengwa juu ya Quickshell.

Hilo lina umuhimu kwako kwa sababu linamaanisha unaweza kuzima sehemu za eneo-kazi, kuzibadilisha na nyingine, kuongeza zile ambazo watu wengine wametengeneza, au kuandika zako mwenyewe, bila kugusa hata mstari mmoja wa msimbo asili wa Omarchy.

Kuna aina mbili:

- **Viongezi vilivyojengwa ndani** huja pamoja na Omarchy na huishi katika `$OMARCHY_PATH/shell/plugins/`. Vitambulisho vyake vyote huanza na `omarchy.`, kama vile `omarchy.clock`, `omarchy.network`, na `omarchy.notifications`. Kiambishi awali hicho kimehifadhiwa, hivyo hakuna kiongezi cha mtu mwingine kinachoweza kukidai.
- **Viongezi vya wahusika wengine** ni chochote unachoongeza wewe mwenyewe, majaribio yako mwenyewe au kitu ulichokipata mtandaoni. Huishi katika `~/.config/omarchy/plugins/`, na hupata mwonekano mdogo zaidi wa shell kuliko vile vilivyojengwa ndani.

## Kuona ulivyo navyo

```
omarchy plugin list
```

Hiyo huchapisha kila kiongezi pamoja na kitambulisho chake, kama kimewashwa, kama ni cha kujengwa ndani au cha wahusika wengine, aina zake, na jina lake la kuonyesha. Ongeza `--json` kama unakilisha kwa kitu kingine.

## Kuvizima na kuviwasha

Tumia _Usanidi > Viongezi_ katika menyu ya Omarchy (`Super + Space`), ambayo ina Washa, Zima, Ongeza, Kloni, na Ondoa, kila kimoja kikiwa na kiteuzi kinachoonyesha tu viongezi vinavyofaa kwa kitendo hicho. Au kutoka kwenye terminali:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Upau wenyewe ni kiongezi kisicho na hali ya kuzimwa. Daima kuna upau mmoja tu hasa, hivyo unaubadilisha kwa kuwasha mwingine. Mahali wijeti zinapokaa kwenye upau kumeelezwa katika [upau wa juu](09-the-top-bar.md).

## Kuongeza kiongezi alichotengeneza mtu mwingine

Anza katika [plugins.omarchy.org](https://plugins.omarchy.org), soko la viongezi vya shell vya Omarchy. Kiongezi cha wahusika wengine ni hazina tu ya git yenye `manifest.json` kwenye mzizi wake, hivyo unaongeza kimoja kwa URL yake, kutoka _Usanidi > Viongezi > Ongeza_ au terminali:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Kabla hakijafanya chochote, kinakuonyesha URL na kukuomba uthibitishe. Chukulia hilo kwa uzito: kiongezi ni msimbo usio na vizuizi unaoendeshwa ndani ya eneo-kazi lako, ukiwa na kila kitu akaunti yako ya mtumiaji inaweza kufikia. Omarchy huziweka huduma zake za uthibitishaji mbali na ufikiaji wa kiongezi cha wahusika wengine, lakini hiyo ndiyo ukuta pekee. Ongeza tu hazina ambazo uko tayari kuziendesha, na uzisome kabla ya kuziwasha.

Kuongeza kiongezi hunakili faili tu. Inapakua hazina, inakagua kama ni kiongezi sahihi, inakataa kama kiongezi kingine tayari kinadai kitambulisho hicho hicho, na kukihamishia katika `~/.config/omarchy/plugins/<id>/`. Kamwe haiendeshi chochote kutoka kwenye kiongezi, kamwe haitekelezi huku ya usakinishaji, na kamwe haiombi sudo. Bila `--enable` inauliza kama unataka kiwashwe sasa, na unaweza kusema hapana na kwenda kusoma msimbo kwanza.

Ili kusema wijeti ya upau iende wapi, ipe uwekaji: `--section tray`, `--index 2`, au `--before`/`--after` wijeti nyingine. Hiyo hukiwasha papo hapo, bila kuuliza.

### Kusasisha

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bila kitambulisho husasisha kila kiongezi ulichoongeza kutoka git. Inakuonyesha tofauti kabla ya kuitumia, inakataa kusasisha kama una mabadiliko ya ndani ambayo haiwezi kuyapita kwa fast-forward, na hurudisha nyuma kama toleo jipya litashindwa uthibitishaji.

### Kuondoa

```
omarchy plugin remove acme.weather
```

Kuondoa huzima kiongezi kwanza, kisha hukifuta kama kilitoka git (hazina bado iko mtandaoni), au huondoa kiungo chake kama ni symlink. Folda ya kiongezi iliyotengenezwa kwa mkono isiyo na hazina ya git huhamishiwa kwenye nakala rudufu yenye muhuri wa muda ndani ya saraka ya viongezi badala ya kufutwa kabisa.

## Kukiklonia kiongezi kilichojengwa ndani ili kukibadilisha

Hii ndiyo sehemu ninayoipenda zaidi. Kama unataka kubadilisha jinsi wijeti iliyojengwa ndani inavyofanya kazi, usihariri faili zilizo chini ya `$OMARCHY_PATH`. Hizo ni za kifurushi na sasisho lijalo litaandika juu yake. Ikilonie badala yake:

```
omarchy plugin clone omarchy.clock
```

Hiyo hunakili kiongezi chote katika `~/.config/omarchy/plugins/dhh.clock` (jina lako la mtumiaji, si langu), hukipa jina jipya "Saa Yangu", hukiwasha, na kuhamisha shell kutoka kwenye kilichojengwa ndani kwenda kwenye nakala yako, huku ikihifadhi nafasi na mipangilio ya wijeti ya upau iliyopo. Ongeza `--edit` ili kufungua saraka mpya katika `$EDITOR` yako mara moja, ambayo ndiyo _Usanidi > Viongezi > Kloni_ ya menyu hukufanyia.

Kiambishi awali cha jina la mtumiaji huweka kitambulisho cha kloni yako kuwa chako, hivyo kuishiriki hakuigongani na ya mtu mwingine yeyote. Chochote kilichokuwa kinarejelea `omarchy.clock` huelekezwa kwenye kloni yako, hivyo hakuna kingine kinachohitaji kusasishwa. Na kama utaiharibu, `omarchy plugin remove dhh.clock` hurudisha kilichojengwa ndani.

Kuhifadhi faili popote chini ya `~/.config/omarchy/plugins/` hupakia upya kiongezi kiotomatiki, hivyo unaweza kuacha kihariri kikiwa wazi na kutazama mabadiliko yako yakitokea.

## Kuandika chako mwenyewe

Kiongezi ni saraka yenye `manifest.json` na QML fulani, lugha ambayo violesura vya Quickshell vimeandikwa kwayo. Manifest hutangaza `schemaVersion: 1`, `id`, `name`, `version`, `kinds` moja au zaidi, na kitu cha `entryPoints` kinachoelekeza kwenye faili ya QML kwa kila aina:

| Aina | Ni nini |
|------|------------|
| `bar-widget` | Kipengele ambacho upau unaotumika unaweza kukiweka kwenye sehemu |
| `panel` | Dirisha linaloelea linalodumu au linaloitwa |
| `overlay` | Kiwekeleo cha skrini nzima |
| `menu` | Uso wa menyu unaoitwa |
| `service` | Singleton isiyo na kichwa isiyo na UI |
| `bar` | Upau kamili unaochukua nafasi ya ule uliojengwa ndani |

Kiongezi kinaweza kutangaza aina kadhaa kwa mara moja: kiongezi cha media ni `service` na `bar-widget` kwa pamoja. Wijeti za upau hupata bloku ya ziada ya `barWidget` yenye jina la kuonyesha, kategoria, `defaultSection` ya hiari, na `allowMultiple`, inayosema kama ina maana kuwa na zaidi ya moja kwenye upau. Wijeti nyingi huiweka kuwa `false`; vitenganishi na viashiria huiweka kuwa `true`.

Kabla hujachapisha chochote, kikague:

```
omarchy plugin validate ./my-plugin
```

Hiyo huendesha ukaguzi ule ule ambao shell hufanya wakati wa kupakia: toleo la schema, sehemu zinazohitajika, kitambulisho ambacho hakijahifadhiwa, pointi za kuingilia ambazo ni njia salama zinazohusiana na zipo kweli, pointi ya kuingilia kwa kila aina uliyodai, na hakuna symlinks popote ndani ya folda.

Kwa uundaji wa viongezi, angalia [marejeleo ya shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) na [katalogi ya viongezi vya msanidi wa kwanza](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Kile viongezi vya wahusika wengine vinavyoweza na visivyoweza kufanya

- Kiongezi cha wahusika wengine hupata kiolesura kilichopimwa kwa huduma yake yenyewe na mzunguko wake wa maisha, bila ufikiaji wa moja kwa moja wa huduma za uthibitishaji. Viongezi vya kuonekana bado hushiriki mandhari ya QML ya shell, na msimbo wote wa viongezi huendeshwa ukiwa na kila kitu akaunti yako ya mtumiaji inaweza kufikia.
- Kloni ya kiongezi kilichojengwa ndani huhifadhi tu usanidi na miito ya UI ambayo asili yake iliihitaji.
- Upau mbadala unaweza kuonyesha wijeti zilizosakinishwa, lakini wijeti ya wahusika wengine inayotegemea huduma yake yenyewe ya chinichini inaweza kuwa na utendaji uliopungua hapo, kwa sababu upau hauruhusiwi kuomba huduma hai ya kiongezi kingine. Rudi kwenye `omarchy.bar` iliyojengwa ndani kama wijeti kama hiyo inahitaji huduma yake mshirika.

### Jinsi hali ya kuwashwa inavyohifadhiwa

Hali ya kuwashwa huishi katika `~/.config/omarchy/shell.json`. Kiongezi cha wahusika wengine kimewashwa hasa wakati kitambulisho chake kinapoonekana mahali fulani katika faili hiyo: kama ingizo la mpangilio wa upau, kama ingizo katika `plugins[]`, au kama `bar.id`. Viongezi vilivyojengwa ndani ambavyo si wijeti za upau ni kinyume chake: vimewashwa kwa chaguo-msingi na huzimwa tu kwa kuorodheshwa katika `disabledPlugins[]`.

## Kushiriki chako na dunia

Ukishatengeneza kitu unachokipenda, kiweke katika hazina ya git ya umma. Huo ndio utaratibu wote wa usambazaji: mtu yeyote anaweza kisha kuendesha `omarchy plugin add` dhidi ya URL yako na kukipata kikiendeshwa ndani ya sekunde chache.

Ili kuwasaidia watu kukipata kweli, kiorodheshe katika [plugins.omarchy.org](https://plugins.omarchy.org). Pia ndiyo mahali pa kwanza pa kuangalia unapojiuliza kama mtu tayari ametengeneza wijeti unayokaribia kuandika. Kiperuzi kabla hujaanza!
