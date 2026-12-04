# Installation en double démarrage

Vous pouvez installer Omarchy sur une seule partition aux côtés de Windows ou d'autres installations.

Cette méthode d'installation inclut toujours le chiffrement LUKS pour la partition par défaut, elle n'est donc en pratique pas différente d'une installation sur un disque complet et nécessite simplement de l'espace libre disponible sur le disque.

## Faire de la place sous Windows

Pour installer aux côtés de Windows, tapez `disk management` dans le menu Démarrer et sélectionnez l'option **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Si Windows utilise BitLocker, [désactivez-le](#bitlocker) d'abord. Puis cliquez avec le bouton droit sur la partition et choisissez **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Saisissez la quantité dont vous souhaitez réduire le volume. Notez que ce sera la taille de votre future installation Omarchy, partition de démarrage incluse.

 ![dual-boot-3](images/dual-boot-3.webp)

Quand vous aurez terminé, vous devriez voir quelque chose comme ceci, où la section de 50GB est l'endroit où nous installerons Omarchy dans cet exemple.

 ![dual-boot-4](images/dual-boot-4.webp)

## Installation d'Omarchy

Le processus d'installation d'Omarchy est en pratique le même que d'habitude. Après avoir sélectionné votre disque, l'option **Free space install** vous sera proposée. Sélectionnez cette option pour éviter d'effacer le disque entier.

 ![dual-boot-5](images/dual-boot-5.webp)

Vérifiez que tout semble correct et attendez que l'installation se termine comme d'habitude.
 ![dual-boot-6](images/dual-boot-6.webp)

## Choisir votre OS au démarrage

Exécutez `omarchy-boot-backend` pour voir quel menu de démarrage vous avez :

- **`systemd-boot` :** Windows apparaît tout seul dans le menu. Si le menu n'apparaît pas, maintenez `Space` pendant le démarrage de l'ordinateur. Si Windows n'est pas répertorié, sélectionnez plutôt Windows Boot Manager depuis le menu de démarrage propre à votre ordinateur.
- **`limine` :** Exécutez `limine-scan` pour ajouter Windows au menu. Appuyez sur n'importe quelle touche dès que Limine démarre pour ouvrir le menu.

## BitLocker

L'installateur s'arrête si le disque utilise encore BitLocker. Sous Windows, désactivez BitLocker pour chaque lecteur de ce disque dans **Control Panel > BitLocker Drive Encryption**, ou désactivez **Settings > Privacy & security > Device encryption**. Attendez la fin complète du déchiffrement avant de réduire le volume. Suspendre BitLocker ne suffit pas.

 ![dual-boot-7](images/dual-boot-7.webp)

Si vous réactivez BitLocker plus tard, [suspendez-le](48-security.md#windows-and-bitlocker) avant de configurer Secure Boot.

## Réinstallation de Windows

Si cet ordinateur a été livré avec Windows, sa clé de produit est stockée dans le firmware. Exécutez `omarchy windows key` pour l'afficher, afin de pouvoir réactiver Windows si vous le réinstallez un jour sur cette machine.
