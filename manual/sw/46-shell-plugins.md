# Programu-jalizi za Shell

Karibu kila kitu unachokiona kwenye eneo-kazi la Omarchy ni programu-jalizi: upau wa juu na kila wijeti iliyo juu yake, paneli zinazoshuka kutoka kwake, viwekeleo vya skrini nzima kama kiteua emoji na kidhibiti cha ubao wa kunakili, menyu yenyewe ya Omarchy, skrini ya kufunga, na huduma za chinichini zinazochunga betri yako na kuipasha skrini yako joto usiku. Zote huendeshwa ndani ya programu moja inayoishi kwa muda mrefu inayoitwa `omarchy-shell`, iliyojengwa juu ya Quickshell.

Hilo ni muhimu kwako kwa sababu linamaanisha unaweza kuzima sehemu za eneo-kazi, kuzibadilisha na nyingine, kuongeza ambazo watu wengine wametengeneza, au kuandika zako mwenyewe, bila kugusa mstari hata mmoja wa msimbo wa asili wa Omarchy.

Kuna aina mbili:

- **Programu-jalizi zilizojengewa ndani** huja na Omarchy na huishi katika `$OMARCHY_PATH/shell/plugins/`. Vitambulisho vyake vyote huanza na `omarchy.`, kama `omarchy.clock`, `omarchy.network`, na `omarchy.notifications`. Kiambishi awali hicho kimehifadhiwa, kwa hiyo programu-jalizi ya mtu mwingine yeyote haiwezi kukidai.
- **Programu-jalizi za wahusika wengine** ni chochote unachoongeza mwenyewe, majaribio yako mwenyewe au kitu ulichopata mtandaoni. Huishi katika `~/.config/omarchy/plugins/`, na hupata mwonekano finyu zaidi wa shell kuliko zile zilizojengewa ndani.

## Kuona ulivyonavyo

```
omarchy plugin list
```

Hiyo huchapisha kila programu-jalizi pamoja na kitambulisho chake, kama imewashwa, kama imejengewa ndani au ni ya wahusika wengine, aina zake, na jina lake la kuonyesha. Ongeza `--json` kama unailisha kwa kitu kingine.

## Kuziwasha na kuzizima

Tumia _Setup > Plugins_ katika menyu ya Omarchy (`Super + Space`), ambayo ina Enable, Disable, Add, Clone, na Remove, kila moja ikiwa na kiteua kinachotoa tu programu-jalizi zinazofaa kwa kitendo hicho. Au kutoka kwenye terminali:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Upau wenyewe ni programu-jalizi isiyo na hali ya kuzimwa. Daima kuna upau mmoja tu hasa, kwa hiyo unaubadilisha kwa kuwasha mwingine. Mahali wijeti zinapokaa kwenye upau kimeelezwa katika [upau wa juu](09-the-top-bar.md).

Vidokezo vya uidhinishaji wa eneo-kazi vya Omarchy (Polkit) vinahitaji skrini ya kufunga ili kuthibitisha kuwa umefungua. Ukizima `omarchy.lock` bila mbadala unaofanya kazi, eneo-kazi litakataa maombi bila kuonyesha kidokezo, hata unapotumia eneo-kazi. Endesha `omarchy plugin enable omarchy.lock` na ujaribu tena kitendo hicho. Hii haibadilishi jinsi `sudo` inavyofanya kazi katika terminali.

## Kuongeza programu-jalizi ambayo mtu mwingine ametengeneza

