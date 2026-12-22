# Image de marque

L'écran de veille et l'écran À propos affichent tous deux le logo Omarchy, dessiné en caractères textuels. Vous pouvez le remplacer par le logo de votre entreprise, votre propre création ou quelques mots. Les deux se modifient sous _Apparence > Image de marque_ dans le menu Omarchy (`Super + Space`).

### Écran de veille

Modifiez le logo de l'écran de veille sous _Apparence > Image de marque > Écran de veille_. C'est un logo ASCII, vous pouvez donc modifier le texte directement, mais vous pouvez aussi lui fournir une image png ou svg, et Omarchy la convertit en ASCII. Le rendu est plutôt cool.

![L'écran de veille animant le logo Omarchy en caractères textuels](images/branding-screensaver.webp)

Ce menu comporte trois entrées :

- **Modifier le texte** ouvre `~/.config/omarchy/branding/screensaver.txt` dans votre éditeur. Tapez ou collez ce que vous voulez : de l'art ASCII, votre nom, un gros mot. Enregistrez et quittez, et l'écran de veille se lance immédiatement pour que vous puissiez le voir.
- **Définir à partir d'une image** ouvre un sélecteur de fichier pour un png ou un svg, le convertit en ASCII et vous montre le résultat. Les logos avec une silhouette nette fonctionnent bien mieux que les photos.
- **Restaurer par défaut** remet le logo Omarchy en place.

### Écran À propos

Les trois mêmes options se trouvent sous _Apparence > Image de marque > À propos_ pour l'écran _À propos_ que vous obtenez depuis le menu Omarchy, et elles fonctionnent de manière identique. Le fichier est `~/.config/omarchy/branding/about.txt`, et la fenêtre À propos s'affiche après chaque modification. La création À propos est convertie à une taille plus petite que celle de l'écran de veille, puisqu'elle doit tenir dans une fenêtre plutôt que remplir votre écran.

Pendant que la fenêtre est ouverte, une bande de lumière blanche éclatante balaie la création toutes les quelques secondes. Votre propre création y a droit aussi, tant que chaque caractère qu'elle contient fait une colonne de large, ce qui est le cas de tout ce que produit _Définir à partir d'une image_. Une création composée d'emoji ou de caractères double largeur reste immobile, et l'écran fait de même si vous conservez votre propre configuration fastfetch. C'est voulu, pas un bug.

![L'écran À propos avec le logo Omarchy à côté des détails matériels et logiciels](images/branding-about.webp)

### Convertir des images vous-même

Les deux options _Définir à partir d'une image_ ne font qu'appeler `omarchy transcode ascii`, que vous pouvez exécuter directement si vous voulez contrôler la conversion :

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Elle accepte `--width` et `--height` en colonnes et lignes de terminal, un `--mode` valant soit `braille` (par défaut, et bien plus fin) soit `block`, un pourcentage `--threshold` pour décider quels pixels font partie du logo, et `--invert` lorsque votre logo est clair sur fond sombre. Si une conversion donne une masse informe, le seuil est généralement le réglage à ajuster.

### Des mots à la place d'un logo

`omarchy ascii` dessine du texte en Delta Corps Priest 1, la police FIGlet dans laquelle le logotype Omarchy lui-même est dessiné, de sorte qu'un écran de veille peut dire quelque chose plutôt que montrer une image :

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Elle prend le texte en arguments, ou le lit depuis un pipe lorsqu'on ne lui en donne aucun. La police ne contient que des lettres et des espaces, ni chiffres ni ponctuation, donc tout le reste est laissé de côté, et la commande vous indique quels caractères elle a abandonnés.
