# Applications Web

Une application Web est un site web dans sa propre fenêtre sans cadre, avec sa propre entrée dans le menu Omarchy et dans la grille d'applications et, si vous le souhaitez, son propre raccourci clavier. On dirait une application, mais c'est votre navigateur en dessous. Omarchy en livre un ensemble, et vous pouvez ajouter n'importe quel site.

## Ajouter les vôtres

Ajoutez une application Web via _Installer > Application Web_ dans le menu Omarchy (`Super + Space`). Il vous demandera le nom de l'application, l'URL de l'application et l'URL de l'icône, s'il ne peut pas récupérer l'icône depuis le site lui-même. Vous trouverez d'excellentes icônes PNG pour de nombreuses applications Web populaires sur [Dashboard Icons](https://dashboardicons.com).

Elle sera ensuite accessible via le menu Omarchy (`Super + Space`). Pour lui attribuer un raccourci clavier, ou en modifier un existant, allez dans _Configuration > Clavier > Raccourcis clavier_.

Si vous souhaitez supprimer une application Web, allez simplement dans _Supprimer > Application Web_ dans le menu Omarchy.

Deux choses à savoir :

- Il vaut mieux vous connecter à tous vos comptes avec un navigateur classique avant d'utiliser les applications Web. La fenêtre sans cadre fonctionne mal avec 1Password, donc c'est plus simple d'être déjà connecté.
- Lorsque vous êtes dans une application Web, vous pouvez copier l'URL actuelle dans le presse-papiers avec `Alt + Shift + L`.

## Les applications Web installées par défaut

| Application Web | Raccourci clavier | Ce que c'est |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pour un nouvel e-mail) | Un service de messagerie qui est une excellente alternative pour les personnes fatiguées de Gmail, Outlook ou Apple Mail. Il est conçu par [37signals](https://37signals.com/), là où Omarchy a vu le jour |
| HEY Calendar | `Super + Shift + C` | Le calendrier fourni avec HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Un service de gestion de projet qui aide les petites équipes à avancer plus vite, avec tout au même endroit au lieu d'un mélange disparate de Trello, Slack, Asana, Notion ou autre. Également conçu par 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Le chatbot IA le plus populaire au monde |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Le chatbot de xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | L'un des services de messagerie les plus populaires au monde. Il s'ouvre avec l'extension WhatsApp Slim d'Omarchy, qui lui fait suivre votre thème et replie la liste des discussions lorsque la fenêtre est étroite |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pour une nouvelle publication) | Là où l'actualité éclate |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | La plateforme vidéo la plus populaire au monde |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Inclus sur les nouvelles installations |
| [Zoom](https://zoom.us/) | Menu Omarchy | Le système de visioconférence le plus populaire aux États-Unis. Omarchy encapsule le client Web de Zoom, et les liens de réunion Zoom s'ouvrent directement dedans. Des réunions de 40 minutes peuvent être organisées sans compte payant |
| [Discord](https://discord.com/) | Menu Omarchy | Là où se retrouvent la plupart des communautés de jeux et d'open source, y compris [celle d'Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) est aussi une application Web, sur `Super + Shift + M`. L'édition pour la Chine remplace les services qui ne fonctionnent pas en Chine continentale par des services locaux ; voir [lancement des applications](10-hotkeys.md#launching-apps).

## Applications Microsoft

Sélectionnez _Installer > Service > Microsoft_ pour ajouter Outlook, Word, Excel, PowerPoint, Teams et OneDrive comme applications Web. Chaque application a son propre lanceur et s'ouvre directement, en utilisant les URL commerciales de Microsoft 365 et votre profil de navigateur existant. Elles s'ouvrent dans les mêmes fenêtres sans cadre que les autres applications Web d'Omarchy ; elles n'installent pas le client Teams for Linux séparé.

Supprimez l'ensemble avec _Supprimer > Service > Microsoft_, ou supprimez des applications individuelles avec _Supprimer > Application Web_. Vous pouvez aussi installer uniquement les applications que vous voulez via _Installer > Application Web_.

### Autres clouds Microsoft et profils professionnels

Pour un cloud gouvernemental ou souverain, modifiez l'URL sur la ligne `Exec=` dans le lanceur concerné sous `~/.local/share/applications/`, tel que `Microsoft Teams.desktop`, en utilisant l'URL fournie par votre organisation. Écrivez tout `%` littéral dans cette ligne sous la forme `%%`. Les modifications s'appliquent au prochain lancement. Réexécuter l'installateur de l'ensemble remplace ses lanceurs par les URL par défaut.

Pour séparer les connexions professionnelles, ajoutez un répertoire de données du navigateur à la ligne `Exec=` de chaque lanceur :

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Remplacez le répertoire d'exemple par un chemin absolu de votre choix et utilisez le même chemin pour les six lanceurs afin de partager les connexions professionnelles entre eux. Les applications Web utilisent le navigateur pris en charge sélectionné par Omarchy, avec Chrome puis Chromium en solution de repli lorsque le navigateur par défaut n'est pas pris en charge.
