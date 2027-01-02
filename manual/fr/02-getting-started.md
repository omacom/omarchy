# Installation d'Omarchy

Sur un Mac Apple Silicon, vous l'installez depuis macOS à la place, sans ISO ni clé USB. Voir [Omarchy pour Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Sur les autres machines prises en charge, Omarchy s'installe depuis une clé USB en seulement quelques secondes sur les machines modernes les plus rapides, et en pas plus de 30 secondes même sur un ordinateur plus ancien. L'installation est toujours entièrement chiffrée, et une installation sur tout le disque efface le disque sélectionné, alors assurez-vous de faire une sauvegarde avant d'utiliser un disque existant !

1. [Téléchargez l'ISO Omarchy](https://omarchy.org/) pour votre machine (voir [quelle ISO](#which-iso) ci-dessous).
2. Mettez-la sur une clé USB. Utilisez [Rufus](https://rufus.ie/) sous Windows, [balenaEtcher](https://etcher.balena.io/) sur Mac, ou [caligula](https://github.com/ifd3f/caligula) sous Linux.
3. Désactivez **Secure Boot** dans vos paramètres UEFI (l'écran du firmware que les PC plus anciens appellent le BIOS), mais laissez **TPM 2.0** activé. Omarchy prend en charge Secure Boot, mais la clé USB elle-même ne peut pas encore démarrer avec cette option activée, alors vous le [configurez](49-security.md#secure-boot) une fois Omarchy installé.
4. Démarrez depuis la clé.
5. Répondez aux questions de configuration, et confirmez-les comme ceci :

   ![Le tableau récapitulatif de vos réponses dans l'installateur, avec Oui et « Non, le modifier » en dessous](images/install-config.webp)

6. Sélectionnez un disque pour votre installation, puis détendez-vous et regardez le spectacle de l'installation.

   ![L'installateur indiquant qu'Omarchy a été installé en 2.51 secondes, avec un bouton Reboot Now](images/install-done.webp)

Maintenant, vous êtes prêt pour Omarchy !

Pas encore prêt à l'installer ? Appuyez sur `Space` sur l'écran d'accueil de l'installateur pour essayer le bureau Omarchy complet sans toucher à vos disques. Le matériel et les pilotes de votre machine sont configurés pour la session, vous pouvez donc tester le Wi-Fi, le son, les thèmes et les applications en conditions réelles.

### Quelle ISO

Il existe trois ISO, alors choisissez celle qui correspond à votre machine :

- **x86** pour les PC équipés d'un processeur Intel ou AMD.
- **ARM** pour le NVIDIA DGX Spark, les ordinateurs portables RTX Spark d'ASUS et Dell, et le Raspberry Pi 4.
- **Snapdragon** pour les ordinateurs portables équipés d'un processeur Qualcomm Snapdragon.

En Chine continentale, téléchargez plutôt les ISO de l'édition Chine depuis [omarchy.cn](https://omarchy.cn/).

### Installation sur tout le disque ou dual boot

L'installateur propose deux types d'installation :

- Une **installation sur tout le disque** prend le contrôle de l'intégralité du disque et l'efface.
- Une **installation dans l'espace libre** place Omarchy dans l'espace non alloué d'un disque. C'est ainsi que vous démarrez en dual boot aux côtés de Windows ou d'un autre OS. Vous devrez d'abord désactiver BitLocker dans Windows. Voir [installation en dual boot](04-dual-boot-install.md).

### Utilisez un clavier filaire ou 2.4ghz !

Le chiffrement du disque complet ne vous permettra pas de saisir le mot de passe depuis un clavier Bluetooth au démarrage, tout comme vous ne pouvez pas utiliser un clavier Bluetooth pour entrer dans le BIOS d'un PC. Il vous faudra un clavier qui utilise soit un dongle 2.4ghz, soit un câble (ce qui est de toute façon bien plus agréable pour la latence !). Personnellement, j'adore le [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) !

### Installation pour un autre propriétaire

Si vous préparez une machine pour quelqu'un d'autre (un membre de la famille, un nouvel employé, un acheteur), vous ne devriez pas répondre aux questions personnelles à sa place. Appuyez sur `Ctrl + C` sur le tout premier écran de l'installateur (la sélection du clavier), et Omarchy vous proposera plutôt de préparer la machine pour un autre propriétaire.

Le système s'installe immédiatement, mais toute la configuration personnelle (disposition du clavier, nom d'utilisateur, mot de passe) est reportée jusqu'au premier démarrage de la machine. Le disque reste chiffré, et le mot de passe que le nouveau propriétaire choisit lors de ce premier démarrage devient aussi le mot de passe de chiffrement.

Une machine que vous utilisez déjà peut aussi être transmise sans réinstallation. Voir [réinitialisation de l'ordinateur](49-security.md).

### Installations sans intervention

L'ISO peut aussi s'installer entièrement tout seul, sans clavier et sans assistant, lorsqu'on lui fournit sa configuration sur un second disque. C'est la façon de traiter Omarchy comme une image de base pour les VMs et les parcs de machines. Voir [installations sans intervention](06-unattended-installs.md).

### Chiffrement

Il n'y a aucune option pour installer sans chiffrement. C'est le choix sûr et responsable pour tout ordinateur susceptible d'être perdu ou volé. Vous ne voulez pas que n'importe qui ayant accès à votre matériel puisse récupérer vos données !

Pour une machine qui doit démarrer sans personne sur place pour saisir le mot de passe du disque, comme une machine distante ou une machine que vous avez confiée à un agent, activez plutôt la [Connexion sans mot de passe](49-security.md#passwordless-login).

### De l'aide si vous êtes bloqué

Si vous êtes bloqué, vous trouverez généralement quelqu'un prêt à vous aider dans le canal _#omarchy-help_ sur [le Discord de la communauté](https://omarchy.org/discord).
