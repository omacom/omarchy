# Jeux vidéo

Omarchy n'est pas seulement fait pour la _pRoDUcTiViTÉ_, il est aussi fait pour s'amuser, et quoi de plus amusant que de jouer ? Omarchy est livré avec toute une panoplie d'options de jeu — Steam et RetroArch pour jouer en natif et en rétro, Epic Games Launcher, Battle.net, Lutris et Heroic pour les boutiques hors Steam, Moonlight pour le streaming PC, Xbox Cloud Gaming + NVIDIA GeForce NOW pour le cloud, plus l'indémodable Minecraft.

Grâce au travail incroyable de Valve sur [la couche de compatibilité Proton](https://en.wikipedia.org/wiki/Proton_(software)), il existe désormais des dizaines de milliers de jeux modernes jouables sur Linux. Oh, et saviez-vous que le [Steam Deck](https://store.steampowered.com/steamdeck/) tourne en fait sous Arch !

Tous les installateurs de jeux se trouvent sous _Installation > Jeux_ dans le menu Omarchy (`Super + Space`). Si vous voulez un jour en annuler un, utilisez _Suppression > Jeux_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris et Heroic ne sont proposés que sur les machines x86.

Quand un jeu a le focus, le curseur de la souris s'écarte : il se cache après quelques secondes d'immobilité, et revient quand vous bougez la souris. Pratique quand vous jouez à la manette.

## Steam

Installez [Steam](https://store.steampowered.com/) en sélectionnant _Installation > Jeux > Steam_ dans le menu Omarchy (`Super + Space`).

Après l'avoir installé, vous pourrez lancer Steam avec `Super + Space`.

Notez que Steam peut mettre 10-20 secondes à démarrer, et qu'il ne fournira aucun retour visuel indiquant qu'il est en train de charger.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installez [Epic Games Launcher](https://launcher.epicgames.com/) en sélectionnant _Installation > Jeux > Epic Games_ dans le menu Omarchy (`Super + Space`).

### Fortnite

Fortnite fonctionne sur Omarchy dans la bêta Linux d'Epic, sur les PC Intel et AMD avec Secure Boot configuré :

1. Configurez [Secure Boot](48-security.md#secure-boot).
2. Installez Epic Games Launcher, connectez-vous et installez Fortnite.
3. Lancez Fortnite et suivez les éventuelles invites Easy Anti-Cheat.

Les tournois ne sont pas encore disponibles dans la bêta Linux. Voir [la FAQ d'Epic sur la bêta Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installez [RetroArch](https://www.retroarch.com/) en sélectionnant _Installation > Jeux > RetroArch_ dans le menu Omarchy (`Super + Space`). Il est livré avec l'ensemble complet des cœurs libretro, donc tous les systèmes classiques sont couverts.

RetroArch est entièrement préconfiguré avec le magnifique shader CRT Royale pour ce rendu rétro parfait. Son menu est un coucher de soleil en pixel art sur une grille néon, dessiné aux couleurs de votre thème actuel, avec les jaquettes à côté de chaque jeu une fois que vous avez scanné vos ROMs. Changez de thème et le menu suit la prochaine fois que vous lancez RetroArch.

Pour commencer :

1. Déposez vos fichiers BIOS dans `~/Games/bios` et vos ROMs dans `~/Games/roms`.
2. Lancez RetroArch avec `Super + Space` et en tapant `retro`.
3. Scannez le répertoire `~/Games/roms` et vous êtes prêt à jouer.

Vous pouvez aussi donner à un jeu favori sa propre entrée dans le lanceur d'applications avec _Installation > Jeux > Lanceur de jeu RetroArch_, qui vous permet de choisir un cœur et une ROM, et d'entrer directement dans le jeu depuis `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installez l'application web Xbox Cloud Gaming en sélectionnant _Installation > Jeux > Xbox Cloud Gaming_ dans le menu Omarchy (`Super + Space`). C'est « juste » une application web pour le service, mais elle démarre vite et fonctionne très bien en 1080p.

Là où le service est disponible, Fortnite se streame gratuitement avec un compte Microsoft, et les formules Game Pass avec jeu dans le cloud ouvrent le reste du catalogue.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installez le service de jeu dans le cloud [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) en sélectionnant _Installation > Jeux > NVIDIA GeForce NOW_ dans le menu Omarchy (`Super + Space`). Une autre excellente façon de jouer à des titres qui ne sont pas disponibles nativement sur Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installez Minecraft en sélectionnant _Installation > Jeux > Minecraft_ dans le menu Omarchy (`Super + Space`).

Comme Steam, notez qu'il peut falloir un moment après la connexion ou le démarrage avant que l'écran suivant n'apparaisse, et vous n'aurez aucun retour pendant l'attente.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Manettes Xbox

Les manettes Xbox fonctionnent tout simplement. Branchez-en une avec un câble USB, ou associez-la en Bluetooth (`Super + Ctrl + B`).

Si une manette sans fil continue de clignoter après l'association, exécutez _Installation > Jeux > Manettes Xbox_ depuis le menu Omarchy (`Super + Space`) s'il est présent, puis oubliez la manette et associez-la à nouveau. D'autres appareils Bluetooth peuvent aussi devoir être associés à nouveau.

Si vous avez installé un autre noyau ou empêché le noyau d'Omarchy de se mettre à jour, _Installation > Jeux > Manettes Xbox_ ajoute la prise en charge Bluetooth pour une utilisation avec Secure Boot désactivé. Pour passer au pilote signé, revenez simplement au noyau d'Omarchy, laissez-le se mettre à jour, puis exécutez `omarchy install gaming xbox-controllers`.

## Outils de jeu

Installez MangoHud, Gamescope et GameMode en une seule fois en sélectionnant _Installation > Jeux > Outils de jeu_ dans le menu Omarchy (`Super + Space`). Utilisez-les depuis les options de lancement d'un jeu dans Steam ou un autre lanceur : `MANGOHUD=1 %command%` affiche une superposition avec les FPS et les temps d'image, `gamemoderun %command%` donne la priorité CPU au jeu, et `gamescope -f -- %command%` l'exécute dans son propre micro-compositeur. Déconnectez-vous et reconnectez-vous après l'installation pour que GameMode puisse appliquer ses boosts de priorité.

## Moonlight (streaming de jeux depuis un PC)

Installez le [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) en sélectionnant _Installation > Jeux > Moonlight_ dans le menu Omarchy (`Super + Space`), et vous pourrez streamer des jeux depuis un PC Windows exécutant [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si les deux machines sont câblées, le stream donne l'impression d'être en local. Réglez la résolution native, 120Hz et le débit maximal, et vous pourrez jouer à des jeux exclusivement Windows comme Valorant ou Call of Duty depuis votre bureau Omarchy.

Vous pouvez aussi transformer une machine Omarchy en hôte en exécutant `omarchy install service sunshine`, qui installe Sunshine et ouvre les ports de streaming Moonlight pour votre LAN et Tailscale.

## Battle.net

Installez [Battle.net](https://eu.shop.battle.net/en-us) en sélectionnant _Installation > Jeux > Battle.net_ dans le menu Omarchy (`Super + Space`). Cela vous donne des titres comme Diablo, Starcraft et World of Warcraft en installation autonome fonctionnant sous GE-Proton — aucun Steam, Lutris ou Heroic nécessaire.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jeux Windows)

Installez [Lutris](https://lutris.net/) en sélectionnant _Installation > Jeux > Lutris_ dans le menu Omarchy (`Super + Space`). Lutris est le moyen de jouer aux jeux Windows de boutiques comme EA et Ubisoft Connect qui n'ont pas leur propre installateur ci-dessus.

L'installation est un peu bancale et donne parfois l'impression que rien ne se passe — soyez simplement patient, ça fonctionne en arrière-plan.

## Heroic Launcher

Installez [Heroic Launcher](https://heroicgameslauncher.com/) en sélectionnant _Installation > Jeux > Heroic Launcher_ dans le menu Omarchy (`Super + Space`). Heroic est un lanceur open source pour les jeux de GOG et Amazon Prime Gaming, et il peut aussi exécuter votre bibliothèque Epic Games.

Comme Lutris, il peut sembler lent et bancal pendant l'installation des jeux. Laissez-lui du temps.