Anzia [plugins.omarchy.org](https://plugins.omarchy.org), soko la programu-jalizi za shell za Omarchy. Programu-jalizi ya wahusika wengine ni hazina tu ya git yenye `manifest.json` katika mzizi wake, kwa hiyo unaiongeza kwa URL yake, kutoka _Setup > Plugins > Add_ au terminali:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Kabla haijafanya lolote, inakuonyesha URL na kukuomba uthibitishe. Chukulia hilo kwa uzito: programu-jalizi ni msimbo usiowekewa vizuizi unaoendeshwa ndani ya eneo-kazi lako, ukiwa na kila kitu ambacho akaunti yako ya mtumiaji inaweza kufikia. Omarchy huziweka huduma zake za uthibitishaji mbali na ufikio wa programu-jalizi ya wahusika wengine, lakini huo ndio ukuta pekee. Ongeza tu hazina ambazo uko tayari kuziendesha, na uzisome kabla ya kuziwasha.

Kuongeza programu-jalizi hunakili faili tu. Hupakua hazina, hukagua kuwa ni programu-jalizi halali, hukataa kama programu-jalizi nyingine tayari inadai kitambulisho hicho hicho, na kuihamisha hadi `~/.config/omarchy/plugins/<id>/`. Kamwe haiendeshi chochote kutoka kwenye programu-jalizi, kamwe haitekelezi kishikio cha usakinishaji, na kamwe haiombi sudo. Bila `--enable` huuliza kama unataka iwashwe sasa, na unaweza kusema hapana na kwenda kusoma msimbo kwanza.

Ili kusema wijeti ya upau inaenda wapi, ipe uwekaji: `--section tray`, `--index 2`, au `--before`/`--after` wijeti nyingine. Hiyo huiwasha pale pale, bila kuuliza.

### Kusasisha

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bila kitambulisho husasisha kila programu-jalizi uliyoongeza kutoka git. Hukuonyesha tofauti kabla ya kuitumia na hukataa masasisho ambayo yangefuta juu ya marekebisho ya ndani au faili zilizopuuzwa. Huthibitisha sasisho pamoja na marekebisho yoyote ya ndani yaliyobaki kabla ya kubadilisha nakala iliyosakinishwa. Uthibitishaji ukishindwa, toleo lililosakinishwa na marekebisho ya ndani hubaki kama yalivyokuwa.

### Kuondoa

```
omarchy plugin remove acme.weather
```

Kuondoa huzima programu-jalizi kwanza, kisha huifuta kama ilitoka git (hazina bado iko mtandaoni), au huondoa kiungo chake kama ni symlink. Folda ya programu-jalizi iliyotengenezwa kwa mikono isiyo na hazina ya git huhamishwa hadi kwenye nakala rudufu yenye muhuri wa muda ndani ya saraka ya programu-jalizi badala ya kufutwa kabisa.

## Kunakili iliyojengewa ndani ili kuirekebisha

Hii ndiyo sehemu ninayoipenda zaidi. Kama unataka kubadilisha jinsi wijeti iliyojengewa ndani inavyotenda, usihariri faili zilizo chini ya `$OMARCHY_PATH`. Hizo ni za kifurushi na sasisho lijalo litaandika juu yake. Inakili badala yake:

```
omarchy plugin clone omarchy.clock
```

Hiyo hunakili programu-jalizi yote hadi `~/.config/omarchy/plugins/dhh.clock` (jina lako la mtumiaji, si langu), huibadilisha jina kuwa "My Clock", huiwasha, na kuhamisha shell kutoka kwa iliyojengewa ndani hadi kwa nakala yako, huku ikihifadhi nafasi na mipangilio ya wijeti ya upau iliyopo. Ongeza `--edit` ili kufungua saraka mpya katika `$EDITOR` yako mara moja, ambayo ndicho _Setup > Plugins > Clone_ ya menyu inakufanyia.

Kiambishi awali cha jina la mtumiaji hufanya kitambulisho cha nakala yako kibaki chako, kwa hiyo kuishiriki hakugongani na ya mtu mwingine yeyote. Chochote kilichokuwa kinarejelea `omarchy.clock` huelekezwa kwa nakala yako, kwa hiyo hakuna kingine kinachohitaji kusasishwa. Na kama utaiharibu kabisa, `omarchy plugin remove dhh.clock` huirudisha iliyojengewa ndani.

Kuhifadhi faili popote chini ya `~/.config/omarchy/plugins/` huipakia upya programu-jalizi kiotomatiki, kwa hiyo unaweza kuacha kihariri wazi na kutazama mabadiliko yako yakitua.

## Kuandika yako mwenyewe

Programu-jalizi ni saraka yenye `manifest.json` na QML fulani, lugha ambayo violesura vya Quickshell vimeandikwa kwayo. Faili ya manifest hutangaza `schemaVersion: 1`, `id`, `name`, `version`, `kinds` moja au zaidi, na kipengee cha `entryPoints` kinachoelekeza kwenye faili ya QML kwa kila aina:

| Aina | Ni nini |
|------|------------|
| `bar-widget` | Kipengele ambacho upau unaotumika kinaweza kukiweka kwenye sehemu |
| `panel` | Dirisha linaloelea linalodumu au linaloitwa |
| `overlay` | Kiwekeleo cha skrini nzima |
| `menu` | Uso wa menyu unaoitwa |
| `service` | Kitu kimoja kisicho na kichwa kisicho na UI |
| `bar` | Upau kamili unaochukua nafasi ya ule uliojengewa ndani |

Programu-jalizi inaweza kutangaza aina kadhaa kwa mara moja: programu-jalizi ya media ni `service` na `bar-widget` kwa pamoja. Wijeti za upau hupata kizuizi cha ziada cha `barWidget` chenye jina la kuonyesha, kategoria, `defaultSection` ya hiari, na `allowMultiple`, ambayo husema kama ina maana kuwa na zaidi ya moja kwenye upau. Wijeti nyingi huiweka kuwa `false`; vitenganishi na viashiria huiweka kuwa `true`.

Kabla ya kuchapisha chochote, ikague:

```
omarchy plugin validate ./my-plugin
```

Hiyo huendesha ukaguzi ule ule ambao shell huendesha wakati wa kupakia: toleo la schema, sehemu zinazohitajika, kitambulisho ambacho hakijahifadhiwa, pointi za kuingia ambazo ni njia salama za jamaa na zipo kweli, pointi ya kuingia kwa kila aina uliyoidai, na hakuna symlink popote ndani ya folda.

Kwa uundaji wa programu-jalizi, angalia [rejea ya shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) na [katalogi ya programu-jalizi za pihak ya kwanza](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Kile programu-jalizi za wahusika wengine zinachoweza na zisichoweza kufanya

- Programu-jalizi ya wahusika wengine hupata kiolesura kilichowekewa upeo kwa huduma yake yenyewe na mzunguko wake wa maisha, bila ufikiaji wa moja kwa moja wa huduma za uthibitishaji. Programu-jalizi za kuona bado hushiriki mandhari ya QML ya shell, na msimbo wote wa programu-jalizi huendeshwa ukiwa na kila kitu ambacho akaunti yako ya mtumiaji inaweza kufikia.
- Nakala ya iliyojengewa ndani huhifadhi tu usanidi na simu za UI ambazo asili yake ilizihitaji.
- Upau mbadala unaweza kuonyesha wijeti zilizosakinishwa, lakini wijeti ya wahusika wengine inayotegemea huduma yake yenyewe ya chinichini inaweza kuwa na utendaji uliopungua hapo, kwa sababu upau hauruhusiwi kuomba huduma hai ya programu-jalizi nyingine. Rudi kwenye `omarchy.bar` iliyojengewa ndani kama wijeti kama hiyo inahitaji huduma yake mwenza.

### Jinsi hali ya kuwashwa inavyohifadhiwa

Hali ya kuwashwa huishi katika `~/.config/omarchy/shell.json`. Programu-jalizi ya wahusika wengine imewashwa hasa wakati kitambulisho chake kinapoonekana mahali fulani katika faili hiyo: kama kiingilio cha mpangilio wa upau, kama kiingilio katika `plugins[]`, au kama `bar.id`. Programu-jalizi zilizojengewa ndani ambazo si wijeti za upau ni kinyume chake: zimewashwa kwa chaguo-msingi na huzimwa tu kwa kuorodheshwa katika `disabledPlugins[]`.

## Kushiriki yako na dunia

Mara tu umetengeneza kitu unachokipenda, kiweke katika hazina ya git ya umma. Hiyo ndiyo njia yote ya usambazaji: mtu yeyote anaweza basi kuendesha `omarchy plugin add` dhidi ya URL yako na kuifanya iendeshwe kwa sekunde chache.

Ili kuwasaidia watu kuipata kweli, iorodheshe katika [plugins.omarchy.org](https://plugins.omarchy.org). Pia ni mahali pa kwanza pa kuangalia unaposhangaa kama mtu tayari ametengeneza wijeti ambayo unakaribia kuandika. Ivinjari kabla ya kuanza!
