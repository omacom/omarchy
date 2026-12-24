# Игри

Omarchy не е само за _пРоДуКтИвНоСт_, а и за забавление, а кое е по-забавно от игрите? Благодарение на невероятната работа на Valve по [слоя за съвместимост Proton](https://en.wikipedia.org/wiki/Proton_(software)), който позволява Windows игри да работят на Linux, тук вече има десетки хиляди съвременни игри, които могат да се играят. А, и знаехте ли, че [Steam Deck](https://store.steampowered.com/steamdeck/) всъщност работи с Arch!

Всеки инсталатор за игри се намира под _Install > Gaming_ в менюто на Omarchy (`Super + Space`), а _Remove > Gaming_ премахва всеки от тях. След като го инсталирате, стартирате всеки от тях, като въведете името му там, както всяко друго приложение.

| Инсталатор | За какво служи | Машини |
| --- | --- | --- |
| [Steam](#steam) | Вашата библиотека в Steam, с Windows игри, работещи чрез Proton | Всички |
| [Epic Games](#epic-games) | Лаунчърът Epic Games, включително Fortnite | само x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | само x86 |
| [Lutris](#lutris-windows-games) | Windows игри от магазини като EA и Ubisoft Connect | само x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming и вашата библиотека в Epic | само x86 |
| [RetroArch](#retroarch) | Емулиране на класическите системи | Всички |
| [Minecraft](#minecraft) | Minecraft | само x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Облачен стрийминг от Microsoft | Всички |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Облачен стрийминг от NVIDIA | само x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Стрийминг от собствения ви компютър за игри | Всички |
| [Xbox контролери](#xbox-controllers) | Поправка за безжични контролери, които не искат да се сдвоят | Всички |

Докато дадена игра е на фокус, курсорът на мишката се отдръпва от пътя: скрива се след няколко секунди неподвижност и се появява отново, когато раздвижите мишката. Удобно, когато играете с контролер.

## Steam

Инсталирайте [Steam](https://store.steampowered.com/) чрез _Install > Gaming > Steam_.

Имайте предвид, че на Steam може да му трябват 10-20 секунди, за да се стартира, и няма да ви покаже никаква визуална индикация, че се зарежда.

![Магазинът Steam, работещ на Omarchy](images/gaming-steam.webp)

## Epic Games

Инсталирайте [Epic Games Launcher](https://launcher.epicgames.com/) чрез _Install > Gaming > Epic Games_.

### Fortnite

Fortnite работи на Omarchy в Linux бета версията на Epic, на Intel и AMD PC с настроен Secure Boot:

1. Настройте [Secure Boot](49-security.md#secure-boot).
2. Инсталирайте Epic Games Launcher, влезте в акаунта си и инсталирайте Fortnite.
3. Стартирайте Fortnite и следвайте указанията на Easy Anti-Cheat, ако се появят такива.

Турнирите все още не са налични в Linux бета версията. Вижте [често задаваните въпроси за Linux бета версията на Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Инсталирайте [Battle.net](https://eu.shop.battle.net/en-us) чрез _Install > Gaming > Battle.net_. Това ви дава заглавия като Diablo, Starcraft и World of Warcraft като самостоятелна инсталация, работеща под GE-Proton (компилация на Proton, създадена от общността), така че не са ви необходими Steam, Lutris или Heroic.

![StarCraft, работещ чрез Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows игри)

Инсталирайте [Lutris](https://lutris.net/) чрез _Install > Gaming > Lutris_. Lutris е начинът да играете Windows игри от магазини като EA и Ubisoft Connect, които нямат собствен инсталатор тук.

Инсталацията е малко тромава и понякога изглежда, сякаш нищо не се случва. Просто бъдете търпеливи, работи във фонов режим.

## Heroic Launcher

Инсталирайте [Heroic Launcher](https://heroicgameslauncher.com/) чрез _Install > Gaming > Heroic Launcher_. Heroic е лаунчър с отворен код за игри от GOG и Amazon Prime Gaming и може да стартира и библиотеката ви от Epic Games.

Както Lutris, може да се усеща бавен и тромав, докато инсталира игри. Дайте му време.

## RetroArch

Инсталирайте [RetroArch](https://www.retroarch.com/) чрез _Install > Gaming > RetroArch_. Доставя се с пълния комплект libretro ядра (самите емулатори), така че всички класически системи са покрити.

RetroArch е напълно предварително конфигуриран с красивия шейдър CRT Royale за онзи перфектен ретро вид. Менюто му представлява залез в пиксел арт стил над неонова мрежа, нарисуван в цветовете на текущата ви тема, с обложки до всяка игра, след като сканирате своите ROM файлове. Сменете темите и менюто ще ги последва при следващото стартиране на RetroArch.

За да започнете:

1. Пуснете BIOS файловете си в `~/Games/bios`, а ROM файловете си в `~/Games/roms`.
2. Стартирайте RetroArch, като натиснете `Super + Space` и въведете `retro`.
3. Сканирайте директорията `~/Games/roms` и сте готови да играете.

Можете също да дадете на любима игра отделен запис в менюто на Omarchy чрез _Install > Gaming > RetroArch Game Launcher_, който ви позволява да изберете ядро и ROM и да влезете директно в играта от `Super + Space`.

![Аркадна игра, работеща в RetroArch с CRT филтър](images/gaming-retroarch.webp)

## Minecraft

Инсталирайте Minecraft чрез _Install > Gaming > Minecraft_.

Както при Steam, може да отнеме известно време след влизане или стартиране, преди да се появи следващият екран, и няма да получите никаква обратна връзка, докато чакате.

![Лаунчърът на Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Инсталирайте уеб приложението Xbox Cloud Gaming чрез _Install > Gaming > Xbox Cloud Gaming_. То е „само“ уеб приложение за услугата, но се стартира бързо и работи чудесно при 1080p.

Където услугата е налична, Fortnite се стриймва безплатно с акаунт в Microsoft, а плановете Game Pass с облачни игри отключват останалата част от каталога.

![Библиотеката на Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Инсталирайте услугата за облачни игри [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) чрез _Install > Gaming > NVIDIA GeForce NOW_. Още един чудесен начин да играете заглавия, които не са налични нативно на Linux.

![Библиотеката с игри на NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Стрийминг на игри от PC)

Инсталирайте [клиента Moonlight](https://github.com/moonlight-stream/moonlight-qt) чрез _Install > Gaming > Moonlight_ и можете да стриймвате игри от Windows PC, на което работи [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако и двете машини са свързани с кабел, стриймът се усеща като локален. Задайте нативна резолюция, 120Hz и максимален битрейт и можете да играете игри само за Windows като Valorant или Call of Duty от работния си плот в Omarchy.

Можете също да превърнете машина с Omarchy в хост, като изпълните `omarchy install service sunshine`, което инсталира Sunshine и отваря портовете за стрийминг на Moonlight за вашата LAN и Tailscale.

## Лаптопи с две GPU

Някои лаптопи за игри, като ASUS ROG Zephyrus G14, имат както пестяща енергия вградена GPU, така и отделна за игри. На тях менюто на Omarchy има превключвател под _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ използва само вградената GPU и държи отделната изключена. Това е вариантът за живот на батерията.
- _Switch to dGPU_ се връща към хибриден режим, в който отделната GPU е налична за игри.

Показва се само този, в който не се намирате в момента. Избирането му изисква потвърждение, след което системата се рестартира, тъй като промяната влиза в сила само при ново стартиране. Първия път също инсталира инструмента `supergfxctl`, който извършва превключването.

От терминал `omarchy device gpu hybrid` прави същото. На машина с една GPU записът изобщо не присъства в менюто.

## Xbox контролери

Xbox контролерите просто работят. Включете един с USB кабел или го сдвоете чрез Bluetooth (`Super + Ctrl + B`).

Ако безжичен контролер продължава да мига след сдвояване, стартирайте _Install > Gaming > Xbox Controllers_, ако го има, след което забравете контролера и го сдвоете отново. Възможно е да се наложи и други Bluetooth устройства да бъдат сдвоени отново.

Ако сте инсталирали друго ядро или сте задържали ядрото на Omarchy от актуализации, _Install > Gaming > Xbox Controllers_ добавя поддръжка на Bluetooth, която работи само при изключен [Secure Boot](49-security.md#secure-boot). За да преминете към подписания драйвер, върнете се само към ядрото на Omarchy, оставете го да се актуализира, след което изпълнете `omarchy install gaming xbox-controllers`.
