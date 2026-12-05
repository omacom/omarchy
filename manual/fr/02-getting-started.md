# Premiers pas

Omarchy s'installe à l'aide d'une image ISO. Vous pouvez choisir entre une installation sur le disque entier, qui occupe l'intégralité du disque, ou une installation dans l'espace libre, qui place Omarchy dans l'espace non alloué d'un disque — c'est ainsi que vous effectuez un dual boot aux côtés de Windows ou d'un autre OS (voir [installation en dual-boot](50-dual-boot-install.md) — notez que vous devrez d'abord désactiver BitLocker dans Windows). Dans les deux cas, l'installation est toujours entièrement chiffrée, et l'option disque entier effacera le disque sélectionné, alors assurez-vous de faire une sauvegarde avant d'utiliser un disque existant !

Sur un Mac Apple Silicon, l'installation se fait plutôt depuis macOS, sans ISO ni clé USB. Voir [Omarchy pour Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Téléchargez d'abord l'ISO d'Omarchy](https://omarchy.org/), mettez-la sur une clé USB (utilisez [Rufus](https://rufus.ie/) sous Windows, [balenaEtcher](https://etcher.balena.io/) sur Mac, ou [caligula](https://github.com/ifd3f/caligula) sous Linux), et démarrez depuis la clé.

Il existe trois ISO, alors choisissez celle qui correspond à votre machine :

- **x86** pour les PC équipés d'un processeur Intel ou AMD.
- **ARM** pour le NVIDIA DGX Spark, les portables RTX Spark d'ASUS et Dell, et le Raspberry Pi 4.
- **Snapdragon** pour les portables équipés d'un processeur Qualcomm Snapdragon.

En Chine continentale, téléchargez plutôt les ISO de l'édition Chine depuis [omarchy.cn](https://omarchy.cn/).

Omarchy prend en charge Secure Boot, et vous le [configurez](48-security.md#secure-boot) une fois Omarchy installé. La clé USB elle-même ne peut pas encore démarrer avec cette option activée, alors désactivez **Secure Boot** dans vos paramètres UEFI avant de démarrer depuis la clé, mais laissez **TPM 2.0** activé.

Pas encore prêt à installer ? Appuyez sur `Space` sur l'écran d'accueil de l'installateur pour essayer le bureau Omarchy complet sans toucher à vos disques. Le matériel et les pilotes de votre machine sont configurés pour la session, vous pouvez donc tester le Wi-Fi, le son, les thèmes et les applications pour de vrai.

Répondez ensuite aux questions de configuration, et confirmez-les comme ceci :

 ![install-config](images/install-config.webp)

Sélectionnez ensuite un disque pour votre installation, détendez-vous et regardez le spectacle de l'installation. Elle peut être terminée en moins d'une minute sur les machines modernes les plus rapides, mais elle ne devrait pas prendre plus de 5 minutes même sur un ordinateur plus ancien.

 ![install-done](images/install-done.webp)

Vous êtes maintenant prêt pour Omarchy !

### Utilisez un clavier filaire ou 2.4ghz !

Le chiffrement du disque entier ne vous permettra pas de saisir le mot de passe depuis un clavier Bluetooth au démarrage. Tout comme vous ne pouvez pas utiliser un clavier Bluetooth pour entrer dans le BIOS sur un PC. Il vous faudra un clavier qui utilise soit un dongle 2.4ghz, soit un câble (ce qui est de toute façon bien plus agréable pour la latence !). Personnellement, j'adore le [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) !

### Installer pour un autre propriétaire

Si vous configurez une machine pour quelqu'un d'autre — un membre de la famille, un nouvel employé, un acheteur — vous ne devriez pas répondre aux questions personnelles à sa place. Appuyez sur `Ctrl + C` sur le tout premier écran de l'installateur (la sélection du clavier), et Omarchy vous proposera plutôt de préparer la machine pour un autre propriétaire. Le système s'installe tout de suite, mais toute la configuration personnelle — disposition du clavier, nom d'utilisateur, mot de passe — est reportée jusqu'au premier démarrage de la machine. Le disque reste chiffré, et le mot de passe que le nouveau propriétaire choisira lors de ce premier démarrage deviendra aussi le mot de passe de chiffrement. (Une machine que vous avez déjà utilisée peut aussi être transmise sans réinstallation — voir [réinitialiser l'ordinateur](48-security.md).)

### Installations sans surveillance

L'ISO peut aussi s'installer entièrement seule — sans clavier, sans assistant — lorsqu'on lui fournit sa configuration sur un second disque. C'est la façon de traiter Omarchy comme une image de base pour les VM et les parcs de machines. Voir [installations sans surveillance](51-unattended-installs.md).

### Chiffrement

Omarchy est toujours installé avec chiffrement. C'est le choix sûr et responsable pour tout ordinateur susceptible d'être perdu ou volé. Vous ne voulez pas que quiconque ayant accès à votre matériel puisse récupérer vos données !

Pour une machine qui doit démarrer sans personne sur place pour saisir le mot de passe du disque, comme une machine distante ou une machine que vous avez confiée à un agent, activez plutôt la [connexion sans mot de passe](48-security.md#passwordless-login).

### Langue

Omarchy parle 50 langues — le même ensemble que omarchy.org — et l'anglais est la langue par défaut. Pour en changer, ouvrez le menu Omarchy et allez dans _Configuration > Région > Langue_, ou exécutez `omarchy language <code>` dans un terminal (`omarchy language list` affiche les codes). Le menu, le bureau et les notifications propres à Omarchy changent de langue immédiatement, et toutes les applications que vous ouvrez ensuite suivent également. Les applications déjà ouvertes changent de langue une fois que vous les redémarrez.

Pour conserver la langue mais écrire les dates, les heures, les nombres, les montants, les unités et les formats de papier comme le fait une autre région (l'anglais avec des dates européennes et une horloge 24 heures, par exemple), choisissez une région sous _Configuration > Région > Formats_, où chaque choix affiche un exemple, ou exécutez `omarchy region formats <code>` (`omarchy region formats list` affiche les codes). _Identique à la langue_ revient aux formats propres à la langue. Comme un changement de langue, cela s'applique aux applications que vous ouvrez ensuite.

Omarchy existe en deux éditions. L'édition Chine comprend les miroirs Chine d'Omarchy, ainsi que des applications qui fonctionnent en Chine continentale à la place de celles qui y sont bloquées, avec leurs raccourcis clavier ; l'édition mondiale correspond à tout le reste. L'installateur choisit l'édition Chine à partir d'un fuseau horaire de Chine continentale. Pour en changer, choisissez _Chine_ ou _Mondiale_ sous _Configuration > Région > Édition_, ou exécutez `omarchy region set cn` ou `omarchy region set global`. Cela ajoute immédiatement les applications et les raccourcis clavier de l'édition et met le système à jour depuis ses miroirs ; les outils de développement tels que npm, pip et Go suivent après votre prochain redémarrage.

### De l'aide si vous êtes bloqué

Si vous êtes bloqué, vous pouvez généralement trouver quelqu'un prêt à vous aider dans le canal _#omarchy-help_ sur [le Discord de la communauté](https://omarchy.org/discord).
