# Гейминг

Omarchy не е само за _pRoDUcTiVItY_, то е и за забавление, а какво е по-забавно от гейминга? Omarchy идва с цял набор от възможности за гейминг — Steam и RetroArch за нативна и ретро игра, Epic Games Launcher, Battle.net, Lutris и Heroic за магазини извън Steam, Moonlight за стрийминг от PC, Xbox Cloud Gaming + NVIDIA GeForce NOW за облачен гейминг, плюс вечния Minecraft.

Благодарение на невероятната работа на Valve по [слоя за съвместимост Proton](https://en.wikipedia.org/wiki/Proton_(software)), вече има десетки хиляди модерни игри, които могат да се играят на Linux. А, и знаехте ли, че [Steam Deck](https://store.steampowered.com/steamdeck/) всъщност работи с Arch!

Всички инсталатори за гейминг се намират под _Install > Gaming_ в менюто на Omarchy (`Super + Space`). Ако някога поискате да премахнете някой от тях, използвайте _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris и Heroic се предлагат само на x86 машини.

Докато дадена игра е на фокус, курсорът на мишката се оттегля: скрива се, след като престои неподвижен няколко секунди, и се появява отново, когато мръднете мишката. Удобно, когато играете с контролер.

## Steam

Инсталирайте [Steam](https://store.steampowered.com/), като изберете _Install > Gaming > Steam_ от менюто на Omarchy (`Super + Space`).

След като го инсталирате, ще можете да стартирате Steam със `Super + Space`.

Имайте предвид, че на Steam може да му трябват 10-20 секунди за стартиране и няма да ви покаже никаква визуална индикация, че зарежда.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Инсталирайте [Epic Games Launcher](https://launcher.epicgames.com/), като изберете _Install > Gaming > Epic Games_ от менюто на Omarchy (`Super + Space`). Това е собственият нативен Linux стартер на Epic, все още в предварителна версия, и сам настройва Proton първия път, когато някоя Windows игра има нужда от него. Игри, които разчитат на anti-cheat, като Fortnite, все още не работят на Linux.

## RetroArch

Инсталирайте [RetroArch](https://www.retroarch.com/), като изберете _Install > Gaming > RetroArch_ от менюто на Omarchy (`Super + Space`). Идва с пълния набор от libretro ядра, така че всички класически системи са покрити.

RetroArch е напълно предварително настроен с красивия CRT Royale шейдър за този перфектен ретро вид. Менюто му представлява пикселартов залез над неонова мрежа, нарисуван в цветовете на текущата ви тема, с обложки до всяка игра, след като сте сканирали ROM-овете си. Сменете темата и менюто ще я последва следващия път, когато стартирате RetroArch.

За да започнете:

1. Пуснете BIOS файловете си в `~/Games/bios`, а ROM-овете си в `~/Games/roms`.
2. Стартирайте RetroArch със `Super + Space` и напишете `retro`.
3. Сканирайте директорията `~/Games/roms` и сте готови за игра.

Можете също да дадете на любима игра отделен запис в стартера за приложения с _Install > Gaming > RetroArch Game Launcher_, което ви позволява да изберете ядро и ROM и да влезете направо в играта от `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Инсталирайте уеб приложението Xbox Cloud Gaming, като изберете _Install > Gaming > Xbox Cloud Gaming_ от менюто на Omarchy (`Super + Space`). То е „просто“ уеб приложение за услугата, но стартира бързо и работи отлично на 1080p.

Ако вече имате Xbox Game Pass, това е солиден начин да играете Fortnite и други заглавия, които не можете да стартирате нативно на Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Инсталирайте услугата за облачен гейминг [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), като изберете _Install > Gaming > NVIDIA GeForce NOW_ от менюто на Omarchy (`Super + Space`). Още един отличен начин да играете заглавия, които не са налични нативно на Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Инсталирайте Minecraft, като изберете _Install > Gaming > Minecraft_ от менюто на Omarchy (`Super + Space`).

Както при Steam, имайте предвид, че може да мине известно време след вписването или стартирането, преди да се появи следващият екран, и няма да получите никаква индикация, докато чакате.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Контролери за Xbox

Инсталирайте поддръжка за Bluetooth контролери за Xbox, като изберете _Install > Gaming > Xbox Controllers_ от менюто на Omarchy (`Super + Space`). Сдвоете контролерите чрез Bluetooth (`Super + Ctrl + B`) и те ще работят във всичките ви игри. Това не ви трябва, ако просто свързвате контролера си с кабел USB-C.

## Moonlight (стрийминг на игри от PC)

Инсталирайте [клиента Moonlight](https://github.com/moonlight-stream/moonlight-qt), като изберете _Install > Gaming > Moonlight_ от менюто на Omarchy (`Super + Space`), и ще можете да стриймвате игри от Windows PC, на което работи [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ако и вашата машина с Omarchy, и отдалеченото гейминг PC са свързани с кабел, изживяването е неразличимо от локална игра. Вдигнете резолюцията до нативна, задайте опресняването на 120Hz и увеличете битрейта до максимум — това е най-добрият начин да играете състезателни шутъри като Fortnite на Linux.

Можете също да превърнете машина с Omarchy в хост, като изпълните `omarchy install service sunshine`, което инсталира Sunshine и отваря портовете за стрийминг на Moonlight за вашата LAN и Tailscale.

## Battle.net

Инсталирайте [Battle.net](https://eu.shop.battle.net/en-us), като изберете _Install > Gaming > Battle.net_ от менюто на Omarchy (`Super + Space`). Това ви дава заглавия като Diablo, Starcraft и World of Warcraft като самостоятелна инсталация, работеща под GE-Proton — не са нужни Steam, Lutris или Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows игри)

Инсталирайте [Lutris](https://lutris.net/), като изберете _Install > Gaming > Lutris_ от менюто на Omarchy (`Super + Space`). Lutris е начинът да играете Windows игри от магазини като EA и Ubisoft Connect, които нямат собствен инсталатор по-горе.

Инсталацията е малко тромава и на моменти изглежда, че нищо не се случва — просто бъдете търпеливи, работи във фонов режим.

## Heroic Launcher

Инсталирайте [Heroic Launcher](https://heroicgameslauncher.com/), като изберете _Install > Gaming > Heroic Launcher_ от менюто на Omarchy (`Super + Space`). Heroic е стартер с отворен код за игри от GOG и Amazon Prime Gaming, а може да стартира и вашата библиотека от Epic Games.

Както Lutris, може да се усеща бавен и тромав при инсталиране на игри. Дайте му време.
