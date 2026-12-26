# Installation et suppression de logiciels

Omarchy est basé sur Arch, qui dispose d'une incroyable quantité de logiciels empaquetés et prêts à installer. Il y a deux sources : les dépôts officiels d'Arch, et l'Arch User Repository (AUR), où la communauté empaquette presque tout le reste.

Tout passe par le menu Omarchy (`Super + Space`) :

| Vous voulez | Menu | Terminal |
| --- | --- | --- |
| Installer un paquet officiel | _Installer > Paquet_ | `omarchy pkg add [package]` |
| Installer depuis l'AUR | _Installer > AUR_ | |
| Supprimer un paquet | _Supprimer > Paquet_ | `omarchy pkg drop [package]` |

Chaque entrée du menu ouvre une liste de paquets et la filtre de manière approximative au fur et à mesure que vous tapez. Pour supprimer une application que vous voyez dans la grille d'applications, il y a un moyen plus rapide : voir [désinstaller une application](#uninstalling-an-app). Supprimer un paquet supprime aussi les fichiers de configuration à l'échelle du système qu'il a installés et toutes les dépendances installées automatiquement dont aucun autre paquet n'a besoin. Vos propres réglages, dans votre répertoire personnel, restent en place.

Gardez simplement à l'esprit que l'AUR n'est pas contrôlé par l'équipe Arch. C'est comme RubyGems ou npm. N'importe qui peut y publier.

Le menu _Installer_ propose aussi des installeurs en un clic pour les choix les plus courants, configurés pour s'intégrer à Omarchy : voir [navigateurs](18-browsers.md), [outils de développement](31-development-tools.md), [IA](32-ai.md), [applications et services commerciaux](22-commercial-apps-services.md), [applications web](19-web-apps.md) et [jeux](23-gaming.md). Pour vous débarrasser des logiciels fournis avec Omarchy, voir [la FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy n'installe pas Flatpak par défaut, car presque tout existe déjà sous forme de paquet Arch ou AUR, et ces paquets sont maintenus à jour par la même mise à jour que le reste du système. Mais certaines applications n'existent que sous forme de Flatpak, et l'ajouter ne demande qu'une seule commande :

```
omarchy install flatpak
```

Après cela, `flatpak install` fonctionne comme partout ailleurs, et les applications apparaissent dans le menu Omarchy et dans la grille d'applications, à côté de tout le reste. Les mises à jour propres à Omarchy ne les touchent pas, alors lancez vous-même `flatpak update` de temps en temps. NVIDIA GeForce NOW, sous _Installer > Jeux_, est fourni sous forme de Flatpak et configure tout cela pour vous.

## AppImages

Une AppImage est un fichier unique qui contient toute l'application. Il n'y a rien à installer : rendez-le exécutable et lancez-le.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

S'il se plaint au sujet de FUSE, lancez-le en ajoutant `--appimage-extract-and-run`, ou installez la pièce qui lui manque avec `omarchy pkg add fuse2`.

Elle n'apparaîtra ni dans le menu Omarchy ni dans la grille d'applications, et elle se met à jour toute seule ou ne se met pas à jour du tout. Si la même application est disponible dans l'AUR, c'est généralement la meilleure solution.

## Désinstaller une application

Le moyen le plus rapide de supprimer une application est de passer par la grille d'applications (`Super + Alt + Space`) : faites un clic droit sur l'application, ou sélectionnez-la et appuyez sur `Delete`. Cela fonctionne, qu'elle provienne d'un paquet, d'un Flatpak ou qu'il s'agisse de l'une de vos [applications web](19-web-apps.md).

La plupart de ce que vous installez via le menu _Installer_ a une entrée correspondante sous _Supprimer_, et _Supprimer > Paquet_ s'occupe de tout le reste. La désinstallation d'une application demande votre mot de passe et vous indique quand elle a disparu.
