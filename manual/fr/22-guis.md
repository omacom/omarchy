# GUIs

## Files

Files (Folio) est le gestionnaire de fichiers graphique. `Super + Shift + F` l'ouvre, et `Super + Shift + Alt + F` l'ouvre dans le répertoire où se trouve votre terminal, ce qui évite pas mal de clics. `Ctrl + L` vous permet de saisir un chemin, et appuyer sur `Space` sur n'importe quel fichier l'affiche en aperçu plein format sans l'ouvrir.

Branchez une clé USB ou une carte SD et elle est montée automatiquement, elle apparaît donc simplement dans la barre latérale. Pour tout ce qui est plus avancé — formater un disque, vérifier l'état de santé SMART, créer des partitions — lancez _Disks_ depuis le lanceur d'applications (`Super + Space`).

Un disque chiffré demande son mot de passe lorsqu'il est branché. Pour qu'un disque se déverrouille tout seul, ajoutez-lui un fichier de clé avec `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` et placez ce fichier de clé dans `~/.config/omarchy/drive-keys/<UUID>`, nommé d'après l'UUID que `lsblk -dno UUID /dev/sdX1` affiche pour la partition chiffrée, et lisible uniquement par vous (`chmod 600`). Si ce fichier de clé est absent ou refusé, le mot de passe vous est demandé comme d'habitude.

Le double-clic suit des choix par défaut sensés : les images, les vidéos et la musique s'ouvrent dans Omaview, les PDF dans Document Viewer, le Markdown dans Omawrite, et le texte brut dans votre éditeur, Plain sauf si vous en choisissez un autre sous _Setup > Defaults > Editor_.

## Disktree

Lorsque le disque se remplit et que vous n'avez aucune idée de ce qui le dévore, lancez [Disktree](https://github.com/tobi/disktree) depuis le lanceur d'applications (`Super + Space`). Il affiche une carte proportionnelle graphique de votre répertoire personnel. Les blocs les plus grands occupent plus d'espace ; parcourez les répertoires au clavier ou à la souris, marquez ce qui doit disparaître, et vérifiez vos sélections avant de supprimer quoi que ce soit. Lancez `disktree --disk` pour analyser le disque entier.

## Obsidian

