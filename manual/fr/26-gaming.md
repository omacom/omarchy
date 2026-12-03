# Jeux

Omarchy n'est pas seulement fait pour la _pRoDuCtIvItÉ_, il sert aussi à s'amuser, et quoi de plus amusant que de jouer ? Omarchy est livré avec toute une panoplie d'options de jeu — Steam et RetroArch pour jouer en natif et en rétro, Epic Games Launcher, Battle.net, Lutris et Heroic pour les boutiques hors Steam, Moonlight pour le streaming depuis un PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pour le cloud, sans oublier l'indémodable Minecraft.

Grâce au travail incroyable de Valve sur [la couche de compatibilité Proton](https://en.wikipedia.org/wiki/Proton_(software)), il existe désormais des dizaines de milliers de jeux modernes jouables sur Linux. Oh, et saviez-vous que le [Steam Deck](https://store.steampowered.com/steamdeck/) tourne en fait sous Arch !

Tous les installeurs de jeux se trouvent sous _Installer > Jeux_ dans le menu Omarchy (`Super + Space`). Si vous voulez un jour en annuler un, utilisez _Supprimer > Jeux_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris et Heroic ne sont proposés que sur les machines x86.

## Steam

Installez [Steam](https://store.steampowered.com/) en sélectionnant _Installer > Jeux > Steam_ dans le menu Omarchy (`Super + Space`).

Une fois installé, vous pourrez lancer Steam avec `Super + Space`.

Notez que Steam peut mettre 10-20 secondes à démarrer, et qu'il ne fournira aucun retour visuel pendant son chargement.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installez [Epic Games Launcher](https://launcher.epicgames.com/) en sélectionnant _Installer > Jeux > Epic Games_ dans le menu Omarchy (`Super + Space`). C'est le lanceur Linux natif d'Epic, encore en préversion, et il configure Proton tout seul la première fois qu'un jeu Windows en a besoin. Les jeux qui dépendent d'un anti-triche, comme Fortnite, ne fonctionnent pas encore sur Linux.

## RetroArch

Installez [RetroArch](https://www.retroarch.com/) en sélectionnant _Installer > Jeux > RetroArch_ dans le menu Omarchy (`Super + Space`). Il est livré avec l'ensemble complet des cœurs libretro, donc tous les systèmes classiques sont pris en charge.

RetroArch est entièrement préconfiguré avec le magnifique shader CRT Royale pour ce look rétro parfait.

Pour vous lancer :

1. Déposez vos fichiers BIOS dans `~/Games/bios` et vos ROMs dans `~/Games/roms`.
2. Lancez RetroArch avec `Super + Space` et en tapant `retro`.
3. Scannez le répertoire `~/Games/roms` et vous êtes prêt à jouer.

Vous pouvez aussi donner à un jeu favori sa propre entrée dans le lanceur d'applications avec _Installer > Jeux > RetroArch Game Launcher_, ce qui vous permet de choisir un cœur et une ROM, et de plonger directement dans le jeu depuis `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installez l'application web Xbox Cloud Gaming en sélectionnant _Installer > Jeux > Xbox Cloud Gaming_ dans le menu Omarchy (`Super + Space`). C'est "juste" une application web pour le service, mais elle démarre vite et fonctionne très bien en 1080p.

Si vous avez déjà Xbox Game Pass, c'est un moyen solide de jouer à Fortnite et à d'autres titres que vous ne pouvez pas faire tourner en natif sur Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installez le service de cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) en sélectionnant _Installer > Jeux > NVIDIA GeForce NOW_ dans le menu Omarchy (`Super + Space`). Un autre excellent moyen de jouer à des titres qui ne sont pas disponibles en natif sur Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installez Minecraft en sélectionnant _Installer > Jeux > Minecraft_ dans le menu Omarchy (`Super + Space`).

Comme Steam, notez qu'après la connexion ou le démarrage, l'écran suivant peut mettre un moment à apparaître, et que vous n'aurez aucun retour pendant l'attente.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Manettes Xbox

Installez la prise en charge des manettes Xbox Bluetooth en sélectionnant _Installer > Jeux > Xbox Controllers_ dans le menu Omarchy (`Super + Space`). Associez les manettes via Bluetooth (`Super + Ctrl + B`) et elles fonctionneront dans tous vos jeux. Vous n'en avez pas besoin si vous branchez simplement votre manette avec un câble USB-C.

## Moonlight (streaming de jeu depuis un PC)

Installez le [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) en sélectionnant _Installer > Jeux > Moonlight_ dans le menu Omarchy (`Super + Space`), et vous pourrez diffuser des jeux depuis un PC Windows exécutant [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si votre machine Omarchy et le PC de jeu distant sont tous deux câblés, l'expérience est impossible à distinguer d'une partie en local. Poussez la résolution jusqu'au natif, réglez le rafraîchissement sur 120Hz et mettez le débit au maximum — c'est la meilleure façon de jouer à des jeux de tir compétitifs comme Fortnite sur Linux.

Vous pouvez aussi transformer une machine Omarchy en hôte en exécutant `omarchy install service sunshine`, ce qui installe Sunshine et ouvre les ports de streaming Moonlight pour votre LAN et Tailscale.

## Battle.net

Installez [Battle.net](https://eu.shop.battle.net/en-us) en sélectionnant _Installer > Jeux > Battle.net_ dans le menu Omarchy (`Super + Space`). Cela vous donne des titres comme Diablo, Starcraft et World of Warcraft dans une installation autonome fonctionnant sous GE-Proton — aucun Steam, Lutris ou Heroic nécessaire.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jeux Windows)

Installez [Lutris](https://lutris.net/) en sélectionnant _Installer > Jeux > Lutris_ dans le menu Omarchy (`Super + Space`). Lutris est le moyen de jouer à des jeux Windows provenant de boutiques comme EA et Ubisoft Connect qui n'ont pas leur propre installeur ci-dessus.

L'installation est un peu bancale et donne parfois l'impression que rien ne se passe — soyez simplement patient, ça travaille en arrière-plan.

## Heroic Launcher

Installez [Heroic Launcher](https://heroicgameslauncher.com/) en sélectionnant _Installer > Jeux > Heroic Launcher_ dans le menu Omarchy (`Super + Space`). Heroic est un lanceur open source pour les jeux de GOG et Amazon Prime Gaming, et il peut aussi faire tourner votre bibliothèque Epic Games.

Comme Lutris, il peut sembler lent et bancal pendant l'installation des jeux. Laissez-lui le temps.
