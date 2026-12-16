# Applications de bureau

Ce sont les applications graphiques fournies avec Omarchy, pour ce que vous préférez ne pas faire dans un terminal. La plupart se lancent depuis le menu Omarchy (`Super + Space`, puis tapez le nom), et celles que vous utiliserez tous les jours ont leur propre raccourci. Les navigateurs ont [leur propre chapitre](18-browsers.md), tout comme les [applications web](19-web-apps.md) et les [applications terminal](29-tuis.md).

## Fichiers et disques

### Files

Files (Folio) est le gestionnaire de fichiers graphique. `Super + Shift + F` l'ouvre, et `Super + Shift + Alt + F` l'ouvre dans le répertoire où se trouve votre terminal, ce qui évite beaucoup de clics. `Ctrl + L` vous permet de saisir un chemin, et appuyer sur `Space` sur n'importe quel fichier l'affiche en aperçu plein écran sans l'ouvrir.

![Files affichant le dossier Pictures en colonnes avec un aperçu et les détails de l'image sélectionnée](images/guis-folio.webp)

Branchez une clé USB ou une carte SD et elle est montée automatiquement, donc elle apparaît simplement dans la barre latérale. Pour tout ce qui est plus avancé — formater un disque, vérifier l'état SMART, créer des partitions — lancez _Disks_ depuis le menu Omarchy (`Super + Space`). SMART est le rapport d'état du disque lui-même.

Un disque chiffré demande son mot de passe quand on le branche. Pour qu'un disque se déverrouille tout seul :

1. Ajoutez-lui un fichier de clé avec `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Trouvez l'UUID de la partition chiffrée avec `lsblk -dno UUID /dev/sdX1`.
3. Placez le fichier de clé dans `~/.config/omarchy/drive-keys/<UUID>`, lisible uniquement par vous (`chmod 600`).

Si ce fichier de clé est absent ou refusé, le mot de passe vous est demandé comme d'habitude.

Le double-clic suit des réglages par défaut sensés : les images, les vidéos et la musique s'ouvrent dans Omaview, les PDF dans Document Viewer, le Markdown dans Omawrite, et le texte brut dans votre éditeur, Plain sauf si vous en choisissez un autre sous _Setup > Defaults > Editor_.

#### Autres ordinateurs, partages réseau et téléphones

Les machines de votre réseau [Tailscale](36-networking.md#tailscale) apparaissent d'elles-mêmes dans la barre latérale de Files, et s'ouvrent via SFTP. C'est le moyen le plus simple d'accéder à vos propres ordinateurs.

Pour un partage Windows ou un NAS, il faut d'abord une commande dans un terminal. Omarchy fournit ce qu'il faut pour les monter, mais Files n'a aucun bouton pour cela :

```
gio mount smb://nas.local/photos
```

Il demande un nom d'utilisateur et un mot de passe si le partage en exige. Le partage apparaît ensuite comme un dossier sous `/run/user/$UID/gvfs/`, que vous pouvez ouvrir dans Files en appuyant sur `Ctrl + L` et en saisissant ce chemin, et épingler avec `Ctrl + P` pour y accéder en un clic la prochaine fois. NFS fonctionne de la même manière avec `nfs://server/path`. `gio mount -u smb://nas.local/photos` le déconnecte.

Un téléphone Android fonctionne de la même manière avec un câble USB. Réglez le téléphone sur _File transfer_ quand il demande à quoi sert le câble, puis exécutez `gio mount -li` pour voir son adresse (elle commence par `mtp://`), montez-la avec `gio mount`, et son espace de stockage apparaît dans le même dossier.

Les iPhone ne sont pas pris en charge par câble. Utilisez plutôt [LocalSend](#localsend), qui fonctionne avec n'importe quel téléphone sur le même Wi-Fi et ne nécessite aucun câble.

#### Ouvrir un fichier dans une autre application

Pour ouvrir un fichier dans autre chose que l'application par défaut, cliquez dessus avec le bouton droit dans Files (ou appuyez sur `Alt + Enter`) et choisissez de l'ouvrir avec une autre application.

Votre navigateur, votre terminal et votre éditeur se choisissent sous _Setup > Defaults_ dans le menu Omarchy, et chaque application suit ce choix.

Pour tout autre type de fichier, vous changez l'application par défaut depuis un terminal. Disons que vous voulez que les PDF s'ouvrent dans Chrome plutôt que dans Document Viewer :

1. Demandez de quel type de fichier il s'agit : `xdg-mime query filetype ~/Documents/report.pdf` répond `application/pdf`.
2. Trouvez le nom de l'application : `ls /usr/share/applications ~/.local/share/applications` liste chaque application sous forme de fichier `.desktop`, et celui de Chrome est `google-chrome.desktop`.
3. Assemblez les deux : `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` affiche ce qui est défini en ce moment.

### Disktree

Quand le disque se remplit et que vous n'avez aucune idée de ce qui le dévore, lancez [Disktree](https://github.com/tobi/disktree) depuis le menu Omarchy (`Super + Space`). Il affiche une carte proportionnelle graphique de votre répertoire personnel. Les blocs plus grands occupent plus d'espace ; parcourez les répertoires au clavier ou à la souris, marquez ce qui doit partir, et vérifiez vos sélections avant de supprimer quoi que ce soit. Exécutez `disktree --disk` pour analyser le disque entier.

## Écriture et bureautique

### Plain

[Plain](https://github.com/omacom/plain) est l'éditeur de texte maison d'Omarchy, d'une simplicité absolue, pour les fichiers de configuration, avec des touches classiques comme `Ctrl + S`, `Ctrl + Z` et `Ctrl + F`. C'est l'éditeur par défaut sur les nouvelles installations, donc c'est lui qui ouvre les fichiers de configuration et de texte sauf si vous en choisissez un autre sous _Setup > Defaults > Editor_.

![Plain éditant un fichier de configuration Lua avec une liste de fichiers dans la barre latérale](images/guis-plain.webp)

Vous lancez Plain avec `Super + Shift + N`, ou sous le nom _Text Editor_ via le menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) est l'application d'écriture Markdown maison d'Omarchy, d'une simplicité absolue. Aucun coffre, aucun plugin, juste vous et les mots.

Vous lancez Omawrite avec `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) est une application de prise de notes gratuite et très extensible qui utilise de simples fichiers Markdown pour le stockage.

Obsidian est gratuit pour tous les usages, y compris les usages personnels, commerciaux et à but non lucratif. Il propose aussi un [module complémentaire commercial pour la synchronisation](https://obsidian.md/sync) avec les applications mobiles sur iOS et Android (voir les [tarifs](https://obsidian.md/pricing)).

Vous lancez Obsidian avec `Super + Shift + O`. Pour qu'il suive votre thème Omarchy, sélectionnez le thème Omarchy via _Appearance > Themes_ dans l'application.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) est une suite bureautique complète avec traitement de texte, tableur, présentations, application de dessin, et plus encore. Elle est compatible avec les fichiers de Microsoft Office, donc c'est un excellent moyen de pouvoir ouvrir ces documents Word.

Vous lancez LibreOffice via le menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) est l'application de présentation maison d'Omarchy. Votre présentation est un seul fichier Markdown avec ses images et ses vidéos à côté : écrivez chaque diapositive sous un aperçu en direct, glissez les diapositives pour les réordonner, puis présentez en plein écran ou exportez en PDF et PowerPoint. Elle récupère même votre thème Omarchy.

![Hype éditant une diapositive, avec les miniatures des diapositives à gauche et le Markdown de la diapositive sous l'aperçu](images/guis-hype.webp)

Vous lancez Hype via le menu Omarchy (`Super + Space`). Appuyez sur `?` une fois dedans pour voir tous les raccourcis clavier.

### Signed

[Signed](https://github.com/omacom/signed) est le moyen maison d'Omarchy pour signer des PDF et les remplir. Placez votre signature enregistrée, du texte et la date du jour où vous voulez sur une page, puis enregistrez une copie signée à côté de l'original. Voir [Remplir des PDF](21-filling-out-pdfs.md) pour savoir comment faire.

![Signed avec un contrat de location rempli avec des dates et une signature](images/guis-signed.webp)

Vous lancez Signed via le menu Omarchy (`Super + Space`), ou ouvrez un PDF avec lui depuis le gestionnaire de fichiers.

## Images, vidéo et musique

### Omaview

[Omaview](https://github.com/omacom/omaview) est la visionneuse d'images et le lecteur multimédia maison d'Omarchy : une seule fenêtre pour vos photos, vos vidéos et votre musique. Ouvrez une photo et les touches fléchées font défiler le reste de son dossier, `N` et `P` font de même pour n'importe quel contenu, et `Ctrl + M` affiche tout le dossier sous forme de grille. Il affiche aussi les photos HEIC, AVIF et JPEG XL, et reprend là où vous vous étiez arrêté dans tout ce qui est long.

![Omaview affichant un dossier d'images sous forme de grille de miniatures](images/guis-omaview.webp)

Appuyez sur `F` pour le plein écran, `E` pour modifier une image dans Omasnap ou rogner une vidéo dans Omacut, `Ctrl + P` pour imprimer une image, et `Delete` pour déplacer un fichier vers la corbeille (`Ctrl + Z` le ramène). Appuyez sur `?` une fois dedans pour voir tous les raccourcis clavier.

Vous lancez Omaview sous le nom _Media Viewer_ via le menu Omarchy (`Super + Space`), ou double-cliquez simplement sur une image, une vidéo ou une chanson dans le gestionnaire de fichiers.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) est l'outil de rognage vidéo maison d'Omarchy. Quand vous avez juste besoin de couper le début et la fin d'un clip, cela vaut mieux que de lancer un éditeur vidéo complet.

Vous lancez Omacut via le menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) est l'enregistreur webcam maison d'Omarchy. Choisissez votre caméra et votre microphone une fois, puis appuyez sur `Space` pour enregistrer, et de nouveau pour mettre en pause et reprendre la même prise. Il enregistre toujours à la résolution la plus élevée de votre caméra, avec un indicateur de niveau du microphone en direct pour que vous puissiez vérifier vos niveaux avant de commencer.

Arrêtez la prise et elle s'ouvre aussitôt dans un éditeur intégré. Double-cliquez sur un clip pour le diviser, faites glisser les poignées pour rogner chaque morceau, et supprimez les parties dont vous ne voulez pas. Puis enregistrez-le au format MP4. Votre enregistrement original est conservé jusqu'à ce que vous le jetiez, donc vous pouvez toujours revenir et le monter différemment.

Vous lancez Monologue via le menu Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) est un outil d'édition d'images basique, parfait pour recadrer, redimensionner et autres manipulations de base. N'attendez pas une alternative à Photoshop. Mais il a quand même un Magic Wand et des calques !

Vous lancez Pinta via le menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) crée des images, des clips vidéo et des chansons sur votre propre machine avec les [modèles locaux](32-ai.md#local-models) d'Omarchy. Décrivez une image et regardez-la apparaître, puis modifiez-la en disant ce qui doit changer.

![Fantasi affichant une image générée avec les résultats précédents sur le côté](images/guis-fantasi.webp)

Vous lancez Fantasi via le menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) joue de la musique sans fin dans le genre que vous choisissez, créée sur votre propre machine par le modèle musical local.

![Flowtunes jouant un morceau lo-fi avec une forme d'onde et des commandes de lecture](images/guis-flowtunes.webp)

Vous lancez Flowtunes via le menu Omarchy (`Super + Space`).

## Partage et messagerie

### LocalSend

[LocalSend](https://localsend.org/) vous permet d'envoyer des fichiers à d'autres appareils sur le même réseau qui exécutent l'application, comme l'AirDrop d'Apple. Il est toutefois multiplateforme, donc vous pouvez envoyer des fichiers vers et depuis Windows, macOS, Android, iOS et, bien sûr, Linux.

Vous pouvez ouvrir le menu Share avec `Super + Ctrl + S` ou sous _Trigger > Share_ dans le menu Omarchy. Il vous donne quatre options :

- **Clipboard** envoie ce que vous avez copié sous forme de fichier texte. Parfait pour mettre un lien ou un extrait sur votre téléphone sans vous l'envoyer par e-mail.
- **File** ouvre un sélecteur de fichiers où vous pouvez en sélectionner plusieurs à la fois.
- **Folder** envoie un répertoire entier.
- **Receive** ouvre LocalSend proprement dit pour qu'un autre appareil puisse vous envoyer quelque chose.

La même chose fonctionne depuis le terminal avec `omarchy share clipboard`, `omarchy share file [path]` et `omarchy share folder [path]`. Omettez le chemin et vous obtenez le sélecteur.

Vous pouvez aussi envoyer directement depuis le gestionnaire de fichiers : cliquez avec le bouton droit sur n'importe quelle sélection dans Files et partagez-la avec LocalSend.

Le pare-feu d'Omarchy est fermé par défaut, sauf pour le port de LocalSend, donc cela fonctionne d'emblée sur une nouvelle installation. Voir [sécurité](49-security.md).

### Signal

[Signal](https://signal.org/) est le pionnier de la messagerie chiffrée de bout en bout, et une excellente option de communication pour quiconque préfère ne pas passer par l'un des grands conglomérats technologiques.

Vous lancez Signal avec `Super + Shift + G`. Il ne fait pas partie de l'installation de base, donc la première fois que vous appuierez sur ces touches, Omarchy vous proposera de l'installer pour vous (il se trouve aussi sous _Install > Service_ dans le menu Omarchy).

## Utilitaires et jeux

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) est la calculatrice maison d'Omarchy, qui s'ouvre dans une fenêtre flottante.

Vous lancez Omacalc avec `Super + Shift + Q` (ou la touche calculatrice, si votre clavier en a une).

### Aether

[Aether](https://github.com/bjarneo/aether) est une application de thématisation qui peut extraire les couleurs d'une image d'arrière-plan et les transformer en un thème complet et cohérent. C'est le moyen le plus simple de [créer votre propre thème](43-making-your-own-theme.md).

Vous lancez Aether via le menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, dans le menu Omarchy (`Super + Space`), est l'endroit où vivent les petits jeux d'Omarchy. Chacun est une seule page web qui suit votre thème :

![Le lanceur Game Vibes avec Cards sélectionné et d'autres jeux à droite](images/guis-game-vibes.webp)

- **Checkmate** est un jeu d'échecs en 3D contre un ami ou l'adversaire intégré.
- **Cards** est un solitaire Klondike.
- **Death Wish** est un jeu de plateforme exigeant au pixel près, composé de dix salles pleines de pics et de scies.
- **Neon Swarm** est un jeu de tir arcade.

Game Vibes s'ouvre en plein écran : `Super + F` en fait une fenêtre, et `Super + W` le ferme.

| Touche | Fonction |
| --- | --- |
| Flèches et `Return` | Choisir un jeu |
| `Esc` depuis l'écran titre d'un jeu, ou `Q` pendant qu'il est en pause | Revenir à la liste |
| `N` dans la liste | Commencer un nouveau jeu avec votre [agent](32-ai.md) |
| `V` sur un jeu | L'ouvrir avec la discussion de l'agent à côté et continuer à travailler dessus en direct |

Les jeux que vous créez avec un agent apparaissent ici aussi : choisissez _Make something cool > Game_ dans le panneau des agents et décrivez-en un, ou nommez un jeu déjà présent dans Game Vibes pour continuer à travailler dessus. L'agent le copie dans `~/Games/vibes`, où il vous appartient et où vous pouvez le modifier, et l'ouvre quand il a fini. Vous pouvez faire cette copie vous-même avec `omarchy games vibes copy <game>`.

Un jeu partagé par quelqu'un d'autre s'installe comme un thème : choisissez _Install > Gaming > Game Vibes_ et collez son adresse git, ou exécutez `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ en retire un, et _Update > Game Vibes Games_ récupère les nouvelles versions. Les jeux utilisent la copie de three.js fournie avec Omarchy, donc ils fonctionnent sans connexion.
