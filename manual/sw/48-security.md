# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii inakusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_. Ambapo kupoteza kompyuta ndogo hakuwezi kusababisha dharura ya kiusalama. Kwa hivyo hivi ndivyo tunavyofanya:

1. *Ufungaji fiche wa diski nzima uko wazi kila wakati*: Hii ndiyo hatua muhimu zaidi ya kulinda usalama wa kimwili wa data yako. Ikiwa kompyuta yako imepotea au imeibwa, data imefungwa fiche kikamilifu kwa kutumia LUKS ya kawaida (Linux Unified Key Setup).
2. *Firewall imewashwa kwa chaguo-msingi*: Trafiki yote inayoingia imezuiwa kwa chaguo-msingi, isipokuwa chache: port 53317 kwa [LocalSend](https://localsend.org/); maswali ya DNS kwa kipitishi jina cha kompyuta yenyewe katika anwani ya daraja la Docker (172.17.0.1), inayokubaliwa kutoka katika safu za anwani za faragha ambazo Docker inazipa kontena zake; na multicast DNS (port 5353), ambayo huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana na pia hutangaza jina la kompyuta yako huko. Juu ya hayo, firewall huhifadhi ruhusa za kawaida za UFW za ping, kupata anwani kutoka kwa router yako (DHCP), na ugunduzi wa UPnP. Hata ssh imezimwa hadi uiwasha kupitia _Setup > Security > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima uingiaji kwa nenosiri, na ndipo hufungua port 22 (iliyowekewa kikomo cha kasi dhidi ya mashambulizi ya kulazimisha kwa nguvu). Hata tunafunga ufikiaji wa Docker kwa kutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi kwa ulimwengu kwa bahati mbaya.
3. *Arch huwa na masasisho ya hivi punde kila wakati*: Arch, distro ya msingi ambayo Omarchy imejengwa juu yake, ni usambazaji unaoendelea. Hii ina maana kwamba udhaifu wowote wa kiusalama unaogunduliwa na kurekebishwa katika kifurushi chochote unapatikana haraka kwa usakinishaji kwa kutumia `omarchy-update`. Kwa njia hiyo huwa unatumia matoleo ya hivi punde na salama zaidi ya kila kitu kila wakati.
4. *Omarchy hudumisha vifurushi vyake na mirror yake yenyewe*: Omarchy hutegemea tu vifurushi kutoka katika hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM) na Hazina yake yenyewe ya Vifurushi ya Omarchy kwa chaguo-msingi. Unaweza kusakinisha programu moja kwa moja kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo — ni usakinishaji michache tu ya hiari, kama vile vivinjari vya wahusika wengine, ndiyo huchukua kutoka AUR.
5. *Cloudflare hutulinda dhidi ya DDoS*: Miundombinu ya usambazaji wa Omarchy — ISO, vifurushi vya Omarchy, mirror ya Arch — inalindwa nyuma ya ngao imara ya Cloudflare ya DDoS na kupangishwa kwenye CDN yao. Hii hutoa upatikanaji bora sana.

## Kubadilisha manenosiri yako

Una manenosiri mawili kwenye usakinishaji uliofungwa fiche: moja linalofungua kiendeshi wakati wa kuwasha, na lile unalotumia kuingia na `sudo`. Setup huyafanya yafanane. _Update > Password_ kwenye menyu ya Omarchy hubadilisha yote mawili kwa wakati mmoja, kwa hivyo hubaki yamefanana: huomba nenosiri la sasa la kiendeshi, kisha jipya, hubadilisha la kiendeshi na kisha huweka nenosiri lako la kuingia lililingane. Bila ufungaji fiche wa kiendeshi hubadilisha nenosiri lako la kuingia tu. Ikiwa mabadiliko yataingiliwa, endesha _Update > Password_ tena: huomba nenosiri linalofungua kiendeshi sasa, humaliza mabadiliko, na huweka nenosiri lako la kuingia kuwa hilo. Kubadilisha nenosiri la kiendeshi kingine kilichofungwa fiche, endesha `omarchy-drive-password` kwenye terminal.

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Remove > Factory Reset_ kwenye menyu ya Omarchy, andika `reset` kuthibitisha, ingiza nenosiri lako la ufungaji fiche wa kiendeshi ukiombwa, na uwashe upya. Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho katika `/home`, hutupa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine — miunganisho ya mtandao, funguo za seva pangishi, na vyote. Kinachojitokeza ni mchawi wa usanidi kutoka kwenye uwasishaji wa kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe, nenosiri, na nenosiri la ufungaji fiche.

Hufanya kazi kwa kurejesha snapshot ya msingi ambayo kisakinishi huchukua, kwa hivyo inapatikana tu kwenye mashine zilizosakinishwa kutoka ISO ya Omarchy. Na kwenye kiendeshi kilichosakinishwa bila ufungaji fiche, kama visakinishi vya zamani vilivyoruhusu, urejeshaji upya ni ufutaji badala ya ufutaji salama, kwa hivyo ikiwa data ilikuwa nyeti, fanya usakinishaji mpya badala yake.

## sudo bila nenosiri

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kazi ndefu ya mfumo kwa ajili yako. _Setup > Security > Passwordless Sudo_ huomba muda gani wa kuruhusu ufikiaji: **Dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Ikoni nyekundu ya onyo huonekana kando ya viashiria vingine vya upau wa menyu wakati ufikiaji unaendelea. Bofya au endesha amri tena kuuzima. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy-sudo-passwordless 30`, au tumia `omarchy-sudo-passwordless permanent`.

Ufikiaji wa muda humalizika kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuendelea kutoka kwenye kusimamisha kulikopita tarehe ya mwisho. Kuwasha upya kompyuta humaliza mapema. Ufikiaji wa kudumu hudumu kupitia kuwasha upya na hubaki umewashwa hadi uuzime.

Kusasisha au kuondoa kifurushi cha mipangilio ya Omarchy humaliza ruzuku yoyote ya muda kabla ya usaidizi wake wa kumalizika kubadilika. Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, itatue kabla ya kujaribu kuwasha ruzuku nyingine; hitilafu haimaanishi kuwa ufikiaji usio na nenosiri hauko hai.

Liangalie jambo hili kwa macho wazi: ukiwa umewashwa, kitu chochote kinachotumika kama mtumiaji wako kinaweza kufanya chochote kama root bila kuulizwa. Hiyo ndiyo maana yake yote, na pia ndiyo hatari yake yote.

## Kuingia bila nenosiri

Baadhi ya mashine zinapaswa kuanza bila mtu yeyote wa kuchapa nenosiri la diski: mashine ya mbali, seva ya nyumbani, au moja uliyomkabidhi wakala. _Setup > Security > Passwordless Login_ huweka ufunguo unaofungua diski kwenye picha ya kuwasha, kwa hivyo mashine huwashwa moja kwa moja hadi kwenye eneo-kazi lako, kwa **Uwashaji unaofuata**, **Miwashaji 3 inayofuata**, au **Daima**. Kuamka kutoka usingizini huacha pia kukuomba nenosiri lako. Iendeshe tena kuizima, ambayo huondoa ufunguo kutoka kwenye diski.

Ikiwa imewashwa, ufungaji fiche haulindi tena mashine dhidi ya mtu anayeichukua: ufunguo husafiri nayo. Iwasha tu kwa muda unaoihitaji.

## Funguo za Kutia Sahihi

Ufunguo wa umma wa sahihi zote za ISO na kifurushi cha hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([hakiki katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` pia kina ufunguo huu na kitatumika kusambaza masasisho yoyote yanayowezekana bila mshono.

Unaweza kupata sahihi ya toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` au `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
