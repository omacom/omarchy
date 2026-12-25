# Vous venez de Mac ou de Windows

Si vous avez passé des années sur macOS ou Windows, vos doigts savent une centaine de choses que votre cerveau a oublié avoir jamais apprises. Ce chapitre est la couche de traduction : où vont ces instincts dans Omarchy. Les fonctionnalités elles-mêmes sont traitées en profondeur ailleurs. Ceci n'est que la carte.

### Super est au centre de tout

Toute la mémoire musculaire que vous avez construite autour de Cmd ou de la touche Windows se transfère sur une seule touche : Super. C'est la touche Windows sur un clavier PC, et c'est le point d'ancrage de presque tous les raccourcis clavier dans Omarchy.

Votre réflexe Spotlight, Raycast ou menu Démarrer devient `Super + Space`. Cela ouvre le menu Omarchy, qui lance des applications, modifie des réglages, installe des logiciels, capture l'écran, et à peu près tout le reste. Commencez à taper pour filtrer. `Super + Alt + Space` affiche toutes les applications sur une seule grille, comme le fait Launchpad. Voir [fenêtres et espaces de travail](08-navigation.md).

### Aucune icône sur le bureau, et le dock reste à l'écart

Il n'y a aucune icône à organiser sur le bureau. Il y a bien un dock, mais il se masque dès qu'un espace de travail contient une fenêtre, jusqu'à ce que vous poussiez le pointeur contre son bord de l'écran (celui du bas, sauf si vous le déplacez). Voir [le dock](08-navigation.md#the-dock).

Les applications démarrent depuis un raccourci clavier ou depuis le menu : `Super + Return` pour le terminal, `Super + Shift + Return` pour le navigateur, et `Super + K` pour une liste de tout ce qui est assigné.

Le seul élément d'interface persistant est [la barre supérieure](09-the-top-bar.md), qui couvre ce que la barre de menus, la zone de notification système et le Notification Center faisaient pour vous avant. Presque chaque widget qu'elle contient fait quelque chose au clic gauche, droit et central.

### Les fenêtres se placent toutes seules

Le plus grand changement d'état d'esprit : vous ne déplacez pas les fenêtres à la main et vous ne les accrochez pas aux moitiés de l'écran. Ouvrez une fenêtre et elle occupe tout l'écran. Ouvrez-en une deuxième et elles se le partagent. Vous n'avez jamais à extirper une fenêtre cachée sous une autre, parce que les fenêtres ne se chevauchent pas.

Quand vous avez vraiment besoin d'une fenêtre flottante, `Super + T` fait sortir la fenêtre active du pavage (et l'y remet). Mais donnez d'abord une vraie chance au pavage. C'est le cœur de tout le système. [Fenêtres et espaces de travail](08-navigation.md) vous guide à travers tout cela.

Les espaces de travail vous sembleront familiers : ce sont les Spaces de macOS ou les bureaux virtuels de Windows, sauf que vous allez vraiment les utiliser, parce que `Super + 1/2/3/4` saute directement à l'un d'eux et que `Super + Shift + 1/2/3/4` y envoie la fenêtre active. Aucun délai d'animation, juste des sauts instantanés. Cela signifie que vous n'aurez peut-être même plus besoin de plusieurs écrans, si vous en aviez l'habitude avant.

### Le copier-coller fonctionne, tout simplement

Sur Mac, vous aviez Cmd + C partout. Sur Windows, vous aviez Ctrl + C partout, sauf dans le terminal, où cela tue votre programme. Omarchy vous donne `Super + C`, `Super + X` et `Super + V`, et ils fonctionnent partout, y compris dans le terminal. Aucun réflexe distinct à apprendre pour le shell.

Utilisateurs Windows : votre historique du presse-papiers Win + V vit sur `Super + Ctrl + V`, et il contient les images aussi bien que le texte. Voir [presse-papiers](11-unified-clipboard-history.md).

### Le tableau de traduction

| Ce que vous cherchez | Dans Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / menu Démarrer | `Super + Space`, le menu Omarchy |
| AirDrop | LocalSend, via `Super + Ctrl + S`. Voir [applications de bureau](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` ou `Print Screen`. Voir [captures d'écran et enregistrement](14-screenshots-recording.md) |
| Partager l'écran pendant un appel | Démarrez-le depuis l'appel, puis choisissez un écran, une fenêtre ou une zone. Voir [partage d'écran](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Imprimantes et scanners | _Print Settings_ dans la grille des applications (`Super + Alt + Space`). Voir [comment ajouter une imprimante ?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Historique des notifications sur `Super + Shift + Alt + ,` |
| Time Machine (pour le système) | [Instantanés système](48-system-snapshots.md) automatiques à chaque mise à jour |
| App Store / téléchargement d'un programme d'installation | _Install_ dans le menu, ou `omarchy pkg add`. Voir [autres paquets](17-other-packages.md) |
| Réglages système / Panneau de configuration | _Setup_ dans le menu, qui modifie de simples fichiers de configuration. Voir [dotfiles](44-dotfiles.md) |
| Finder / Explorateur de fichiers | Files, sur `Super + Shift + F`. Voir [applications de bureau](20-guis.md#files) |
| Safari / Edge | Google Chrome sur `Super + Shift + Return` ; choisissez-en un autre sous _Setup > Defaults > Browser_. Voir [navigateurs](18-browsers.md) |
| Aperçu / Photos | Omaview pour les images, la vidéo et la musique, Document Viewer pour les PDF. Voir [applications de bureau](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, sur `Super + Shift + N` ; choisissez-en un autre sous _Setup > Defaults > Editor_ |

### Certaines choses sont vraiment différentes

Beaucoup de réglages vivent dans des fichiers texte que vous modifiez, pas dans des panneaux que vous parcourez en cliquant. Cela paraît primitif jusqu'à ce que vous réalisiez que cela signifie que chaque ajustement peut être vu, copié sur votre prochaine machine et placé sous contrôle de version. Le menu _Setup_ vous dépose directement dans le bon fichier et redémarre ce qui doit l'être quand vous avez terminé.

Les mises à jour passent par une seule commande, _Update > Omarchy_, qui met à jour Omarchy lui-même et chaque paquet du système, en prenant d'abord un instantané. Aucun programme de mise à jour par application pour vous harceler au hasard. Voir [mises à jour](47-updates.md).

Les logiciels proviennent d'un gestionnaire de paquets, pas de programmes d'installation téléchargés. Voir [autres paquets](17-other-packages.md).

Et quand vous fermez une fenêtre, l'application se quitte pour de bon. Il n'y a pas de limbes à la macOS où le programme continue de tourner sans aucune fenêtre. `Super + W` (ou `Super + Q`, si c'est la mémoire des doigts avec laquelle vous arrivez) signifie disparu.

### Sur le matériel Mac

Omarchy fonctionne bien sur les Mac Intel, et sur les Mac M1, M2 et M3 avec Omarchy for Apple Silicon. Voir [prise en charge Mac](05-mac-support.md). Et le clavier est bon pour vous : Omarchy ne réassigne rien, et Linux traite la touche Command comme Super, donc Super se trouve exactement là où Cmd a toujours été. Votre pouce ne remarquera pas le déménagement.

### Donnez-lui deux semaines

Les instincts se transfèrent plus vite que vous ne le pensez. Parcourez le chapitre [raccourcis clavier](10-hotkeys.md) une fois, et chaque fois que vous avez un trou sur une assignation, appuyez sur `Super + K`. Il vous les montre toutes. C'est le seul raccourci que vous avez vraiment à mémoriser.
