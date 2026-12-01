# Usalama

Omarchy inachukulia usalama kwa uzito wa hali ya juu kabisa. Hii inakusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_. Ambapo kupoteza kompyuta mpakato hakuwezi kusababisha dharura ya kiusalama. Kwa hiyo hivi ndivyo tunavyofanya:

1. *Usimbaji fiche wa diski nzima umewashwa kila wakati*: Hii ndiyo hatua muhimu zaidi ya kulinda usalama wa kimwili wa data yako. Ikiwa kompyuta yako imepotea au imeibwa, data imefanyiwa usimbaji fiche kikamilifu kwa kutumia LUKS ya kawaida (Linux Unified Key Setup).
2. *Ngome imewashwa kwa chaguo-msingi*: Trafiki yote inayoingia imezuiwa kwa chaguo-msingi, isipokuwa chache: mlango 53317 kwa [LocalSend](https://localsend.org/); maswali ya DNS kwenda kwenye kisuluhishi cha kompyuta yenyewe kwenye anwani ya daraja la Docker (172.17.0.1), yanayokubaliwa kutoka kwenye viwango vya anwani za faragha ambavyo Docker huipa kontena zake; na DNS ya multicast (mlango 5353), ambayo huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana na pia hutangaza jina la kompyuta yako huko. Zaidi ya hizo, ngome huhifadhi vibali vya kawaida vya UFW kwa ping, kupata anwani kutoka kwenye kipanga njia chako (DHCP), na ugunduzi wa UPnP. Hata ssh imezimwa hadi uiwashwe kupitia _Usanidi > Usalama > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nenosiri, na ndipo tu hufungua mlango 22 (umewekewa kikomo cha kasi dhidi ya mashambulizi ya kubahatisha). Hata tunafunga ufikiaji wa Docker kwa kutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisionyeshwe kwa ulimwengu kwa bahati mbaya.
3. *Arch huwa na masasisho ya hivi karibuni kila wakati*: Arch, distro ya msingi ambayo Omarchy imejengwa juu yake, ni usambazaji unaoendelea kusasishwa. Hii ina maana kwamba athari yoyote ya kiusalama inayogunduliwa na kurekebishwa katika kifurushi chochote inapatikana haraka kwa usakinishaji kwa kutumia `omarchy-update`. Kwa njia hiyo huwa unatumia matoleo ya hivi karibuni na salama zaidi ya kila kitu kila wakati.
4. *Omarchy hudumisha vifurushi vyake na kioo chake*: Omarchy hutegemea tu vifurushi kutoka kwenye hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Omarchy Package Repository yake yenyewe kwa chaguo-msingi. Unaweza kusakinisha programu moja kwa moja kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo — ni usakinishaji chache tu wa hiari, kama vivinjari vya wahusika wengine, ndio huchukua kutoka AUR.
5. *Cloudflare hutulinda dhidi ya DDoS*: Miundombinu ya usambazaji ya Omarchy — ISO, vifurushi vya Omarchy, kioo cha Arch — imelindwa nyuma ya ngao imara ya Cloudflare dhidi ya DDoS na kupangishwa kwenye CDN yao. Hii hutoa upatikanaji bora kabisa.

## Kubadilisha nywila zako

Una nywila mbili kwenye usakinishaji uliofanyiwa usimbaji fiche: moja inayofungua kiendeshi wakati wa kuwasha, na moja unayotumia kuingia na `sudo`. Usanidi huziweka ziwe sawa. _Sasisho > Nenosiri_ katika menyu ya Omarchy hubadilisha zote mbili kwa wakati mmoja, ili zibaki sawa: huuliza nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi na kisha huweka nenosiri lako la kuingia lilingane. Bila usimbaji fiche wa kiendeshi hubadilisha tu nenosiri lako la kuingia. Ikiwa mabadiliko yataingiliwa, endesha _Sasisho > Nenosiri_ tena: huuliza nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo. Ili kubadilisha nenosiri la kiendeshi kingine kilichofanyiwa usimbaji fiche, endesha `omarchy-drive-password` katika terminali.

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unamkabidhi mtu mwingine mashine yako, si lazima uisakinishe upya. Endesha _Ondoa > Rudisha Kiwandani_ katika menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ukiulizwa, na uwashe upya. Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho katika `/home`, huondoa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine — miunganisho ya mtandao, funguo za seva pangishi, na vyote. Kinachowaka tena ni mchawi wa usanidi kutoka kwenye kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe na nenosiri, ambalo pia hufungua kiendeshi ikiwa kimefanyiwa usimbaji fiche.

Inafanya kazi kwa kurejesha picha ya msingi ambayo kisakinishi huchukua, kwa hiyo inapatikana tu kwenye mashine zilizosakinishwa kutoka Omarchy ISO. Na kwenye kiendeshi kilichosakinishwa bila usimbaji fiche, kama visakinishi vya zamani vilivyoruhusu, kuweka upya ni ufutaji badala ya ufutaji salama, kwa hiyo ikiwa data ilikuwa nyeti, fanya usakinishaji mpya badala yake.

## sudo bila nenosiri

Wakati mwingine unataka `sudo` iachie kukuuliza, mara nyingi zaidi wakati wakala wa AI anafanya kazi ndefu ya mfumo kwa ajili yako. _Usanidi > Usalama > Sudo Bila Nenosiri_ huuliza ni kwa muda gani uruhusu ufikiaji: **dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Ikoni nyekundu ya onyo huonekana kando ya viashiria vingine vya upau wa menyu wakati ufikiaji umewashwa. Ibofye au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy-sudo-passwordless 30`, au utumie `omarchy-sudo-passwordless permanent`.

Ufikiaji wa muda huisha wenyewe kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuamka kutoka kwenye kusitishwa kulikopita tarehe ya mwisho. Kuwasha upya kompyuta huumaliza mapema. Ufikiaji wa kudumu hudumu baada ya kuwasha upya na hubaki umewashwa hadi uuzime.

Kusasisha au kuondoa kifurushi cha mipangilio cha Omarchy humaliza ruzuku yoyote ya muda kabla ya usaidizi wake wa kuisha muda kubadilika. Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu kuwasha ruzuku nyingine; hitilafu haimaanishi kuwa ufikiaji bila nenosiri umezimwa.

Kuwa macho kuhusu hili: ukiwa umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuulizwa. Hiyo ndiyo maana nzima, na pia ndiyo hatari nzima.

## Kuingia bila nenosiri

Baadhi ya mashine lazima zianze bila mtu yeyote wa kuandika nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Usanidi > Usalama > Kuingia Bila Nenosiri_ huweka ufunguo unaofungua diski ndani ya picha ya kuwasha, ili mashine iwake moja kwa moja hadi kwenye eneo-kazi lako, kwa **Uwashaji unaofuata**, **Miwashaji 3 inayofuata**, au **Daima**. Kuamka kutoka usingizini pia huacha kukuuliza nenosiri lako. Iendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche haumlindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwashe tu kwa muda unaoihitaji.

## Funguo za Kusaini

Ufunguo wa umma wa sahihi zote za ISO na kifurushi cha hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kina ufunguo huu pia na kitatumiwa kusambaza masasisho yoyote yanayowezekana bila mshono.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` au `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
