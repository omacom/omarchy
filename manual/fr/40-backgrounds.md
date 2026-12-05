# Arrière-plans

Chaque thème est livré avec son propre ensemble d'arrière-plans. Appuyez sur `Super + Ctrl + W` pour choisir parmi ceux de votre thème actuel. Un thème sans arrière-plans propres en reçoit un dessiné à partir de ses couleurs : le logo Omarchy dans la couleur d'accentuation du thème sur sa couleur d'arrière-plan.

## Ajouter les vôtres

Les arrière-plans supplémentaires sont conservés par thème, donc celui que vous ajoutez n'apparaît qu'avec le thème auquel vous l'avez ajouté. Pour en ajouter un :

1. Allez dans _Install > Style > Background_ dans le menu Omarchy (`Super + Space`). Cela ouvre le dossier où sont stockés les arrière-plans de votre thème actuel.
2. Appuyez sur `Super + Shift + F` pour lancer un autre gestionnaire de fichiers, trouvez votre arrière-plan et copiez-le dedans.
3. Appuyez sur `Super + Ctrl + W`, et il figurera parmi les choix.

Ajouter le vôtre à un thème qui n'en avait aucun remplace l'arrière-plan dessiné avec le logo.

Vous trouverez une immense collection d'arrière-plans cools et soigneusement sélectionnés dans [dharmx/walls](https://github.com/dharmx/walls).

## Arrière-plans vidéo

Les arrière-plans peuvent être des vidéos aussi bien que des images fixes. Déposez un fichier `mp4`, `m4v`, `mov`, `webm`, `mkv` ou `avi` dans le même dossier et il apparaîtra aux côtés des images.

Les vidéos sont lues par le moteur de fond d'écran OWE. Il décode la vidéo une seule fois pour tous les moniteurs, diffuse son son via la sortie audio par défaut et arrête la lecture dès que rien ne peut la voir. Un fond d'écran vidéo reste malgré tout bien plus énergivore qu'un fond d'écran fixe.

L'écran de verrouillage affiche une image fixe d'un arrière-plan vidéo, de la même manière qu'il affiche une image fixe d'un GIF animé.

## Intros et boucles

Un thème peut associer à un arrière-plan fixe deux types de vidéos complémentaires. Aucune des deux n'apparaît dans le sélecteur d'arrière-plan.

| | Intro | Boucle |
| --- | --- | --- |
| Ce que c'est | Une courte vidéo lue une seule fois, puis retour à l'image fixe | Une version discrète de la même image qui bouge en continu, affichée à la place de l'image fixe |
| Fichier pour `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Quand elle est lue | Au démarrage, lors du passage à un thème avec cet arrière-plan sélectionné, et lors du choix de cet arrière-plan. Pas lors de l'actualisation d'un thème. | Tout le temps, après l'intro s'il y en a une. Sur batterie, l'image fixe s'affiche à la place, et la boucle revient dès que vous branchez l'appareil. |

Choisir _Appearance > Animations Off_ désactive à la fois les intros et les boucles, et Omarchy le fait par défaut dans une machine virtuelle. Pour désactiver uniquement les intros, exécutez `omarchy theme bg intro toggle`.
