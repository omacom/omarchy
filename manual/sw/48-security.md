# Usalama

Omarchy inachukulia usalama kwa uzito mkubwa sana. Hii inakusudiwa kuwa mfumo wa uendeshaji ambao unaweza kuutumia kufanya _Kazi Halisi_ katika _Ulimwengu Halisi_. Ambapo kupoteza laptop hakuwezi kusababisha dharura ya usalama. Kwa hiyo hivi ndivyo tunavyofanya:

1. *Usimbaji fiche wa diski nzima umewashwa kwa chaguo-msingi*: Hii ndiyo hatua muhimu zaidi ya kuhakikisha ulinzi wa kimwili wa data yako. Ikiwa kompyuta yako imepotea au imeibwa, data imesimbwa kwa fiche kikamilifu kwa kutumia LUKS ya kawaida (Linux Unified Key Setup). Kisakinishi hukuruhusu kuachana nayo kwa mashine za kutumia na kutupa (tazama [Kuanza](02-getting-started.md)); usakinishaji usio na usimbaji fiche hauna ulinzi huu wowote, na mtu yeyote anayeshikilia diski anaweza kuisoma.
2. *Firewall imewashwa kwa chaguo-msingi*: Trafiki yote inayoingia imezuiwa kwa chaguo-msingi, isipokuwa chache: mlango 53317 kwa ajili ya [LocalSend](https://localsend.org/); hoja za DNS kwa kisuluhishi cha kompyuta yenyewe katika anwani ya daraja la Docker (172.17.0.1), zinazokubaliwa kutoka katika masafa ya anwani za faragha ambayo Docker huwapa kontena zake; na multicast DNS (mlango 5353), ambayo huruhusu vichapishi na vifaa vingine kwenye mtandao wako kupatana na pia hutangaza jina la kompyuta yako huko. Zaidi ya hizo, firewall huhifadhi vibali vya kawaida vya UFW kwa ping, kupata anwani kutoka kwa kipanga njia chako (DHCP), na ugunduzi wa UPnP. Hata ssh imezimwa hadi utakapoiwasha kupitia _Usanidi > Usalama > SSHD_, ambayo huidhinisha ufunguo wako wa SSH, huzima kuingia kwa nywila, na ndipo tu hufungua mlango 22 (umewekewa kikomo cha kiwango dhidi ya brute force). Tunaifunga hata ufikiaji wa Docker kwa kutumia usanidi wa [ufw-docker](https://github.com/chaifeng/ufw-docker) ili kuzuia kontena zako zisiwekwe wazi kwa ulimwengu kwa bahati mbaya.
3. *Arch huwa na masasisho ya hivi karibuni kila wakati*: Arch, distro ya msingi ambayo Omarchy imejengwa juu yake, ni usambazaji unaoendelea. Hii ina maana kwamba udhaifu wowote wa usalama unaogunduliwa na kurekebishwa katika kifurushi chochote unapatikana haraka kwa usakinishaji kwa kutumia `omarchy-update`. Kwa njia hiyo huwa unaendesha matoleo ya hivi karibuni na salama zaidi ya kila kitu kila wakati.
4. *Omarchy hudumisha vifurushi na kioo chake chenyewe*: Omarchy hutegemea tu vifurushi kutoka katika hazina za Arch zenyewe za core/extra/multilib (za Arch Linux ARM kwenye mashine za ARM, pamoja na Asahi ALARM kwenye Apple Silicon) na Omarchy Package Repository yake yenyewe kwa chaguo-msingi. Unaweza kusakinisha programu moja kwa moja kutoka AUR, lakini usakinishaji wa msingi haufanyi hivyo — ni usakinishaji michache tu ya hiari, kama vivinjari vya wahusika wengine, ndiyo huchukua kutoka AUR.
5. *Cloudflare hutulinda dhidi ya DDoS*: Miundombinu ya usambazaji ya Omarchy — ISO, vifurushi vya Omarchy, kioo cha Arch — inalindwa nyuma ya ngao imara ya DDoS ya Cloudflare na kupangishwa kwenye CDN yao. Hii hutoa upatikanaji bora sana.

## Kubadilisha nywila zako

Una nywila mbili kwenye usakinishaji uliosimbwa kwa fiche: ile inayofungua diski wakati wa kuwasha, na ile unayotumia kuingia na `sudo`. Usanidi huzifanya ziwe sawa. _Sasisha > Nywila_ katika menyu ya Omarchy hubadilisha zote mbili kwa wakati mmoja, ili ziendelee kuwa sawa: huomba nywila ya sasa ya diski, kisha ile mpya, hubadilisha ya diski na kisha huweka nywila yako ya kuingia ilingane nayo. Bila usimbaji fiche wa diski hubadilisha tu nywila yako ya kuingia. Ikiwa mabadiliko yataingiliwa, endesha _Sasisha > Nywila_ tena: huomba nywila inayofungua diski sasa, humaliza mabadiliko, na huweka nywila yako ya kuingia kuwa hiyo. Ili kubadilisha nywila ya diski nyingine iliyosimbwa kwa fiche, endesha `omarchy-drive-password` katika terminal.

## Kukabidhi mashine ambayo tayari umeitumia

Ikiwa unakabidhi mashine yako kwa mtu mwingine, si lazima uisakinishe upya. Endesha _Ondoa > Urejeshaji wa Kiwandani_ katika menyu ya Omarchy, andika `reset` ili kuthibitisha, ingiza nywila yako ya usimbaji fiche wa diski ukiombwa, na uwashe upya. Hiyo hufuta kila akaunti ya mtumiaji na kila kitu kilicho katika `/home`, huondoa vifurushi vyote na mabadiliko ya mfumo uliyofanya tangu usakinishaji, na hufuta utambulisho wa mashine — miunganisho ya mtandao, funguo za mwenyeji, na vyote. Kinachowaka baadaye ni mchawi wa usanidi kutoka kuwasha kwa mara ya kwanza, tayari kwa mmiliki wake mpya kuingiza jina lake mwenyewe, nywila, na nywila ya usimbaji fiche.

Inafanya kazi kwa kurejesha picha ya msingi ya snapshot ambayo kisakinishi huchukua, kwa hiyo inapatikana tu kwenye mashine zilizosakinishwa kutoka Omarchy ISO. Na kwenye diski isiyo na usimbaji fiche, urejeshaji ni ufutaji badala ya ufutaji salama, kwa hiyo ikiwa data ilikuwa nyeti, fanya usakinishaji mpya badala yake.

## sudo bila nywila

Wakati mwingine unataka `sudo` iache kuomba, mara nyingi zaidi wakati wakala wa AI anafanya kipindi kirefu cha kazi ya mfumo kwa ajili yako. _Usanidi > Usalama > Sudo Bila Nywila_ huomba muda gani wa kuruhusu ufikiaji: **dakika 15**, **Saa 1**, **Siku 1**, au **Kudumu**. Ikoni nyekundu ya onyo huonekana kando ya viashiria vingine vya upau wa menyu wakati ufikiaji unaendelea. Ibofye au endesha amri tena ili kuzima ufikiaji. Unaweza pia kupitisha idadi yako mwenyewe ya dakika (kutoka 1 hadi 1440) kwa `omarchy-sudo-passwordless 30`, au tumia `omarchy-sudo-passwordless permanent`.

Ufikiaji wenye muda huisha kiotomatiki, ikiwa ni pamoja na mara tu baada ya kuendelea kutoka kusitishwa kulikovuka tarehe ya mwisho. Kuwasha upya kompyuta huumaliza mapema. Ufikiaji wa kudumu hudumu kupitia kuwasha upya na hubaki umewashwa hadi utakapouzima.

Kusasisha au kuondoa kifurushi cha mipangilio cha Omarchy humaliza ruzuku yoyote ya muda kabla ya usaidizi wake wa kuisha kubadilika. Ikiwa amri itaripoti hitilafu ya uidhinishaji au usafishaji, isuluhishe kabla ya kujaribu kuwasha ruzuku nyingine; hitilafu haimaanishi kuwa ufikiaji bila nywila hauko hai.

Kuwa macho kuhusu hili: ukiwa umewashwa, kitu chochote kinachoendeshwa kama mtumiaji wako kinaweza kufanya chochote kama root bila kuombwa. Hiyo ndiyo hoja nzima, na hiyo pia ndiyo hatari nzima.

## Funguo za Kusaini

Ufunguo wa umma kwa sahihi zote za ISO na kifurushi cha hazina ya Omarchy ni `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([thibitisha katika openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Kifurushi cha `omarchy/omarchy-keyring` kina huu pia na kitatumika kusambaza masasisho yoyote yanayowezekana bila mshono.

Unaweza kupata sahihi kwa toleo lolote la ISO kwa kuongeza `.sig` kwenye URL yake, kama `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` au `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
