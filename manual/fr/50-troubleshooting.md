# Dépannage

Ce chapitre sert quand quelque chose est cassé. Trouvez votre symptôme ci-dessous. Pour les questions du type « comment faire pour... », voyez [la FAQ](51-faq.md).

Si votre problème n'est pas ici, exécutez `omarchy debug` dans un terminal. Choisissez _Upload log_ et partagez le lien dans #omarchy-help sur [Discord](https://omarchy.org/discord). Si vous êtes hors ligne, choisissez _Save in current directory_ et partagez le journal quand vous serez de nouveau en ligne.

## Installation et démarrage

### La clé USB ne démarre pas

Désactivez **Secure Boot** dans vos paramètres UEFI (l'écran de configuration du firmware, aussi appelé le BIOS) avant de démarrer sur la clé, mais laissez **TPM 2.0** activé. L'installateur ne peut pas démarrer avec Secure Boot activé. Vous [configurez Secure Boot](49-security.md#secure-boot) de nouveau une fois Omarchy installé. Voyez [Installation d'Omarchy](02-getting-started.md).

### Je ne peux pas saisir le mot de passe du disque au démarrage

Vous utilisez probablement un clavier Bluetooth. Le mot de passe du disque ne peut pas être saisi depuis un tel clavier au démarrage, tout comme vous ne pouvez pas utiliser un clavier Bluetooth pour entrer dans le BIOS sur un PC. Utilisez un clavier avec un câble ou un dongle 2.4GHz. Voyez [Installation d'Omarchy](02-getting-started.md).

### Windows a disparu du menu de démarrage

Exécutez `omarchy boot backend` pour voir quel chargeur de démarrage vous avez. Avec `systemd-boot`, maintenez `Space` pendant le démarrage de l'ordinateur pour afficher le menu, et si Windows n'est pas listé, choisissez plutôt Windows Boot Manager depuis le propre menu de démarrage de votre ordinateur. Avec `limine`, exécutez `limine-scan` pour ajouter Windows. Voyez [le dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows demande une clé de récupération BitLocker

Cela arrive quand Windows avec BitLocker est démarré depuis le menu de démarrage d'Omarchy. Démarrez-le plutôt depuis le propre menu de démarrage de votre ordinateur. Voyez [le dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### La configuration de Secure Boot échoue ou signale une erreur

Voyez le [tableau de dépannage de Secure Boot](49-security.md#troubleshooting).

## Mises à jour

### Une mise à jour a cassé mon système

Revenez à l'instantané pris juste avant la mise à jour : voyez [les instantanés système](48-system-snapshots.md). Si cela ne résout pas le problème, exécutez `omarchy debug`, choisissez _Upload log_, et partagez le lien dans #omarchy-help sur [Discord](https://omarchy.org/discord). En dernier recours, `omarchy reinstall` réinstalle tous les paquets et configurations par défaut, et écrase vos propres modifications de configuration. Voyez [la réinitialisation aux valeurs par défaut](44-dotfiles.md#resetting-to-the-defaults).

## Connexion

### Mon mot de passe est refusé à la connexion ou avec sudo

Vous l'avez probablement mal saisi dix fois et vous avez été bloqué. Le blocage se lève tout seul au bout de deux minutes.

Si vous avez un autre compte administrateur, appuyez sur `Ctrl + Alt + F2` pour vous y connecter sur une console texte et exécutez `sudo faillock --reset --user <your-username>`. Sinon, attendez que le blocage se lève avant de réessayer.

### Mon mot de passe est accepté, mais je reviens à l'écran de connexion

Un fichier d'environnement de session défectueux peut empêcher le bureau de démarrer même quand votre mot de passe est correct. Cela vaut particulièrement la peine d'être vérifié après avoir modifié `~/.config/uwsm/env.d/`.

Appuyez sur `Ctrl + Alt + F2`, connectez-vous avec votre nom d'utilisateur et votre mot de passe habituels, et inspectez le journal utilisateur du démarrage en cours :

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Cherchez une erreur qui nomme l'un de vos fichiers d'environnement et déplacez ce fichier hors de `env.d` avant d'essayer de vous reconnecter. Par exemple, si l'erreur nomme `99-custom` :

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Une erreur fatale pendant l'exécution d'un fichier de remplacement peut empêcher le bureau de démarrer. Un retour à un instantané système laisse ces fichiers dans `/home` tels quels.

Une fois que vous pouvez vous connecter, corrigez la copie enregistrée avant de la remettre en place. `bash -n` détecte les erreurs de syntaxe sans exécuter le fichier. Gardez un terminal fonctionnel ouvert pendant que vous testez les modifications.

### Le bureau ne démarre pas, ou la machine n'a pas assez de mémoire pour lui

Tiny, c'est Omarchy avec tout enlevé sauf le gestionnaire de fenêtres. Vous obtenez Hyprland avec vos raccourcis clavier et de vraies fenêtres, une petite barre d'état avec les espaces de travail, l'horloge et la batterie, et un petit lanceur sur `Super + Space` qui ouvre les applications et redémarre ou éteint. La barre supérieure, les panneaux, les notifications et les animations restent désactivés.

Vous en auriez besoin dans deux cas : comme moyen de revenir quand le bureau complet ne se lance pas, ou pour faire tourner une machine avec très peu de mémoire (un portable avec 2 GB, un Raspberry Pi) ou une machine qui doit donner toute sa mémoire à une seule tâche, comme un modèle local.

Pour y entrer le temps d'un démarrage, quand le bureau est cassé :

1. Affichez le menu de démarrage au moment où l'ordinateur démarre. Sur systemd-boot, maintenez `Space`. Sur Limine, appuyez sur n'importe quelle touche dès qu'il apparaît. (`omarchy boot backend` vous avait dit lequel vous avez, à l'époque où tout fonctionnait ; si vous ne le savez pas, essayez les deux.)
2. Sur systemd-boot, choisissez _Tiny Omarchy_. Sur Limine, appuyez sur `e` sur l'entrée Omarchy et ajoutez `omarchy.tiny` à la fin de la ligne de commande du noyau.
3. Connectez-vous, ouvrez un terminal, et réparez ce qui est cassé. Au démarrage suivant, ce sera de nouveau le bureau complet.

Pour rester dans Tiny jusqu'à ce que vous en décidiez autrement :

1. Ouvrez le menu System (`Super + Escape`), maintenez `Ctrl`, et _Reboot_ se transforme en _Reboot into Tiny_. Ou exécutez `omarchy system tiny on`.
2. Pour revenir, exécutez `omarchy system tiny off`, qui redémarre dans le bureau complet.

`omarchy system tiny status` vous dit dans lequel vous êtes et lequel sera utilisé au prochain démarrage.

Quelques petites choses fonctionnent différemment dans Tiny, parce que les composants qui s'en chargent normalement ne sont pas en cours d'exécution :

- Le verrouillage avec `Super + Ctrl + L`, la fermeture du capot ou la mise en veille vous déconnecte et vous ramène à l'écran de connexion. Rien ne se verrouille quand la machine reste inactive, mais sur un portable, l'écran s'éteint au bout de dix minutes sans saisie ni déplacement du pointeur (faire défiler, cliquer ou toucher seul ne compte pas), et n'importe quelle touche le rallume. Les vidéos et les jeux le maintiennent allumé.
- Il n'y a aucune notification.
- Le Wi-Fi et le Bluetooth se configurent depuis le terminal : `nmtui` pour le Wi-Fi, et `omarchy bluetooth start` pour activer le Bluetooth avant d'utiliser `omarchy bluetooth`.
- Tout ce qui afficherait normalement une invite de mot de passe nécessite plutôt `sudo` dans un terminal.
- Les thèmes se changent avec `omarchy theme set`.

## Clavier et affichage

### Tous mes raccourcis Super ont cessé de fonctionner

Sur certains portables ASUS ROG et TUF, `Fn + Super` est un accord facile à manquer qui active ou désactive un verrouillage firmware de la touche Windows (pensé pour le jeu, pour ne pas quitter une partie par accident). Rien à l'écran ne vous dit que cela s'est produit. Tant que le verrouillage est actif, Super n'émet absolument rien, donc tous les raccourcis Omarchy qui utilisent Super s'arrêtent simplement, et on dirait que Hyprland est cassé.

Appuyez une fois sur `Fn + Super` avant de fouiller dans `~/.config/hypr/`, et si cela ne ramène pas Super, appuyez de nouveau dessus pour ne pas laisser le verrouillage actif. Ce n'est pas le Fn-lock, qui change seulement le comportement de la rangée de touches F.

### Certaines applications sont trop grandes ou trop petites sur mon écran

Les applications GTK et X11 partagent une seule échelle sur tous les écrans. Avec plusieurs écrans connectés, les applications peuvent paraître petites sur celui qui est le plus dense. Si les applications sont surdimensionnées, cherchez un remplacement `GDK_SCALE` dans `~/.config/hypr/monitors.lua`. Choisissez une échelle pour votre écran dans le panneau d'affichage (`Super + Ctrl + D`) et redémarrez les applications concernées. Voyez [les écrans](34-monitors.md#when-some-apps-come-out-oversized).

Pour Spotify, vous pouvez utiliser `Ctrl + Minus` pour réduire l'interface (et `Ctrl + Plus` pour l'agrandir).

## Matériel

### Tout mon matériel fonctionne-t-il ?

Exécutez `omarchy rollcall` dans un terminal. Il vérifie les choses qui ont tendance à manquer sur du matériel nouveau ou inhabituel, et indique pass, fail ou skip pour chacune, avec la raison :

| Contrôle | Réussit quand |
| --- | --- |
| `wifi` | L'adaptateur Wi-Fi a un pilote et NetworkManager peut l'utiliser |
| `bluetooth` | Le contrôleur Bluetooth a un pilote et est alimenté |
| `audio-output` | Les haut-parleurs ou les écouteurs atteignent le système audio |
| `audio-input` | Le microphone intégré aussi (portables) |
| `panel` | L'écran intégré est connecté (portables) |
| `backlight` | La luminosité de l'écran intégré peut être réglée (portables) |
| `touchpad` | Le pavé tactile intégré est détecté (portables) |
| `graphics` | Le bureau est dessiné par le GPU, pas par le CPU |
| `battery` | La charge et l'état de santé de la batterie peuvent être lus |
| `services` | Aucun service système n'a échoué |

Le matériel que votre machine n'a pas est ignoré, tout comme une radio que vous avez éteinte vous-même. Le matériel qui est présent sans pilote fonctionnel est un échec.

Nommez les contrôles pour n'en exécuter que certains, comme `omarchy rollcall wifi bluetooth`. Cela ne change rien et ne nécessite aucun mot de passe.

Le rapport omet tout ce qui est personnel, comme les noms de réseaux, les numéros de série et votre nom d'utilisateur, donc vous pouvez le coller directement dans [un ticket GitHub](https://github.com/omacom/omarchy/issues) ou dans #omarchy-help sur Discord.

### Le Wi-Fi, le Bluetooth, l'audio ou le pavé tactile vient de cesser de fonctionner

Avant de redémarrer, essayez de redémarrer seul le composant fautif. _Update > Hardware_ dans le menu Omarchy (`Super + Space`) propose Wi-Fi, Bluetooth, Audio et Trackpad, et recharger l'un d'eux résout la majorité des situations du type « ça marchait il y a cinq minutes » : un casque Bluetooth qui ne veut pas se reconnecter, un pavé tactile qui ne répond plus après une mise en veille, un son qui a disparu quand vous avez débranché un écran.

### Mes haut-parleurs externes ne produisent aucun son

Probablement parce qu'ils ne sont pas définis comme sortie principale. Cliquez sur l'icône de haut-parleur à droite de la barre supérieure, et cela ouvre le panneau de volume où vous pouvez choisir le périphérique de sortie (et régler aussi les volumes par application).

### Le son des haut-parleurs de mon portable semble anormal

Sur certains portables, Omarchy applique automatiquement un réglage des haut-parleurs qui corrige la réponse en fréquence des haut-parleurs intégrés. `omarchy audio tuning status` vous dit si un tel réglage est actif sur votre machine, et `omarchy audio tuning off` le désactive si vous préférez entendre les haut-parleurs tels quels.

### La mise en veille ou l'hibernation ne fonctionne pas de façon fiable

Tout le matériel ne dort pas bien. Vous pouvez masquer la mise en veille avec `omarchy toggle suspend` et supprimer l'hibernation avec `omarchy hibernation remove`. Voyez [l'alimentation, la veille et l'hibernation](37-system-sleep.md).

### La caméra de mon Mac Intel n'apparaît pas

Son firmware est téléchargé une fois que le Mac a été en ligne. Voyez [la caméra FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Applications

### Les invites d'autorisation de 1Password pour l'agent SSH ou la CLI n'apparaissent pas

Il y a deux raisons possibles :

1. L'accélération matérielle est désactivée. Pour que l'invite d'approbation riche apparaisse, _Settings > Advanced > Use Hardware Acceleration_ doit être activé dans 1Password. Cela nécessite un redémarrage pour commencer à fonctionner.
2. Vous n'avez pas lancé 1Password depuis le démarrage. Lancez-le, et les invites apparaissent.

![Paramètres avancés de 1Password avec Use Hardware Acceleration coché](images/troubleshooting-1password.webp)
