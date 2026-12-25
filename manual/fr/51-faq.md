# FAQ

Réponses courtes aux questions que l'on se pose pendant les premières semaines, avec un lien vers le chapitre qui raconte tout en détail. Si quelque chose est cassé plutôt qu'inconnu, voir [Dépannage](50-troubleshooting.md).

## Premier jour

### Comment ouvrir le menu ou démarrer une application ?

Appuyez sur `Super + Space`. Cela ouvre le menu Omarchy, qui sert aussi de lanceur d'applications : commencez à taper le nom d'une application et appuyez sur `Enter`. `Super + Alt + Space` affiche toutes les applications sous forme de grille. Voir [fenêtres et espaces de travail](08-navigation.md).

### Comment fermer une fenêtre ?

`Super + W`. Voir [fenêtres et espaces de travail](08-navigation.md) pour déplacer, redimensionner, et le reste.

### Comment voir tous les raccourcis clavier ?

`Super + K` affiche tous les principaux à l'écran. Voir [raccourcis clavier](10-hotkeys.md) pour la référence complète.

### Comment installer une application ?

Choisissez _Installer > Paquet_ dans le menu Omarchy et tapez son nom. Si elle n'y est pas, essayez _Installer > AUR_. Voir [installer et supprimer des logiciels](17-other-packages.md).

### Comment me débarrasser de tous les logiciels superflus ?

Si vous ne voulez pas de programmes comme Obsidian ou LibreOffice ou de tout le reste préinstallé, vous pouvez les supprimer très facilement :

- **Un paquet à la fois :** lancez _Supprimer > Paquet_ pour voir tous les paquets qui sont installés. Sélectionnez ceux que vous voulez supprimer avec `Tab`, puis supprimez tout ce que vous avez sélectionné avec `Return`.
- **Applications web :** utilisez _Supprimer > Application web_ pour supprimer les applications web préinstallées dont vous ne voulez pas.
- **Tout en une fois :** lancez _Supprimer > Préinstallations_ pour balayer tous les extras préinstallés (applications web, TUIs et applications optionnelles) en une seule fois. Les raccourcis clavier qui les lançaient disparaissent avec eux, il vous reste donc une ardoise vierge de raccourcis à remplir avec les vôtres sous _Configuration > Clavier > Raccourcis clavier_.

### Comment annuler une mise à jour qui s'est mal passée ?

Redémarrez sur l'instantané qu'Omarchy a pris avant la mise à jour. Voir [instantanés système](48-system-snapshots.md).

### Comment changer mon mot de passe ?

_Mettre à jour > Mot de passe_ dans le menu Omarchy change votre mot de passe de connexion et le mot de passe du disque en même temps. Voir [sécurité](49-security.md#changing-your-passwords).

### Comment faire tourner Omarchy à côté de Windows ?

Voir [double démarrage avec Windows](04-dual-boot-install.md). Pour faire tourner Windows dans Omarchy à la place, voir [VM Windows](24-windows-vm.md).

## Clavier, horloge et région

### Comment basculer entre les dispositions de clavier ?

Choisissez les dispositions que vous voulez sous _Configuration > Clavier > Dispositions_ dans le menu Omarchy, puis appuyez sur `Super + I` pour passer de l'une à l'autre, et `Super + Shift + I` pour revenir en arrière. La barre supérieure affiche votre disposition actuelle dès que vous en avez plus d'une, et vous pouvez aussi cliquer dessus pour changer. Voir [Clavier, souris, trackpad](35-keyboard-mouse-trackpad.md).

### Comment passer le format de l'horloge en 12 heures ?

Cliquez avec le bouton droit sur l'horloge dans la barre supérieure pour faire défiler les formats courants, y compris ceux en 12 heures. Vous pouvez aussi définir le format directement :

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Cela affichera dimanche 10:55 AM.

### Comment changer mon fuseau horaire ?

Lancez _Configuration > Région > Fuseau horaire_ dans le menu Omarchy et choisissez dans la liste. Si le fuseau horaire est correct mais que l'horloge elle-même a dérivé, _Mettre à jour > Heure_ relance la synchronisation de l'heure pour vous.

## Réseau et disques

### Comment changer mon DNS, partager mon Wi-Fi ou vérifier le débit de ma connexion ?

Le DNS se trouve sous _Configuration > Réseau > DNS_, _Configuration > Réseau > QR Code_ affiche un code qu'un téléphone peut scanner pour rejoindre votre Wi-Fi, et _Déclencher > Test de débit > Réseau_ mesure votre connexion. Voir [réseau](36-networking.md).

### Comment vérifier la vitesse de mon disque ?

_Déclencher > Test de débit > Disque_ mesure la vitesse de lecture et d'écriture en temps réel sur votre disque, ou `omarchy disk speedtest` depuis le terminal.

## Imprimantes et écrans

### Comment ajouter une imprimante ?

L'impression est configurée et fonctionne dès le départ, mais les imprimantes sur le réseau n'apparaissent pas d'elles-mêmes, vous ajoutez donc chacune vous-même :

1. Ouvrez _Paramètres d'impression_ depuis la grille des applications (`Super + Alt + Space`).
2. Choisissez _Ajouter_, et laissez-lui un moment pour chercher. Une imprimante branchée en USB, et la plupart des imprimantes réseau, sont trouvées pour vous.
3. Si la vôtre n'est pas dans la liste, choisissez _Imprimante réseau > Internet Printing Protocol (ipp)_ et saisissez son adresse. L'écran de l'imprimante elle-même ou sa page web vous dira ce que c'est, généralement quelque chose comme `192.168.1.50` avec une file `ipp/print`.
4. Choisissez _Suivant_ et sélectionnez un pilote. Une imprimante moderne fonctionne au mieux avec le profil sans pilote _IPP Everywhere_, et une plus ancienne veut le pilote propre à son modèle.

Cliquez avec le bouton droit sur une imprimante et choisissez _Définir par défaut_ pour choisir celle que vos applications utilisent en premier, et _Propriétés_ pour régler la taille du papier, le recto-verso et la qualité.

Imprimer dans un fichier PDF fonctionne sans aucune imprimante du tout.

### Comment faire fonctionner les haut-parleurs + la webcam de mon Apple Studio Display ?

On pourrait penser que tout devrait fonctionner simplement en branchant l'USB-C, mais ce n'est malheureusement pas le cas. La solution que j'ai trouvée pour que ça fonctionne de manière fiable, c'est d'utiliser [le câble WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Ensuite, les haut-parleurs et la webcam fonctionnent à merveille.

Le contrôle de la luminosité pour les écrans Apple (Studio et XDR) est intégré, sur les touches de luminosité habituelles du clavier. Voir [écrans](34-monitors.md#apple-displays).

## Fichiers

### Comment changer l'endroit où les captures d'écran ou les enregistrements d'écran sont enregistrés ?

Les captures d'écran enregistrées vont dans `~/Pictures/Screenshots` par défaut. Pour utiliser un autre répertoire, ajoutez ceci à un fichier sous `~/.config/uwsm/env.d/` (comme `~/.config/uwsm/env.d/capture`) :

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Vous pouvez faire la même chose pour les enregistrements d'écran en utilisant `OMARCHY_SCREENRECORD_DIR`.

Omasnap, l'outil de capture d'écran, crée automatiquement son répertoire de captures d'écran. Créez vous-même le répertoire des enregistrements d'écran, puis redémarrez Omarchy pour que l'un ou l'autre changement prenne effet.
