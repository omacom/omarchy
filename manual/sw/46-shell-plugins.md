# Programu-jalizi za Shell

Karibu kila kitu unachokiona kwenye desktop ya Omarchy ni programu-jalizi: upau wa juu na kila wijeti iliyo juu yake, paneli zinazoshuka kutoka kwake, viwekeleo vya skrini nzima kama vile kichagua emoji na kidhibiti cha ubao wa kunakili, menyu ya Omarchy yenyewe, skrini ya kufunga, na huduma za chinichini zinazofuatilia betri yako na kuipasha skrini yako joto usiku. Zote zinaendeshwa ndani ya programu moja inayodumu kwa muda mrefu iitwayo `omarchy-shell`, iliyojengwa juu ya Quickshell.

Hilo lina umuhimu kwako kwa sababu linamaanisha unaweza kuzima sehemu za desktop, kuzibadilisha, kuongeza zile ambazo watu wengine wamezitengeneza, au kuandika zako mwenyewe, bila kugusa hata mstari mmoja wa msimbo asilia wa Omarchy.

Kuna aina mbili:

- **Programu-jalizi zilizojengewa ndani** huja na Omarchy na hukaa katika `$OMARCHY_PATH/shell/plugins/`. Vitambulisho vyake vyote huanza na `omarchy.`, kama vile `omarchy.clock`, `omarchy.network`, na `omarchy.notifications`. Kiambishi awali hicho kimehifadhiwa, kwa hiyo programu-jalizi ya mtu mwingine yeyote haiwezi kukidai.
- **Programu-jalizi za wahusika wengine** ni chochote unachoongeza mwenyewe, majaribio yako mwenyewe au kitu ulichokipata mtandaoni. Hukaa katika `~/.config/omarchy/plugins/`, na hupata mwonekano mdogo zaidi wa shell kuliko zile zilizojengewa ndani.

## Kuona ulivyo navyo

```
omarchy plugin list
```

Hiyo huchapisha kila programu-jalizi pamoja na kitambulisho chake, kama imewashwa, kama imejengewa ndani au ni ya wahusika wengine, aina zake, na jina lake la kuonyesha. Ongeza `--json` kama unailisha kwa kitu kingine.

## Kuziwasha na kuzizima

Tumia _Setup > Plugins_ katika menyu ya Omarchy (`Super + Space`), ambayo ina Enable, Disable, Add, Clone, na Remove, kila moja ikiwa na kichaguzi kinachotoa tu programu-jalizi zinazofaa kwa kitendo hicho. Au kutoka kwenye terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Upau wenyewe ni programu-jalizi isiyo na hali ya kuzimwa. Daima kuna upau mmoja tu hasa, kwa hiyo unaubadilisha kwa kuwasha mwingine. Mahali wijeti zinapokaa kwenye upau kumeelezwa katika [upau wa juu](09-the-top-bar.md).

Vidokezo vya idhini vya desktop vya Omarchy (Polkit) vinahitaji skrini ya kufunga ili kuthibitisha kuwa umefungua. Ukizima `omarchy.lock` bila mbadala unaofanya kazi, desktop hukataa maombi bila kuonyesha kidokezo, hata unapotumia desktop. Endesha `omarchy plugin enable omarchy.lock` na ujaribu tena kitendo hicho. Hii haibadilishi jinsi `sudo` inavyofanya kazi kwenye terminal.

## Kuongeza programu-jalizi ambayo mtu mwingine ameitengeneza

