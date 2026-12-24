# Installer Omarchy

Sur un Mac Apple Silicon, vous installez depuis macOS à la place, sans ISO ni clé USB. Voir [Omarchy pour Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Sur les autres machines prises en charge, Omarchy s'installe depuis une clé USB en moins d'une minute sur les machines modernes les plus rapides et en pas plus de 5 minutes même sur un ordinateur plus ancien. L'installation est toujours entièrement chiffrée, et une installation sur disque entier efface le disque sélectionné, alors assurez-vous de faire une sauvegarde avant d'en utiliser un existant !

1. [Téléchargez l'ISO Omarchy](https://omarchy.org/) pour votre machine (voir [quelle ISO](#which-iso) ci-dessous).
2. Mettez-la sur une clé USB. Utilisez [Rufus](https://rufus.ie/) sous Windows, [balenaEtcher](https://etcher.balena.io/) sur Mac, ou [caligula](https://github.com/ifd3f/caligula) sous Linux.
3. Désactivez **Secure Boot** dans vos réglages UEFI (l'écran du firmware que les PC plus anciens appellent le BIOS), mais laissez **TPM 2.0** activé. Omarchy prend en charge Secure Boot, mais la clé USB elle-même ne peut pas encore démarrer avec lui activé, alors vous le [configurez](49-security.md#secure-boot) une fois Omarchy installé.
4. Démarrez depuis la clé.
5. Répondez aux questions de configuration, et confirmez-les comme ceci :

![Le tableau récapitulatif de vos réponses dans l'installateur, avec Oui et « Non, le modifier » en dessous](images/install-config.webp)

6. Sélectionnez un disque pour votre installation, et détendez-vous en regardant le spectacle de l'installation.

![L'installateur indiquant qu'Omarchy a été installé en 2.51 secondes, avec un bouton Redémarrer maintenant](images/install-done.webp)

Maintenant, vous êtes prêt à Omarchy !

Pas prêt à installer ? Appuyez sur `Space` sur l'écran d'accueil de l'installateur pour essayer le bureau Omarchy complet sans toucher à vos disques. Le matériel et les pilotes de votre machine sont configurés pour la session, alors vous pouvez tester pour de vrai le Wi-Fi, le son, les thèmes et les apps.

### Quelle ISO

Il existe trois ISO, alors choisissez celle pour votre machine :

- **x86** pour les PC avec un processeur Intel ou AMD.
- **ARM** pour le NVIDIA DGX Spark, les portables RTX Spark d'ASUS et Dell, et le Raspberry Pi 4.
- **Snapdragon** pour les portables avec un processeur Qualcomm Snapdragon.

En Chine continentale, téléchargez plutôt les ISO de l'édition Chine depuis [omarchy.cn](https://omarchy.cn/).

### Disque entier ou dual boot

L'installateur propose deux types d'installation :

- Une **installation sur disque entier** prend tout le disque et l'efface.
- Une **installation dans l'espace libre** place Omarchy dans l'espace non alloué d'un disque. C'est comme ça que vous démarrez en dual boot à côté de Windows ou d'un autre OS. Vous devrez d'abord désactiver BitLocker dans Windows. Voir [installation en dual boot](04-dual-boot-install.md).

### Utilisez un clavier filaire ou 2.4ghz !

Le chiffrement du disque entier ne vous permettra pas de saisir le mot de passe depuis un clavier Bluetooth au démarrage, tout comme vous ne pouvez pas utiliser un clavier Bluetooth pour entrer dans le BIOS sur un PC. Vous aurez besoin d'un clavier qui utilise soit un dongle 2.4ghz, soit un câble (ce qui est bien plus agréable pour la latence, de toute façon !). Personnellement, j'adore le [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) !

### Installer pour un autre propriétaire

Si vous configurez une machine pour quelqu'un d'autre (un membre de la famille, un nouvel employé, un acheteur), vous ne devriez pas répondre aux questions personnelles à sa place. Appuyez sur `Ctrl + C` sur le tout premier écran de l'installateur (la sélection du clavier), et Omarchy proposera plutôt de préparer la machine pour un autre propriétaire.

Le système s'installe tout de suite, mais toute la configuration personnelle (disposition du clavier, nom d'utilisateur, mot de passe) est reportée jusqu'au premier démarrage de la machine. Le disque reste chiffré, et le mot de passe que le nouveau propriétaire choisit lors de ce premier démarrage devient aussi le mot de passe de chiffrement.

Une machine que vous avez déjà utilisée peut aussi être transmise sans réinstallation. Voir [réinitialiser l'ordinateur](49-security.md).

### Installations sans surveillance

L'ISO peut aussi s'installer entièrement seule, sans clavier et sans assistant, quand on lui fournit sa configuration sur un second disque. C'est la façon de traiter Omarchy comme une image de base pour les VM et les machines d'un parc. Voir [installations sans surveillance](06-unattended-installs.md).

### Chiffrement

Il n'y a pas d'option pour installer sans chiffrement. C'est le choix sûr et responsable pour tout ordinateur qui peut éventuellement être perdu ou volé. Vous ne voulez pas que quiconque ayant accès à votre matériel puisse récupérer vos données !

Pour une machine qui doit démarrer sans personne sur place pour taper le mot de passe du disque, comme une machine distante ou une machine que vous avez confiée à un agent, activez plutôt la [connexion sans mot de passe](49-security.md#passwordless-login).

### Langue

Omarchy parle 50 langues, le même ensemble qu'omarchy.org, et l'anglais est la langue par défaut. Pour en changer, ouvrez le menu Omarchy et allez dans _Configuration > Région > Langue_, ou exécutez `omarchy language <code>` dans un terminal (`omarchy language list` affiche les codes). Le menu, le bureau et les notifications propres à Omarchy changent de langue immédiatement, et chaque app que vous ouvrez ensuite suit aussi. Les apps déjà ouvertes changent une fois que vous les redémarrez.

![Le menu Omarchy passant entre l'anglais, le catalan, le grec, le polonais et le cinghalais](images/language-menu.webp)

Pour garder la langue mais écrire les dates, les heures, les nombres, l'argent, les unités et les formats de papier comme le fait une autre région (l'anglais avec des dates européennes et une horloge de 24 heures, par exemple), choisissez une région dans _Configuration > Région > Formats_, où chaque choix affiche un exemple, ou exécutez `omarchy region formats <code>` (`omarchy region formats list` affiche les codes). _Identique à la langue_ revient aux formats propres à la langue. Comme un changement de langue, cela s'applique aux apps que vous ouvrez ensuite.

Omarchy existe en deux éditions. L'édition Chine dispose des miroirs chinois d'Omarchy (les serveurs depuis lesquels les mises à jour sont téléchargées), et d'apps qui fonctionnent en Chine continentale à la place de celles qui sont bloquées, avec leurs raccourcis clavier. L'édition globale, c'est tout le reste. L'installateur choisit l'édition Chine à partir d'un fuseau horaire de Chine continentale.

Pour en changer, choisissez _Chine_ ou _Global_ dans _Configuration > Région > Édition_, ou exécutez `omarchy region set cn` ou `omarchy region set global`. Cela ajoute immédiatement les apps et les raccourcis clavier de l'édition et met à jour le système depuis ses miroirs ; les outils de développement comme npm, pip et Go suivent après votre prochain redémarrage.

### De l'aide si vous êtes bloqué

Si vous êtes bloqué, vous pouvez généralement trouver quelqu'un prêt à aider dans le canal _#omarchy-help_ sur [le Discord de la communauté](https://omarchy.org/discord).