[Obsidian](https://obsidian.md/) est une application de prise de notes gratuite et hautement extensible qui utilise de simples fichiers Markdown pour le stockage.

Obsidian est gratuit pour tous les usages, y compris l'usage personnel, commercial et à but non lucratif.

Obsidian propose également un [module complémentaire commercial pour la synchronisation](https://obsidian.md/sync) avec les applications mobiles sur iOS et Android. (https://obsidian.md/pricing).

Vous lancez Obsidian avec `Super + Shift + O`. Pour utiliser la synchronisation du thème, vous devez sélectionner le thème `Omarchy` dans les paramètres.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) est la propre application d'écriture Markdown ultra simple d'Omarchy. Ni coffres, ni extensions, juste vous et les mots.

Vous lancez Omawrite avec `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) est le propre éditeur de texte ultra simple d'Omarchy pour les fichiers de configuration, avec des touches habituelles comme `Ctrl + S`, `Ctrl + Z` et `Ctrl + F`. C'est l'éditeur par défaut sur les nouvelles installations, donc c'est lui qui ouvre les fichiers de configuration et de texte sauf si vous en choisissez un autre sous _Setup > Defaults > Editor_.

Vous lancez Plain avec `Super + Shift + N`, ou sous le nom _Text Editor_ via le lanceur d'applications (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) crée des images, des clips vidéo et des chansons sur votre propre machine avec les [modèles locaux](17-ai.md#local-models) d'Omarchy. Décrivez une image et regardez-la apparaître, puis modifiez-la en disant ce qui doit changer.

Vous lancez Fantasi via le lanceur d'applications (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) joue de la musique sans fin dans le genre que vous choisissez, créée sur votre propre machine par le modèle musical local.

Vous lancez Flowtunes via le lanceur d'applications (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) est un outil d'édition d'image basique qui est excellent pour recadrer, redimensionner et autres manipulations de base. N'attendez pas pour autant une alternative à Photoshop. Mais il a quand même une baguette magique et des calques !

Vous lancez Pinta via le lanceur d'applications (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) est une application de thèmes qui peut extraire les couleurs d'une image d'arrière-plan et les transformer en un thème complet et cohérent. C'est le moyen le plus simple de [créer votre propre thème](43-making-your-own-theme.md).

Vous lancez Aether via le lanceur d'applications (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) vous permet d'envoyer des fichiers à d'autres appareils sur le même réseau qui exécutent l'application, comme AirDrop d'Apple. Mais il est multiplateforme, vous pouvez donc envoyer des fichiers vers et depuis Windows, macOS, Android, iOS et, bien sûr, Linux.

Vous pouvez ouvrir le menu Share sur `Super + Ctrl + S` ou sous _Trigger > Share_ dans le menu Omarchy. Il vous propose quatre options :

- **Clipboard** envoie ce que vous avez copié sous forme de fichier texte. Parfait pour mettre un lien ou un extrait sur votre téléphone sans vous envoyer un e-mail à vous-même.
- **File** ouvre un sélecteur de fichiers où vous pouvez en sélectionner plusieurs à la fois.
- **Folder** envoie un répertoire entier.
- **Receive** ouvre LocalSend proprement dit pour qu'un autre appareil puisse vous envoyer quelque chose.

La même chose fonctionne depuis le terminal avec `omarchy share clipboard`, `omarchy share file [path]` et `omarchy share folder [path]`. Omettez le chemin et vous obtenez le sélecteur.

Vous pouvez aussi envoyer directement depuis le gestionnaire de fichiers : faites un clic droit sur n'importe quelle sélection dans Files et partagez-la avec LocalSend.

Le pare-feu d'Omarchy est fermé par défaut, sauf pour le port de LocalSend, donc cela fonctionne dès l'installation sur un système fraîchement installé. Voir [sécurité](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) est une suite bureautique complète avec traitement de texte, tableur, présentations, application de dessin, et plus encore. Elle est compatible avec les fichiers de Microsoft Office, c'est donc un excellent moyen de pouvoir ouvrir ces documents Word.

Vous lancez LibreOffice via le lanceur d'applications (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) est la propre application de présentation ultra simple d'Omarchy. Votre présentation est un seul fichier Markdown avec ses images et vidéos à côté : écrivez chaque diapositive sous un aperçu en direct, faites glisser les diapositives dans l'ordre, puis présentez en plein écran ou exportez en PDF et PowerPoint. Elle récupère même votre thème Omarchy.

Vous lancez Hype via le lanceur d'applications (`Super + Space`). Appuyez sur `?` à l'intérieur pour voir tous les raccourcis.

## Signed

[Signed](https://github.com/omacom/signed) est le propre moyen ultra simple d'Omarchy pour signer des PDF et les remplir. Placez votre signature enregistrée, du texte et la date du jour où vous le voulez sur une page, puis enregistrez une copie signée à côté de l'original. Voir [Remplir des PDF](27-filling-out-pdfs.md) pour savoir comment faire.

Vous lancez Signed via le lanceur d'applications (`Super + Space`), ou ouvrez un PDF avec lui depuis le gestionnaire de fichiers.

## Game Vibes

Game Vibes, dans le lanceur d'applications (`Super + Space`), est l'endroit où vivent les petits jeux d'Omarchy : Checkmate, un jeu d'échecs 3D contre un ami ou l'adversaire intégré ; Cards, le solitaire Klondike ; Death Wish, un jeu de plateforme au pixel près composé de dix salles pleines de pics et de scies ; et Neon Swarm, un jeu de tir arcade. Chacun est une seule page web qui suit votre thème. Choisissez-en un avec les flèches et `Enter`, et revenez à la liste avec `Esc` depuis l'écran titre d'un jeu ou `Q` lorsqu'il est en pause. Il s'ouvre en plein écran : `Super + F` en fait une fenêtre, et `Super + W` le ferme. Appuyez sur `N` dans la liste pour commencer une nouvelle partie avec votre agent, ou sur `V` sur un jeu pour l'ouvrir avec la discussion de l'agent à côté et continuer à travailler dessus en direct.

Les jeux que vous créez avec un agent apparaissent ici aussi : choisissez _Make something cool → Game_ dans le panneau des agents et décrivez-en un, ou nommez un jeu déjà dans Game Vibes pour continuer à travailler dessus. L'agent le copie dans `~/Games/vibes`, où il vous appartient et où vous pouvez le modifier, et l'ouvre lorsqu'il a terminé. Vous pouvez faire cette copie vous-même avec `omarchy games vibes copy <game>`. Un jeu partagé par quelqu'un d'autre s'installe comme un thème : choisissez _Install > Gaming > Game Vibes_ et collez son adresse git, ou lancez `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ en retire un, et _Update > Game Vibes Games_ récupère les nouvelles versions. Les jeux utilisent la copie de three.js fournie avec Omarchy, ils fonctionnent donc sans connexion.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) est la propre calculatrice ultra simple d'Omarchy, qui s'ouvre dans une fenêtre flottante.

