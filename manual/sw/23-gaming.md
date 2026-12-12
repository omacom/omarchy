# Michezo

Omarchy si ya _uZaLiShAjI_ tu, ni ya kufurahia pia, na kuna furaha gani kuliko michezo? Shukrani kwa kazi ya ajabu ya Valve kwenye [tabaka la uoanifu la Proton](https://en.wikipedia.org/wiki/Proton_(software)), linalowezesha michezo ya Windows kufanya kazi kwenye Linux, sasa kuna makumi elfu ya michezo ya kisasa inayoweza kuchezwa hapa. Na, ulijua kwamba [Steam Deck](https://store.steampowered.com/steamdeck/) kweli hutumia Arch!

Kisakinishi kila kimoja cha michezo kiko chini ya _Sakinisha > Michezo_ katika menyu ya Omarchy (`Super + Space`), na _Ondoa > Michezo_ hubatilisha chochote kati yavyo. Baada ya kusakinishwa, unaanzisha kila kimoja kwa kuandika jina lake hapo, kama programu nyingine yoyote.

| Kisakinishi | Ni cha nini | Mashine |
| --- | --- | --- |
| [Steam](#steam) | Maktaba yako ya Steam, huku michezo ya Windows ikifanya kazi kupitia Proton | Zote |
| [Epic Games](#epic-games) | Epic Games Launcher, ikijumuisha Fortnite | x86 pekee |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 pekee |
| [Lutris](#lutris-windows-games) | Michezo ya Windows kutoka maduka kama EA na Ubisoft Connect | x86 pekee |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, na maktaba yako ya Epic | x86 pekee |
| [RetroArch](#retroarch) | Uigaji wa mifumo ya kitambo | Zote |
| [Minecraft](#minecraft) | Minecraft | x86 pekee |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Utiririshaji wa wingu kutoka Microsoft | Zote |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Utiririshaji wa wingu kutoka NVIDIA | x86 pekee |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Utiririshaji kutoka PC yako mwenyewe ya michezo | Zote |
| [Zana za Michezo](#gaming-tools) | MangoHud, Gamescope, na GameMode | Zote |
| [Vidhibiti vya Xbox](#xbox-controllers) | Marekebisho kwa vidhibiti visivyotumia waya ambavyo haviwezi kuoanishwa | Zote |

Wakati mchezo umelengwa, kishale cha kipanya hujiondoa njiani: hujificha baada ya sekunde chache za kukaa kimya, na hurudi unaposogeza kipanya. Inafaa unapocheza kwa kidhibiti.

## Steam

Sakinisha [Steam](https://store.steampowered.com/) kwa _Sakinisha > Michezo > Steam_.

Kumbuka kwamba Steam inaweza kuchukua sekunde 10-20 kuanza, na haitatoa kiashiria chochote cha kuona kwamba inapakia.

![Duka la Steam likifanya kazi kwenye Omarchy](images/gaming-steam.webp)

## Epic Games

Sakinisha [Epic Games Launcher](https://launcher.epicgames.com/) kwa _Sakinisha > Michezo > Epic Games_.

### Fortnite

Fortnite hufanya kazi kwenye Omarchy katika beta ya Linux ya Epic, kwenye PC za Intel na AMD zenye Secure Boot iliyosanidiwa:

1. Sanidi [Secure Boot](49-security.md#secure-boot).
2. Sakinisha Epic Games Launcher, ingia, na usakinishe Fortnite.
3. Anzisha Fortnite na ufuate maelekezo yoyote ya Easy Anti-Cheat.

Mashindano bado hayapatikani katika beta ya Linux. Tazama [Maswali Yanayoulizwa Mara kwa Mara kuhusu beta ya Linux ya Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Sakinisha [Battle.net](https://eu.shop.battle.net/en-us) kwa _Sakinisha > Michezo > Battle.net_. Hii inakupa michezo kama Diablo, Starcraft, na World of Warcraft kama usakinishaji wa kujitegemea unaofanya kazi chini ya GE-Proton (toleo la Proton lililotengenezwa na jumuiya), hivyo huhitaji Steam, Lutris, wala Heroic.

![StarCraft ikifanya kazi kupitia Battle.net](images/gaming-starcraft.webp)

## Lutris (Michezo ya Windows)

Sakinisha [Lutris](https://lutris.net/) kwa _Sakinisha > Michezo > Lutris_. Lutris ni njia ya kucheza michezo ya Windows kutoka maduka kama EA na Ubisoft Connect ambayo hayana kisakinishi chake hapa.

Usakinishaji una kasoro kidogo na inaonekana kama hakuna kinachoendelea wakati mwingine. Kuwa mvumilivu tu, unafanya kazi chinichini.

## Heroic Launcher

Sakinisha [Heroic Launcher](https://heroicgameslauncher.com/) kwa _Sakinisha > Michezo > Heroic Launcher_. Heroic ni kizindua huria cha michezo kutoka GOG na Amazon Prime Gaming, na inaweza kuendesha maktaba yako ya Epic Games pia.

Kama Lutris, inaweza kuhisi polepole na yenye kasoro wakati wa kusakinisha michezo. Ipe muda.

## RetroArch

Sakinisha [RetroArch](https://www.retroarch.com/) kwa _Sakinisha > Michezo > RetroArch_. Inakuja na seti kamili ya libretro cores (viigaji vyenyewe), hivyo mifumo yote ya kitambo inashughulikiwa.

RetroArch imesanidiwa kikamilifu mapema na shader nzuri ya CRT Royale kwa mwonekano huo kamili wa zamani. Menyu yake ni machweo ya pixel-art juu ya gridi ya neon, iliyochorwa kwa rangi za mandhari yako ya sasa, na picha za vifuniko kando ya kila mchezo mara baada ya kuchanganua ROMs zako. Badilisha mandhari na menyu hufuata mara nyingine unapoanzisha RetroArch.

Ili kuanza:

1. Weka faili zako za BIOS katika `~/Games/bios` na ROMs zako katika `~/Games/roms`.
2. Zindua RetroArch kwa kubonyeza `Super + Space` na kuandika `retro`.
3. Changanua saraka ya `~/Games/roms` na uko tayari kucheza.

Unaweza pia kuupa mchezo unaoupenda ingizo lake mwenyewe katika menyu ya Omarchy kwa _Sakinisha > Michezo > RetroArch Game Launcher_, ambayo inakuwezesha kuchagua core na ROM, na kuruka moja kwa moja kwenye mchezo kutoka `Super + Space`.

![Mchezo wa arcade ukifanya kazi katika RetroArch na kichujio cha CRT](images/gaming-retroarch.webp)

## Minecraft

Sakinisha Minecraft kwa _Sakinisha > Michezo > Minecraft_.

Kama Steam, inaweza kuchukua muda baada ya kuingia au kuanza kabla skrini inayofuata kuonekana, na hutapata kiashiria chochote wakati unasubiri.

![Kizindua cha Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Sakinisha programu ya wavuti ya Xbox Cloud Gaming kwa _Sakinisha > Michezo > Xbox Cloud Gaming_. Ni programu ya wavuti "tu" ya huduma hiyo, lakini huanza haraka na hufanya kazi vizuri sana katika 1080p.

Pale huduma inapatikana, Fortnite hutiririshwa bure kwa akaunti ya Microsoft, na mipango ya Game Pass yenye uchezaji wa wingu hufungua orodha iliyobaki ya michezo.

![Maktaba ya Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Sakinisha huduma ya michezo ya wingu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) kwa _Sakinisha > Michezo > NVIDIA GeForce NOW_. Njia nyingine nzuri ya kucheza michezo ambayo haipatikani asili kwenye Linux.

![Maktaba ya michezo ya NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Utiririshaji wa michezo kutoka PC)

Sakinisha [kiteja cha Moonlight](https://github.com/moonlight-stream/moonlight-qt) kwa _Sakinisha > Michezo > Moonlight_, na unaweza kutiririsha michezo kutoka PC ya Windows inayoendesha [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ikiwa mashine zote mbili zimeunganishwa kwa waya, utiririshaji huhisi kama wa ndani. Weka ubora asili, 120Hz, na kiwango cha juu zaidi cha bitrate, na unaweza kucheza michezo ya Windows pekee kama Valorant au Call of Duty kutoka desktop yako ya Omarchy.

Unaweza pia kubadilisha mashine ya Omarchy kuwa mwenyeji kwa kuendesha `omarchy install service sunshine`, ambayo husakinisha Sunshine na kufungua milango ya utiririshaji ya Moonlight kwa LAN na Tailscale yako.

## Zana za Michezo

Sakinisha MangoHud, Gamescope, na GameMode kwa mpigo mmoja kwa _Sakinisha > Michezo > Zana za Michezo_. Unazitumia kutoka chaguo za uzinduzi za mchezo katika Steam au kizindua kingine:

| Chaguo la uzinduzi | Linachofanya |
| --- | --- |
| `MANGOHUD=1 %command%` | Huonyesha kiwekeleo chenye FPS na nyakati za fremu |
| `gamemoderun %command%` | Huupa mchezo kipaumbele cha CPU |
| `gamescope -f -- %command%` | Huendesha mchezo skrini nzima katika compositor yake ndogo, iliyotengwa na desktop |

Toka na uingie tena baada ya kusakinisha ili GameMode iweze kutumia nyongeza zake za kipaumbele.

## Kompyuta mpakato zenye GPU mbili

Baadhi ya kompyuta mpakato za michezo, kama ASUS ROG Zephyrus G14, zina GPU iliyounganishwa inayotumia nishati kidogo na nyingine maalum kwa michezo. Kwenye hizo, menyu ya Omarchy ina swichi chini ya _Anzisha > Vifaa_ (`Super + Ctrl + H`):

- _Badili utumie iGPU_ hutumia GPU iliyounganishwa pekee, na huweka ile maalum ikiwa imezimwa. Hiyo ndiyo ya maisha ya betri.
- _Badili utumie dGPU_ hurudi kwenye hali mseto, ambapo GPU maalum inapatikana kwa michezo.

Ile tu ambayo hauko ndani yake ndiyo huonyeshwa. Kuichagua hukuomba uthibitishe, kisha huwasha upya, kwa sababu mabadiliko hufanya kazi tu baada ya kuanza upya. Mara ya kwanza, pia husakinisha zana ya `supergfxctl` inayofanya ubadilishaji.

Kutoka kwenye terminal, `omarchy device gpu hybrid` hufanya vivyo hivyo. Kwenye mashine yenye GPU moja, ingizo haliko kwenye menyu kabisa.

## Vidhibiti vya Xbox

Vidhibiti vya Xbox hufanya kazi tu. Chomeka kimoja kwa kebo ya USB, au kioanishe kupitia Bluetooth (`Super + Ctrl + B`).

Ikiwa kidhibiti kisichotumia waya kinaendelea kuwaka baada ya kuoanishwa, endesha _Sakinisha > Michezo > Vidhibiti vya Xbox_ ikiwa kipo hapo, kisha kisahau kidhibiti na ukioanishe tena. Vifaa vingine vya Bluetooth vinaweza kuhitaji kuoanishwa tena pia.

Ikiwa umesakinisha kernel nyingine au umezuia kernel ya Omarchy kusasishwa, _Sakinisha > Michezo > Vidhibiti vya Xbox_ huongeza usaidizi wa Bluetooth unaofanya kazi tu [Secure Boot](49-security.md#secure-boot) ikiwa imezimwa. Ili kubadili utumie kiendeshi kilichotiwa saini, rudi kutumia kernel ya Omarchy pekee, iruhusu isasishwe, kisha endesha `omarchy install gaming xbox-controllers`.
