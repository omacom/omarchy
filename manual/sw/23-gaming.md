# Michezo

Omarchy si kwa ajili ya _pRoDUcTiVItY_ pekee, bali pia ni kwa ajili ya kufurahia, na je, kuna furaha gani zaidi kuliko kucheza michezo? Shukrani kwa kazi ya ajabu ya Valve kwenye [safu ya uoanifu ya Proton](https://en.wikipedia.org/wiki/Proton_(software)), ambayo huruhusu michezo ya Windows kuendeshwa kwenye Linux, sasa kuna makumi ya maelfu ya michezo ya kisasa inayochezeka hapa. Oh, na je, ulijua kwamba [Steam Deck](https://store.steampowered.com/steamdeck/) kwa hakika huendesha Arch!

Kila kisakinishi cha michezo kinapatikana chini ya _Install > Gaming_ kwenye menyu ya Omarchy (`Super + Space`), na _Remove > Gaming_ hubatilisha chochote kati yavyo. Mara baada ya kusakinisha, unaanzisha kila kimoja kwa kuandika jina lake hapo, kama programu nyingine yoyote.

| Kisakinishi | Kinatumika kwa nini | Mashine |
| --- | --- | --- |
| [Steam](#steam) | Maktaba yako ya Steam, huku michezo ya Windows ikiendeshwa kupitia Proton | Zote |
| [Epic Games](#epic-games) | Epic Games Launcher, ikijumuisha Fortnite | x86 pekee |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 pekee |
| [Lutris](#lutris-windows-games) | Michezo ya Windows kutoka maduka kama EA na Ubisoft Connect | x86 pekee |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, na maktaba yako ya Epic | x86 pekee |
| [RetroArch](#retroarch) | Uigaji wa mifumo ya kitambo | Zote |
| [Minecraft](#minecraft) | Minecraft | x86 pekee |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Utiririshaji wa wingu kutoka Microsoft | Zote |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Utiririshaji wa wingu kutoka NVIDIA | x86 pekee |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Utiririshaji kutoka PC yako mwenyewe ya michezo | Zote |
| [Xbox Controllers](#xbox-controllers) | Marekebisho kwa vidhibiti visivyotumia waya visivyotaka kuoanishwa | Zote |

Wakati mchezo unaangaliwa, kishale cha panya huondoka njiani: hujificha baada ya sekunde chache za kutotembea, na hurudi unaposogeza panya. Ni rahisi unapocheza kwa kidhibiti.

## Steam

Sakinisha [Steam](https://store.steampowered.com/) kwa _Install > Gaming > Steam_.

Kumbuka kwamba Steam inaweza kuchukua sekunde 10-20 kuanza, na haitakupa dalili yoyote ya kuonekana kwamba inapakia.

![Duka la Steam likiendeshwa kwenye Omarchy](images/gaming-steam.webp)

## Epic Games

Sakinisha [Epic Games Launcher](https://launcher.epicgames.com/) kwa _Install > Gaming > Epic Games_.

### Fortnite

Fortnite huendeshwa kwenye Omarchy katika beta ya Linux ya Epic, kwenye PC za Intel na AMD zikiwa na Secure Boot iliyosanidiwa:

1. Sanidi [Secure Boot](49-security.md#secure-boot).
2. Sakinisha Epic Games Launcher, ingia, na usakinishe Fortnite.
3. Anzisha Fortnite na ufuate maagizo yoyote ya Easy Anti-Cheat.

Mashindano bado hayapatikani kwenye beta ya Linux. Tazama [Maswali Yanayoulizwa Mara kwa Mara kuhusu beta ya Linux ya Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Sakinisha [Battle.net](https://eu.shop.battle.net/en-us) kwa _Install > Gaming > Battle.net_. Hii inakupa michezo kama Diablo, Starcraft, na World of Warcraft kama usakinishaji wa kujitegemea unaoendeshwa chini ya GE-Proton (toleo la Proton lililotengenezwa na jumuiya), hivyo huhitaji Steam, Lutris, wala Heroic.

![StarCraft ikiendeshwa kupitia Battle.net](images/gaming-starcraft.webp)

## Lutris (michezo ya Windows)

Sakinisha [Lutris](https://lutris.net/) kwa _Install > Gaming > Lutris_. Lutris ndiyo njia ya kucheza michezo ya Windows kutoka maduka kama EA na Ubisoft Connect ambayo hayana kisakinishi chake hapa.

Usakinishaji ni wa kusuasua kidogo na wakati mwingine inaonekana kama hakuna kinachoendelea. Kuwa mvumilivu tu, inafanya kazi chinichini.

## Heroic Launcher

Sakinisha [Heroic Launcher](https://heroicgameslauncher.com/) kwa _Install > Gaming > Heroic Launcher_. Heroic ni kizindua cha chanzo huria cha michezo kutoka GOG na Amazon Prime Gaming, na inaweza kuendesha maktaba yako ya Epic Games pia.

Kama Lutris, inaweza kuhisi polepole na ya kusuasua wakati wa kusakinisha michezo. Ipe muda.

## RetroArch

Sakinisha [RetroArch](https://www.retroarch.com/) kwa _Install > Gaming > RetroArch_. Inakuja na seti kamili ya libretro cores (viigaji vyenyewe), hivyo mifumo yote ya kitambo imeshughulikiwa.

RetroArch imesanidiwa kikamilifu mapema na shader nzuri ya CRT Royale kwa muonekano huo kamili wa retro. Menyu yake ni machweo ya pixel-art juu ya gridi ya neon, iliyochorwa kwa rangi za mandhari yako ya sasa, ikiwa na picha za boksi karibu na kila mchezo mara baada ya kuchanganua ROMs zako. Badilisha mandhari na menyu hufuata mara nyingine unapoanzisha RetroArch.

Ili kuanza:

1. Weka faili zako za BIOS kwenye `~/Games/bios` na ROMs zako kwenye `~/Games/roms`.
2. Zindua RetroArch kwa kubonyeza `Super + Space` na kuandika `retro`.
3. Changanua saraka ya `~/Games/roms` na uko tayari kucheza.

Unaweza pia kuupa mchezo unaoupenda kiingilio chake mwenyewe kwenye menyu ya Omarchy kwa _Install > Gaming > RetroArch Game Launcher_, ambayo inakuruhusu kuchagua core na ROM, na kuruka moja kwa moja kwenye mchezo kutoka `Super + Space`.

![Mchezo wa arcade ukiendeshwa kwenye RetroArch ukiwa na kichujio cha CRT](images/gaming-retroarch.webp)

## Minecraft

Sakinisha Minecraft kwa _Install > Gaming > Minecraft_.

Kama Steam, inaweza kuchukua muda baada ya kuingia au kuanza kabla ya skrini inayofuata kuonekana, na hutapata mrejesho wowote wakati unasubiri.

![Kizindua cha Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Sakinisha programu ya wavuti ya Xbox Cloud Gaming kwa _Install > Gaming > Xbox Cloud Gaming_. Ni "tu" programu ya wavuti ya huduma hiyo, lakini ni ya haraka kuanza na huendeshwa vizuri sana kwa 1080p.

Mahali huduma inapatikana, Fortnite hutiririshwa bila malipo ukiwa na akaunti ya Microsoft, na mipango ya Game Pass yenye uchezaji wa wingu hufungua orodha iliyobaki ya michezo.

![Maktaba ya Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Sakinisha huduma ya michezo ya wingu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) kwa _Install > Gaming > NVIDIA GeForce NOW_. Njia nyingine nzuri ya kucheza michezo ambayo haipatikani asili kwenye Linux.

![Maktaba ya michezo ya NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Utiririshaji wa mchezo kutoka PC)

Sakinisha [programu ya Moonlight](https://github.com/moonlight-stream/moonlight-qt) kwa _Install > Gaming > Moonlight_, na unaweza kutiririsha michezo kutoka PC ya Windows inayoendesha [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ikiwa mashine zote mbili zimeunganishwa kwa waya, utiririshaji huhisi kama wa ndani. Weka azimio asili, 120Hz, na kiwango cha juu zaidi cha bitrate, na unaweza kucheza michezo ya Windows pekee kama Valorant au Call of Duty kutoka kwenye eneo-kazi lako la Omarchy.

Unaweza pia kugeuza mashine ya Omarchy kuwa mwenyeji kwa kuendesha `omarchy install service sunshine`, ambayo husakinisha Sunshine na kufungua milango ya utiririshaji wa Moonlight kwa LAN na Tailscale yako.

## Laptop zenye GPU mbili

Baadhi ya laptop za michezo, kama ASUS ROG Zephyrus G14, zina GPU iliyounganishwa inayotumia nguvu kidogo na nyingine maalum kwa ajili ya michezo. Kwenye hizo, menyu ya Omarchy ina swichi chini ya _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ hutumia GPU iliyounganishwa pekee, na huweka ile maalum ikiwa imezimwa. Ndiyo inayofaa kwa muda wa matumizi ya betri.
- _Switch to dGPU_ hurudi kwenye hali mseto, ambapo GPU maalum inapatikana kwa michezo.

Ile tu ambayo hauko ndani yake ndiyo inayoonyeshwa. Kuichagua inakuomba uthibitishe, kisha huwasha upya, kwa kuwa mabadiliko hutekelezwa tu mwanzoni mwa upya. Mara ya kwanza, pia husakinisha zana ya `supergfxctl` inayofanya ubadilishaji.

Kutoka kwenye terminali, `omarchy device gpu hybrid` hufanya vivyo hivyo. Kwenye mashine yenye GPU moja, kiingilio hakipo kwenye menyu kabisa.

## Xbox Controllers

Vidhibiti vya Xbox hufanya kazi tu. Chomeka kimoja kwa kebo ya USB, au kioanishe kupitia Bluetooth (`Super + Ctrl + B`).

Ikiwa kidhibiti kisichotumia waya kinaendelea kuwaka baada ya kuoanishwa, endesha _Install > Gaming > Xbox Controllers_ kama kipo hapo, kisha sahau kidhibiti na ukioanishe tena. Vifaa vingine vya Bluetooth vinaweza kuhitaji kuoanishwa tena pia.

Ikiwa umesakinisha kernel nyingine au umezuia kernel ya Omarchy isisasishwe, _Install > Gaming > Xbox Controllers_ huongeza usaidizi wa Bluetooth unaofanya kazi tu ukiwa na [Secure Boot](49-security.md#secure-boot) imezimwa. Ili kubadili kwenda kwenye kiendeshi kilichosainiwa, rudi kwenye kernel ya Omarchy pekee, iruhusu isasishwe, kisha endesha `omarchy install gaming xbox-controllers`.
