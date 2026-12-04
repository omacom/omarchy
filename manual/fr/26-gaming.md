# Jeux vidéo

Omarchy n'est pas seulement fait pour la _pRoDUcTiViTÉ_, il est aussi fait pour s'amuser, et quoi de plus amusant que jouer ? Omarchy est livré avec toute une suite d'options de jeu — Steam et RetroArch pour le jeu natif et rétro, Epic Games Launcher, Battle.net, Lutris et Heroic pour les boutiques hors Steam, Moonlight pour le streaming PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pour le cloud, plus l'indémodable Minecraft.

Grâce à l'incroyable travail de Valve sur [la couche de compatibilité Proton](https://en.wikipedia.org/wiki/Proton_(software)), il y a désormais des dizaines de milliers de jeux modernes jouables sur Linux. Oh, et saviez-vous que le [Steam Deck](https://store.steampowered.com/steamdeck/) fonctionne en fait sous Arch !

Tous les installateurs de jeux se trouvent sous _Install > Gaming_ dans le menu Omarchy (`Super + Space`). Si vous voulez un jour en annuler un, utilisez _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris et Heroic ne sont proposés que sur les machines x86.

Pendant qu'un jeu a le focus, le curseur de la souris s'écarte : il se masque après quelques secondes d'immobilité, et revient quand vous bougez la souris. Pratique quand vous jouez à la manette.

## Steam

Installez [Steam](https://store.steampowered.com/) en sélectionnant _Install > Gaming > Steam_ dans le menu Omarchy (`Super + Space`).

Une fois installé, vous pourrez lancer Steam avec `Super + Space`.

Notez que Steam peut mettre 10-20 secondes à démarrer, et qu'il ne fournira aucun retour visuel indiquant qu'il est en train de charger.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installez [Epic Games Launcher](https://launcher.epicgames.com/) en sélectionnant _Install > Gaming > Epic Games_ dans le menu Omarchy (`Super + Space`).

### Fortnite

Fortnite fonctionne sur Omarchy dans la bêta Linux d'Epic, sur les PC Intel et AMD avec Secure Boot configuré :

1. Configurez [Secure Boot](48-security.md#secure-boot).
2. Installez Epic Games Launcher, connectez-vous et installez Fortnite.
3. Démarrez Fortnite et suivez les éventuelles invites d'Easy Anti-Cheat.

Les tournois ne sont pas encore disponibles dans la bêta Linux. Voir [la FAQ de la bêta Linux d'Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installez [RetroArch](https://www.retroarch.com/) en sélectionnant _Install > Gaming > RetroArch_ dans le menu Omarchy (`Super + Space`). Il est livré avec l'ensemble complet des cœurs libretro, donc tous les systèmes classiques sont couverts.

RetroArch est entièrement préconfiguré avec le magnifique shader CRT Royale pour ce parfait look rétro. Son menu est un coucher de soleil en pixel art sur une grille néon, dessiné aux couleurs de votre thème actuel, avec la jaquette à côté de chaque jeu une fois que vous avez scanné vos ROMs. Changez de thème et le menu suit au prochain démarrage de RetroArch.

Pour commencer :

1. Déposez vos fichiers BIOS dans `~/Games/bios` et vos ROMs dans `~/Games/roms`.
2. Lancez RetroArch avec `Super + Space` et en tapant `retro`.
3. Scannez le répertoire `~/Games/roms` et vous êtes prêt à jouer.

Vous pouvez aussi donner à un jeu favori sa propre entrée dans le lanceur d'applications avec _Install > Gaming > RetroArch Game Launcher_, qui vous permet de choisir un cœur et une ROM, et de passer directement au jeu depuis `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installez l'application web Xbox Cloud Gaming en sélectionnant _Install > Gaming > Xbox Cloud Gaming_ dans le menu Omarchy (`Super + Space`). C'est « juste » une application web pour le service, mais elle démarre vite et fonctionne très bien en 1080p.

Là où le service est disponible, Fortnite se joue en streaming gratuitement avec un compte Microsoft, et les abonnements Game Pass avec jeu dans le cloud ouvrent le reste du catalogue.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installez le service de cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) en sélectionnant _Install > Gaming > NVIDIA GeForce NOW_ dans le menu Omarchy (`Super + Space`). Une autre excellente façon de jouer à des titres qui ne sont pas disponibles nativement sur Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installez Minecraft en sélectionnant _Install > Gaming > Minecraft_ dans le menu Omarchy (`Super + Space`).

Comme Steam, notez qu'après la connexion ou le démarrage, l'écran suivant peut mettre un moment à apparaître, et que vous n'aurez aucun retour pendant l'attente.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Manettes Xbox

Les manettes Xbox fonctionnent tout simplement. Branchez-en une avec un câble USB, ou associez-la en Bluetooth (`Super + Ctrl + B`).

Si une manette sans fil continue de clignoter après l'association, exécutez _Install > Gaming > Xbox Controllers_ depuis le menu Omarchy (`Super + Space`) s'il est présent, puis oubliez la manette et associez-la à nouveau. D'autres appareils Bluetooth peuvent aussi devoir être associés à nouveau.

Si vous avez installé un autre noyau ou empêché le noyau d'Omarchy de se mettre à jour, _Install > Gaming > Xbox Controllers_ ajoute la prise en charge Bluetooth à utiliser avec Secure Boot désactivé. Pour passer au pilote signé, revenez simplement au noyau d'Omarchy, laissez-le se mettre à jour, puis exécutez `omarchy install gaming xbox-controllers`.

## Moonlight (streaming de jeux depuis un PC)

Installez le [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) en sélectionnant _Install > Gaming > Moonlight_ dans le menu Omarchy (`Super + Space`), et vous pourrez diffuser des jeux depuis un PC Windows exécutant [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si les deux machines sont reliées par câble, le flux donne l'impression d'être en local. Réglez la résolution native, 120Hz et le débit maximal, et vous pourrez jouer à des jeux uniquement Windows comme Valorant ou Call of Duty depuis votre bureau Omarchy.

Vous pouvez aussi transformer une machine Omarchy en hôte en exécutant `omarchy install service sunshine`, qui installe Sunshine et ouvre les ports de streaming Moonlight pour votre LAN et Tailscale.

## Battle.net

Installez [Battle.net](https://eu.shop.battle.net/en-us) en sélectionnant _Install > Gaming > Battle.net_ dans le menu Omarchy (`Super + Space`). Cela vous donne des titres comme Diablo, Starcraft et World of Warcraft en installation autonome fonctionnant sous GE-Proton — aucun Steam, Lutris ou Heroic nécessaire.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jeux Windows)

Installez [Lutris](https://lutris.net/) en sélectionnant _Install > Gaming > Lutris_ dans le menu Omarchy (`Super + Space`). Lutris est le moyen de jouer à des jeux Windows provenant de boutiques comme EA et Ubisoft Connect qui n'ont pas leur propre installateur ci-dessus.

L'installation est un peu bancale et donne parfois l'impression que rien ne se passe — soyez simplement patient, elle travaille en arrière-plan.

## Heroic Launcher

Installez le [Heroic Launcher](https://heroicgameslauncher.com/) en sélectionnant _Install > Gaming > Heroic Launcher_ dans le menu Omarchy (`Super + Space`). Heroic est un lanceur open source pour les jeux de GOG et Amazon Prime Gaming, et il peut aussi exécuter votre bibliothèque Epic Games.

Comme Lutris, il peut sembler lent et bancal pendant l'installation des jeux. Laissez-lui du temps.
