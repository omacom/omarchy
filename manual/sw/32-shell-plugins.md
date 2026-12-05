# Viongezi vya Shell

Eneo-kazi la Omarchy huendeshwa kama mchakato mmoja wa Quickshell unaodumu kwa muda mrefu unaoitwa `omarchy-shell`, na karibu kila kitu unachokiona kwenye skrini ni kiongezi kilicho ndani yake. Upau ni kiongezi. Vivyo hivyo paneli zinazoshuka kutoka kwake, viwekeleo vya skrini nzima kama vile kiteua emoji na kidhibiti ubao wa kunakili, menyu ya Omarchy yenyewe, skrini ya kufunga, kisanduku cha mazungumzo cha polkit, na huduma zisizo na kiolesura zinazofuatilia betri yako na kuipasha skrini yako joto usiku.

Hilo si maelezo ya utekelezaji tu. Inamaanisha unaweza kuzima sehemu za eneo-kazi, kuzibadilisha, au kuandika zako mwenyewe bila kugusa hata mstari mmoja wa msimbo chanzo wa Omarchy.

Viongezi rasmi husafirishwa na Omarchy na huishi katika `$OMARCHY_PATH/shell/plugins/`. Chochote unachoongeza mwenyewe — majaribio yako mwenyewe, au kitu ulichokipata kwenye GitHub — huishi katika `~/.config/omarchy/plugins/`. Vyote viwili hugunduliwa kwa njia ileile wakati wa kuanza, lakini vilivyojengwa ndani hupokea violesura vya shell vinavyoaminiwa huku viongezi vya watu wengine hupokea kiolesura kilichowekewa mipaka kilichopangwa kwa huduma na mzunguko wa maisha wao wenyewe. Nakala za vilivyojengwa ndani huhifadhi tu usanidi mahususi wa chanzo na miito ya UI inayohitajika kwa tabia asili.

## Kuona ulivyo navyo

```
omarchy plugin list
```

Hiyo huchapisha kila kiongezi kilichogunduliwa pamoja na id yake, kama kimewashwa, kama ni rasmi au cha mtu mwingine, aina zake, na jina lake la kuonyesha. Ongeza `--json` kama unakilisha kwa kitu kingine.

