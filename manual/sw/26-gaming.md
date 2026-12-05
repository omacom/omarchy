# Michezo

Omarchy si kwa ajili ya _pRoDUcTiVItY_ tu, ni kwa ajili ya kufurahia pia, na kuna furaha gani zaidi ya kucheza michezo? Omarchy huja na seti kamili ya chaguo za michezo — Steam na RetroArch kwa ajili ya kucheza michezo ya asili na ya retro, Epic Games Launcher, Battle.net, Lutris, na Heroic kwa maduka yasiyo ya Steam, Moonlight kwa utiririshaji kutoka PC, Xbox Cloud Gaming + NVIDIA GeForce NOW kwa michezo ya wingu, pamoja na Minecraft isiyopitwa na wakati.

Shukrani kwa kazi ya ajabu ya Valve kwenye [safu ya upatanifu ya proton](https://en.wikipedia.org/wiki/Proton_(software)), sasa kuna makumi elfu ya michezo ya kisasa inayoweza kuchezwa kwenye Linux. Oh, na je, ulijua kwamba [Steam Deck](https://store.steampowered.com/steamdeck/) kweli huendesha Arch!

Visakinishaji vyote vya michezo viko chini ya _Install > Gaming_ katika menyu ya Omarchy (`Super + Space`). Ikiwa utawahi kutaka kutendua kimoja, tumia _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, na Heroic vinatolewa kwenye mashine za x86 pekee.

Wakati mchezo una umakini, kishale cha kipanya hujiondoa njiani: hujificha baada ya sekunde chache za kukaa kimya, na hurudi unaposogeza kipanya. Inafaa unapocheza kwa kidhibiti.

## Steam

Sakinisha [Steam](https://store.steampowered.com/) kwa kuchagua _Install > Gaming > Steam_ kutoka menyu ya Omarchy (`Super + Space`).

Baada ya kuisakinisha, utaweza kuzindua Steam kwa `Super + Space`.

Kumbuka kwamba Steam inaweza kuchukua sekunde 10-20 kuanza, na haitakupa maoni yoyote ya kuona kwamba inapakia.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Sakinisha [Epic Games Launcher](https://launcher.epicgames.com/) kwa kuchagua _Install > Gaming > Epic Games_ kutoka menyu ya Omarchy (`Super + Space`).

### Fortnite

Fortnite huendeshwa kwenye Omarchy katika toleo la beta la Linux la Epic, kwenye PC za Intel na AMD zikiwa na Secure Boot imewekwa:

1. Weka [Secure Boot](48-security.md#secure-boot).
2. Sakinisha Epic Games Launcher, ingia, na usakinishe Fortnite.
3. Anzisha Fortnite na ufuate maelekezo yoyote ya Easy Anti-Cheat.

Mashindano bado hayapatikani katika toleo la beta la Linux. Tazama [maswali yanayoulizwa mara kwa mara kuhusu toleo la beta la Linux la Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Sakinisha [RetroArch](https://www.retroarch.com/) kwa kuchagua _Install > Gaming > RetroArch_ kutoka menyu ya Omarchy (`Super + Space`). Huja na seti kamili ya libretro cores, hivyo mifumo yote ya kitambo imejumuishwa.

RetroArch imepangiliwa kikamilifu mapema na shader nzuri ya CRT Royale kwa mwonekano huo kamili wa retro. Menyu yake ni machweo ya pixel-art juu ya gridi ya neon, iliyochorwa kwa rangi za mandhari yako ya sasa, ikiwa na michoro ya visanduku karibu na kila mchezo baada ya kuchanganua ROMs zako. Badilisha mandhari na menyu itafuata mara ijayo utakapoanzisha RetroArch.

Ili kuanza:

1. Weka faili zako za BIOS kwenye `~/Games/bios` na ROMs zako kwenye `~/Games/roms`.
2. Zindua RetroArch kwa `Super + Space` na kuandika `retro`.
3. Changanua saraka ya `~/Games/roms` na uko tayari kucheza.

Unaweza pia kuupa mchezo unaoupenda kiingilio chake mwenyewe katika kizindua programu kwa _Install > Gaming > RetroArch Game Launcher_, ambayo inakuwezesha kuchagua core na ROM, na kuruka moja kwa moja kwenye mchezo kutoka `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Sakinisha programu ya wavuti ya Xbox Cloud Gaming kwa kuchagua _Install > Gaming > Xbox Cloud Gaming_ kutoka menyu ya Omarchy (`Super + Space`). Ni programu ya wavuti "tu" ya huduma hiyo, lakini huanza haraka na huendeshwa vizuri sana katika 1080p.

Mahali ambapo huduma inapatikana, Fortnite hutiririka bila malipo ukiwa na akaunti ya Microsoft, na mipango ya Game Pass yenye kucheza kwenye wingu hufungua orodha iliyobaki.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Sakinisha huduma ya michezo ya wingu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) kwa kuchagua _Install > Gaming > NVIDIA GeForce NOW_ kutoka menyu ya Omarchy (`Super + Space`). Njia nyingine nzuri ya kucheza michezo ambayo haipatikani asili kwenye Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Sakinisha Minecraft kwa kuchagua _Install > Gaming > Minecraft_ kutoka menyu ya Omarchy (`Super + Space`).

Kama Steam, kumbuka kwamba inaweza kuchukua muda baada ya kuingia au kuanzisha kabla ya skrini inayofuata kuonekana, na hutapata maoni yoyote unaposubiri.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Vidhibiti vya Xbox

Vidhibiti vya Xbox hufanya kazi tu. Chomeka kimoja kwa kebo ya USB, au kioanishe kupitia Bluetooth (`Super + Ctrl + B`).

Ikiwa kidhibiti kisichotumia waya kinaendelea kuwaka baada ya kuoanishwa, endesha _Install > Gaming > Xbox Controllers_ kutoka menyu ya Omarchy (`Super + Space`) ikiwa ipo, kisha sahau kidhibiti na ukioanishe tena. Vifaa vingine vya Bluetooth huenda vikahitaji kuoanishwa tena pia.

Ikiwa umesakinisha kernel nyingine au umezuia kernel ya Omarchy isisasishwe, _Install > Gaming > Xbox Controllers_ huongeza usaidizi wa Bluetooth kwa matumizi na Secure Boot imezimwa. Ili kubadili kwenda kwa kiendeshi kilichosainiwa, rudi kwenye kernel ya Omarchy pekee, iruhusu isasishe, kisha endesha `omarchy install gaming xbox-controllers`.

## Zana za Michezo

Sakinisha MangoHud, Gamescope, na GameMode kwa mpigo mmoja kwa kuchagua _Install > Gaming > Gaming Tools_ kutoka menyu ya Omarchy (`Super + Space`). Zitumiwe kutoka chaguo za uzinduzi za mchezo katika Steam au kizindua kingine: `MANGOHUD=1 %command%` huonyesha kiwekeleo chenye FPS na nyakati za fremu, `gamemoderun %command%` huupa mchezo kipaumbele cha CPU, na `gamescope -f -- %command%` huuendesha katika micro-compositor yake yenyewe. Ondoka na uingie tena baada ya kusakinisha ili GameMode iweze kutumia nyongeza zake za kipaumbele.

## Moonlight (Utiririshaji wa michezo kutoka PC)

Sakinisha [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) kwa kuchagua _Install > Gaming > Moonlight_ kutoka menyu ya Omarchy (`Super + Space`), na unaweza kutiririsha michezo kutoka PC ya Windows inayoendesha [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ikiwa mashine zote mbili zimeunganishwa kwa waya, utiririshaji huhisi kama wa ndani. Weka azimio asili, 120Hz, na kiwango cha juu zaidi cha bitrate, na unaweza kucheza michezo ya Windows pekee kama Valorant au Call of Duty kutoka kwenye eneo-kazi lako la Omarchy.

Unaweza pia kubadilisha mashine ya Omarchy kuwa mwenyeji kwa kuendesha `omarchy install service sunshine`, ambayo husakinisha Sunshine na kufungua bandari za utiririshaji za Moonlight kwa LAN yako na Tailscale.

## Battle.net

Sakinisha [Battle.net](https://eu.shop.battle.net/en-us) kwa kuchagua _Install > Gaming > Battle.net_ kutoka menyu ya Omarchy (`Super + Space`). Hii inakupa michezo kama Diablo, Starcraft, na World of Warcraft kama usakinishaji unaojitegemea unaoendeshwa chini ya GE-Proton — hakuna Steam, Lutris, au Heroic inayohitajika.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Michezo ya Windows)

Sakinisha [Lutris](https://lutris.net/) kwa kuchagua _Install > Gaming > Lutris_ kutoka menyu ya Omarchy (`Super + Space`). Lutris ndiyo njia ya kucheza michezo ya Windows kutoka maduka kama EA na Ubisoft Connect ambayo hayana kisakinishaji chake hapo juu.

Usakinishaji una hitilafu kidogo na inaonekana kama hakuna kinachoendelea wakati mwingine — kuwa na subira tu, inafanya kazi chinichini.

## Heroic Launcher

Sakinisha [Heroic Launcher](https://heroicgameslauncher.com/) kwa kuchagua _Install > Gaming > Heroic Launcher_ kutoka menyu ya Omarchy (`Super + Space`). Heroic ni kizindua huria kwa michezo kutoka GOG na Amazon Prime Gaming, na inaweza kuendesha maktaba yako ya Epic Games pia.

Kama Lutris, inaweza kuhisi polepole na yenye hitilafu wakati wa kusakinisha michezo. Ipe muda.