Anza katika [plugins.omarchy.org](https://plugins.omarchy.org), soko la programu-jalizi za shell za Omarchy. Programu-jalizi ya wahusika wengine ni hazina ya git tu yenye `manifest.json` kwenye mizizi yake, kwa hiyo unaiongeza kwa URL yake, kutoka _Setup > Plugins > Add_ au terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Kabla haijafanya chochote, inakuonyesha URL na kukuomba uthibitishe. Chukulia hilo kwa uzito: programu-jalizi ni msimbo usio na sanduku la ulinzi unaoendeshwa ndani ya desktop yako, ukiwa na kila kitu ambacho akaunti yako ya mtumiaji inaweza kufikia. Omarchy huweka huduma zake za uthibitishaji mbali na ufikiaji wa programu-jalizi ya wahusika wengine, lakini huo ndio ukuta pekee. Ongeza tu hazina ambazo uko tayari kuziendesha, na uzisome kabla ya kuziwasha.

Kuongeza programu-jalizi hunakili faili tu. Inapakua hazina, huangalia kuwa ni programu-jalizi halali, hukataa kama programu-jalizi nyingine tayari inadai kitambulisho hicho hicho, na kuihamisha hadi `~/.config/omarchy/plugins/<id>/`. Kamwe haiendeshi chochote kutoka kwenye programu-jalizi, kamwe haitekelezi kishikio cha usakinishaji, na kamwe haiombi sudo. Bila `--enable` inauliza kama unataka iwashwe sasa, na unaweza kusema hapana na kwenda kusoma msimbo kwanza.

Ili kusema wijeti ya upau inaenda wapi, ipe uwekaji: `--section tray`, `--index 2`, au `--before`/`--after` wijeti nyingine. Hiyo huiwasha pale pale, bila kuuliza.

### Kusasisha

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bila kitambulisho husasisha kila programu-jalizi uliyoiongeza kutoka git. Inakuonyesha tofauti kabla ya kuitumia, hukataa kusasisha kama una mabadiliko ya ndani ambayo haiwezi kusonga mbele haraka kupita, na hurudisha nyuma kama toleo jipya litashindwa katika uhakiki.

### Kuondoa

```
omarchy plugin remove acme.weather
```

Kuondoa huzima programu-jalizi kwanza, kisha huifuta kama ilitoka git (hazina bado iko mtandaoni), au huiondoa kiungo kama ni symlink. Folda ya programu-jalizi iliyotengenezwa kwa mkono isiyo na hazina ya git huhamishiwa kwenye hifadhi nakala yenye muhuri wa muda ndani ya saraka ya programu-jalizi badala ya kufutwa kabisa.

## Kunakili iliyojengewa ndani ili kuibadilisha

Hii ndiyo sehemu ninayoipenda zaidi. Kama unataka kubadilisha jinsi wijeti iliyojengewa ndani inavyofanya kazi, usihariri faili zilizo chini ya `$OMARCHY_PATH`. Hizo ni za kifurushi na sasisho lijalo litaandika juu yake. Inakili badala yake:

```
omarchy plugin clone omarchy.clock
```

Hiyo hunakili programu-jalizi nzima hadi `~/.config/omarchy/plugins/dhh.clock` (jina lako la mtumiaji, si langu), huipa jina jipya "My Clock", huiwasha, na hubadilisha shell kutoka kwa iliyojengewa ndani kwenda kwa nakala yako, ikihifadhi nafasi na mipangilio ya wijeti ya upau iliyopo. Ongeza `--edit` ili kufungua saraka mpya katika `$EDITOR` yako mara moja, ambayo ndiyo menyu ya _Setup > Plugins > Clone_ inakufanyia.

Kiambishi awali cha jina la mtumiaji huweka kitambulisho cha nakala yako kuwa chako, kwa hiyo kuishiriki hakugongani na ya mtu mwingine yeyote. Chochote kilichokuwa kinarejelea `omarchy.clock` huelekezwa kwa nakala yako, kwa hiyo hakuna kingine kinachohitaji kusasishwa. Na kama utaiharibu, `omarchy plugin remove dhh.clock` huirudisha iliyojengewa ndani.

Kuhifadhi faili popote chini ya `~/.config/omarchy/plugins/` hupakia upya programu-jalizi kiotomatiki, kwa hiyo unaweza kuacha kihariri kikiwa wazi na kutazama mabadiliko yako yakitua.

## Kuandika yako mwenyewe

Programu-jalizi ni saraka yenye `manifest.json` na QML fulani, lugha ambayo violesura vya Quickshell vimeandikwa kwayo. Faili ya maelezo hutangaza `schemaVersion: 1`, `id`, `name`, `version`, `kinds` moja au zaidi, na kipengee cha `entryPoints` kinachoelekeza kwenye faili ya QML kwa kila aina:

| Aina | Ni nini |
|------|------------|
| `bar-widget` | Kipengele ambacho upau unaotumika unaweza kukiweka kwenye sehemu |
| `panel` | Dirisha linaloelea linalodumu au linaloitwa |
| `overlay` | Kiwekeleo cha skrini nzima |
| `menu` | Uso wa menyu unaoitwa |
| `service` | Kipengele kimoja kisichoonekana kisicho na UI |
| `bar` | Upau kamili unaochukua nafasi ya ule uliojengewa ndani |

Programu-jalizi inaweza kutangaza aina kadhaa mara moja: programu-jalizi ya media ni `service` na `bar-widget` kwa pamoja. Wijeti za upau hupata kipengele cha ziada cha `barWidget` chenye jina la kuonyesha, kategoria, `defaultSection` ya hiari, na `allowMultiple`, ambayo husema kama ina maana kuwa na zaidi ya moja kwenye upau. Wijeti nyingi huiweka kuwa `false`; vitenganishi na viashiria huiweka kuwa `true`.

Kabla hujachapisha chochote, ikague:

```
omarchy plugin validate ./my-plugin
```

Hiyo huendesha ukaguzi ule ule ambao shell hufanya wakati wa kupakia: toleo la schema, sehemu zinazohitajika, kitambulisho ambacho hakijahifadhiwa, pointi za kuingilia ambazo ni njia salama za jamaa na zipo kweli, pointi ya kuingilia kwa kila aina uliyodai, na hakuna symlinks popote ndani ya folda.

Kwa uendelezaji wa programu-jalizi, tazama [marejeleo ya shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) na [orodha ya programu-jalizi za wahusika wa kwanza](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Kile programu-jalizi za wahusika wengine zinachoweza na zisichoweza kufanya

- Programu-jalizi ya wahusika wengine hupata kiolesura kilichowekewa mipaka kwa huduma yake yenyewe na mzunguko wake wa maisha, bila ufikiaji wa moja kwa moja wa huduma za uthibitishaji. Programu-jalizi za kuona bado hushiriki mandhari ya QML ya shell, na msimbo wote wa programu-jalizi huendeshwa ukiwa na kila kitu ambacho akaunti yako ya mtumiaji inaweza kufikia.
- Nakala ya iliyojengewa ndani huhifadhi tu usanidi na simu za UI ambazo asilia yake ilizihitaji.
- Upau wa kubadilisha unaweza kuonyesha wijeti zilizosakinishwa, lakini wijeti ya wahusika wengine inayotegegemea huduma yake yenyewe ya chinichini inaweza kuwa na utendaji uliopungua hapo, kwa sababu upau hauruhusiwi kuomba huduma hai ya programu-jalizi nyingine. Rudi kwenye `omarchy.bar` iliyojengewa ndani kama wijeti kama hiyo inahitaji huduma yake mshirika.

### Jinsi hali ya kuwashwa inavyohifadhiwa

Hali ya kuwashwa hukaa katika `~/.config/omarchy/shell.json`. Programu-jalizi ya wahusika wengine huwashwa hasa wakati kitambulisho chake kinapoonekana mahali fulani katika faili hiyo: kama kipengee cha mpangilio wa upau, kama kipengee katika `plugins[]`, au kama `bar.id`. Programu-jalizi zilizojengewa ndani ambazo si wijeti za upau ni kinyume chake: huwashwa kwa chaguo-msingi na huzimwa tu kwa kuorodheshwa katika `disabledPlugins[]`.

## Kushiriki yako na dunia

Mara tu unapotengeneza kitu unachokipenda, kiweke katika hazina ya git ya umma. Hiyo ndiyo njia nzima ya usambazaji: mtu yeyote anaweza basi kuendesha `omarchy plugin add` dhidi ya URL yako na kuipata ikiendeshwa ndani ya sekunde chache.

Ili kuwasaidia watu kuipata kweli, iorodheshe katika [plugins.omarchy.org](https://plugins.omarchy.org). Pia ndiyo mahali pa kwanza pa kuangalia unaposhangaa kama mtu tayari ameshajenga wijeti unayokaribia kuandika. Ivinjari kabla hujaanza!
