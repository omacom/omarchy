# Plugin za Shell

Karibu kila kitu unachokiona kwenye desktop ya Omarchy ni plugin: upau wa juu na kila wijeti iliyo juu yake, paneli zinazoshuka kutoka juu yake, vifunikaji vya skrini nzima kama vile kichagua emoji na kidhibiti ubao wa kunakili, menyu yenyewe ya Omarchy, skrini ya kufunga, na huduma za chinichini zinazofuatilia betri yako na kuipatia skrini yako rangi yenye joto zaidi usiku. Zote zinaendeshwa ndani ya programu moja inayodumu kwa muda mrefu iitwayo `omarchy-shell`, iliyojengwa juu ya Quickshell.

Hilo lina umuhimu kwako kwa sababu linamaanisha unaweza kuzima sehemu za desktop, kuzibadilisha na nyingine, kuongeza zile walizotengeneza watu wengine, au kuandika zako mwenyewe, bila kugusa hata mstari mmoja wa msimbo asilia wa Omarchy.

Kuna aina mbili:

- **Plugin zilizojengwa ndani** huja na Omarchy na huishi katika `$OMARCHY_PATH/shell/plugins/`. Id zake zote huanza na `omarchy.`, kama vile `omarchy.clock`, `omarchy.network`, na `omarchy.notifications`. Kiambishi awali hicho kimehifadhiwa, kwa hiyo plugin ya mtu mwingine yeyote haiwezi kukidai.
- **Plugin za wahusika wengine** ni chochote unachoongeza mwenyewe, majaribio yako mwenyewe au kitu ulichokipata mtandaoni. Huishi katika `~/.config/omarchy/plugins/`, na hupata mtazamo wenye mipaka zaidi wa shell kuliko zilizojengwa ndani.

## Kuona ulizonazo

```
omarchy plugin list
```

Hiyo huchapisha kila plugin pamoja na id yake, ikiwa imewashwa, ikiwa imejengwa ndani au ni ya wahusika wengine, aina zake, na jina lake la kuonyesha. Ongeza `--json` ikiwa unaipa kitu kingine.

## Kuziwasha na kuzizima

Tumia _Mipangilio > Plugin_ katika menyu ya Omarchy (`Super + Space`), ambayo ina Washa, Zima, Ongeza, Klonia, na Ondoa, kila moja ikiwa na kichaguzi kinachotoa tu plugin zinazofaa kwa kitendo hicho. Au kutoka kwenye terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Upau wenyewe ni plugin isiyo na hali ya kuzimwa. Daima kuna upau mmoja tu hasa, kwa hiyo unaubadilisha kwa kuwasha mwingine. Mahali wijeti zinapokaa kwenye upau kumeelezwa katika [upau wa juu](09-the-top-bar.md).

## Kuongeza plugin aliyotengeneza mtu mwingine

