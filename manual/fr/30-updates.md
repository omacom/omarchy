# Mises à jour

Omarchy et vos paquets sont maintenus à jour via _Update > Omarchy_ dans le menu Omarchy (`Super + Space`).

Omarchy lui-même est installé sous forme de paquets pacman ordinaires depuis le [dépôt de paquets Omarchy](https://github.com/omacom-io/omarchy-pkgs), donc une mise à jour installe [la dernière version d'Omarchy](https://github.com/omacom/omarchy/releases), exécute toutes les migrations en attente pour synchroniser votre système avec la dernière version, et met à jour tous les paquets système depuis le [miroir Arch stable d'Omarchy](https://github.com/omacom-io/omarchy-mirror) et [AUR](https://aur.archlinux.org/) (si vous avez installé des paquets AUR).

Lorsque de nouvelles versions sont publiées, une icône en forme de flèche circulaire apparaîtra à droite de votre horloge. Cliquez dessus et le processus de mise à jour démarrera.

![update-available](images/update-available.webp)

### Quatre canaux

Omarchy est mis à jour selon quatre canaux : stable, RC, edge et dev. Les nouvelles installations démarrent sur le canal stable (edge sur Apple Silicon, où vous pouvez choisir stable sous _Update > Channel_), qui suit les [versions officielles](https://github.com/omacom/omarchy/releases/), ainsi que le [miroir Arch stable d'Omarchy](https://github.com/omacom-io/omarchy-mirror) qui a un mois de retard sur les dernières versions, afin que nous puissions détecter toute nouvelle incompatibilité nécessitant des modifications de configuration avant qu'elle ne cause des problèmes aux utilisateurs.

Mais si vous souhaitez aider à repérer ces problèmes potentiels, vous pouvez utiliser le canal edge. Cela permettra à vos paquets Omarchy de suivre les dernières versions de développement, et vous permettra de passer aux derniers paquets Arch dès qu'ils sont disponibles. Vous ne devriez le faire que si vous avez de l'expérience avec Linux et savez comment récupérer un système qui rencontre des problèmes.

Avant chaque nouvelle version majeure, nous effectuerons la validation finale à l'aide du canal RC. Si vous souhaitez aider aux derniers peaufinages, venez traîner dans #omarchy-release-candidates sur Discord.

Enfin, il y a le canal dev, qui relie Omarchy directement à un checkout git du code source dans `~/omarchy`, combiné aux paquets edge. Vous ne devriez utiliser ce canal que si vous êtes un utilisateur Linux expérimenté, que vous travaillez directement sur Omarchy et que vous êtes prêt à tolérer des casses.

Vous pouvez basculer entre les canaux à l'aide de _Update > Channel_ dans le menu Omarchy (ou `omarchy channel set <stable|rc|edge|dev>` dans le terminal, avec `omarchy channel current` pour voir où vous en êtes).

### Changer de noyau

Omarchy démarre avec son propre noyau `linux-omarchy`, mais vous pouvez en conserver d'autres installés à côté, comme le noyau Arch standard `linux` ou une version expérimentale que vous testez. Lorsqu'il y en a plus d'un, _Update > Kernel_ dans le menu Omarchy les liste avec une coche à côté de celui qui démarre par défaut. Choisissez-en un autre, saisissez votre mot de passe une fois, et il démarrera après le prochain redémarrage. Les autres noyaux restent dans le menu de démarrage, vous pouvez donc toujours en choisir un manuellement si le nouveau noyau par défaut vous pose des problèmes. Dans le terminal, c'est `omarchy kernel` pour voir le noyau par défaut actuel, `omarchy kernel list` pour voir ce qui est installé, et `omarchy kernel set <kernel>` pour en changer.

### Mises à jour du firmware

Vos paquets ne sont pas les seuls à devenir obsolètes. De nombreux ordinateurs portables et périphériques fournissent le firmware du BIOS, du SSD et de la station d'accueil via le Linux Vendor Firmware Service, et _Update > Firmware_ dans le menu Omarchy récupérera et installera tout ce qui attend pour votre matériel. Il installe `fwupd` la première fois que vous l'exécutez. De nombreux firmwares ne peuvent être écrits que pendant un redémarrage, alors ne soyez pas surpris si on vous en demande un.

Lorsque vous devez modifier un réglage dans le BIOS lui-même, maintenez `Alt` dans le menu système (`Super + Escape`) et _Reboot_ se transforme en _Reboot to BIOS_, ce qui redémarre directement dans la configuration du firmware sans avoir à appuyer sur la bonne touche au démarrage. Depuis le terminal, c'est `omarchy system firmware`.

### Avertissement concernant les mises à jour directes avec pacman/yay

Si vous connaissez déjà Arch, vous pourriez être tenté d'exécuter simplement `pacman -Syu` ou `yay -Syu` vous-même, mais si vous le faites, vous manquerez l'instantané, les migrations et les mises à jour de configuration qu'Omarchy exécute en même temps que les nouveaux paquets. C'est pourquoi Omarchy arrêtera en fait une mise à niveau directe du système et vous orientera plutôt vers `omarchy update`. (Si vous savez vraiment ce que vous faites, la protection vous indiquera comment la contourner pour une seule transaction.)

### Revenir en arrière après une mauvaise mise à jour

Si vous rencontrez un jour un problème après avoir effectué une mise à jour, vous pouvez restaurer votre système à l'instantané pris avant la mise à jour. Sur les nouvelles installations, choisissez _System > Snapshots_ dans le menu Omarchy, ou maintenez `Space` pendant le démarrage de la machine, et choisissez l'instantané d'avant la mise à jour. Sur les installations plus anciennes qui démarrent avec Limine, appuyez sur n'importe quelle touche au démarrage de Limine et choisissez-y l'instantané. Consultez [instantanés système](47-system-snapshots.md) pour refaire d'un instantané votre système.

![bootloader](images/bootloader.webp)

Si, d'une manière ou d'une autre, vos fichiers de configuration ont été corrompus, vous pouvez également effectuer une réinstallation d'Omarchy à l'aide de `omarchy reinstall` dans le terminal. Cela réinstallera tous les paquets Omarchy par défaut, vous placera sur stable (edge sur Apple Silicon), rétrogradera tous les paquets trop récents, et réinitialisera tous les fichiers de configuration. Notez que toutes vos modifications de configuration utilisateur apportées aux valeurs par défaut d'Omarchy seront écrasées ce faisant !
