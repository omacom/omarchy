# Гејминг

Omarchy није само за _пРоДуКтИвНоСт_, већ је и за забаву, а шта је забавније од гејминга? Захваљујући невероватном раду компаније Valve на [слоју компатибилности Proton](https://en.wikipedia.org/wiki/Proton_(software)), који омогућава да се Windows игре покрећу на Linux-у, овде сада постоје десетине хиљада модерних игара које се могу играти. Ох, и да ли сте знали да [Steam Deck](https://store.steampowered.com/steamdeck/) заправо покреће Arch!

Сваки инсталер за гејминг налази се под _Инсталирај > Гејминг_ у Omarchy менију (`Super + Space`), а _Уклони > Гејминг_ поништава било који од њих. Када се инсталира, сваки покрећете тако што укуцате његово име тамо, као било коју другу апликацију.

| Инсталер | За шта служи | Машине |
| --- | --- | --- |
| [Steam](#steam) | Ваша Steam библиотека, са Windows играма које се покрећу преко Proton-а | Све |
| [Epic Games](#epic-games) | Epic Games Launcher, укључујући Fortnite | Само x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Само x86 |
| [Lutris](#lutris-windows-games) | Windows игре из продавница као што су EA и Ubisoft Connect | Само x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming и ваша Epic библиотека | Само x86 |
| [RetroArch](#retroarch) | Емулација класичних система | Све |
| [Minecraft](#minecraft) | Minecraft | Само x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Стримовање из облака од компаније Microsoft | Све |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Стримовање из облака од компаније NVIDIA | Само x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Стримовање са вашег сопственог гејминг рачунара | Све |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope и GameMode | Све |
| [Xbox Controllers](#xbox-controllers) | Исправка за бежичне контролере који неће да се упаре | Све |

Док је игра у фокусу, показивач миша се склања с пута: сакрива се после пар секунди мировања и враћа се када померите миш. Згодно када играте контролером.

## Steam

Инсталирајте [Steam](https://store.steampowered.com/) помоћу _Инсталирај > Гејминг > Steam_.

Имајте на уму да Steam-у може бити потребно 10-20 секунди да се покрене и да неће пружити никакву визуелну повратну информацију да се учитава.

![Steam продавница која ради на Omarchy-ју](images/gaming-steam.webp)

## Epic Games

Инсталирајте [Epic Games Launcher](https://launcher.epicgames.com/) помоћу _Инсталирај > Гејминг > Epic Games_.

### Fortnite

Fortnite ради на Omarchy-ју у Epic-овој Linux бета верзији, на Intel и AMD рачунарима са подешеним Secure Boot-ом:

1. Подесите [Secure Boot](49-security.md#secure-boot).
2. Инсталирајте Epic Games Launcher, пријавите се и инсталирајте Fortnite.
3. Покрените Fortnite и пратите све упите за Easy Anti-Cheat.

Турнири још нису доступни у Linux бета верзији. Погледајте [Epic-ова честа питања о Linux бета верзији](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Инсталирајте [Battle.net](https://eu.shop.battle.net/en-us) помоћу _Инсталирај > Гејминг > Battle.net_. Ово вам даје наслове као што су Diablo, Starcraft и World of Warcraft као самосталну инсталацију која ради под GE-Proton-ом (верзија Proton-а коју прави заједница), тако да Steam, Lutris или Heroic нису потребни.

![StarCraft који ради преко Battle.net-а](images/gaming-starcraft.webp)

## Lutris (Windows игре)

Инсталирајте [Lutris](https://lutris.net/) помоћу _Инсталирај > Гејминг > Lutris_. Lutris је начин да играте Windows игре из продавница као што су EA и Ubisoft Connect које овде немају сопствени инсталер.

Инсталација је мало незграпна и понекад изгледа као да се ништа не дешава. Само будите стрпљиви, ради у позадини.

## Heroic Launcher

Инсталирајте [Heroic Launcher](https://heroicgameslauncher.com/) помоћу _Инсталирај > Гејминг > Heroic Launcher_. Heroic је покретач отвореног кода за игре са GOG-а и Amazon Prime Gaming-а, а може да покреће и вашу Epic Games библиотеку.

Као и Lutris, може деловати споро и незграпно док инсталира игре. Дајте му времена.

## RetroArch

Инсталирајте [RetroArch](https://www.retroarch.com/) помоћу _Инсталирај > Гејминг > RetroArch_. Долази са пуним скупом libretro језгара (сами емулатори), тако да су сви класични системи покривени.

RetroArch је потпуно унапред подешен прелепим CRT Royale шејдером за тај савршени ретро изглед. Његов мени је залазак сунца у пиксел-арту изнад неонске мреже, нацртан у бојама ваше тренутне теме, са омотом поред сваке игре када једном скенирате своје ROM-ове. Промените теме и мени ће то пратити следећи пут када покренете RetroArch.

Да бисте почели:

1. Убаците своје BIOS датотеке у `~/Games/bios`, а своје ROM-ове у `~/Games/roms`.
2. Покрените RetroArch притиском на `Super + Space` и куцањем `retro`.
3. Скенирајте директоријум `~/Games/roms` и спремни сте за играње.

Омиљеној игри такође можете дати сопствену ставку у Omarchy менију помоћу _Инсталирај > Гејминг > RetroArch Game Launcher_, што вам омогућава да изаберете језгро и ROM и да скочите право у игру из `Super + Space`.

![Аркадна игра која ради у RetroArch-у са CRT филтером](images/gaming-retroarch.webp)

## Minecraft

Инсталирајте Minecraft помоћу _Инсталирај > Гејминг > Minecraft_.

Као и Steam, може потрајати неко време након пријављивања или покретања док се не појави следећи екран, и нећете добити никакву повратну информацију док чекате.

![Minecraft покретач](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Инсталирајте Xbox Cloud Gaming веб-апликацију помоћу _Инсталирај > Гејминг > Xbox Cloud Gaming_. То је „само” веб-апликација за услугу, али се брзо покреће и одлично ради у 1080p.

Тамо где је услуга доступна, Fortnite се бесплатно стримује са Microsoft налогом, а Game Pass планови са играњем из облака отварају остатак каталога.

![Xbox Cloud Gaming библиотека](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Инсталирајте услугу гејминга из облака [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) помоћу _Инсталирај > Гејминг > NVIDIA GeForce NOW_. Још један одличан начин да играте наслове који нису изворно доступни на Linux-у.

![NVIDIA GeForce NOW библиотека игара](images/gaming-geforce-now.webp)

## Moonlight (Стримовање игара са рачунара)

Инсталирајте [Moonlight клијент](https://github.com/moonlight-stream/moonlight-qt) помоћу _Инсталирај > Гејминг > Moonlight_ и можете стримовати игре са Windows рачунара на којем ради [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако су обе машине повезане жицом, стрим делује као локални. Подесите изворну резолуцију, 120Hz и максималну брзину преноса и можете играти игре само за Windows, као што су Valorant или Call of Duty, са своје Omarchy радне површине.

Omarchy машину такође можете претворити у домаћина покретањем `omarchy install service sunshine`, што инсталира Sunshine и отвара Moonlight портове за стримовање за ваш LAN и Tailscale.

## Gaming Tools

Инсталирајте MangoHud, Gamescope и GameMode у једном потезу помоћу _Инсталирај > Гејминг > Gaming Tools_. Користите их из опција за покретање игре у Steam-у или другом покретачу:

| Опција за покретање | Шта ради |
| --- | --- |
| `MANGOHUD=1 %command%` | Приказује преклоп са FPS-ом и временима кадрова |
| `gamemoderun %command%` | Даје игри приоритет CPU-а |
| `gamescope -f -- %command%` | Покреће игру преко целог екрана у сопственом малом композитору, изолованом од радне површине |

Одјавите се и поново пријавите после инсталирања како би GameMode могао да примени своја повећања приоритета.

## Лаптопови са два GPU-а

Неки гејминг лаптопови, као што је ASUS ROG Zephyrus G14, имају и интегрисани GPU који штеди енергију и наменски за игре. На таквима, Omarchy мени има прекидач под _Окидач > Хардвер_ (`Super + Ctrl + H`):

- _Пребаци на iGPU_ користи само интегрисани GPU и држи наменски искљученим. То је онај за трајање батерије.
- _Пребаци на dGPU_ враћа на хибридни режим, где је наменски GPU доступан за игре.

Приказује се само она опција у којој тренутно нисте. Избор те опције тражи да потврдите, затим се рачунар поново покреће, јер промена ступа на снагу тек при свежем покретању. Први пут такође инсталира алат `supergfxctl` који обавља пребацивање.

Из терминала, `omarchy device gpu hybrid` ради исто. На машини са једним GPU-ом, ставка уопште није у менију.

## Xbox Controllers

Xbox контролери једноставно раде. Укључите један USB каблом или га упарите преко Bluetooth-а (`Super + Ctrl + B`).

Ако бежични контролер настави да трепери после упаривања, покрените _Инсталирај > Гејминг > Xbox Controllers_ ако је тамо, затим заборавите контролер и поново га упарите. Други Bluetooth уређаји ће можда такође морати поново да се упаре.

Ако сте инсталирали други кернел или сте задржали Omarchy кернел од ажурирања, _Инсталирај > Гејминг > Xbox Controllers_ додаје Bluetooth подршку која ради само када је [Secure Boot](49-security.md#secure-boot) искључен. Да бисте прешли на потписани драјвер, вратите се само на Omarchy кернел, дозволите му да се ажурира, затим покрените `omarchy install gaming xbox-controllers`.
