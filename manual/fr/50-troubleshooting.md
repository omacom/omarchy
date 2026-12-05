# Dépannage

Ce chapitre est là quand quelque chose est cassé. Trouvez votre symptôme ci-dessous. Pour les questions « comment faire pour... », voir [la FAQ](51-faq.md).

Si votre problème ne figure pas ici, exécutez `omarchy debug` dans un terminal. Choisissez _Envoyer le journal_ et partagez le lien dans #omarchy-help sur [Discord](https://omarchy.org/discord). Si vous êtes hors ligne, choisissez _Enregistrer dans le dossier actuel_ et partagez le journal quand vous serez de nouveau en ligne.

## Installation et démarrage

### La clé USB ne démarre pas

Désactivez **Secure Boot** dans vos paramètres UEFI (l'écran de configuration du firmware, aussi appelé le BIOS) avant de démarrer sur la clé, mais laissez **TPM 2.0** activé. L'installateur ne peut pas démarrer avec Secure Boot activé. Vous [configurez Secure Boot](49-security.md#secure-boot) à nouveau une fois Omarchy installé. Voir [Installation d'Omarchy](02-getting-started.md).

### Je ne peux pas saisir le mot de passe du disque au démarrage

Vous utilisez probablement un clavier Bluetooth. Le mot de passe du disque ne peut pas être saisi depuis un tel clavier au démarrage, tout comme vous ne pouvez pas utiliser un clavier Bluetooth pour entrer dans le BIOS sur un PC. Utilisez un clavier avec un câble ou un dongle 2.4GHz. Voir [Installation d'Omarchy](02-getting-started.md).

### Windows a disparu du menu de démarrage

Exécutez `omarchy boot backend` pour voir quel chargeur de démarrage vous avez. Avec `systemd-boot`, maintenez `Space` pendant le démarrage de l'ordinateur pour afficher le menu, et si Windows n'y figure pas, choisissez plutôt Windows Boot Manager depuis le menu de démarrage propre à votre ordinateur. Avec `limine`, exécutez `limine-scan` pour ajouter Windows. Voir [le double démarrage](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows demande une clé de récupération BitLocker

Cela arrive quand Windows avec BitLocker est démarré depuis le menu de démarrage d'Omarchy. Démarrez-le plutôt depuis le menu de démarrage propre à votre ordinateur. Voir [le double démarrage](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configuration de Secure Boot échoue ou signale une erreur

Voir le [tableau de dépannage de Secure Boot](49-security.md#troubleshooting).

## Mises à jour

### Une mise à jour a cassé mon système

Revenez à l'instantané pris juste avant la mise à jour : voir [les instantanés système](48-system-snapshots.md). Si cela ne résout pas le problème, exécutez `omarchy debug`, choisissez _Envoyer le journal_, et partagez le lien dans #omarchy-help sur [Discord](https://omarchy.org/discord). En dernier recours, `omarchy reinstall` remet tous les paquets et configurations par défaut, et écrase vos propres modifications de configuration. Voir [revenir aux valeurs par défaut](44-dotfiles.md#resetting-to-the-defaults).

## Connexion

### Mon mot de passe est refusé à la connexion ou avec sudo

Vous l'avez probablement mal saisi dix fois et vous avez été bloqué. Le blocage se lève tout seul au bout de deux minutes.

Si vous avez un autre compte administrateur, appuyez sur `Ctrl + Alt + F2` pour vous y connecter dans une console texte et exécutez `sudo faillock --reset --user <your-username>`. Sinon, attendez que le blocage se lève avant de réessayer.

### Mon mot de passe est accepté, mais je reviens à l'écran de connexion

Un fichier d'environnement de session cassé peut empêcher le bureau de démarrer même quand votre mot de passe est correct. C'est particulièrement utile à vérifier après avoir modifié `~/.config/uwsm/env.d/`.

Appuyez sur `Ctrl + Alt + F2`, connectez-vous avec votre nom d'utilisateur et votre mot de passe habituels, et inspectez le journal utilisateur du démarrage actuel :

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cherchez une erreur nommant l'un de vos fichiers d'environnement, comme `bad substitution`, juste avant un message indiquant que la marque de sortie de l'environnement n'a pas été trouvée. Déplacez ce fichier hors de `env.d` avant d'essayer de vous reconnecter. Par exemple, si l'erreur nomme `99-custom` :

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, le gestionnaire de session qui démarre le bureau, ignore un fichier comportant une erreur de syntaxe, mais une erreur fatale qui ne se manifeste que pendant l'exécution du fichier, comme `bad substitution`, peut quand même empêcher le bureau de démarrer. Un retour à un instantané système ne répare pas ces fichiers, car `/home` n'est pas restauré.

Une fois que vous pouvez vous connecter, corrigez la copie sauvegardée avant de la remettre en place. `sh -n` détecte les erreurs de syntaxe sans exécuter le fichier, mais ne peut pas détecter toutes les erreurs qui se produisent lorsqu'il est sourcé. Gardez un terminal fonctionnel ouvert pendant que vous testez vos modifications.

### Le bureau ne démarre pas, ou la machine n'a pas assez de mémoire pour lui

Tiny, c'est Omarchy avec tout sauf le gestionnaire de fenêtres en moins. Vous obtenez Hyprland avec vos raccourcis et de vraies fenêtres, une petite barre d'état avec les espaces de travail, l'horloge et la batterie, et un petit lanceur sur `Super + Space` qui ouvre les applications et redémarre ou éteint la machine. La barre supérieure, les panneaux, les notifications et les animations restent désactivés.

Vous en auriez besoin dans deux cas : comme moyen de revenir quand le bureau complet ne se lance pas, ou pour faire tourner une machine avec très peu de mémoire (un portable de 2 Go, un Raspberry Pi) ou une machine qui doit donner toute sa mémoire à une seule tâche, comme un modèle local.

Pour y entrer le temps d'un démarrage, quand le bureau est cassé :

1. Affichez le menu de démarrage au moment où l'ordinateur démarre. Sur systemd-boot, maintenez `Space`. Sur Limine, appuyez sur n'importe quelle touche dès qu'il apparaît. (`omarchy boot backend` vous avait dit lequel vous avez, à l'époque où tout fonctionnait ; si vous ne le savez pas, essayez les deux.)
2. Sur systemd-boot, choisissez _Tiny Omarchy_. Sur Limine, appuyez sur `e` sur l'entrée Omarchy et ajoutez `omarchy.tiny` à la fin de la ligne de commande du noyau.
3. Connectez-vous, ouvrez un terminal, et réparez ce qui est cassé. Le démarrage suivant sera de nouveau le bureau complet.

Pour rester dans Tiny jusqu'à ce que vous en décidiez autrement :

1. Ouvrez le menu Système (`Super + Escape`), maintenez `Ctrl`, et _Redémarrer_ se transforme en _Redémarrer dans Tiny_. Ou exécutez `omarchy system tiny on`.
2. Pour revenir, exécutez `omarchy system tiny off`, qui redémarre dans le bureau complet.

`omarchy system tiny status` vous dit dans lequel vous êtes et lequel sera utilisé au prochain démarrage.

Quelques choses fonctionnent différemment dans Tiny, parce que les composants qui s'en occupent normalement ne tournent pas :

- Verrouiller avec `Super + Ctrl + L`, fermer le capot, ou mettre en veille vous déconnecte et vous ramène à l'écran de connexion. Rien ne se verrouille quand la machine reste inactive.
- Il n'y a aucune notification.
- Le Wi-Fi et le Bluetooth se configurent depuis le terminal : `nmtui` pour le Wi-Fi, et `omarchy bluetooth start` pour activer le Bluetooth avant d'utiliser `omarchy bluetooth`.
- Tout ce qui afficherait une demande de mot de passe nécessite à la place `sudo` dans un terminal.
- Les thèmes se changent avec `omarchy theme set`.

## Clavier et affichage

### Tous mes raccourcis Super ont cessé de fonctionner

Sur certains portables ASUS ROG et TUF, `Fn + Super` est une combinaison facile à manquer qui bascule un verrouillage firmware de la touche Windows (pensé pour le jeu, pour que vous ne quittiez pas une partie par accident). Rien à l'écran ne vous dit que c'est arrivé. Tant que le verrouillage est actif, Super n'émet absolument rien, donc tous les raccourcis Omarchy qui utilisent Super s'arrêtent net, et on dirait que Hyprland est cassé.

Appuyez une fois sur `Fn + Super` avant de vous plonger dans `~/.config/hypr/`, et si cela ne ramène pas Super, appuyez de nouveau dessus pour ne pas laisser le verrouillage actif. Ce n'est pas le verrouillage Fn, qui change seulement le comportement de la rangée des touches F.

### Certaines applications sont énormes sur mon écran

Les applications GTK et X11 démarrent dessinées pour un affichage 2x. Si vous êtes sur un affichage 1x, choisissez 1x pour lui dans le panneau d'affichage (`Super + Ctrl + D`), puis redémarrez toute application surdimensionnée. Voir [les moniteurs](34-monitors.md#when-some-apps-come-out-oversized).

Pour Spotify, vous pouvez utiliser `Ctrl + Minus` pour réduire l'interface (et `Ctrl + Plus` pour l'agrandir).

## Matériel

### Tout mon matériel fonctionne-t-il ?

Exécutez `omarchy rollcall` dans un terminal. Il vérifie les choses qui ont tendance à manquer sur le matériel nouveau ou inhabituel, et dit réussi, échoué ou ignoré pour chacune, avec la raison :

| Vérification | Réussit quand |
| --- | --- |
| `wifi` | L'adaptateur Wi-Fi a un pilote et NetworkManager peut l'utiliser |
| `bluetooth` | Le contrôleur Bluetooth a un pilote et est sous tension |
| `audio-output` | Les haut-parleurs ou le casque atteignent le système audio |
| `audio-input` | Le microphone intégré aussi (portables) |
| `panel` | L'écran intégré est connecté (portables) |
| `backlight` | La luminosité de l'écran intégré peut être réglée (portables) |
| `touchpad` | Le pavé tactile intégré est détecté (portables) |
| `graphics` | Le bureau est dessiné par le GPU, pas par le CPU |
| `battery` | La charge et l'état de santé de la batterie peuvent être lus |
| `services` | Aucun service système n'a échoué |

Le matériel que votre machine n'a pas est ignoré, et une radio que vous avez éteinte vous-même l'est aussi. Un matériel présent sans pilote fonctionnel est un échec.

Nommez les vérifications pour n'en exécuter que certaines, comme `omarchy rollcall wifi bluetooth`. Cela ne change rien et ne demande aucun mot de passe.

Le rapport omet tout ce qui est personnel, comme les noms de réseaux, les numéros de série et votre nom d'utilisateur, donc vous pouvez le coller directement dans un [ticket GitHub](https://github.com/omacom/omarchy/issues) ou dans #omarchy-help sur Discord.

### Le Wi-Fi, le Bluetooth, l'audio ou le pavé tactile vient de cesser de fonctionner

Avant de redémarrer, essayez de redémarrer le composant fautif tout seul. _Mise à jour > Matériel_ dans le menu Omarchy (`Super + Space`) propose Wi-Fi, Bluetooth, Audio et Pavé tactile, et recharger l'un de ceux-là résout la majorité des situations « ça marchait il y a cinq minutes » : un casque Bluetooth qui refuse de se reconnecter, un pavé tactile devenu mort après une mise en veille, un son disparu quand vous avez débranché un moniteur.

### Mes haut-parleurs externes ne jouent aucun son

Probablement parce qu'ils ne sont pas définis comme sortie principale. Cliquez sur l'icône de haut-parleur sur le côté droit de la barre supérieure, et elle ouvre le panneau de volume où vous pouvez choisir le périphérique de sortie (et aussi mélanger les volumes par application).

### Le son des haut-parleurs de mon portable est bizarre

Sur certains portables, Omarchy applique automatiquement un réglage des haut-parleurs qui corrige la réponse en fréquence des haut-parleurs intégrés. `omarchy audio tuning status` vous dit si un tel réglage est actif sur votre machine, et `omarchy audio tuning off` le désactive si vous préférez entendre les haut-parleurs bruts.

### La veille ou l'hibernation ne fonctionne pas de façon fiable

Tout le matériel ne dort pas bien. Vous pouvez masquer la mise en veille avec `omarchy toggle suspend` et supprimer l'hibernation avec `omarchy hibernation remove`. Voir [alimentation, veille et hibernation](37-system-sleep.md).

### La caméra de mon Mac Intel n'apparaît pas

Son firmware est téléchargé une fois que le Mac a été en ligne. Voir [la caméra FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Applications

### Les demandes d'autorisation de 1Password pour l'agent SSH ou la CLI n'apparaissent pas

Il y a deux raisons possibles :

1. L'accélération matérielle est désactivée. Pour que la demande d'approbation riche apparaisse, _Paramètres > Avancé > Utiliser l'accélération matérielle_ doit être activé dans 1Password. Cela nécessite un redémarrage pour commencer à fonctionner.
2. Vous n'avez pas lancé 1Password depuis le démarrage. Lancez-le, et les demandes apparaissent.

![1Password's Advanced settings with Use Hardware Acceleration ticked](images/troubleshooting-1password.webp)