Vous lancez Omacalc avec `Super + Shift + Q` (ou la touche calculatrice, si votre clavier en possède une).

## Signal

[Signal](https://signal.org/) est le pionnier de la messagerie chiffrée E2E, et une excellente option de communication pour quiconque préfère ne pas passer par l'un des grands conglomérats technologiques.

Vous lancez Signal avec `Super + Shift + G`. Il ne fait pas partie de l'installation de base, donc la première fois que vous utilisez ce raccourci, Omarchy vous proposera de l'installer pour vous (il se trouve aussi sous _Install > Service_ dans le menu Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) est le propre visionneur d'images et lecteur multimédia ultra simple d'Omarchy : une seule fenêtre pour vos photos, vidéos et votre musique. Ouvrez une photo et les touches fléchées parcourent le reste de son dossier, `N` et `P` le font pour n'importe quel contenu, et `Ctrl + M` affiche tout le dossier sous forme de grille. Il affiche aussi les photos HEIC, AVIF et JPEG XL, et reprend là où vous vous étiez arrêté pour tout contenu long.

Appuyez sur `F` pour le plein écran, `E` pour modifier une image dans Omasnap ou raccourcir une vidéo dans Omacut, `Ctrl + P` pour imprimer une image, et `Delete` pour déplacer un fichier vers la corbeille (`Ctrl + Z` le ramène). Appuyez sur `?` à l'intérieur pour voir tous les raccourcis.

Vous lancez Omaview sous le nom _Media Viewer_ via le lanceur d'applications (`Super + Space`), ou double-cliquez simplement sur une image, une vidéo ou une chanson dans le gestionnaire de fichiers.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) est le propre outil de découpage vidéo ultra simple d'Omarchy. Quand tout ce dont vous avez besoin est de couper le début et la fin d'un clip, il vaut bien mieux que de lancer un éditeur vidéo complet.

Vous lancez Omacut via le lanceur d'applications (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) est le propre enregistreur webcam ultra simple d'Omarchy. Choisissez votre caméra et votre microphone une fois, puis appuyez sur `Space` pour enregistrer, et à nouveau pour mettre en pause et reprendre la même prise. Il enregistre toujours à la résolution la plus élevée de votre caméra, avec un indicateur de niveau du microphone en direct pour que vous puissiez vérifier vos niveaux avant de commencer.

Arrêtez la prise et elle s'ouvre immédiatement dans un éditeur intégré. Double-cliquez sur un clip pour le diviser, faites glisser les poignées pour raccourcir chaque morceau, et supprimez les parties dont vous ne voulez pas. Enregistrez-le ensuite au format MP4. Votre enregistrement original est conservé jusqu'à ce que vous le jetiez, vous pouvez donc toujours revenir et le découper différemment.

Vous lancez Monologue via le lanceur d'applications (`Super + Space`).