Vitambulisho vya viongezi vina nafasi ya majina. Vilivyojengwa ndani vyote huanza na `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — na nafasi hiyo ya majina imehifadhiwa, kwa hivyo kiongezi cha mtu mwingine hakiwezi kamwe kuidai.

## Kuvizima na kuviwasha

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Au tumia menyu: _Usanidi > Viongezi_ ina Washa, Zima, Ongeza, Nakili, na Ondoa, kila moja ikiwa na kiteuzi kinachotoa tu viongezi vyenye maana kwa kitendo hicho.

Hali ya kuwashwa huhifadhiwa katika `~/.config/omarchy/shell.json`, na kanuni hutofautiana kidogo kwa aina mbili za viongezi. Kiongezi cha mtu mwingine huwashwa hasa pale id yake inapoonekana mahali fulani katika faili hiyo — kama kipengee cha mpangilio wa upau, kama kipengee katika `plugins[]`, au kama `bar.id`. Viongezi rasmi ambavyo si vijalizi vya upau ni kinyume chake: huwashwa kwa chaguo-msingi na huzimwa tu kwa kuorodheshwa katika `disabledPlugins[]`.

Kiongezi cha upau kamili hakina hali ya kuzimwa kabisa. Kila wakati kuna upau mmoja hasa, kwa hivyo unaubadilisha kwa kuwasha mwingine. Uwekaji wa vijalizi vya upau umefafanuliwa katika [upau wa juu](05-the-top-bar.md).

## Kuongeza kiongezi kutoka git

Kiongezi cha mtu mwingine ni hifadhi ya git tu yenye `manifest.json` katika mzizi wake.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Kabla ya kufanya chochote, inakuambia waziwazi kwamba viongezi huendeshwa kama msimbo holela, usiowekewa sandbox ndani ya mchakato wa shell yako unaodumu kwa muda mrefu, inakuonyesha URL, na inakuomba uthibitishe. Lichukulie hilo kwa uzito. Kiolesura cha kiongezi cha mtu mwingine hakifichui moja kwa moja huduma za uthibitishaji, na upau mbadala hupokea tu uwezo uliowekewa mipaka kwa UI iliyosanidiwa isiyo ya uthibitishaji. Viongezi vya kuona bado hushiriki mandhari ya QML ya shell na vinaweza kutembea kwenye vitu vya kawaida vya mzazi, huku msimbo wote wa viongezi ukiendeshwa ukiwa na ufikiaji wa kila kitu ambacho akaunti yako ya mtumiaji inaweza kufikia. Hali ya uthibitishaji hulindwa kando kwa kuweka huduma hizo nje ya grafu ya kitu mwenyeji inayoweza kufikiwa. Ongeza tu hifadhi ambazo uko tayari kuziendesha, na zisome kabla ya kuziwasha.

Upau mbadala unaweza kuonyesha vijalizi vilivyosakinishwa, lakini vijalizi vya watu wengine vinavyotegemea huduma vinaweza kuwa na utendakazi uliopunguzwa huko kwa sababu upau hauruhusiwi kuomba kitu cha huduma cha moja kwa moja cha kiongezi kingine. Rudi kwenye `omarchy.bar` iliyojengwa ndani ikiwa kijalizi kama hicho kinahitaji huduma yake mwenza.

Kisha inanakili hifadhi hiyo kwenye saraka ya maandalizi, inathibitisha manifest, inakataa usakinishaji ikiwa kiongezi kingine tayari kinadai id hiyo, na kuihamishia katika `~/.config/omarchy/plugins/<id>/`. Bila `--enable` inauliza kama unataka kiwashwe sasa, na unaweza kusema hapana na kwenda kusoma msimbo kwanza. Ili kusema kijalizi cha upau kiende wapi, kipe uwekaji — `--section tray`, `--index 2`, au `--before`/`--after` kijalizi kingine — ambao hukiwasha hapo hapo, bila maswali. Haiendishi kamwe chochote kutoka kwa kiongezi, haiendishi kamwe ndoano ya usakinishaji, na haiombi kamwe sudo — inanakili faili, inakagua manifest, na inageuza biti kupitia IPC.

Kusasisha ni kuvuta kwa kusonga mbele kwa haraka kwa nakala hiyo hiyo:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bila id inasasisha kila kiongezi kinachosimamiwa na git ulicho nacho. Inakuonyesha diff kabla ya kuitumia, inakataa kusasisha ikiwa una mabadiliko ya ndani ambayo haiwezi kusonga mbele kwa haraka kupita, na inarudisha nyuma ikiwa marekebisho mapya yatashindwa uthibitishaji.

```
omarchy plugin remove acme.weather
```

Kuondoa huzima kiongezi kwanza, kisha hukifuta ikiwa ni nakala ya git (hifadhi bado iko juu) au hukiondoa kiungo ikiwa ni symlink. Folda ya kiongezi iliyotengenezwa kwa mkono isiyo na hifadhi ya git huhamishiwa kwenye hifadhi rudufu yenye muhuri wa muda ndani ya saraka ya viongezi badala ya kufutwa kabisa.

## Kunakili kilichojengwa ndani ili kukirekebisha

Hii ndiyo sehemu ninayoipenda zaidi. Ikiwa unataka kubadilisha jinsi kijalizi kilichojengwa ndani kinavyotenda, usihariri faili zilizo chini ya `$OMARCHY_PATH` — hizo ni za kifurushi na sasisho lijalo litazibadilisha. Kinakili badala yake:

```
omarchy plugin clone omarchy.clock
```

Hiyo hunakili kiongezi chote kwenye `~/.config/omarchy/plugins/dhh.clock` (jina lako la mtumiaji, si langu), hukipa jina jipya la "Saa Yangu", hukiwasha, na huibadilisha shell kutoka kwa kilichojengwa ndani kwenda kwenye nakala yako — huku ikihifadhi nafasi na mipangilio ya kijalizi cha upau kilichopo. Ongeza `--edit` ili kufungua saraka mpya katika `$EDITOR` yako mara moja, jambo ambalo menyu ya _Usanidi > Viongezi > Nakili Kiongezi_ hukufanyia.

Kiambishi awali cha jina la mtumiaji huifanya id ya nakala yako ibaki yako, kwa hivyo kuishiriki hakugongani na ya mtu mwingine yeyote. Miito inayofanywa kwa id asili iliyojengwa ndani huelekezwa kwenye nakala yako, kwa hivyo hakuna chochote kilichorejelea `omarchy.clock` kinachohitaji kusasishwa. Na ikiwa utaichafua, `omarchy plugin remove dhh.clock` hurudisha kilichojengwa ndani.

Kuhifadhi faili popote chini ya `~/.config/omarchy/plugins/` hupakia upya msimbo wa kiongezi kiotomatiki, kwa hivyo unaweza kuacha kihariri kikiwa wazi na kutazama mabadiliko yako yakitua.

## Kuandika chako mwenyewe

Kiongezi ni saraka yenye `manifest.json` na QML fulani. Manifest hutangaza `schemaVersion: 1`, `id`, `name`, `version`, aina moja au zaidi za `kinds`, na kitu cha `entryPoints` kinachoelekeza kwenye faili ya QML kwa kila aina:

| Aina | Ni nini |
|------|------------|
| `bar-widget` | Kipengee ambacho upau unaotumika unaweza kukiweka kwenye sehemu |
| `panel` | Dirisha linaloelea linalodumu au linaloitwa |
| `overlay` | Kiwekeleo cha skrini nzima |
| `menu` | Uso wa menyu unaoitwa |
| `service` | Huduma moja isiyo na kiolesura cha mtumiaji |
| `bar` | Upau kamili unaochukua nafasi ya ule uliojengwa ndani |

Kiongezi kinaweza kutangaza aina kadhaa kwa wakati mmoja — kiongezi cha media ni `service` na `bar-widget` kwa pamoja. Vijalizi vya upau hupata kizuizi cha ziada cha `barWidget` chenye jina la kuonyesha, kategoria, `defaultSection` ya hiari, na `allowMultiple`, ambayo husema kama ina maana kuwa na zaidi ya kimoja kwenye upau. Vijalizi vingi huiweka kuwa `false`; vitenganishi na viashiria huiweka kuwa `true`.

Kabla ya kuchapisha chochote, kikague:

```
omarchy plugin validate ./my-plugin
```

Hiyo huendesha ukaguzi ule ule ambao shell hufanya wakati wa kupakia: toleo la schema, sehemu zinazohitajika, id ambayo haijahifadhiwa, sehemu za kuingilia ambazo ni njia linganifu salama na zipo kweli, sehemu ya kuingilia kwa kila aina uliyodai, na hakuna symlink popote ndani ya folda.

Kwa uundaji wa viongezi, angalia [marejeleo ya shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) na [orodha ya viongezi rasmi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Kushiriki chako na dunia

Mara tu unapotengeneza kitu unachokipenda, kiweke katika hifadhi ya git ya umma. Huo ndio utaratibu mzima wa usambazaji — mtu yeyote anaweza kisha kuendesha `omarchy plugin add` dhidi ya URL yako na kukifanya kiendeshwe ndani ya sekunde chache.

Ili kuwasaidia watu kukipata kweli, kiorodheshe katika [plugins.omarchy.org](https://plugins.omarchy.org). Hilo ndilo soko la viongezi vya shell vya Omarchy, na ndilo mahali pa kwanza pa kuangalia unapojiuliza kama mtu tayari ametengeneza kijalizi unachokaribia kuandika. Kiperuzi kabla ya kuanza!
