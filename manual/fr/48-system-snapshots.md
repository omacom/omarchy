# Instantanés du système

Un instantané est une copie enregistrée de votre système dans laquelle vous pouvez redémarrer quand quelque chose casse. Omarchy en prend un automatiquement avant chaque mise à jour, donc une mauvaise mise à jour n'est jamais à plus d'un redémarrage d'être annulée. Vous pouvez en prendre un vous-même à tout moment avec `omarchy snapshot create`.

Un instantané couvre le système, pas vos propres fichiers. Il ramène le système de fichiers racine, qui est là où vivent le système d'exploitation et ses paquets, mais pas `/home`. C'est donc la solution pour une mise à jour système cassée, et non un moyen de récupérer des fichiers personnels perdus. Pour ceux-là, il vous faut une sauvegarde à vous : voir [les instantanés ne sont pas des sauvegardes](#snapshots-are-not-backups).

## Quel chargeur de démarrage avez-vous ?

Le chargeur de démarrage est le petit programme qui lance Omarchy quand la machine s'allume, et c'est aussi là où les instantanés sont listés au démarrage. Omarchy en utilise un parmi deux, et les étapes diffèrent. Exécutez `omarchy boot backend` pour voir lequel vous avez :

| Ce qu'il affiche | Ce que vous avez | Présent sur |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nouvelles installations UEFI |
| `limine` | Limine | Installations plus anciennes, machines BIOS et Mac Intel |

## Avec systemd-boot

1. **Démarrez dans l'instantané.** Choisissez _Système > Instantanés_ dans le menu Omarchy (`Super + Space`) et choisissez l'instantané dans lequel vous voulez démarrer. La machine y redémarre une fois. Si le système ne démarre pas assez loin pour ça, maintenez `Space` pendant que la machine démarre pour voir le menu de démarrage, où chaque instantané est listé du plus récent au plus ancien avec sa version d'Omarchy et sa date.
2. **Essayez-le.** Un instantané démarre avec une couche temporaire par-dessus, donc vous pouvez l'utiliser normalement, mais tout ce que vous changez disparaît au prochain redémarrage.
3. **Faites-en votre système.** Cliquez sur la notification qui apparaît quand vous vous connectez, choisissez _Système > Instantanés > Restaurer cet instantané_, ou exécutez `omarchy snapshot restore`. La restauration a lieu pendant que la machine redémarre.

Le système tel qu'il était avant la restauration reste dans le menu de démarrage sous le nom _Avant la restauration_, et `omarchy snapshot restore backup` le remet en place.

Depuis le terminal :

| Commande | Ce qu'elle fait |
| --- | --- |
| `omarchy snapshot list` | Liste les instantanés dans lesquels vous pouvez démarrer |
| `omarchy snapshot boot 12` | Redémarre une fois dans l'instantané 12 |
| `omarchy snapshot restore 12` | Fait de l'instantané 12 le système au prochain redémarrage |
| `omarchy snapshot restore --cancel` | Annule votre décision avant ce redémarrage |

## Avec Limine

1. **Ouvrez le menu de démarrage.** Il reste masqué par défaut, donc appuyez sur n'importe quelle touche dès que Limine démarre pour l'afficher.
2. **Démarrez dans l'instantané.** Choisissez l'instantané dans lequel vous voulez démarrer d'après la date et la version. La version d'Omarchy au moment de l'instantané est affichée dans le coin inférieur gauche.

   ![Le menu de démarrage Limine avec une liste d'instantanés datés sous Omarchy](images/snapshots-bootloader.webp)

3. **Faites-en votre système.** Une fois connecté, une notification apparaît pour vous dire que vous êtes dans un instantané démarrable. Cliquez dessus pour lancer la restauration, ou exécutez `omarchy snapshot restore`.

   ![Une notification indiquant que vous êtes dans un instantané et que vous devriez le restaurer avant de redémarrer](images/snapshots-restore.webp)

Une installation Limine passe à systemd-boot quand vous exécutez _Configuration > Sécurité > Secure Boot_ (voir [Secure Boot](49-security.md#secure-boot)). Ce passage ne peut pas être annulé et supprime les instantanés pris avant, donc assurez-vous d'abord de n'avoir besoin d'aucun d'eux.

## Ce qu'une restauration ne touche pas

Parce que `/home` n'est pas restauré, deux choses peuvent vous surprendre après une restauration :

- **Votre répertoire `~/.config` est conservé tel quel.** Si vous revenez à une version antérieure d'une bibliothèque ou d'une application qui stocke ses fichiers de configuration dans un format plus récent, vous devrez régler ça manuellement.
- **L'enregistrement par Omarchy des migrations déjà exécutées est conservé aussi.** Il vit dans votre répertoire personnel, donc les migrations qui ont tourné après la prise de l'instantané restent marquées comme faites, même si les changements qu'elles ont apportés au système de fichiers racine ont été annulés, et la prochaine `omarchy update` ne les relancera pas. Donc si vous mettez à jour à nouveau après une restauration et que quelque chose qu'une mise à jour antérieure avait mis en place manque toujours, c'est la raison probable.

## Les instantanés ne sont pas des sauvegardes

Les instantanés protègent le système, pas votre travail. Ils n'incluent pas votre répertoire personnel, et ils vivent sur le même disque que tout le reste, donc ils ne peuvent pas ramener un fichier que vous avez supprimé, et ils disparaissent si le disque meurt ou si l'ordinateur portable est volé. Omarchy ne sauvegarde pas vos fichiers à votre place. Vous devez choisir un moyen et le mettre en place.

Les choses qui valent la peine d'être conservées sont toutes dans votre répertoire personnel : vos documents, images et projets, vos réglages dans `~/.config`, et vos clés dans `~/.ssh`. Trois moyens simples de garder une seconde copie :

- **Synchronisez vers le cloud.** Installez Dropbox avec _Installer > Service > Dropbox_ et gardez vos documents dans son dossier. Voir [applications et services commerciaux](22-commercial-apps-services.md).
- **Copiez vers un disque externe.** Branchez-le et vérifiez où il apparaît dans Files. S'il se monte sur `/run/media/$USER/Backup`, exécutez `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Les exécutions suivantes copient les fichiers modifiés et conservent les fichiers que vous avez supprimés de l'ordinateur portable. Utilisez un disque chiffré si vous copiez des fichiers sensibles tels que des clés SSH.
- **Copiez vers une autre machine.** Le même `rsync` fonctionne via SSH : `rsync -a ~/Work/ nas:Work/`. Pour un dossier que vous voulez mettre en miroir en continu au fur et à mesure que vous travaillez, voir `rsw` dans [fonctions du shell](28-shell-functions.md).

Le code est le plus en sécurité quand il est poussé vers un dépôt git distant. Pour savoir quels fichiers de réglages sont à vous de conserver, voir [dotfiles](44-dotfiles.md).

Quel que soit votre choix, une sauvegarde qui reste dans le même sac que l'ordinateur portable ne couvre que la moitié de ce qui peut mal tourner.
