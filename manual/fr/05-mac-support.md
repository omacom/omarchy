# Prise en charge des Mac

Omarchy fonctionne sur les deux types de Mac, mais les deux installations n’ont pas grand-chose en commun :

- **[Mac Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 et le MacBook Neo) s’installent depuis macOS, et Omarchy cohabite avec macOS.
- **[Mac Intel](#intel-macs)** s’installent depuis une clé USB comme un PC, et Omarchy remplace macOS.

Vous avez reçu un avis concernant Omarchy Mac ? Rendez-vous sur [Vous venez d’Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy pour Apple Silicon

Omarchy pour Apple Silicon est une solution officielle Omacom. Il s’installe à côté de macOS, et vous choisissez entre les deux au démarrage de votre Mac.

Il fonctionne sur ces Mac :

| Mac | Puces |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Les Mac M4 et plus récents ne sont pas encore pris en charge. La prise en charge de la M4 est en test sur le canal edge et arrive ensuite. L’installateur vérifie votre Mac avant de modifier quoi que ce soit.

Sur n’importe quel Mac Apple Silicon, y compris les M4 et plus récents, vous pouvez exécuter Omarchy dans une machine virtuelle avec [Try Omarchy](https://github.com/omacom/try-omarchy).

### Ce qu’il vous faut

- macOS 15 Sequoia ou version ultérieure, et un compte administrateur
- De l’espace disque libre pour Omarchy. L’installateur suggère une taille et vous permet de la modifier.
- Une sauvegarde de votre Mac, une alimentation et une connexion internet. L’installation télécharge plusieurs gigaoctets.

### Installation

Vous installez depuis macOS. macOS reste sur le disque et aucune clé USB n’est nécessaire.

1. Récupérez l’installateur Omarchy. Installez-le soit avec [Homebrew](https://brew.sh) :

   ```sh
   brew install omacom/mac/omarchy
   ```

   Soit téléchargez-le depuis [omarchy.org](https://omarchy.org/#install) et ouvrez-le.

2. Lancez l’installateur. Il vérifie votre Mac, vous présente le plan et libère de la place pour Omarchy en réduisant la partition macOS.
3. Quand la première étape est terminée, terminez la configuration dans Récupération macOS, comme l’installateur vous y guide : éteignez, maintenez le bouton d’alimentation enfoncé jusqu’à ce que « Loading startup options » apparaisse, choisissez Omarchy et suivez les étapes.
4. Au premier démarrage, choisissez le mot de passe qui chiffre le disque d’Omarchy. Il n’y a pas de clé de récupération : si vous oubliez le mot de passe, vos fichiers Omarchy ne pourront pas être récupérés.

### Basculer entre Omarchy et macOS

Éteignez, puis maintenez le bouton d’alimentation enfoncé jusqu’à ce que les options de démarrage apparaissent et choisissez-en une.

### Bon à savoir

- Sur les MacBook M1 et M2, sortez de veille en ouvrant le capot ou en appuyant sur le bouton d’alimentation.
- Les nouvelles installations démarrent sur le [canal](47-updates.md#four-channels) edge. Il existe un canal stable comme sur toutes les autres machines Omarchy : basculez depuis _Update > Channel_ dans le menu Omarchy.
- L’hibernation et Secure Boot ne sont pas disponibles sur les Mac Apple Silicon.
- Questions ou problèmes : demandez sur le [Discord](https://discord.gg/tXFUdasqhY).

Le [README de l’installateur](https://github.com/omacom/omarchy-mac-installer#readme) couvre les canaux de publication, la mise à jour de l’installateur et la suppression d’Omarchy.

## Mac Intel

Dans un test simple, un MacBook Pro de 2019 a gagné 36 % de performances rien qu’en installant Omarchy.

![La même suite de tests se terminant en 396 secondes sur macOS et 253 secondes sur Omarchy](images/macbook-omarchy.webp)

Sur un Mac Intel, Omarchy doit être le **seul** système d’exploitation installé. Pendant l’installation, le disque est effacé et macOS ne sera plus démarrable. Vous pourrez toujours restaurer macOS plus tard via Récupération Internet si vous le souhaitez.

### Installation sur un Mac Intel

Lisez d’abord [Installation d’Omarchy](02-getting-started.md) et préparez votre clé USB avec l’ISO x86. Ensuite, il y a deux parties propres au Mac : autoriser le Mac à démarrer depuis l’USB, et démarrer depuis la clé.

#### 1. Désactiver Secure Boot

Secure Boot d’Apple doit être désactivé pour démarrer à la fois la clé USB et Omarchy lui-même :

1. Éteignez votre Mac.
2. Allumez-le et appuyez _immédiatement_ sur `Cmd + R` en maintenant les touches enfoncées jusqu’à ce que vous voyiez l’écran de chargement apparaître.
3. Sélectionnez votre utilisateur et entrez votre mot de passe si on vous le demande.
4. Une fois dans l’écran de récupération, choisissez _Utilities > Startup Security Utility_ dans la barre de menus.
5. Entrez votre mot de passe quand on vous demande de vous authentifier.
6. Choisissez **No Security** parmi les options Secure Boot.
7. Choisissez **Allow booting from external or removable media** parmi les options External Boot.

#### 2. Lancer l’installation

1. Insérez la clé USB.
2. Redémarrez votre Mac et appuyez _immédiatement_ sur `Option` en maintenant la touche enfoncée jusqu’à ce que vous voyiez un écran de périphériques de démarrage.
3. Sélectionnez le périphérique EFI Boot orange.
4. Continuez avec l’[installation comme d’habitude](02-getting-started.md).

L’installateur détecte le matériel Mac et applique automatiquement les correctifs nécessaires :

- Pilotes et firmware Wi-Fi Broadcom.
- Le pilote de la caméra FaceTime HD sur les machines équipées d’un Broadcom 1570. Son firmware est téléchargé depuis Apple une fois le Mac en ligne, car l’installateur fonctionne hors ligne.
- Le pilote clavier SPI sur les modèles de MacBook qui en ont besoin, et un correctif de suspension NVMe pour ces mêmes modèles.

### Quels Mac Intel fonctionnent, et à quel point

Ce qui fonctionne dépend surtout de la puce de sécurité Apple du Mac.

| Mac | Modèle | Puce | À quoi s’attendre |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | None | Configuration automatique |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | La Touch Bar et le son ne fonctionnent pas |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | La Touch Bar et le son ne fonctionnent pas |
| MacBook Pro 15-inch (2016) | A1707 | T1 | La Touch Bar et le son ne fonctionnent pas |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | Voir [ci-dessous](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Configuration automatique |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Configuration automatique |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Configuration automatique |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Configuration automatique |
| Mac mini (2018) | A1998 | T2 | Configuration automatique |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Configuration automatique |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Configuration automatique |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Configuration automatique |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Configuration automatique |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Configuration automatique |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Configuration automatique |

La puce T1 n’a été utilisée que dans les modèles de MacBook Pro de première génération avec Touch Bar, à partir de fin 2016. La puce T2 a suivi en 2017 et a duré jusqu’au passage à Apple Silicon en 2020.

Sur les modèles T2, l’installateur configure automatiquement le noyau `linux-t2` patché, la configuration audio T2, le firmware Wi-Fi/Bluetooth Broadcom d’Apple et le contrôle des ventilateurs via `t2fanrd`. La Touch Bar fonctionne grâce à la prise en charge intégrée de type Boot Camp du noyau.

La communauté travaille en permanence sur les lacunes restantes, donc si l’une d’elles vous pose problème, rejoignez #omarchy-on-other sur le [Discord](https://discord.gg/tXFUdasqhY) et voyez s’il existe un correctif à jour.

#### iMac Retina 5K (2017)

L’iMac 27 pouces de 2017 n’a pas de puce T2, donc l’installateur le configure comme les autres Mac Intel. Il présente ces problèmes connus :

- L’écran ne fonctionne pas dans sa résolution native de 5120×2880 : le panneau est composé de deux dalles, et le pilote d’origine n’en allume qu’une seule.
- Le son ne fonctionne pas.
- Le réglage de la luminosité n’a aucun effet.
- La mise en veille bloque la machine, et seul un cycle d’alimentation permet d’en sortir.

Un outil de patch communautaire pour ce modèle corrige l’écran, le son et la luminosité : [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### La caméra FaceTime HD

Deux choses à savoir sur la caméra intégrée des Mac Intel :

**Elle ne fonctionne qu’une fois le Mac passé en ligne.** Le firmware de la caméra est téléchargé depuis Apple. Le téléchargement commence au démarrage et est réessayé toutes les 15 minutes tant que le problème vient du réseau ; si le fichier d’Apple a changé, il s’arrête et attend une mise à jour d’Omarchy. Si la caméra n’apparaît pas :

| Commande | Ce qu’elle fait |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Indique pourquoi le téléchargement a échoué |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Réessaie le téléchargement |

Si le téléchargement est terminé mais que la caméra n’est toujours pas là, redémarrez pour charger le pilote.

**Fermez les applications qui utilisent la caméra avant de mettre en hibernation.** Le pilote de la caméra bloque la machine s’il est chargé quand le Mac passe en hibernation, donc Omarchy le décharge d’abord, et il ne peut pas être déchargé pendant qu’une application a la caméra ouverte. Dans ce cas, l’hibernation est annulée avec une notification qui nomme l’application : fermez-la et relancez l’hibernation. Cela inclut l’hibernation automatique en cas de batterie critique, et la suspension suivie d’hibernation, qui est refusée avant même la suspension. La suspension ordinaire est refusée par le pilote lui-même pendant que la caméra est ouverte, sans notification.

## Vous venez d’Omarchy Mac

Omarchy Mac, l’ancien Omarchy pour les Mac Apple Silicon, fait désormais partie d’Omarchy pour Apple Silicon, et tous les Mac qui l’exécutaient sont pris en charge. Votre installation actuelle continue de fonctionner, et ses paquets système se mettent toujours à jour, mais elle ne reçoit plus de mises à jour Omarchy.

Il n’y a ni date limite ni mise à niveau sur place : vous sauvegardez, vous supprimez l’ancienne installation, vous installez à neuf et vous restaurez. Les étapes 2 à 5 se déroulent dans macOS, donc ouvrez cette page sur votre téléphone avant de redémarrer.

1. **Sauvegardez depuis Omarchy, hors du Mac.** La suppression de l’ancienne installation l’efface, et macOS ne peut pas lire le disque Omarchy. Copiez votre dossier personnel sur un disque externe ou un autre ordinateur, y compris les clés SSH et GPG, les profils de navigateur et le travail non poussé. Enregistrez votre liste de paquets avec `pacman -Qqe > ~/packages.txt`. Sauvegardez aussi macOS, car la suppression et l’installation redimensionnent toutes les deux son disque.
2. **Démarrez votre Mac sous macOS.** Éteignez, maintenez le bouton d’alimentation enfoncé jusqu’à ce que les options de démarrage apparaissent, et choisissez macOS.
3. **Installez l’installateur Omarchy** comme indiqué dans [Installation](#installing).
4. **Supprimez l’ancienne installation.** Ouvrez l’installateur Omarchy et choisissez _Installation > Remove Omarchy_. Il montre ce qu’il va supprimer et restitue l’espace à macOS. S’il ne reconnaît pas votre installation, il s’arrête sans modifier le disque. Demandez de l’aide sur [Discord](https://discord.gg/tXFUdasqhY) plutôt que de supprimer des partitions à la main, ce qui peut effacer macOS.
5. **Installez Omarchy pour Apple Silicon** avec l’installateur.
6. **Restaurez vos fichiers.** Récupérez vos réglages petit à petit plutôt que de copier tout `~/.config` par-dessus les nouveaux réglages par défaut, car les anciens réglages peuvent les écraser.
