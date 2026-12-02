# Игри

Omarchy не е само за _пРоДуКтИвНоСт_, а и за забавление, а какво е по-забавно от игрите? Omarchy идва с цял набор от възможности за игри — Steam и RetroArch за нативни и ретро игри, Epic Games Launcher, Battle.net, Lutris и Heroic за магазини извън Steam, Moonlight за стрийминг от PC, Xbox Cloud Gaming + NVIDIA GeForce NOW за облачни игри, плюс вечния Minecraft.

Благодарение на невероятната работа на Valve по [слоя за съвместимост Proton](https://en.wikipedia.org/wiki/Proton_(software)), вече има десетки хиляди модерни игри, които могат да се играят на Linux. А, и знаехте ли, че [Steam Deck](https://store.steampowered.com/steamdeck/) всъщност работи с Arch!

Всички инсталатори за игри се намират под _Инсталиране > Игри_ в менюто на Omarchy (`Super + Space`). Ако някога поискате да отмените някой от тях, използвайте _Премахване > Игри_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic се предлагат само на x86 машини.

## Steam

Инсталирайте [Steam](https://store.steampowered.com/), като изберете _Инсталиране > Игри > Steam_ от менюто на Omarchy (`Super + Space`).

След като го инсталирате, ще можете да стартирате Steam с `Super + Space`.

Имайте предвид, че на Steam може да му трябват 10-20 секунди, за да стартира, и няма да ви покаже никаква визуална индикация, че зарежда.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирайте [Epic Games Launcher](https://launcher.epicgames.com/), като изберете _Инсталиране > Игри > Epic Games_ от менюто на Omarchy (`Super + Space`). Това е собственият нативен Linux launcher на Epic, все още в предварителна версия, и той настройва Proton сам първия път, когато някоя Windows игра има нужда от него. Игри, които разчитат на античийт, като Fortnite, все още не работят на Linux.

## RetroArch

Инсталирайте [RetroArch](https://www.retroarch.com/), като изберете _Инсталиране > Игри > RetroArch_ от менюто на Omarchy (`Super + Space`). Той идва с пълния набор от libretro ядра, така че всички класически системи са покрити.

RetroArch е напълно предварително конфигуриран с красивия CRT Royale шейдър за онзи перфектен ретро вид.

За да започнете:

1. Пуснете BIOS файловете си в `~/Games/bios`, а ROM-овете си в `~/Games/roms`.
2. Стартирайте RetroArch с `Super + Space` и напишете `retro`.
3. Сканирайте директорията `~/Games/roms` и сте готови да играете.

Можете също да дадете на любима игра неин собствен запис в launcher-а за приложения с _Инсталиране > Игри > RetroArch Game Launcher_, който ви позволява да изберете ядро и ROM и да влезете направо в играта от `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирайте уеб приложението Xbox Cloud Gaming, като изберете _Инсталиране > Игри > Xbox Cloud Gaming_ от менюто на Omarchy (`Super + Space`). Това е „просто“ уеб приложение за услугата, но стартира бързо и работи отлично на 1080p.

Ако вече имате Xbox Game Pass, това е солиден начин да играете Fortnite и други заглавия, които не можете да стартирате нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирайте облачната гейминг услуга [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), като изберете _Инсталиране > Игри > NVIDIA GeForce NOW_ от менюто на Omarchy (`Super + Space`). Още един отличен начин да играете заглавия, които не са налични нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирайте Minecraft, като изберете _Инсталиране > Игри > Minecraft_ от менюто на Omarchy (`Super + Space`).

Както при Steam, имайте предвид, че може да отнеме известно време след вписване или стартиране, преди да се появи следващият екран, и няма да получите никаква индикация, докато чакате.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Инсталирайте поддръжка за Bluetooth Xbox контролери, като изберете _Инсталиране > Игри > Xbox Controllers_ от менюто на Omarchy (`Super + Space`). Сдвоете контролерите чрез Bluetooth (`Super + Ctrl + B`) и те ще работят във всичките ви игри. Това не ви трябва, ако просто свързвате контролера си с кабел USB-C.

## Moonlight (Стрийминг на игри от PC)

Инсталирайте [клиента Moonlight](https://github.com/moonlight-stream/moonlight-qt), като изберете _Инсталиране > Игри > Moonlight_ от менюто на Omarchy (`Super + Space`), и можете да стриймвате игри от Windows PC, на което работи [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако и машината ви с Omarchy, и отдалеченото гейминг PC са свързани с кабел, изживяването е неразличимо от локална игра. Вдигнете резолюцията до нативната, настройте опресняването на 120Hz и увеличете битрейта до максимум — това е най-добрият начин да играете състезателни шутъри като Fortnite на Linux.

Можете също да превърнете машина с Omarchy в хост, като изпълните `omarchy install service sunshine`, което инсталира Sunshine и отваря портовете за стрийминг на Moonlight за вашата LAN и Tailscale.

## Battle.net

Инсталирайте [Battle.net](https://eu.shop.battle.net/en-us), като изберете _Инсталиране > Игри > Battle.net_ от менюто на Omarchy (`Super + Space`). Това ви дава заглавия като Diablo, Starcraft и World of Warcraft като самостоятелна инсталация, работеща под GE-Proton — без да ви трябват Steam, Lutris или Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игри)

Инсталирайте [Lutris](https://lutris.net/), като изберете _Инсталиране > Игри > Lutris_ от менюто на Omarchy (`Super + Space`). Lutris е начинът да играете Windows игри от магазини като EA и Ubisoft Connect, които нямат собствен инсталатор по-горе.

Инсталацията е малко тромава и на моменти изглежда, сякаш нищо не се случва — просто бъдете търпеливи, работи във фонов режим.

## Heroic Launcher

Инсталирайте [Heroic Launcher](https://heroicgameslauncher.com/), като изберете _Инсталиране > Игри > Heroic Launcher_ от менюто на Omarchy (`Super + Space`). Heroic е launcher с отворен код за игри от GOG и Amazon Prime Gaming и може да стартира и библиотеката ви от Epic Games.

Както Lutris, той може да се усеща бавен и тромав, докато инсталира игри. Дайте му време.
