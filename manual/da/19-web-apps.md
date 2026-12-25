# Webapps

En webapp er et website i sit eget vindue uden ramme, med sin egen post i Omarchy-menuen og app-oversigten og, hvis du vil, sin egen genvejstast. Den føles som en app, men det er din browser nedenunder. Omarchy leveres med et sæt af dem, og du kan tilføje ethvert site.

## Tilføj din egen

Tilføj en webapp med _Install > Web App_ i Omarchy-menuen (`Super + Space`). Den beder dig om appnavnet, app-URL'en og ikon-URL'en, hvis den ikke selv kan hente ikonet fra sitet. Du kan få gode PNG-ikoner til mange populære webapps på [Dashboard Icons](https://dashboardicons.com).

Den er derefter tilgængelig via Omarchy-menuen (`Super + Space`). For at give den en genvejstast eller ændre en af de eksisterende skal du gå til _Setup > Keyboard > Keybindings_.

Hvis du vil fjerne en webapp, skal du blot gå til _Remove > Web App_ i Omarchy-menuen.

To ting, du skal vide:

- Det er bedst at logge ind på alle dine konti med en almindelig browser, før du bruger webappene. Vinduet uden ramme fungerer ikke godt med 1Password, så det er nemmere allerede at være logget ind.
- Når du er i en webapp, kan du kopiere den aktuelle URL til udklipsholderen med `Alt + Shift + L`.

## De webapps, der er installeret fra start

| Webapp | Genvejstast | Hvad det er |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` til en ny e-mail) | En e-mailtjeneste, der er et godt alternativ for folk, der er trætte af Gmail, Outlook eller Apple Mail. Den er lavet af [37signals](https://37signals.com/), hvor Omarchy opstod |
| HEY Calendar | `Super + Shift + C` | Kalenderen, der følger med HEY |
| [Basecamp](https://basecamp.com/) | Omarchy-menuen | En projektstyringstjeneste, der hjælper små teams med at arbejde hurtigere, med alt samlet ét sted i stedet for et virvar af Trello, Slack, Asana, Notion eller hvad som helst. Også lavet af 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Verdens mest populære AI-chatbot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI's chatbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | En af verdens mest populære beskedtjenester. Den åbner med Omarchy's WhatsApp Slim-udvidelse, som får den til at følge dit tema og folder chatlisten sammen, når vinduet er smalt |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-menuen | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` til et nyt opslag) | Hvor nyhederne bryder frem |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Verdens mest populære videoplatform |
| [Netflix](https://www.netflix.com/) | Omarchy-menuen | Inkluderet på nye installationer |
| [Zoom](https://zoom.us/) | Omarchy-menuen | Det mest populære videochatsystem i USA. Omarchy pakker Zooms webklient ind, og Zoom-mødelinks åbner direkte i den. Møder på 40 minutter kan holdes uden en betalende konto |
| [Discord](https://discord.com/) | Omarchy-menuen | Hvor de fleste gaming- og open source-fællesskaber holder til, herunder [Omarchy's eget](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) er også en webapp, på `Super + Shift + M`. Kina-udgaven bytter de tjenester, der ikke virker i Fastlandskina, ud med lokale; se [start af apps](10-hotkeys.md#launching-apps).

## Microsoft-apps

Vælg _Install > Service > Microsoft_ for at tilføje Outlook, Word, Excel, PowerPoint, Teams og OneDrive som webapps. Hver app har sin egen starter og åbner direkte ved hjælp af de kommercielle Microsoft 365-URL'er og din eksisterende browserprofil. De åbner i de samme vinduer uden ramme som Omarchy's andre webapps; de installerer ikke den separate Teams for Linux-klient.

Fjern pakken med _Remove > Service > Microsoft_, eller fjern enkelte apps med _Remove > Web App_. Du kan også installere kun de apps, du vil have, via _Install > Web App_.

### Andre Microsoft-clouds og arbejdsprofiler

For en offentlig eller suveræn cloud skal du redigere URL'en på `Exec=`-linjen i den relevante starter under `~/.local/share/applications/`, f.eks. `Microsoft Teams.desktop`, med den URL, din organisation har leveret. Skriv ethvert bogstaveligt `%` på den linje som `%%`. Ændringer træder i kraft ved næste start. Hvis du kører pakkeinstallationsprogrammet igen, erstatter det dets startere med standard-URL'erne.

For at holde arbejdslogins adskilt skal du tilføje en browserdatamappe til hver starters `Exec=`-linje:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Erstat eksempelmappen med en absolut sti efter eget valg, og brug den samme sti til alle seks startere for at dele arbejdslogins mellem dem. Webappene bruger Omarchy's valgte understøttede browser og falder tilbage til Chrome og derefter Chromium, når standardbrowseren ikke understøttes.
