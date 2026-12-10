# Instantanés système

Un instantané est une copie enregistrée de votre système dans laquelle vous pouvez redémarrer quand quelque chose casse. Omarchy en prend un automatiquement avant chaque mise à jour, donc une mauvaise mise à jour n'est jamais à plus d'un redémarrage d'être annulée. Vous pouvez en prendre un vous-même à tout moment avec `omarchy snapshot create`.

Un instantané couvre le système, pas vos propres fichiers. Il restaure le système de fichiers racine, là où vivent le système d'exploitation et ses paquets, mais pas `/home`. C'est donc la solution pour une mise à jour système cassée, et non un moyen de récupérer des fichiers personnels perdus. Pour ceux-là, il vous faut votre propre sauvegarde : voir [les instantanés ne sont pas des sauvegardes](#snapshots-are-not-backups).

## Quel chargeur de démarrage avez-vous ?

Le chargeur de démarrage est le petit programme qui lance Omarchy quand la machine s'allume, et c'est aussi là que les instantanés sont listés au démarrage. Omarchy en utilise un parmi deux, et les étapes diffèrent. Exécutez `omarchy boot backend` pour voir lequel vous avez :

| Ce qu'il affiche | Vous avez | Présent sur |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nouvelles installations UEFI |
| `limine` | Limine | Installations plus anciennes, machines BIOS et Mac Intel |

## Avec systemd-boot

1. **Démarrez sur l'instantané.** Choisissez _System > Snapshots_ dans le menu Omarchy (`Super + Space`) et choisissez l'instantané dans lequel vous voulez démarrer. La machine y redémarre une fois. Si le système ne démarre pas assez loin pour cela, maintenez `Space` pendant le démarrage de la machine pour voir le menu de démarrage, où chaque instantané est listé du plus récent au plus ancien avec sa version d'Omarchy et sa date.
2. **Essayez-le.** Un instantané démarre avec une couche temporaire par-dessus, donc vous pouvez l'utiliser normalement, mais tout ce que vous changez disparaît au prochain redémarrage.
3. **Faites-en votre système.** Cliquez sur la notification qui apparaît quand vous vous connectez, choisissez _System > Snapshots > Restore This Snapshot_, ou exécutez `omarchy snapshot restore`. La restauration a lieu pendant le redémarrage de la machine.

Le système tel qu'il était avant la restauration reste dans le menu de démarrage sous le nom _Before restore_, et `omarchy snapshot restore backup` le remet en place.

Depuis le terminal :

| Commande | Ce qu'elle fait |
| --- | --- |
| `omarchy snapshot list` | Liste les instantanés sur lesquels vous pouvez démarrer |
| `omarchy snapshot boot 12` | Redémarre une fois sur l'instantané 12 |
| `omarchy snapshot restore 12` | Fait de l'instantané 12 le système au prochain redémarrage |
| `omarchy snapshot restore --cancel` | Vous permet de changer d'avis avant ce redémarrage |

## Avec Limine

1. **Ouvrez le menu de démarrage.** Il reste masqué par défaut, donc appuyez sur n'importe quelle touche dès que Limine démarre pour l'afficher.
2. **Démarrez sur l'instantané.** Choisissez l'instantané dans lequel vous voulez démarrer en fonction de la date et de la version. La version d'Omarchy au moment de l'instantané s'affiche dans le coin inférieur gauche.

![Le menu de démarrage Limine avec une liste d'instantanés datés sous Omarchy](images/snapshots-bootloader.webp)

3. **Faites-en votre système.** Une fois connecté, une notification apparaît pour vous dire que vous êtes dans un instantané démarrable. Cliquez dessus pour lancer la restauration, ou exécutez `omarchy snapshot restore`.

![Une notification indiquant que vous êtes dans un instantané et que vous devez le restaurer avant de redémarrer](images/snapshots-restore.webp)

Une installation Limine passe à systemd-boot quand vous lancez _Setup > Security > Secure Boot_ (voir [Secure Boot](49-security.md#secure-boot)). Ce passage ne peut pas être annulé et supprime les instantanés pris avant, alors assurez-vous d'abord de n'avoir besoin d'aucun d'entre eux.

## Ce qu'une restauration ne touche pas

Parce que `/home` n'est pas restauré, deux choses peuvent vous surprendre après une restauration :

- **Votre répertoire `~/.config` est conservé tel quel.** Si vous revenez à une version antérieure d'une bibliothèque ou d'une application qui stocke ses fichiers de configuration dans un format plus récent, vous devrez régler cela manuellement.
- **L'enregistrement par Omarchy des migrations déjà exécutées est lui aussi conservé.** Il vit dans votre répertoire personnel, donc les migrations exécutées après la prise de l'instantané restent marquées comme terminées, même si les changements qu'elles ont apportés au système de fichiers racine ont été annulés, et la prochaine `omarchy update` ne les exécutera pas à nouveau. Donc si vous mettez à nouveau à jour après une restauration et que quelque chose qu'une mise à jour précédente avait mis en place manque toujours, c'est la raison probable.

## Les instantanés ne sont pas des sauvegardes

Les instantanés protègent le système, pas votre travail. Ils n'incluent pas votre répertoire personnel, et ils vivent sur le même disque que tout le reste, donc ils ne peuvent pas ramener un fichier que vous avez supprimé, et ils disparaissent si le disque meurt ou si l'ordinateur portable est volé. Omarchy ne sauvegarde pas vos fichiers pour vous. C'est à vous de choisir un moyen et de le mettre en place.

Les choses qui valent la peine d'être conservées sont toutes dans votre répertoire personnel : vos documents, images et projets, vos réglages dans `~/.config`, et vos clés dans `~/.ssh`. Trois moyens simples de garder une seconde copie :

- **Synchronisez vers le cloud.** Installez Dropbox avec _Install > Service > Dropbox_ et gardez vos documents dans son dossier. Voir [applications et services commerciaux](22-commercial-apps-services.md).
- **Copiez vers un disque externe.** Branchez-le et vérifiez où il apparaît dans Files. S'il se monte sur `/run/media/$USER/Backup`, exécutez `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Les exécutions suivantes copient les fichiers modifiés et conservent les fichiers que vous avez supprimés de l'ordinateur portable. Utilisez un disque chiffré si vous copiez des fichiers sensibles comme des clés SSH.
- **Copiez vers une autre machine.** Le même `rsync` fonctionne via SSH : `rsync -a ~/Work/ nas:Work/`. Pour un dossier que vous voulez synchroniser en continu pendant que vous travaillez, voir `rsw` dans [fonctions du shell](28-shell-functions.md).

Le code est le plus en sécurité quand il est poussé vers un dépôt git distant. Pour savoir quels fichiers de réglages sont à vous de conserver, voir [dotfiles](44-dotfiles.md).

Quel que soit votre choix, une sauvegarde qui reste dans le même sac que l'ordinateur portable ne couvre que la moitié de ce qui peut mal tourner.