Anza katika [plugins.omarchy.org](https://plugins.omarchy.org), soko la plugin za shell za Omarchy. Plugin ya wahusika wengine ni repo ya git tu yenye `manifest.json` kwenye mzizi wake, kwa hiyo unaiongeza kwa URL yake, kutoka _Mipangilio > Plugin > Ongeza Plugin_ au terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Kabla haijafanya chochote, inakuonyesha URL na kukuomba uthibitishe. Chukulia hilo kwa uzito: plugin ni msimbo usiowekewa mipaka ya usalama unaoendeshwa ndani ya desktop yako, ukiwa na kila kitu ambacho akaunti yako ya mtumiaji inaweza kukifikia. Omarchy huziweka huduma zake za uthibitishaji mbali na ufikiaji wa plugin ya wahusika wengine, lakini huo ndio ukuta pekee. Ongeza tu repo ulizo tayari kuziendesha, na uzisome kabla ya kuziwasha.

Kuongeza plugin hunakili faili tu. Inapakua repo, huangalia kuwa ni plugin halali, hukataa ikiwa plugin nyingine tayari inadai id hiyo hiyo, na kuihamishia kwenye `~/.config/omarchy/plugins/<id>/`. Kamwe haiendeshi chochote kutoka kwenye plugin, kamwe haitekelezi hoki ya usakinishaji, na kamwe haiombi sudo. Bila `--enable` inauliza ikiwa unataka iwashwe sasa, na unaweza kusema hapana na kwenda kusoma msimbo kwanza.

Ili kusema wijeti ya upau iende wapi, ipe uwekaji: `--section tray`, `--index 2`, au `--before`/`--after` wijeti nyingine. Hiyo huiwasha pale pale, bila kuuliza.

### Kusasisha

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ikiwa haina id husasisha kila plugin uliyoongeza kutoka git. Inakuonyesha tofauti kabla ya kuitumia, hukataa kusasisha ikiwa una mabadiliko ya ndani ambayo haiwezi kuyapita kwa fast-forward, na hurudisha nyuma ikiwa toleo jipya litashindwa uhakiki.

### Kuondoa

```
omarchy plugin remove acme.weather
```

Kuondoa huzima plugin kwanza, kisha huifuta ikiwa ilitoka git (repo bado iko mtandaoni), au huiondoa kiungo ikiwa ni symlink. Folda ya plugin iliyotengenezwa kwa mkono isiyo na repo ya git huhamishiwa kwenye hifadhi rudufu yenye muhuri wa muda ndani ya saraka ya plugin badala ya kufutwa moja kwa moja.

## Kuklonia iliyojengwa ndani ili kuibadilisha

Hii ndiyo sehemu ninayoipenda zaidi. Ikiwa unataka kubadilisha jinsi wijeti iliyojengwa ndani inavyofanya kazi, usihariri faili zilizo chini ya `$OMARCHY_PATH`. Hizo ni za kifurushi na sasisho lijalo litazibadilisha. Iklonie badala yake:

```
omarchy plugin clone omarchy.clock
```

Hiyo hunakili plugin nzima kwenye `~/.config/omarchy/plugins/dhh.clock` (jina lako la mtumiaji, si langu), huipa jina jipya "My Clock", huiwasha, na kuhamisha shell kutoka iliyojengwa ndani kwenda kwenye nakala yako, huku ikiweka nafasi na mipangilio ya wijeti ya upau iliyopo. Ongeza `--edit` ili kufungua saraka mpya katika `$EDITOR` yako mara moja, ambayo ndiyo menyu ya _Mipangilio > Plugin > Klonia Plugin_ inakufanyia.

Kiambishi awali cha jina la mtumiaji huifanya id ya kloni yako kuwa yako, kwa hiyo kuishiriki hakugongani na ya mtu mwingine yeyote. Chochote kilichorejelea `omarchy.clock` huelekezwa kwenye kloni yako, kwa hiyo hakuna kingine kinachohitaji kusasishwa. Na ukiichafua, `omarchy plugin remove dhh.clock` hurudisha iliyojengwa ndani.

Kuhifadhi faili popote chini ya `~/.config/omarchy/plugins/` huipakia plugin upya kiotomatiki, kwa hiyo unaweza kuacha kihariri wazi na kuangalia mabadiliko yako yakitua.

## Kuandika yako mwenyewe

Plugin ni saraka yenye `manifest.json` na QML fulani, lugha ambayo violesura vya Quickshell vimeandikwa kwayo. Manifest hutangaza `schemaVersion: 1`, `id`, `name`, `version`, `kinds` moja au zaidi, na kipengee cha `entryPoints` kinachoelekeza kwenye faili ya QML kwa kila aina:

| Aina | Ni nini |
|------|------------|
| `bar-widget` | Kipengele ambacho upau unaotumika unaweza kukiweka kwenye sehemu |
| `panel` | Dirisha linaloelea linalodumu au linaloitwa |
| `overlay` | Ufunikaji wa skrini nzima |
| `menu` | Uso wa menyu unaoitwa |
| `service` | Huduma moja inayofanya kazi chinichini bila UI |
| `bar` | Upau kamili unaochukua nafasi ya ule uliojengwa ndani |

Plugin inaweza kutangaza aina kadhaa kwa mara moja: plugin ya media ni `service` na `bar-widget` kwa pamoja. Wijeti za upau hupata bloku ya ziada ya `barWidget` yenye jina la kuonyesha, kategoria, `defaultSection` ya hiari, na `allowMultiple`, ambayo husema ikiwa ina maana kuwa na zaidi ya moja kwenye upau. Wijeti nyingi huiweka kuwa `false`; spacer na viashiria huiweka kuwa `true`.

Kabla ya kuchapisha chochote, ikague:

```
omarchy plugin validate ./my-plugin
```

Hiyo huendesha ukaguzi ule ule ambao shell hufanya wakati wa kupakia: toleo la schema, sehemu zinazohitajika, id ambayo haijahifadhiwa, pointi za kuingilia ambazo ni njia linganishi salama na zipo kweli, pointi ya kuingilia kwa kila aina uliyodai, na hakuna symlink popote ndani ya folda.

Kwa uendelezaji wa plugin, angalia [marejeleo ya shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) na [katalogi ya plugin za first-party](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Plugin za wahusika wengine zinaweza na haziwezi kufanya nini

- Plugin ya wahusika wengine hupata kiolesura kilichowekewa upeo kwa huduma na mzunguko wa maisha wake yenyewe, bila ufikiaji wa moja kwa moja kwa huduma za uthibitishaji. Plugin za kuona bado hushiriki mandhari ya QML ya shell, na msimbo wote wa plugin huendeshwa ukiwa na kila kitu ambacho akaunti yako ya mtumiaji inaweza kufikia.
- Kloni ya iliyojengwa ndani huhifadhi tu miito ya usanidi na UI ambayo asilia yake iliihitaji.
- Upau mbadala unaweza kuonyesha wijeti zilizosakinishwa, lakini wijeti ya wahusika wengine inayotegemea huduma yake yenyewe ya chinichini inaweza kuwa na utendaji uliopunguzwa hapo, kwa sababu upau hauruhusiwi kuomba huduma hai ya plugin nyingine. Rudi kwenye `omarchy.bar` iliyojengwa ndani ikiwa wijeti kama hiyo inahitaji huduma yake mshirika.

### Hali ya kuwashwa huhifadhiwaje

Hali ya kuwashwa huishi katika `~/.config/omarchy/shell.json`. Plugin ya wahusika wengine huwashwa hasa wakati id yake inapoonekana mahali fulani katika faili hiyo: kama kipengee cha mpangilio wa upau, kama kipengee katika `plugins[]`, au kama `bar.id`. Plugin zilizojengwa ndani ambazo si wijeti za upau ni kinyume chake: zimewashwa kwa chaguo-msingi na huzimwa tu kwa kuorodheshwa katika `disabledPlugins[]`.

## Kushiriki yako na dunia

Ukishatengeneza kitu unachokipenda, kiweke katika repo ya git ya umma. Hiyo ndiyo njia nzima ya usambazaji: mtu yeyote anaweza kisha kuendesha `omarchy plugin add` dhidi ya URL yako na kuifanya iendeshe ndani ya sekunde.

Ili kuwasaidia watu kuipata kweli, iorodheshe katika [plugins.omarchy.org](https://plugins.omarchy.org). Pia ni mahali pa kwanza pa kuangalia unaposhangaa ikiwa mtu tayari amejenga wijeti unayokaribia kuandika. Ivinjari kabla ya kuanza!
