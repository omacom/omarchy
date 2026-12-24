# Гејминг

Omarchy није само за _pRoDUcTiVItY_, већ и за забаву, а шта је забавније од играња игара? Захваљујући невероватном раду компаније Valve на [слоју за компатибилност Proton](https://en.wikipedia.org/wiki/Proton_(software)), који омогућава да Windows игре раде на Linux-у, сада овде постоје десетине хиљада модерних игара које се могу играти. А, и да ли сте знали да [Steam Deck](https://store.steampowered.com/steamdeck/) заправо покреће Arch!

Сваки инсталатер за игре налази се под _Install > Gaming_ у Omarchy менију (`Super + Space`), а _Remove > Gaming_ поништава било који од њих. Када га инсталирате, сваки покрећете тако што тамо укуцате његово име, као и било коју другу апликацију.

| Инсталатер | Чему служи | Машине |
| --- | --- | --- |
| [Steam](#steam) | Ваша Steam библиотека, при чему Windows игре раде преко Proton-а | Све |
| [Epic Games](#epic-games) | Epic Games Launcher, укључујући Fortnite | Само x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Само x86 |
| [Lutris](#lutris-windows-games) | Windows игре из продавница као што су EA и Ubisoft Connect | Само x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming и ваша Epic библиотека | Само x86 |
| [RetroArch](#retroarch) | Емулација класичних система | Све |
| [Minecraft](#minecraft) | Minecraft | Само x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Стримовање из облака од компаније Microsoft | Све |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Стримовање из облака од компаније NVIDIA | Само x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Стримовање са вашег сопственог гејминг PC-ја | Све |
| [Xbox Controllers](#xbox-controllers) | Исправка за бежичне контролере који неће да се упаре | Све |

Док је игра у фокусу, показивач миша се склања с пута: сакрива се након пар секунди мировања и враћа се када померите миша. Згодно када играте контролером.

## Steam

Инсталирајте [Steam](https://store.steampowered.com/) помоћу _Install > Gaming > Steam_.

Имајте на уму да Steam-у може бити потребно 10-20 секунди да се покрене и да неће пружити никакав визуелни знак да се учитава.

![Steam продавница која ради на Omarchy-ју](images/gaming-steam.webp)

## Epic Games

Инсталирајте [Epic Games Launcher](https://launcher.epicgames.com/) помоћу _Install > Gaming > Epic Games_.

### Fortnite

Fortnite ради на Omarchy-ју у Epic-овој Linux бета верзији, на Intel и AMD PC-јевима са подешеним Secure Boot-ом:

1. Подесите [Secure Boot](49-security.md#secure-boot).
2. Инсталирајте Epic Games Launcher, пријавите се и инсталирајте Fortnite.
3. Покрените Fortnite и пратите све упите од Easy Anti-Cheat-а.

Турнири још нису доступни у Linux бета верзији. Погледајте [Epic-ова често постављана питања о Linux бета верзији](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Инсталирајте [Battle.net](https://eu.shop.battle.net/en-us) помоћу _Install > Gaming > Battle.net_. То вам даје наслове као што су Diablo, Starcraft и World of Warcraft као самосталну инсталацију која ради под GE-Proton-ом (верзија Proton-а коју прави заједница), па вам Steam, Lutris или Heroic нису потребни.

![StarCraft који ради преко Battle.net-а](images/gaming-starcraft.webp)

## Lutris (Windows игре)

Инсталирајте [Lutris](https://lutris.net/) помоћу _Install > Gaming > Lutris_. Lutris је начин да играте Windows игре из продавница као што су EA и Ubisoft Connect које овде немају сопствени инсталатер.

Инсталација је помало незграпна и понекад изгледа као да се ништа не дешава. Само будите стрпљиви, ради у позадини.

## Heroic Launcher

Инсталирајте [Heroic Launcher](https://heroicgameslauncher.com/) помоћу _Install > Gaming > Heroic Launcher_. Heroic је покретач отвореног кода за игре са GOG-а и Amazon Prime Gaming-а, а може да покреће и вашу Epic Games библиотеку.

Као и Lutris, може деловати споро и незграпно док инсталира игре. Дајте му времена.

## RetroArch

Инсталирајте [RetroArch](https://www.retroarch.com/) помоћу _Install > Gaming > RetroArch_. Долази са комплетним скупом libretro језгара (самих емулатора), па су сви класични системи покривени.

RetroArch је у потпуности унапред подешен прелепим CRT Royale шејдером за тај савршени ретро изглед. Његов мени је залазак сунца у пиксел-арт стилу изнад неонске мреже, нацртан у бојама ваше тренутне теме, са омотом поред сваке игре када једном скенирате своје ROM-ове. Промените тему и мени ће је пратити следећи пут када покренете RetroArch.

Да бисте почели:

1. Убаците своје BIOS датотеке у `~/Games/bios`, а своје ROM-ове у `~/Games/roms`.
2. Покрените RetroArch притиском на `Super + Space` и куцањем `retro`.
3. Скенирајте директоријум `~/Games/roms` и спремни сте за играње.

Омиљеној игри можете дати и сопствену ставку у Omarchy менију помоћу _Install > Gaming > RetroArch Game Launcher_, што вам омогућава да изаберете језгро и ROM и да скочите право у игру из `Super + Space`.

![Аркадна игра која ради у RetroArch-у са CRT филтером](images/gaming-retroarch.webp)

## Minecraft

Инсталирајте Minecraft помоћу _Install > Gaming > Minecraft_.

Као и код Steam-а, може потрајати након пријављивања или покретања док се не појави следећи екран, а док чекате нећете добити никакву повратну информацију.

![Покретач за Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Инсталирајте веб апликацију Xbox Cloud Gaming помоћу _Install > Gaming > Xbox Cloud Gaming_. То је „само“ веб апликација за тај сервис, али се брзо покреће и одлично ради у 1080p.

Тамо где је сервис доступан, Fortnite се бесплатно стрим-ује уз Microsoft налог, а Game Pass планови са играњем у облаку отварају остатак каталога.

![Библиотека сервиса Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Инсталирајте сервис за играње у облаку [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) помоћу _Install > Gaming > NVIDIA GeForce NOW_. Још један одличан начин да играте наслове који нису изворно доступни на Linux-у.

![Библиотека игара NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Стримовање игара са PC-ја)

Инсталирајте [Moonlight клијент](https://github.com/moonlight-stream/moonlight-qt) помоћу _Install > Gaming > Moonlight_, и можете стримовати игре са Windows PC-ја на ком ради [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако су обе машине повезане каблом, стрим делује као локални. Подесите изворну резолуцију, 120Hz и максимални битрејт, и можете играти игре само за Windows као што су Valorant или Call of Duty са своје Omarchy радне површине.

Omarchy машину можете претворити и у домаћина покретањем `omarchy install service sunshine`, што инсталира Sunshine и отвара портове за Moonlight стримовање за ваш LAN и Tailscale.

## Лаптопови са два GPU-а

Неки гејминг лаптопови, као што је ASUS ROG Zephyrus G14, имају и интегрисани GPU који штеди енергију и наменски за игре. На њима Omarchy мени има прекидач под _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ користи само интегрисани GPU и држи наменски искљученим. Та опција је за трајање батерије.
- _Switch to dGPU_ враћа се у хибридни режим, у ком је наменски GPU доступан за игре.

Приказује се само она опција у којој тренутно нисте. Када је изаберете, тражиће вам потврду, а затим ће се поново покренути, јер промена ступа на снагу тек при свежем покретању. Први пут такође инсталира алатку `supergfxctl` која обавља пребацивање.

Из терминала, `omarchy device gpu hybrid` ради исто. На машини са једним GPU-ом та ставка уопште није у менију.

## Xbox контролери

Xbox контролери једноставно раде. Прикључите један USB каблом или га упарите преко Bluetooth-а (`Super + Ctrl + B`).

Ако бежични контролер настави да трепери након упаривања, покрените _Install > Gaming > Xbox Controllers_ ако је тамо, затим заборавите контролер и упарите га поново. Можда ће и друге Bluetooth уређаје требати поново упарити.

Ако сте инсталирали друго језгро или сте Omarchy-јево језгро задржали од ажурирања, _Install > Gaming > Xbox Controllers_ додаје Bluetooth подршку која ради само када је [Secure Boot](49-security.md#secure-boot) искључен. Да бисте прешли на потписани управљачки програм, вратите се само на Omarchy-јево језгро, пустите га да се ажурира, а затим покрените `omarchy install gaming xbox-controllers`.
