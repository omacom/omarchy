# Installation en double démarrage

Vous pouvez installer Omarchy sur une seule partition aux côtés de Windows ou d'autres installations.

Cette méthode d'installation chiffre tout de même la partition avec LUKS, donc elle n'est en pratique pas différente d'une installation sur un disque entier et nécessite simplement de l'espace libre disponible sur le disque.

## Libérer de l'espace sous Windows

Pour installer Omarchy aux côtés de Windows, tapez `disk management` dans le menu Démarrer et sélectionnez l'option **Créer et formater des partitions de disque dur**.

 ![dual-boot-1](images/dual-boot-1.webp)

Si Windows utilise BitLocker, [désactivez-le](#bitlocker) d'abord. Ensuite, faites un clic droit sur la partition et choisissez **Réduire le volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Saisissez la quantité dont vous souhaitez réduire le volume. Notez que ce sera la taille de votre future installation d'Omarchy, partition de démarrage incluse.

 ![dual-boot-3](images/dual-boot-3.webp)

Lorsque vous avez terminé, vous devriez voir quelque chose comme ceci, où la section de 50GB est l'endroit où nous installerons Omarchy dans cet exemple.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installer Omarchy

Le processus d'installation d'Omarchy est en pratique le même que d'habitude. Après avoir sélectionné votre disque, vous aurez l'option **Installation dans l'espace libre**. Sélectionnez cette option pour éviter d'effacer l'ensemble du disque.

 ![dual-boot-5](images/dual-boot-5.webp)

Vérifiez que tout semble correct et attendez que l'installation se termine comme d'habitude.
 ![dual-boot-6](images/dual-boot-6.webp)

## Choisir votre système d'exploitation au démarrage

Exécutez `omarchy-boot-backend` pour voir quel menu de démarrage vous avez :

- **`systemd-boot`:** Windows apparaît tout seul dans le menu. Si le menu n'apparaît pas, maintenez `Space` enfoncée pendant le démarrage de l'ordinateur. Si Windows n'est pas répertorié, choisissez plutôt Windows Boot Manager dans le menu de démarrage propre à votre ordinateur.
- **`limine`:** Exécutez `limine-scan` pour ajouter Windows au menu. Appuyez sur n'importe quelle touche dès que Limine démarre pour ouvrir le menu.

## BitLocker

L'installateur s'arrête si le disque utilise encore BitLocker. Sous Windows, désactivez BitLocker pour chaque lecteur de ce disque dans **Panneau de configuration > Chiffrement de lecteur BitLocker**, ou désactivez **Paramètres > Confidentialité et sécurité > Chiffrement de l'appareil**. Attendez la fin du déchiffrement avant de réduire le volume. Suspendre BitLocker ne suffit pas.

 ![dual-boot-7](images/dual-boot-7.webp)

Si vous réactivez BitLocker plus tard, démarrez Windows depuis le menu de démarrage propre à votre ordinateur plutôt que depuis celui d'Omarchy. Démarré depuis le menu d'Omarchy, Windows demande sa clé de récupération BitLocker. Et [suspendez BitLocker](48-security.md#windows-and-bitlocker) avant de configurer Secure Boot.

## Réinstaller Windows

Si cet ordinateur a été livré avec Windows, sa clé de produit est stockée dans le firmware. Exécutez `omarchy windows key` pour l'afficher, afin de pouvoir réactiver Windows si vous le réinstallez un jour sur cette machine.
