# Applications web

Une application web est un site web dans sa propre fenêtre sans cadre, avec sa propre entrée dans le menu Omarchy et la grille d'applications et, si vous le souhaitez, son propre raccourci clavier. On dirait une application, mais c'est votre navigateur en dessous. Omarchy en fournit un ensemble, et vous pouvez ajouter n'importe quel site.

## Ajouter les vôtres

Ajoutez une application web en utilisant _Installer > Application web_ dans le menu Omarchy (`Super + Space`). Il vous demandera le nom de l'application, l'URL de l'application et l'URL de l'icône, s'il ne peut pas récupérer l'icône depuis le site lui-même. Vous pouvez trouver d'excellentes icônes PNG pour de nombreuses applications web populaires sur [Dashboard Icons](https://dashboardicons.com).

Elle sera ensuite accessible via le menu Omarchy (`Super + Space`). Pour lui donner un raccourci clavier, ou en modifier un existant, allez dans _Configuration > Clavier > Raccourcis clavier_.

Si vous souhaitez supprimer une application web, allez simplement dans _Supprimer > Application web_ dans le menu Omarchy.

Deux choses à savoir :

- Il vaut mieux vous connecter à tous vos comptes avec un navigateur classique avant d'utiliser les applications web. La fenêtre sans cadre fonctionne mal avec 1Password, il est donc plus simple d'être déjà connecté.
- Quand vous êtes dans une application web, vous pouvez copier l'URL actuelle dans le presse-papiers avec `Alt + Shift + L`.

## Les applications web installées par défaut

| Application web | Raccourci clavier | Ce que c'est |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pour un nouvel e-mail) | Un service d'e-mail qui est une excellente alternative pour les personnes fatiguées de Gmail, Outlook ou Apple Mail. Il est créé par [37signals](https://37signals.com/), là où Omarchy a vu le jour |
| HEY Calendar | `Super + Shift + C` | Le calendrier fourni avec HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Un service de gestion de projet qui aide les petites équipes à avancer plus vite, avec tout au même endroit au lieu d'un méli-mélo de Trello, Slack, Asana, Notion ou je ne sais quoi. Également créé par 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Le chatbot d'IA le plus populaire au monde |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Le chatbot de xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | L'un des services de messagerie les plus populaires au monde. Il s'ouvre avec l'extension WhatsApp Slim d'Omarchy, qui lui fait suivre votre thème et réduit la liste des discussions lorsque la fenêtre est étroite |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pour une nouvelle publication) | Là où l'actualité tombe |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | La plateforme vidéo la plus populaire au monde |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Inclus sur les nouvelles installations |
| [Zoom](https://zoom.us/) | Menu Omarchy | Le système de visioconférence le plus populaire aux États-Unis. Omarchy encapsule le client web de Zoom, et les liens de réunion Zoom s'ouvrent directement dedans. Des réunions de 40 minutes peuvent être organisées sans compte payant |
| [Discord](https://discord.com/) | Menu Omarchy | Là où se retrouvent la plupart des communautés de gaming et d'open source, y compris [celle d'Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) est aussi une application web, sur `Super + Shift + M`. L'édition pour la Chine remplace les services qui ne fonctionnent pas en Chine continentale par des services locaux ; voir [lancement d'applications](10-hotkeys.md#launching-apps).

## Applications Microsoft

Sélectionnez _Installer > Service > Microsoft_ pour ajouter Outlook, Word, Excel, PowerPoint, Teams et OneDrive en tant qu'applications web. Chaque application a son propre lanceur et s'ouvre directement, en utilisant les URL commerciales de Microsoft 365 et votre profil de navigateur existant. Elles s'ouvrent dans les mêmes fenêtres sans cadre que les autres applications web d'Omarchy ; elles n'installent pas le client Teams for Linux séparé.

Supprimez le pack avec _Supprimer > Services > Microsoft_, ou supprimez des applications individuelles avec _Supprimer > Application web_. Vous pouvez aussi installer uniquement les applications que vous voulez via _Installer > Application web_.

### Autres clouds Microsoft et profils professionnels

Pour un cloud gouvernemental ou souverain, modifiez l'URL sur la ligne `Exec=` dans le lanceur concerné sous `~/.local/share/applications/`, comme `Microsoft Teams.desktop`, en utilisant l'URL fournie par votre organisation. Écrivez tout `%` littéral sur cette ligne sous la forme `%%`. Les modifications s'appliquent au prochain lancement. Relancer l'installateur du pack remplace ses lanceurs par les URL par défaut.

Pour garder les connexions professionnelles séparées, ajoutez un répertoire de données de navigateur à la ligne `Exec=` de chaque lanceur :

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Remplacez le répertoire d'exemple par un chemin absolu de votre choix et utilisez le même chemin pour les six lanceurs afin de partager les connexions professionnelles entre eux. Les applications web utilisent le navigateur pris en charge sélectionné par Omarchy, avec Chrome puis Chromium en solution de repli lorsque le navigateur par défaut n'est pas pris en charge.
