# Mises à jour

Une seule entrée de menu garde tout à jour : _Mise à jour > Omarchy_ dans le menu Omarchy (`Super + Space`), ou `omarchy update` dans le terminal. Elle met à jour Omarchy lui-même et tous les paquets du système, et prend d'abord un [instantané](48-system-snapshots.md), si bien qu'une mauvaise mise à jour n'est jamais à plus d'un redémarrage d'être annulée.

Quand une nouvelle version est disponible, une icône en forme de flèche circulaire apparaît à droite de votre horloge. Cliquez dessus et le processus de mise à jour démarrera.

![L'icône de mise à jour à côté de l'horloge dans la barre supérieure](images/update-available.webp)

### Ce que fait une mise à jour

Omarchy lui-même est installé sous forme de paquets pacman classiques (pacman est le gestionnaire de paquets d'Arch) depuis le [dépôt de paquets Omarchy](https://github.com/omacom-io/omarchy-pkgs). Une mise à jour :

1. Prend un instantané du système tel qu'il est.
2. Installe [la dernière version d'Omarchy](https://github.com/omacom/omarchy/releases) et met à jour tous les paquets système depuis le [miroir Arch Omarchy](https://github.com/omacom-io/omarchy-mirror).
3. Exécute les migrations en attente, ces petits scripts qui alignent votre installation existante sur la nouvelle version.
4. Met à jour les paquets de l'[AUR](https://aur.archlinux.org/), si vous en avez installé.

### Ne mettez pas à jour directement avec pacman ou yay

Si vous connaissez déjà Arch, vous pourriez être tenté de lancer simplement `pacman -Syu` ou `yay -Syu` vous-même. Mais vous manqueriez alors l'instantané, les migrations et les mises à jour de configuration qu'Omarchy exécute en même temps que les nouveaux paquets. C'est pourquoi Omarchy bloque une mise à niveau directe du système et vous renvoie plutôt vers `omarchy update`. (Si vous savez vraiment ce que vous faites, le garde-fou vous dira comment le contourner pour une seule transaction.)

### Annuler une mauvaise mise à jour

Si vous rencontrez un problème après une mise à jour, revenez à l'instantané pris juste avant. Choisissez _Système > Instantanés_ dans le menu Omarchy, ou maintenez `Space` pendant le démarrage de la machine, et choisissez l'instantané d'avant la mise à jour. Sur les installations plus anciennes qui démarrent avec Limine, appuyez sur n'importe quelle touche au démarrage de Limine et choisissez-y l'instantané. Voir [instantanés système](48-system-snapshots.md) pour la procédure complète, y compris quoi faire quand la machine ne démarre plus du tout.

Si ce sont vos fichiers de configuration qui sont cassés plutôt que la mise à jour, voir [réinitialiser aux valeurs par défaut](44-dotfiles.md#resetting-to-the-defaults).

### Mises à jour du firmware

Vos paquets ne sont pas les seuls à devenir obsolètes. De nombreux ordinateurs portables et périphériques fournissent le firmware du BIOS, du SSD et de la station d'accueil via le Linux Vendor Firmware Service, et _Mise à jour > Firmware_ dans le menu Omarchy récupérera et installera tout ce que votre matériel a en attente. Il installe `fwupd` la première fois que vous le lancez. Beaucoup de firmwares ne peuvent être écrits que pendant un redémarrage, ne soyez donc pas surpris si on vous en demande un.

Quand vous devez modifier un réglage dans le BIOS lui-même, maintenez `Alt` dans le menu système (`Super + Escape`) et _Redémarrer_ devient _Redémarrer vers le BIOS_, ce qui redémarre directement dans la configuration du firmware sans avoir à attraper la bonne touche au démarrage. Depuis le terminal, c'est `omarchy system firmware`.

### Quatre canaux

Un canal détermine à quel point vos mises à jour sont récentes. La plupart des gens devraient rester sur stable.

| Canal | Ce que vous obtenez | Pour qui |
| --- | --- | --- |
| stable | Les [versions officielles](https://github.com/omacom/omarchy/releases/), plus le [miroir Arch Omarchy stable](https://github.com/omacom-io/omarchy-mirror), qui a un mois de retard sur les derniers paquets Arch afin que les nouvelles incompatibilités soient détectées avant qu'elles ne vous causent des problèmes | Tout le monde. Les nouvelles installations commencent ici (edge sur Apple Silicon, où vous pouvez choisir stable sous _Mise à jour > Canal_). |
| RC | La version candidate de la prochaine version majeure, pour la validation finale | Toute personne qui veut aider au peaufinage final. Venez traîner sur #omarchy-release-candidates sur Discord. |
| edge | Les derniers builds de développement d'Omarchy, et les derniers paquets Arch dès qu'ils sont disponibles | Les personnes expérimentées avec Linux qui savent comment récupérer un système qui a des problèmes, et qui veulent aider à repérer les problèmes tôt. |
| dev | Omarchy lié directement à un checkout git du code source dans `~/omarchy`, combiné aux paquets edge | Les utilisateurs Linux expérimentés qui travaillent directement sur Omarchy, et prêts à tolérer la casse. |

Changez de canal avec _Mise à jour > Canal_ dans le menu Omarchy, ou `omarchy channel set <stable|rc|edge|dev>` dans le terminal, avec `omarchy channel current` pour voir où vous en êtes.

### Changer de noyau

Le noyau est le cœur de Linux, la partie qui parle à votre matériel. Omarchy démarre avec son propre noyau `linux-omarchy`, mais vous pouvez en garder d'autres installés à côté, comme le noyau Arch standard `linux` ou un build expérimental que vous testez.

Quand il y en a plus d'un, _Mise à jour > Noyau_ dans le menu Omarchy les liste avec une coche à côté de celui qui démarre par défaut. Choisissez-en un autre, entrez votre mot de passe une fois, et il démarrera après le prochain redémarrage. Les autres noyaux restent dans le menu de démarrage, vous pouvez donc toujours en choisir un à la main si le nouveau par défaut vous pose problème.

Dans le terminal :

- `omarchy kernel` affiche le noyau par défaut actuel.
- `omarchy kernel list` affiche ce qui est installé.
- `omarchy kernel set <kernel>` change de noyau.
