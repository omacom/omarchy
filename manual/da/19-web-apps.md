# Webapps

En webapp er et websted i sit eget rammeløse vindue, med sin egen post i Omarchy-menuen og appoversigten og, hvis du har lyst, sin egen genvejstast. Den føles som en app, men det er din browser nedenunder. Omarchy leveres med et sæt af dem, og du kan tilføje ethvert websted.

## Tilføj dine egne

Tilføj en webapp med _Install > Web App_ i Omarchy-menuen (`Super + Space`). Den vil bede dig om appens navn, appens URL og ikonets URL, hvis den ikke selv kan hente ikonet fra webstedet. Du kan få flotte PNG-ikoner til mange populære webapps på [Dashboard Icons](https://dashboardicons.com).

Den vil derefter være tilgængelig via Omarchy-menuen (`Super + Space`). Hvis du vil give den en genvejstast eller ændre en af de eksisterende, skal du gå til _Setup > Keyboard > Keybindings_.

Hvis du vil fjerne en webapp, skal du blot gå til _Remove > Web App_ i Omarchy-menuen.

To ting, du skal vide:

- Det er bedst at logge ind på alle dine konti med en almindelig browser, før du bruger webappsene. Det rammeløse vindue fungerer ikke godt med 1Password, så det er nemmere allerede at være logget ind.
- Når du er i en webapp, kan du kopiere den aktuelle URL til udklipsholderen med `Alt + Shift + L`.

## De webapps, der følger med fra start

| Webapp | Genvejstast | Hvad det er |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` til en ny e-mail) | En e-mailtjeneste, der er et godt alternativ for folk, der er trætte af Gmail, Outlook eller Apple Mail. Den er lavet af [37signals](https://37signals.com/), hvor Omarchy opstod |
| HEY Calendar | `Super + Shift + C` | Kalenderen, der følger med HEY |
| [Basecamp](https://basecamp.com/) | Omarchy-menu | En projektstyringstjeneste, der hjælper små teams med at arbejde hurtigere, med alt samlet ét sted i stedet for en rodebutik af Trello, Slack, Asana, Notion eller hvad som helst. Også lavet af 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Den mest populære AI-chatbot i verden |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI's chatbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | En af de mest populære beskedtjenester i verden. Den åbner med Omarchys WhatsApp Slim-udvidelse, som får den til at følge dit tema og kollapser chatlisten, når vinduet er smalt |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` til et nyt opslag) | Hvor nyhederne bryder ud |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Den mest populære videoplatform i verden |
| [Netflix](https://www.netflix.com/) | Omarchy-menu | Følger med på nye installationer |
| [Zoom](https://zoom.us/) | Omarchy-menu | Det mest populære videochatsystem i USA. Omarchy pakker Zooms webklient ind, og Zoom-mødelinks åbner direkte i den. Møder på 40 minutter kan holdes uden en betalt konto |
| [Discord](https://discord.com/) | Omarchy-menu | Der, hvor de fleste gaming- og open source-fællesskaber holder til, herunder [Omarchys eget](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) er også en webapp, på `Super + Shift + M`. Kinaudgaven erstatter de tjenester, der ikke fungerer i det kinesiske fastland, med lokale tjenester; se [start af apps](10-hotkeys.md#launching-apps).

## Google-apps

Nye installationer leveres med en _Google Services_-starter i Omarchy-menuen. Åbn den, og den bliver erstattet af webappsene nedenfor.

Vælg _Install > Service > Google_ for at tilføje Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets og Slides som webapps. Fjern pakken med _Remove > Service > Google_, eller fjern enkelte apps med _Remove > Web App_. _Remove > Preinstalls_ lader pakken blive liggende.

To af dem har genvejstaster, som åbner webstedet, uanset om du har installeret pakken eller ej: `Super + Shift + Ctrl + G` til Messages og `Super + Shift + P` til Photos.

## Microsoft-apps

Vælg _Install > Service > Microsoft_ for at tilføje Outlook, Word, Excel, PowerPoint, Teams og OneDrive som webapps. Hver app har sin egen starter og åbner direkte med de kommercielle Microsoft 365-URL'er og din eksisterende browserprofil. De åbner i de samme rammeløse vinduer som Omarchys andre webapps; de installerer ikke den separate Teams for Linux-klient.

Fjern pakken med _Remove > Service > Microsoft_, eller fjern enkelte apps med _Remove > Web App_. Du kan også installere kun de apps, du ønsker, via _Install > Web App_.

### Andre Microsoft-clouds og arbejdsprofiler

For en offentlig eller suveræn cloud skal du redigere URL'en på `Exec=`-linjen i den relevante starter under `~/.local/share/applications/`, f.eks. `Microsoft Teams.desktop`, med den URL, som din organisation har oplyst. Skriv ethvert bogstaveligt `%` på den linje som `%%`. Ændringerne træder i kraft ved næste start. Hvis du kører pakkens installationsprogram igen, erstatter det dens startere med standard-URL'erne.

Hvis du vil holde arbejdslogins adskilt, skal du tilføje en browserdatamappe til hver starters `Exec=`-linje:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Erstat eksempelmappen med en absolut sti efter eget valg, og brug den samme sti til alle seks startere for at dele arbejdslogins mellem dem. Webappsene bruger Omarchys valgte understøttede browser og falder tilbage til Chrome og derefter Chromium, når standardbrowseren ikke understøttes.
