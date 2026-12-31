# Navigateurs

Omarchy est livré avec [Google Chrome](https://www.google.com/chrome/) comme navigateur par défaut. `Super + Shift + Return` (ou `Super + Shift + B`) l'ouvre, et `Super + Shift + Alt + B` ouvre une fenêtre privée. Son thème s'accorde avec le reste de votre système, et c'est à l'intérieur de lui que tourne chaque [application web](19-web-apps.md).

![Google Chrome dans le thème Omarchy affichant omarchy.org](images/browsers-chrome.webp)

Chrome s'ouvre directement sur une fenêtre de navigateur : il n'y a ni écran de bienvenue ni invite de connexion, les statistiques d'utilisation et les rapports de plantage ne sont pas envoyés à Google, et les invites relatives à la confidentialité publicitaire sont désactivées. Vous pouvez toujours vous connecter à votre compte Google depuis le bouton de profil quand vous voulez la synchronisation.

Si Chrome n'est pas à votre goût, vous n'êtes pas coincé avec. Dans _Install > Browser_ du menu Omarchy, vous trouverez [Chromium](https://www.chromium.org/) (la version open source brute à partir de laquelle Chrome est construit), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) et [Ladybird](https://ladybird.org/) (Edge uniquement sur les machines x86). Choisissez-en un et Omarchy l'installe, le configure avec des réglages par défaut sensés et lui applique votre thème actuel.

## En faire le navigateur par défaut

Installer un navigateur ne le promeut pas. Pour en changer, allez dans _Setup > Defaults > Browser_ et choisissez-en un. Celui par défaut actuel est marqué d'une coche, et choisir un navigateur que vous n'avez pas encore l'installe d'abord.

Depuis le terminal, ça donne :

```bash
omarchy default browser firefox
```

Lancez-la sans argument et elle vous indique le navigateur par défaut actuel. Cela définit le navigateur par défaut pour tout le système, donc ce ne sont pas seulement les raccourcis clavier d'Omarchy qui suivent. Tout ce qui ouvre un lien, d'une application de discussion à une commande dans le terminal, passe par le navigateur que vous avez choisi.

## Copy URL et Download Video

Les navigateurs de la famille Chromium (Chromium lui-même, Chrome, Edge, Brave et Brave Origin) sont livrés avec trois extensions Omarchy : deux qui sortent du navigateur pour toucher le reste de votre système, et une qui met de l'ordre dans WhatsApp.

**Copy URL** place l'adresse de l'onglet actuel dans votre presse-papiers avec `Alt + Shift + L`. C'est plus rapide que de cliquer dans la barre d'adresse et de copier, et comme ça passe par le presse-papiers du système plutôt que par celui du navigateur, vous recevez une notification Omarchy qui le confirme et l'URL est immédiatement disponible dans [l'historique unifié du presse-papiers](11-unified-clipboard-history.md) et dans toutes les autres applications. Il y a aussi un bouton dans la barre d'outils, si vous préférez cliquer.

**Download Video** récupère la vidéo en cours de lecture sur la page que vous regardez avec `Alt + Shift + D`. Il transmet l'URL à [yt-dlp](https://github.com/yt-dlp/yt-dlp), donc ça marche sur bien plus que YouTube, et le téléchargement atterrit dans `~/Videos`. Une notification suit le téléchargement avec son nom et sa taille, et lit la vidéo quand vous cliquez dessus à la fin. Si le téléchargement échoue, elle explique pourquoi et propose de réessayer. Définissez `OMARCHY_YTDLP_DIR` si vous préférez que les fichiers aillent ailleurs. Consultez la [FAQ](51-faq.md) pour savoir où mettre les variables d'environnement.

Les deux extensions communiquent avec Omarchy via un petit utilitaire qui est installé pour vous en même temps que le navigateur. C'est lui qui permet à la vidéo d'une page web de finir dans votre répertoire personnel et à une URL de finir dans l'historique de votre presse-papiers, ce qu'une extension normale ne peut pas faire toute seule.

**WhatsApp Slim** fait suivre à WhatsApp Web le thème de votre système et replie sa liste de discussions quand la fenêtre est étroite.

Celles-ci sont réservées à la famille Chromium. Firefox et Zen ne les ont pas.

## Firefox et Zen

Firefox et Zen appartiennent à une autre famille, ils ont donc droit à un traitement différent : Omarchy les configure avec des réglages par défaut sensés et les bascule en mode Wayland natif (Wayland est le système d'affichage sur lequel tourne Omarchy), ce qu'il vous faut pour la mise à l'échelle fractionnaire et un défilement fluide au pavé tactile.

Ils n'ont pas les extensions Chromium ci-dessus, et Omarchy ne leur applique pas de thème, donc ces parties de l'expérience, c'est à vous de les configurer.

## Ladybird

Ladybird est un navigateur écrit à partir de zéro, avec son propre moteur plutôt que celui de Chromium ou de Firefox. Il est encore en alpha, donc attendez-vous à des sites qui ne fonctionnent pas encore, et Omarchy l'installe tel quel : aucune extension, aucun thème, aucune politique. Il n'a pas non plus de fenêtre privée, donc `Super + Shift + Alt + B` l'ouvre avec un profil temporaire qui est supprimé quand vous le fermez. Les [applications web](19-web-apps.md) continuent de tourner dans Chrome ou Chromium.

## En supprimer un

N'importe lequel de ces navigateurs, Chrome inclus, peut être retiré dans _Remove > Browser_. Les liens iront alors vers Chrome ou Chromium si l'autre est encore installé.
