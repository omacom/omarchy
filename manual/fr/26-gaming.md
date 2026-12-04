# Jeux

Omarchy n'est pas seulement fait pour la _pRoDUcTiVItY_, il est aussi fait pour s'amuser, et quoi de plus amusant que de jouer ? Omarchy est livré avec toute une suite d'options de jeu — Steam et RetroArch pour le jeu natif et rétro, l'Epic Games Launcher, Battle.net, Lutris et Heroic pour les boutiques hors Steam, Moonlight pour le streaming PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pour le cloud, plus l'indémodable Minecraft.

Grâce à l'incroyable travail de Valve sur [la couche de compatibilité Proton](https://en.wikipedia.org/wiki/Proton_(software)), il existe désormais des dizaines de milliers de jeux modernes jouables sur Linux. Oh, et saviez-vous que le [Steam Deck](https://store.steampowered.com/steamdeck/) fait en fait tourner Arch !

Tous les installateurs de jeux se trouvent sous _Install > Gaming_ dans le menu Omarchy (`Super + Space`). Si vous voulez un jour en annuler un, utilisez _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris et Heroic ne sont proposés que sur les machines x86.

Lorsqu'un jeu a le focus, le curseur de la souris s'efface : il se masque après quelques secondes d'immobilité, et revient quand vous bougez la souris. Pratique quand vous jouez avec une manette.

## Steam

Installez [Steam](https://store.steampowered.com/) en sélectionnant _Install > Gaming > Steam_ dans le menu Omarchy (`Super + Space`).

Une fois installé, vous pourrez lancer Steam avec `Super + Space`.

Notez que Steam peut mettre 10-20 secondes à démarrer, et qu'il ne donnera aucun retour visuel indiquant qu'il est en train de charger.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installez l'[Epic Games Launcher](https://launcher.epicgames.com/) en sélectionnant _Install > Gaming > Epic Games_ dans le menu Omarchy (`Super + Space`). C'est le lanceur Linux natif d'Epic, encore en préversion, et il configure Proton tout seul la première fois qu'un jeu Windows en a besoin. Les jeux qui reposent sur un anti-cheat, comme Fortnite, ne fonctionnent pas encore sur Linux.

## RetroArch

Installez [RetroArch](https://www.retroarch.com/) en sélectionnant _Install > Gaming > RetroArch_ dans le menu Omarchy (`Super + Space`). Il est livré avec l'ensemble complet des cœurs libretro, donc tous les systèmes classiques sont couverts.

RetroArch est entièrement préconfiguré avec le magnifique shader CRT Royale pour ce rendu rétro parfait. Son menu est un coucher de soleil en pixel-art sur une grille néon, dessiné aux couleurs de votre thème actuel, avec la jaquette à côté de chaque jeu une fois que vous avez scanné vos ROMs. Changez de thème et le menu suit au prochain démarrage de RetroArch.

Pour vous lancer :

1. Déposez vos fichiers BIOS dans `~/Games/bios` et vos ROMs dans `~/Games/roms`.
2. Lancez RetroArch avec `Super + Space` et en tapant `retro`.
3. Scannez le dossier `~/Games/roms` et vous êtes prêt à jouer.

Vous pouvez aussi donner à un jeu favori sa propre entrée dans le lanceur d'applications avec _Install > Gaming > RetroArch Game Launcher_, qui vous permet de choisir un cœur et une ROM, et de sauter directement dans le jeu depuis `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installez l'application web Xbox Cloud Gaming en sélectionnant _Install > Gaming > Xbox Cloud Gaming_ dans le menu Omarchy (`Super + Space`). C'est « juste » une application web pour le service, mais elle démarre vite et fonctionne très bien en 1080p.

Si vous avez déjà Xbox Game Pass, c'est un moyen solide de jouer à Fortnite et à d'autres titres que vous ne pouvez pas faire tourner nativement sur Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installez le service de cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) en sélectionnant _Install > Gaming > NVIDIA GeForce NOW_ dans le menu Omarchy (`Super + Space`). Une autre excellente façon de jouer à des titres qui ne sont pas disponibles nativement sur Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installez Minecraft en sélectionnant _Install > Gaming > Minecraft_ dans le menu Omarchy (`Super + Space`).

Comme Steam, notez qu'il peut falloir un moment après la connexion ou le démarrage pour que l'écran suivant apparaisse, et vous n'aurez aucun retour pendant l'attente.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Manettes Xbox

Installez la prise en charge des manettes Xbox Bluetooth en sélectionnant _Install > Gaming > Xbox Controllers_ dans le menu Omarchy (`Super + Space`). Associez les manettes via Bluetooth (`Super + Ctrl + B`) et elles fonctionneront dans tous vos jeux. Vous n'en avez pas besoin si vous branchez simplement votre manette avec un câble USB-C.

## Moonlight (Streaming de jeux depuis un PC)

Installez le [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) en sélectionnant _Install > Gaming > Moonlight_ dans le menu Omarchy (`Super + Space`), et vous pouvez streamer des jeux depuis un PC Windows qui fait tourner [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si votre machine Omarchy et le PC de jeu distant sont tous deux branchés en filaire, l'expérience est impossible à distinguer du jeu en local. Poussez la résolution jusqu'au natif, réglez le rafraîchissement à 120Hz, et mettez le bitrate au maximum — c'est la meilleure façon de jouer à des shooters compétitifs comme Fortnite sur Linux.

Vous pouvez aussi transformer une machine Omarchy en hôte en lançant `omarchy install service sunshine`, ce qui installe Sunshine et ouvre les ports de streaming Moonlight pour votre LAN et Tailscale.

## Battle.net

Installez [Battle.net](https://eu.shop.battle.net/en-us) en sélectionnant _Install > Gaming > Battle.net_ dans le menu Omarchy (`Super + Space`). Cela vous donne des titres comme Diablo, Starcraft et World of Warcraft en installation autonome qui tourne sous GE-Proton — pas besoin de Steam, Lutris ou Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jeux Windows)

Installez [Lutris](https://lutris.net/) en sélectionnant _Install > Gaming > Lutris_ dans le menu Omarchy (`Super + Space`). Lutris est le moyen de jouer aux jeux Windows de boutiques comme EA et Ubisoft Connect qui n'ont pas leur propre installateur ci-dessus.

L'installation est un peu bancale et donne parfois l'impression qu'il ne se passe rien — soyez juste patient, ça travaille en arrière-plan.

## Heroic Launcher

Installez le [Heroic Launcher](https://heroicgameslauncher.com/) en sélectionnant _Install > Gaming > Heroic Launcher_ dans le menu Omarchy (`Super + Space`). Heroic est un lanceur open-source pour les jeux de GOG et Amazon Prime Gaming, et il peut aussi faire tourner votre bibliothèque Epic Games.

Comme Lutris, il peut sembler lent et bancal pendant l'installation des jeux. Laissez-lui du temps.
