# Double démarrage avec Windows

Vous pouvez installer Omarchy à côté de Windows (ou d'un autre OS) sur le même disque, et choisir entre eux au démarrage de l'ordinateur. Omarchy a seulement besoin d'espace non alloué, que vous créez en réduisant Windows. Le côté Omarchy est chiffré exactement comme une installation sur l'ensemble du disque, avec LUKS, le chiffrement de disque standard de Linux.

L'ensemble se fait en quatre étapes :

1. Désactivez [BitLocker](#bitlocker) dans Windows, s'il est activé.
2. [Libérez de l'espace](#making-space-on-windows) en réduisant la partition Windows.
3. [Installez Omarchy](#installing-omarchy) dans l'espace libre.
4. [Choisissez votre OS](#choosing-your-os-at-boot) au démarrage.

Sauvegardez tout ce que vous ne pouvez pas vous permettre de perdre avant de commencer. Redimensionner des partitions est une opération courante, mais cela reste une intervention chirurgicale sur votre disque.

## BitLocker

BitLocker est le chiffrement de disque de Windows, et le programme d'installation d'Omarchy s'arrête si le disque l'utilise encore. Désactivez-le donc d'abord :

1. Dans Windows, désactivez BitLocker pour chaque lecteur de ce disque dans **Panneau de configuration > Chiffrement de lecteur BitLocker**, ou désactivez **Paramètres > Confidentialité et sécurité > Chiffrement de l'appareil**.
2. Attendez qu'il ait fini le déchiffrement avant de réduire le volume.

Suspendre BitLocker ne suffit pas ici. (La suspension est ce que vous faites avant de [configurer Secure Boot](49-security.md#windows-and-bitlocker), ce qui est une autre opération.)

![Paramètres Windows avec le chiffrement de l'appareil désactivé](images/dual-boot-7.webp)

## Libérer de l'espace sous Windows

1. Tapez `disk management` dans le menu Démarrer et sélectionnez l'option **Créer et formater des partitions de disque dur**.

   ![Recherche de « disk management » dans le menu Démarrer de Windows](images/dual-boot-1.webp)

2. Cliquez avec le bouton droit sur la partition Windows et choisissez **Réduire le volume**.

   ![Clic droit sur la partition C: dans la Gestion des disques et choix de Réduire le volume](images/dual-boot-2.webp)

3. Saisissez la quantité dont vous souhaitez réduire le volume. Ce sera la taille de votre future installation d'Omarchy, y compris sa partition de démarrage.

   ![La boîte de dialogue Réduire avec 51200 MB saisis comme quantité à réduire](images/dual-boot-3.webp)

Lorsque vous avez terminé, vous devriez voir quelque chose comme ceci, où la section de 50GB est l'endroit où Omarchy sera installé dans cet exemple.

![Gestion des disques affichant 50 GB d'espace non alloué après la partition C:](images/dual-boot-4.webp)

## Installer Omarchy

Démarrez sur la clé USB Omarchy et suivez le programme d'installation comme dans [Installer Omarchy](02-getting-started.md). La seule différence survient après la sélection de votre disque : l'option **Free space install** vous est proposée. Sélectionnez-la pour empêcher le programme d'installation d'effacer l'ensemble du disque.

![Le programme d'installation avec « Free space install (alongside existing data) » sélectionné](images/dual-boot-5.webp)

Vérifiez que tout semble correct et attendez la fin de l'installation comme d'habitude.

![Le programme d'installation demandant de confirmer l'installation d'Omarchy dans les 50 GB d'espace libre](images/dual-boot-6.webp)

## Choisir votre OS au démarrage

La façon de choisir entre Omarchy et Windows dépend de votre bootloader, le petit programme qui démarre le système d'exploitation. Exécutez `omarchy boot backend` pour voir lequel vous avez :

| Ce qu'il affiche | Comment accéder à Windows |
| --- | --- |
| `systemd-boot` | Windows apparaît de lui-même dans le menu de démarrage. Si le menu n'apparaît pas, maintenez `Space` pendant le démarrage de l'ordinateur. Si Windows n'est pas répertorié, choisissez plutôt Windows Boot Manager dans le menu de démarrage propre à votre ordinateur. |
| `limine` | Exécutez `limine-scan` pour ajouter Windows au menu. Appuyez sur n'importe quelle touche dès que Limine démarre pour ouvrir le menu. |

## Réactiver BitLocker

Si vous réactivez BitLocker plus tard, démarrez Windows depuis le menu de démarrage propre à votre ordinateur plutôt que depuis celui d'Omarchy. Démarré depuis le menu d'Omarchy, Windows demande sa clé de récupération BitLocker.

Et si vous configurez Secure Boot par la suite, [suspendez BitLocker](49-security.md#windows-and-bitlocker) avant de le faire.

## Réinstaller Windows

Si cet ordinateur a été livré avec Windows, sa clé de produit est stockée dans le firmware. Exécutez `omarchy windows key` pour l'afficher, afin de pouvoir réactiver Windows si vous le réinstallez un jour sur cette machine.
