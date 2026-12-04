# Michezo

Omarchy si ya _pRoDUcTiVItY_ tu, pia ni ya kustarehe, na ni nini chenye kufurahisha zaidi kuliko michezo? Omarchy huja na seti kamili ya chaguo za michezo — Steam na RetroArch kwa michezo ya kiasili na ya zamani, Epic Games Launcher, Battle.net, Lutris, na Heroic kwa maduka yasiyo ya Steam, Moonlight kwa kustreami kutoka kwenye PC, Xbox Cloud Gaming + NVIDIA GeForce NOW kwa wingu, pamoja na Minecraft isiyopitwa na wakati.

Shukrani kwa kazi ya ajabu ya Valve kwenye [safu ya uoanifu ya Proton](https://en.wikipedia.org/wiki/Proton_(software)), sasa kuna makumi ya maelfu ya michezo ya kisasa inayoweza kuchezwa kwenye Linux. Oh, na je, ulijua kuwa [Steam Deck](https://store.steampowered.com/steamdeck/) kweli hutumia Arch!

Vipakizi vyote vya michezo viko chini ya _Install > Gaming_ kwenye menyu ya Omarchy (`Super + Space`). Kama utawahi kutaka kutendua kimoja, tumia _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, na Heroic hutolewa kwenye mashine za x86 pekee.

Mchezo unapokuwa umelengwa, kishale cha kipanya huondoka njiani: hufichika baada ya sekunde chache za kutotembea, na hurudi unaposogeza kipanya. Inafaa unapocheza kwa kidhibiti.

## Steam

Sakinisha [Steam](https://store.steampowered.com/) kwa kuchagua _Install > Gaming > Steam_ kutoka kwenye menyu ya Omarchy (`Super + Space`).

Baada ya kuisakinisha, utaweza kuzindua Steam kwa `Super + Space`.

Kumbuka kuwa Steam inaweza kuchukua sekunde 10-20 kuwaka, na haitatoa ishara yoyote ya kuona kuwa inapakia.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Sakinisha [Epic Games Launcher](https://launcher.epicgames.com/) kwa kuchagua _Install > Gaming > Epic Games_ kutoka kwenye menyu ya Omarchy (`Super + Space`).

### Fortnite

Fortnite inafanya kazi kwenye Omarchy katika beta ya Linux ya Epic, kwenye PC za Intel na AMD zikiwa na Secure Boot imewekwa:

1. Weka [Secure Boot](48-security.md#secure-boot).
2. Sakinisha Epic Games Launcher, ingia, na usakinishe Fortnite.
3. Anzisha Fortnite na ufuate maagizo yoyote ya Easy Anti-Cheat.

Mashindano bado hayapatikani katika beta ya Linux. Tazama [Maswali Yanayoulizwa Mara kwa Mara kuhusu beta ya Linux ya Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Sakinisha [RetroArch](https://www.retroarch.com/) kwa kuchagua _Install > Gaming > RetroArch_ kutoka kwenye menyu ya Omarchy (`Super + Space`). Inakuja na seti kamili ya libretro cores, kwa hivyo mifumo yote ya kitambo imejumuishwa.

RetroArch imepangwa kikamilifu awali na shader nzuri ya CRT Royale kwa mwonekano huo kamili wa zamani. Menyu yake ni machweo ya pixel-art juu ya gridi ya neon, iliyochorwa kwa rangi za mandhari yako ya sasa, ikiwa na box art karibu na kila mchezo baada ya kuchanganua ROMs zako. Badilisha mandhari na menyu itafuata mara nyingine utakapoanzisha RetroArch.

Ili kuanza:

1. Tupa faili zako za BIOS kwenye `~/Games/bios` na ROMs zako kwenye `~/Games/roms`.
2. Zindua RetroArch kwa `Super + Space` na kuandika `retro`.
3. Changanua saraka ya `~/Games/roms` na uko tayari kucheza.

Unaweza pia kuupa mchezo uupendao ingizo lake lenyewe kwenye kizinduzi cha programu kwa _Install > Gaming > RetroArch Game Launcher_, ambayo inakuruhusu kuchagua core na ROM, na kuruka moja kwa moja kwenye mchezo kutoka `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Sakinisha programu ya wavuti ya Xbox Cloud Gaming kwa kuchagua _Install > Gaming > Xbox Cloud Gaming_ kutoka kwenye menyu ya Omarchy (`Super + Space`). Ni "tu" programu ya wavuti ya huduma hiyo, lakini inawaka haraka na inafanya kazi vizuri sana kwa 1080p.

Huduma inapopatikana, Fortnite inastreamiwa bila malipo kwa akaunti ya Microsoft, na mipango ya Game Pass yenye uchezaji wa wingu hufungua orodha iliyobaki.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Sakinisha huduma ya michezo ya wingu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) kwa kuchagua _Install > Gaming > NVIDIA GeForce NOW_ kutoka kwenye menyu ya Omarchy (`Super + Space`). Njia nyingine nzuri ya kucheza michezo ambayo haipatikani kiasili kwenye Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Sakinisha Minecraft kwa kuchagua _Install > Gaming > Minecraft_ kutoka kwenye menyu ya Omarchy (`Super + Space`).

Kama Steam, kumbuka kuwa inaweza kuchukua muda baada ya kuingia au kuwaka hadi skrini inayofuata ionekane, na hutapata ishara yoyote unaposubiri.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Vidhibiti vya Xbox

Vidhibiti vya Xbox hufanya kazi tu. Chomeka kimoja kwa kebo ya USB, au kioanishe kupitia Bluetooth (`Super + Ctrl + B`).

Kama kidhibiti kisichotumia waya kinaendelea kuwaka baada ya kuoanishwa, endesha _Install > Gaming > Xbox Controllers_ kutoka kwenye menyu ya Omarchy (`Super + Space`) kama kipo, kisha sahau kidhibiti na ukioanishe tena. Vifaa vingine vya Bluetooth vinaweza pia kuhitaji kuoanishwa tena.

Kama umesakinisha kernel nyingine au umezuia kernel ya Omarchy isisasishwe, _Install > Gaming > Xbox Controllers_ huongeza usaidizi wa Bluetooth kwa matumizi yakiwa na Secure Boot imezimwa. Ili kubadili kwenda kwenye kiendeshi kilichotiwa saini, rudi kwenye kernel ya Omarchy pekee, iruhusu isasishwe, kisha endesha `omarchy install gaming xbox-controllers`.

## Moonlight (Kustreami michezo kutoka kwenye PC)

Sakinisha [kiteja cha Moonlight](https://github.com/moonlight-stream/moonlight-qt) kwa kuchagua _Install > Gaming > Moonlight_ kutoka kwenye menyu ya Omarchy (`Super + Space`), na unaweza kustreami michezo kutoka kwenye PC ya Windows inayoendesha [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Kama mashine zote mbili zimeunganishwa kwa waya, streamu huhisi kama ya ndani. Weka azimio asili, 120Hz, na bitrate ya juu zaidi, na unaweza kucheza michezo ya Windows pekee kama Valorant au Call of Duty kutoka kwenye eneo-kazi lako la Omarchy.

Unaweza pia kuigeuza mashine ya Omarchy kuwa mwenyeji kwa kuendesha `omarchy install service sunshine`, ambayo husakinisha Sunshine na kufungua milango ya kustreami ya Moonlight kwa LAN yako na Tailscale.

## Battle.net

Sakinisha [Battle.net](https://eu.shop.battle.net/en-us) kwa kuchagua _Install > Gaming > Battle.net_ kutoka kwenye menyu ya Omarchy (`Super + Space`). Hii inakupa michezo kama Diablo, Starcraft, na World of Warcraft kama usakinishaji wa kujitegemea unaoendeshwa chini ya GE-Proton — huhitaji Steam, Lutris, wala Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Michezo ya Windows)

Sakinisha [Lutris](https://lutris.net/) kwa kuchagua _Install > Gaming > Lutris_ kutoka kwenye menyu ya Omarchy (`Super + Space`). Lutris ndiyo njia ya kucheza michezo ya Windows kutoka maduka kama EA na Ubisoft Connect ambayo hayana kipakizi chake hapo juu.

Usakinishaji una utata kidogo na inaonekana kama hakuna kinachoendelea wakati mwingine — kuwa mvumilivu tu, inafanya kazi chinichini.

## Heroic Launcher

Sakinisha [Heroic Launcher](https://heroicgameslauncher.com/) kwa kuchagua _Install > Gaming > Heroic Launcher_ kutoka kwenye menyu ya Omarchy (`Super + Space`). Heroic ni kizinduzi cha open-source cha michezo kutoka GOG na Amazon Prime Gaming, na inaweza pia kuendesha maktaba yako ya Epic Games.

Kama Lutris, inaweza kuhisi polepole na yenye utata wakati wa kusakinisha michezo. Ipe muda.
