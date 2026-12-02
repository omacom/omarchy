# Sécurité

Omarchy prend la sécurité extrêmement au sérieux. C'est un système d'exploitation censé vous permettre de faire du _Vrai Travail_ dans le _Monde Réel_. Où perdre un ordinateur portable ne peut pas conduire à une urgence de sécurité. Voici donc ce que nous faisons :

1. *Le chiffrement complet du disque est toujours activé* : c'est l'étape la plus importante pour assurer la protection physique de vos données. Si votre ordinateur est perdu ou volé, les données sont entièrement chiffrées à l'aide du LUKS (Linux Unified Key Setup) standard.
2. *Le pare-feu est activé par défaut* : tout le trafic entrant est bloqué par défaut, avec quelques exceptions : le port 53317 pour [LocalSend](https://localsend.org/) ; les requêtes DNS adressées au propre résolveur de l'ordinateur à l'adresse du pont Docker (172.17.0.1), acceptées depuis les plages d'adresses privées que Docker attribue à ses conteneurs ; et le DNS multicast (port 5353), qui permet aux imprimantes et aux autres appareils de votre réseau de se trouver mutuellement et y annonce également le nom de votre ordinateur. En plus de celles-ci, le pare-feu conserve les autorisations standard d'UFW pour le ping, l'obtention d'une adresse auprès de votre routeur (DHCP) et la découverte UPnP. Même ssh est désactivé jusqu'à ce que vous l'activiez via _Setup > Security > SSHD_, qui autorise votre clé SSH, désactive les connexions par mot de passe, et seulement ensuite ouvre le port 22 (avec une limitation du débit contre les attaques par force brute). Nous verrouillons même l'accès à Docker à l'aide de la configuration [ufw-docker](https://github.com/chaifeng/ufw-docker) pour empêcher vos conteneurs d'être accidentellement exposés au monde.
3. *Arch dispose toujours des dernières mises à jour* : Arch, la distribution sous-jacente sur laquelle Omarchy est construit, est une distribution à publication continue. Cela signifie que toute vulnérabilité de sécurité découverte et corrigée dans un paquet devient rapidement disponible à l'installation à l'aide de `omarchy-update`. De cette façon, vous exécutez toujours les versions les plus récentes et les plus sûres de tout.
4. *Omarchy maintient ses propres paquets et son propre miroir* : par défaut, Omarchy ne s'appuie que sur les paquets des dépôts core/extra/multilib d'Arch (ceux d'Arch Linux ARM sur les machines ARM) et sur son propre Omarchy Package Repository. Vous pouvez installer des logiciels directement depuis l'AUR, mais l'installation de base ne le fait pas — seules quelques installations optionnelles, comme les navigateurs tiers, récupèrent des paquets depuis l'AUR.
5. *Cloudflare nous protège contre les DDoS* : l'infrastructure de distribution d'Omarchy — les ISO, les paquets Omarchy, le miroir Arch — est protégée derrière le formidable bouclier anti-DDoS de Cloudflare et hébergée sur leur CDN. Cela offre une superbe disponibilité.

## Changer vos mots de passe

Sur une installation chiffrée, vous avez deux mots de passe : celui qui déverrouille le disque au démarrage, et celui avec lequel vous vous connectez et utilisez `sudo`. L'installation les rend identiques. _Update > Password_ dans le menu Omarchy les change tous les deux à la fois, de sorte qu'ils restent identiques : il demande le mot de passe actuel du disque, puis le nouveau, change celui du disque, puis définit votre mot de passe de connexion pour qu'il corresponde. Sans chiffrement du disque, il change uniquement votre mot de passe de connexion. Si un changement est interrompu, exécutez à nouveau _Update > Password_ : il demande le mot de passe qui déverrouille désormais le disque, termine le changement et définit votre mot de passe de connexion sur celui-ci. Pour changer le mot de passe d'un autre disque chiffré, exécutez `omarchy-drive-password` dans un terminal.

## Transmettre une machine que vous avez déjà utilisée

Si vous transmettez votre machine à quelqu'un d'autre, vous n'avez pas à la réinstaller. Exécutez _Remove > Factory Reset_ dans le menu Omarchy, tapez `reset` pour confirmer, saisissez votre mot de passe de chiffrement du disque si on vous le demande, et redémarrez. Cela efface tous les comptes utilisateur et tout ce qui se trouve dans `/home`, supprime tous les paquets et toutes les modifications système que vous avez effectués depuis l'installation, et efface l'identité de la machine — connexions réseau, clés d'hôte, et tout le reste. Ce qui redémarre, c'est l'assistant de configuration du premier démarrage, prêt pour que son nouveau propriétaire saisisse son propre nom et un mot de passe, qui déverrouille également le disque s'il est chiffré.

Cela fonctionne en restaurant l'instantané de référence que prend l'installateur, donc ce n'est disponible que sur les machines installées depuis l'ISO Omarchy. Et sur un disque installé sans chiffrement, comme le permettaient les anciens installateurs, une réinitialisation est une suppression plutôt qu'un effacement sécurisé ; si les données étaient sensibles, faites plutôt une nouvelle installation.

## sudo sans mot de passe

Parfois, vous voulez que `sudo` cesse de vous demander votre mot de passe, le plus souvent lorsqu'un agent IA effectue pour vous une longue série de tâches système. _Setup > Security > Passwordless Sudo_ demande pendant combien de temps autoriser l'accès : **15 minutes**, **1 heure**, **1 jour** ou **définitivement**. Une icône d'avertissement rouge apparaît à côté des autres indicateurs de la barre de menu tant que l'accès est actif. Cliquez dessus ou exécutez à nouveau la commande pour désactiver l'accès. Vous pouvez également indiquer votre propre nombre de minutes (de 1 à 1440) avec `omarchy-sudo-passwordless 30`, ou utiliser `omarchy-sudo-passwordless permanent`.

L'accès à durée limitée expire automatiquement, y compris immédiatement après la reprise d'une suspension qui a franchi l'échéance. Redémarrer l'ordinateur y met fin prématurément. L'accès permanent survit aux redémarrages et reste activé jusqu'à ce que vous le désactiviez.

La mise à jour ou la suppression du paquet de paramètres d'Omarchy met fin à toute autorisation temporaire avant que sa prise en charge de l'expiration ne change. Si la commande signale une erreur d'autorisation ou de nettoyage, résolvez-la avant d'essayer d'activer une autre autorisation ; une erreur ne signifie pas que l'accès sans mot de passe est inactif.

Soyez lucide sur ce point : tant qu'il est activé, tout ce qui s'exécute sous votre utilisateur peut tout faire en tant que root sans qu'on le lui demande. C'est tout l'intérêt, et c'est aussi tout le risque.

## Connexion sans mot de passe

Certaines machines doivent démarrer sans personne sur place pour saisir le mot de passe du disque : une machine distante, un serveur domestique, ou une machine que vous avez confiée à un agent. _Setup > Security > Passwordless Login_ place dans l'image de démarrage une clé qui déverrouille le disque, de sorte que la machine démarre directement sur votre bureau, pour le **prochain démarrage**, les **3 prochains démarrages** ou **toujours**. Au réveil après une mise en veille, elle cesse également de vous demander votre mot de passe. Exécutez-la à nouveau pour la désactiver, ce qui supprime la clé du disque.

Tant qu'elle est activée, le chiffrement ne protège plus la machine contre quelqu'un qui s'en empare : la clé voyage avec elle. Ne l'activez que le temps nécessaire.

## Clés de signature

La clé publique pour toutes les signatures d'ISO et les paquets du dépôt Omarchy est `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vérifier sur openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Le paquet `omarchy/omarchy-keyring` la contient également et sera utilisé pour déployer sans accroc toute éventuelle mise à jour.

Vous pouvez trouver la signature de n'importe quelle version d'ISO en ajoutant `.sig` à son URL, comme `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
