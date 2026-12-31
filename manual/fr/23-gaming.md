# Jeux

Omarchy n'est pas seulement fait pour la _pRoDUcTiViTé_, c'est aussi fait pour s'amuser, et quoi de plus amusant que jouer ? Grâce au travail incroyable de Valve sur [la couche de compatibilité Proton](https://en.wikipedia.org/wiki/Proton_(software)), qui permet de faire tourner des jeux Windows sous Linux, il existe désormais des dizaines de milliers de jeux modernes jouables ici. Oh, et saviez-vous que le [Steam Deck](https://store.steampowered.com/steamdeck/) fait en fait tourner Arch !

Tous les programmes d'installation de jeux se trouvent sous _Installer > Jeux_ dans le menu Omarchy (`Super + Space`), et _Supprimer > Jeux_ permet d'annuler l'installation de n'importe lequel d'entre eux. Une fois installé, vous lancez chacun d'eux en tapant son nom là, comme n'importe quelle autre application.

| Programme d'installation | À quoi ça sert | Machines |
| --- | --- | --- |
| [Steam](#steam) | Votre bibliothèque Steam, avec les jeux Windows tournant via Proton | Toutes |
| [Epic Games](#epic-games) | Le Epic Games Launcher, y compris Fortnite | x86 uniquement |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 uniquement |
| [Lutris](#lutris-windows-games) | Jeux Windows de boutiques comme EA et Ubisoft Connect | x86 uniquement |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming et votre bibliothèque Epic | x86 uniquement |
| [RetroArch](#retroarch) | Émulation des systèmes classiques | Toutes |
| [Minecraft](#minecraft) | Minecraft | x86 uniquement |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming dans le cloud de Microsoft | Toutes |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming dans le cloud de NVIDIA | x86 uniquement |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming depuis votre propre PC de jeu | Toutes |
| [Xbox Controllers](#xbox-controllers) | Un correctif pour les manettes sans fil qui refusent de s'associer | Toutes |

Pendant qu'un jeu a le focus, le curseur de la souris s'écarte du chemin : il se cache après quelques secondes d'immobilité, et revient quand vous bougez la souris. Pratique quand vous jouez avec une manette.

## Steam

Installez [Steam](https://store.steampowered.com/) avec _Installer > Jeux > Steam_.

Notez que Steam peut mettre 10-20 secondes à démarrer, et qu'il ne fournira aucun retour visuel indiquant qu'il est en train de charger.

![La boutique Steam tournant sur Omarchy](images/gaming-steam.webp)

## Epic Games

Installez le [Epic Games Launcher](https://launcher.epicgames.com/) avec _Installer > Jeux > Epic Games_.

### Fortnite

Fortnite fonctionne sur Omarchy dans la bêta Linux d'Epic, sur les PC Intel et AMD avec Secure Boot configuré :

1. Configurez [Secure Boot](49-security.md#secure-boot).
2. Installez le Epic Games Launcher, connectez-vous et installez Fortnite.
3. Lancez Fortnite et suivez les éventuelles invites Easy Anti-Cheat.

Les tournois ne sont pas encore disponibles dans la bêta Linux. Consultez [la FAQ de la bêta Linux d'Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installez [Battle.net](https://eu.shop.battle.net/en-us) avec _Installer > Jeux > Battle.net_. Vous obtenez ainsi des titres comme Diablo, Starcraft et World of Warcraft dans une installation autonome tournant sous GE-Proton (une version communautaire de Proton), donc pas besoin de Steam, Lutris ou Heroic.

![StarCraft tournant via Battle.net](images/gaming-starcraft.webp)

## Lutris (jeux Windows)

Installez [Lutris](https://lutris.net/) avec _Installer > Jeux > Lutris_. Lutris est le moyen de jouer à des jeux Windows provenant de boutiques comme EA et Ubisoft Connect qui n'ont pas leur propre programme d'installation ici.

L'installation est un peu bancale et donne parfois l'impression que rien ne se passe. Soyez simplement patient, ça travaille en arrière-plan.

## Heroic Launcher

Installez le [Heroic Launcher](https://heroicgameslauncher.com/) avec _Installer > Jeux > Heroic Launcher_. Heroic est un lanceur open source pour les jeux de GOG et Amazon Prime Gaming, et il peut aussi faire tourner votre bibliothèque Epic Games.

Comme Lutris, il peut sembler lent et bancal pendant l'installation des jeux. Laissez-lui du temps.

## RetroArch

Installez [RetroArch](https://www.retroarch.com/) avec _Installer > Jeux > RetroArch_. Il est livré avec l'ensemble complet des cœurs libretro (les émulateurs eux-mêmes), donc tous les systèmes classiques sont couverts.

RetroArch est entièrement préconfiguré avec le magnifique shader CRT Royale pour ce parfait look rétro. Son menu est un coucher de soleil en pixel art sur une grille néon, dessiné dans les couleurs de votre thème actuel, avec les jaquettes à côté de chaque jeu une fois que vous avez scanné vos ROMs. Changez de thème et le menu suivra la prochaine fois que vous lancerez RetroArch.

Pour commencer :

1. Déposez vos fichiers BIOS dans `~/Games/bios` et vos ROMs dans `~/Games/roms`.
2. Lancez RetroArch en appuyant sur `Super + Space` et en tapant `retro`.
3. Scannez le répertoire `~/Games/roms` et vous êtes prêt à jouer.

Vous pouvez aussi donner à un jeu favori sa propre entrée dans le menu Omarchy avec _Installer > Jeux > RetroArch Game Launcher_, qui vous permet de choisir un cœur et une ROM, et de passer directement dans le jeu depuis `Super + Space`.

![Un jeu d'arcade tournant dans RetroArch avec un filtre CRT](images/gaming-retroarch.webp)

## Minecraft

Installez Minecraft avec _Installer > Jeux > Minecraft_.

Comme Steam, il peut falloir un moment après la connexion ou le démarrage pour que l'écran suivant apparaisse, et vous n'aurez aucun retour pendant l'attente.

![Le lanceur Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installez l'application web Xbox Cloud Gaming avec _Installer > Jeux > Xbox Cloud Gaming_. C'est « juste » une application web pour le service, mais elle démarre vite et fonctionne très bien en 1080p.

Là où le service est disponible, Fortnite se streame gratuitement avec un compte Microsoft, et les formules Game Pass avec le jeu dans le cloud ouvrent le reste du catalogue.

![La bibliothèque Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installez le service de cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) avec _Installer > Jeux > NVIDIA GeForce NOW_. Un autre excellent moyen de jouer à des titres qui ne sont pas disponibles nativement sous Linux.

![La bibliothèque de jeux NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streaming de jeux depuis un PC)

Installez le [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) avec _Installer > Jeux > Moonlight_, et vous pourrez streamer des jeux depuis un PC Windows faisant tourner [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si les deux machines sont reliées par câble, le stream donne l'impression d'être en local. Réglez la résolution native, 120Hz et le débit maximal, et vous pourrez jouer à des jeux exclusivement Windows comme Valorant ou Call of Duty depuis votre bureau Omarchy.

Vous pouvez aussi transformer une machine Omarchy en hôte en lançant `omarchy install service sunshine`, qui installe Sunshine et ouvre les ports de streaming Moonlight pour votre LAN et Tailscale.

## Portables avec deux GPU

Certains portables de jeu, comme l'ASUS ROG Zephyrus G14, ont à la fois un GPU intégré économe en énergie et un GPU dédié pour les jeux. Sur ceux-ci, le menu Omarchy propose un interrupteur sous _Déclencheur > Matériel_ (`Super + Ctrl + H`) :

- _Passer à l'iGPU_ utilise uniquement le GPU intégré, et garde le GPU dédié éteint. C'est celui pour l'autonomie de la batterie.
- _Passer au dGPU_ revient au mode hybride, où le GPU dédié est disponible pour les jeux.

Seul celui dans lequel vous n'êtes pas est affiché. Le choisir vous demande de confirmer, puis redémarre, car le changement ne prend effet qu'à un nouveau démarrage. La première fois, il installe aussi l'outil `supergfxctl` qui effectue la bascule.

Depuis un terminal, `omarchy device gpu hybrid` fait la même chose. Sur une machine avec un seul GPU, l'entrée n'apparaît pas du tout dans le menu.

## Manettes Xbox

Les manettes Xbox fonctionnent tout simplement. Branchez-en une avec un câble USB, ou associez-la en Bluetooth (`Super + Ctrl + B`).

Si une manette sans fil continue de clignoter après l'association, lancez _Installer > Jeux > Xbox Controllers_ s'il est là, puis oubliez la manette et associez-la à nouveau. D'autres appareils Bluetooth peuvent aussi avoir besoin d'être associés à nouveau.

Si vous avez installé un autre noyau ou empêché le noyau d'Omarchy de se mettre à jour, _Installer > Jeux > Xbox Controllers_ ajoute une prise en charge Bluetooth qui ne fonctionne qu'avec [Secure Boot](49-security.md#secure-boot) désactivé. Pour passer au pilote signé, revenez au seul noyau d'Omarchy, laissez-le se mettre à jour, puis lancez `omarchy install gaming xbox-controllers`.
