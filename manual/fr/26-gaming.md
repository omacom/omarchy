# Jeux

Omarchy n'est pas seulement fait pour la _pRoDuCtIvItÉ_, il sert aussi à s'amuser, et quoi de plus amusant que jouer ? Omarchy est livré avec toute une gamme d'options pour jouer — Steam et RetroArch pour les jeux natifs et rétro, Epic Games Launcher, Battle.net, Lutris et Heroic pour les boutiques autres que Steam, Moonlight pour le streaming depuis un PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pour le cloud, sans oublier l'indémodable Minecraft.

Grâce au travail incroyable de Valve sur [la couche de compatibilité Proton](https://en.wikipedia.org/wiki/Proton_(software)), il existe désormais des dizaines de milliers de jeux modernes jouables sous Linux. Oh, et saviez-vous que le [Steam Deck](https://store.steampowered.com/steamdeck/) tourne en fait sous Arch !

Tous les programmes d'installation dédiés aux jeux se trouvent sous _Installer > Jeux_ dans le menu Omarchy (`Super + Space`). Si vous voulez un jour annuler l'installation de l'un d'eux, utilisez _Supprimer > Jeux_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris et Heroic ne sont proposés que sur les machines x86.

Lorsqu'un jeu a le focus, le curseur de la souris se fait discret : il disparaît après quelques secondes sans mouvement, et réapparaît dès que vous bougez la souris. Bien pratique quand vous jouez avec une manette.

## Steam

Installez [Steam](https://store.steampowered.com/) en sélectionnant _Installer > Jeux > Steam_ dans le menu Omarchy (`Super + Space`).

Une fois installé, vous pourrez lancer Steam avec `Super + Space`.

Notez que Steam peut prendre 10 à 20 secondes pour démarrer, et qu'il ne donnera aucun retour visuel indiquant qu'il est en train de se charger.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installez le [Epic Games Launcher](https://launcher.epicgames.com/) en sélectionnant _Installer > Jeux > Epic Games_ dans le menu Omarchy (`Super + Space`). Il s'agit du propre lanceur Linux natif d'Epic, encore en préversion, et il configure Proton tout seul la première fois qu'un jeu Windows en a besoin. Les jeux qui reposent sur un système anti-triche, comme Fortnite, ne fonctionnent pas encore sous Linux.

## RetroArch

Installez [RetroArch](https://www.retroarch.com/) en sélectionnant _Installer > Jeux > RetroArch_ dans le menu Omarchy (`Super + Space`). Il est fourni avec l'ensemble complet des cœurs libretro, donc tous les systèmes classiques sont couverts.

RetroArch est entièrement préconfiguré avec le magnifique shader CRT Royale pour ce rendu rétro parfait.

Pour vous lancer :

1. Déposez vos fichiers BIOS dans `~/Games/bios` et vos ROMs dans `~/Games/roms`.
2. Lancez RetroArch avec `Super + Space` et en tapant `retro`.
3. Scannez le répertoire `~/Games/roms` et vous êtes prêt à jouer.

Vous pouvez aussi donner à un jeu favori sa propre entrée dans le lanceur d'applications avec _Installer > Jeux > RetroArch Game Launcher_, ce qui vous permet de choisir un cœur et une ROM, et de passer directement au jeu depuis `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installez l'application web Xbox Cloud Gaming en sélectionnant _Installer > Jeux > Xbox Cloud Gaming_ dans le menu Omarchy (`Super + Space`). Ce n'est « que » une application web pour le service, mais elle démarre vite et fonctionne très bien en 1080p.

Si vous avez déjà Xbox Game Pass, c'est un moyen solide de jouer à Fortnite et à d'autres titres que vous ne pouvez pas faire tourner nativement sous Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installez le service de cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) en sélectionnant _Installer > Jeux > NVIDIA GeForce NOW_ dans le menu Omarchy (`Super + Space`). Encore un excellent moyen de jouer à des titres qui ne sont pas disponibles nativement sous Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installez Minecraft en sélectionnant _Installer > Jeux > Minecraft_ dans le menu Omarchy (`Super + Space`).

Comme Steam, notez qu'après la connexion ou le démarrage, l'écran suivant peut mettre un certain temps à apparaître, et que vous n'aurez aucun retour pendant l'attente.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Manettes Xbox

Installez la prise en charge des manettes Xbox Bluetooth en sélectionnant _Installer > Jeux > Xbox Controllers_ dans le menu Omarchy (`Super + Space`). Associez les manettes via Bluetooth (`Super + Ctrl + B`) et elles fonctionneront dans tous vos jeux. Vous n'en avez pas besoin si vous branchez simplement votre manette avec un câble USB-C.

## Moonlight (streaming de jeux depuis un PC)

Installez le [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) en sélectionnant _Installer > Jeux > Moonlight_ dans le menu Omarchy (`Super + Space`), et vous pourrez streamer des jeux depuis un PC Windows exécutant [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si votre machine Omarchy et le PC de jeu distant sont tous deux reliés par câble, l'expérience est impossible à distinguer d'une partie en local. Poussez la résolution jusqu'à la résolution native, réglez le taux de rafraîchissement à 120Hz et mettez le débit binaire au maximum — c'est la meilleure façon de jouer à des jeux de tir compétitifs comme Fortnite sous Linux.

Vous pouvez aussi transformer une machine Omarchy en hôte en exécutant `omarchy install service sunshine`, ce qui installe Sunshine et ouvre les ports de streaming Moonlight pour votre LAN et Tailscale.

## Battle.net

Installez [Battle.net](https://eu.shop.battle.net/en-us) en sélectionnant _Installer > Jeux > Battle.net_ dans le menu Omarchy (`Super + Space`). Vous obtenez ainsi des titres comme Diablo, Starcraft et World of Warcraft dans une installation autonome fonctionnant sous GE-Proton — pas besoin de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jeux Windows)

Installez [Lutris](https://lutris.net/) en sélectionnant _Installer > Jeux > Lutris_ dans le menu Omarchy (`Super + Space`). Lutris est le moyen de jouer à des jeux Windows provenant de boutiques comme EA et Ubisoft Connect qui n'ont pas leur propre programme d'installation ci-dessus.

L'installation est un peu bancale et donne parfois l'impression que rien ne se passe — soyez simplement patient, elle travaille en arrière-plan.

## Heroic Launcher

Installez le [Heroic Launcher](https://heroicgameslauncher.com/) en sélectionnant _Installer > Jeux > Heroic Launcher_ dans le menu Omarchy (`Super + Space`). Heroic est un lanceur open source pour les jeux provenant de GOG et Amazon Prime Gaming, et il peut aussi faire tourner votre bibliothèque Epic Games.

Comme Lutris, il peut sembler lent et bancal pendant l'installation des jeux. Laissez-lui du temps.
