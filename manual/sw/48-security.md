# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii inakusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Real Work_ katika _Real World_. Ambapo kupoteza laptop hakuwezi kusababisha dharura ya kiusalama. Kwa hivyo hiki ndicho tunachofanya:

1. *Usimbaji fiche wa diski nzima umewashwa kila wakati*: Hii ndiyo hatua muhimu zaidi ya kulinda usalama wa kimwili wa data yako. Ikiwa kompyuta yako imepotea au imeibwa, data imesimbwa kwa fiche kikamilifu kwa kutumia LUKS ya kawaida (Linux Unified Key Setup).
2. *Firewall imewashwa kwa chaguo-msingi*: Trafiki yote inayoingia imezuiwa kwa chaguo-msingi, isipokuwa chache: port 53317 kwa [LocalSend](https://localsend.org/); hoja za DNS kwenda kwa kisuluhishi cha kompyuta yenyewe katika anwani ya Docker bridge (172.17.0.1), zinazokubaliwa kutoka katika safu za anwani za faragha ambazo Docker inazipa kontena zake; na multicast DNS (port 5353), ambayo huruhusu printa na vifaa vingine kwenye mtandao wako kupatana na pia hutangaza jina la kompyuta yako huko. Zaidi ya hizo, firewall huhifadhi vibali vya kawaida vya UFW kwa ping, kupata anwani kutoka kwa router yako (DHCP), na ugunduzi wa UPnP. Hata ssh imezimwa hadi uiwashie kupitia _Setup > Security > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima uingiaji kwa nenosiri, na ndipo tu hufungua port 22 (ikiwa na kikomo cha kasi dhidi ya mashambulizi ya kubahatisha). Hata tunazuia ufikiaji wa Docker kwa kutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi kwa ulimwengu kwa bahati mbaya.
3. *Arch huwa na masasisho ya hivi punde kila wakati*: Arch, distro ya msingi ambayo Omarchy imejengwa juu yake, ni usambazaji unaoendelea. Hii inamaanisha kuwa udhaifu wowote wa kiusalama unaogunduliwa na kurekebishwa katika kifurushi chochote unapatikana haraka kwa usakinishaji kwa kutumia `omarchy-update`. Kwa njia hiyo huwa unaendesha matoleo ya hivi punde na salama zaidi ya kila kitu kila wakati.
4. *Omarchy hutunza vifurushi na mirror yake yenyewe*: Omarchy hutegemea tu vifurushi kutoka katika hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM, pamoja na Asahi ALARM kwenye Apple Silicon) na Omarchy Package Repository yake yenyewe kwa chaguo-msingi. Unaweza kusakinisha programu moja kwa moja kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo — ni usakinishaji mdogo tu wa hiari, kama vile vivinjari vya wahusika wengine, ndio huchota kutoka AUR.
5. *Cloudflare hutulinda dhidi ya DDoS*: Miundombinu ya usambazaji ya Omarchy — ISO, vifurushi vya Omarchy, mirror ya Arch — imelindwa nyuma ya ngao imara ya Cloudflare dhidi ya DDoS na kupangishwa kwenye CDN yao. Hii hutoa upatikanaji bora kabisa.

## Kubadilisha nywila zako

Una nywila mbili kwenye usakinishaji uliosimbwa kwa fiche: ile inayofungua kiendeshi wakati wa kuwasha, na ile unayotumia kuingia na `sudo`. Setup huzifanya ziwe sawa. _Update > Password_ katika menyu ya Omarchy hubadilisha zote mbili kwa wakati mmoja, kwa hivyo hubaki sawa: huomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi na kisha huweka nenosiri lako la kuingia lilingane nalo. Bila usimbaji fiche wa kiendeshi hubadilisha tu nenosiri lako la kuingia. Ikiwa mabadiliko yamekatizwa, endesha _Update > Password_ tena: huomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo. Ili kubadilisha nenosiri la kiendeshi kingine kilichosimbwa kwa fiche, endesha `omarchy-drive-password` katika terminal.

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Remove > Factory Reset_ katika menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nenosiri lako la usimbaji fiche wa kiendeshi ukiombwa, na uwashe upya. Hiyo hufuta kila akaunti ya mtumiaji na kila kitu katika `/home`, huondoa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine — miunganisho ya mtandao, funguo za mwenyeji, na yote. Kinachowaka baadaye ni mchawi wa usanidi kutoka kuwasha kwa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe, nenosiri, na nenosiri la usimbaji fiche.

Hufanya kazi kwa kurejesha snapshot ya msingi ambayo kisakinishi huchukua, kwa hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka Omarchy ISO. Na kwenye kiendeshi kilichosakinishwa bila usimbaji fiche, kama visakinishi vya zamani vilivyoruhusu, uwekaji upya ni ufutaji badala ya ufutaji salama, kwa hivyo ikiwa data ilikuwa nyeti, fanya usakinishaji mpya badala yake.

## sudo isiyo na nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kipindi kirefu cha kazi ya mfumo kwa ajili yako. _Setup > Security > Passwordless Sudo_ huuliza ni kwa muda gani uruhusu ufikiaji: **dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Ikoni nyekundu ya onyo huonekana kando ya viashiria vingine vya upau wa menyu wakati ufikiaji unaendelea. Ibofye au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy-sudo-passwordless 30`, au utumie `omarchy-sudo-passwordless permanent`.

Ufikiaji wa muda huisha kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuendelea kutoka kwenye kusimamishwa kulikovuka tarehe ya mwisho. Kuwasha upya kompyuta huumaliza mapema. Ufikiaji wa kudumu hudumu kupitia mawasho upya na hubaki umewashwa hadi uuzime.

Kusasisha au kuondoa kifurushi cha mipangilio cha Omarchy humaliza ruzuku yoyote ya muda kabla usaidizi wake wa kuisha muda haujabadilika. Ikiwa amri inaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu kuwasha ruzuku nyingine; hitilafu haimaanishi kuwa ufikiaji usio na nenosiri haufanyi kazi.

Kuwa na macho wazi kuhusu hili: ukiwa umewashwa, chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hilo ndilo lengo zima, na pia ndiyo hatari nzima.

## Kuingia bila nenosiri

Baadhi ya mashine zinapaswa kuwaka bila mtu yeyote wa kuandika nenosiri la diski: mashine ya mbali, seva ya nyumbani, au ile uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski ndani ya picha ya kuwasha, kwa hivyo mashine huwaka moja kwa moja hadi kwenye eneo-kazi lako, kwa **Kuwasha kunakofuata**, **Mawasho 3 yajayo**, au **Daima**. Kuamka kutoka usingizini pia huacha kuomba nenosiri lako. Iendeshe tena ili kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, usimbaji fiche haulinzi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwashe tu kwa muda unaoihitaji.

## Funguo za Kusaini

Ufunguo wa umma kwa sahihi zote za ISO na kifurushi cha hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kina hii pia na kitatumika kusambaza masasisho yoyote yanayowezekana bila mshono.

Unaweza kupata sahihi kwa toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` au `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
