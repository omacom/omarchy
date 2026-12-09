# Webapps

En webapp er et websted i sit eget rammeløse vindue, med sin egen post i Omarchy-menuen og apps-oversigten og, hvis du vil, sin egen genvejstast. Den føles som en app, men det er din browser nedenunder. Omarchy leveres med et sæt af dem, og du kan tilføje ethvert websted.

## Tilføj dine egne

Tilføj en webapp ved hjælp af _Installer > Webapp_ i Omarchy-menuen (`Super + Space`). Den vil bede dig om appens navn, appens URL og ikonets URL, hvis den ikke selv kan hente ikonet fra webstedet. Du kan finde flotte PNG-ikoner til mange populære webapps på [Dashboard Icons](https://dashboardicons.com).

Den vil derefter være tilgængelig via Omarchy-menuen (`Super + Space`). For at give den en genvejstast eller ændre en af de eksisterende skal du gå til _Opsætning > Tastatur > Genvejstaster_.

Hvis du ønsker at fjerne en webapp, skal du blot gå til _Fjern > Webapp_ i Omarchy-menuen.

To ting, du skal vide:

- Det er bedst at logge ind på alle dine konti ved hjælp af en almindelig browser, før du bruger webappsene. Det rammeløse vindue fungerer ikke godt med 1Password, så det er nemmere at være logget ind på forhånd.
- Når du er i en webapp, kan du kopiere den aktuelle URL til udklipsholderen ved hjælp af `Alt + Shift + L`.

## Webappsene, der følger med fra start

| Webapp | Genvejstast | Hvad det er |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` for en ny e-mail) | En e-mailtjeneste, der er et fremragende alternativ til folk, der er trætte af Gmail, Outlook eller Apple Mail. Den er lavet af [37signals](https://37signals.com/), hvor Omarchy opstod |
| HEY Calendar | `Super + Shift + C` | Kalenderen, der følger med HEY |
| [Basecamp](https://basecamp.com/) | Omarchy-menuen | En projektstyringstjeneste, der hjælper små teams med at arbejde hurtigere, med alt samlet ét sted i stedet for et virvar af Trello, Slack, Asana, Notion eller hvad som helst. Også lavet af 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Verdens mest populære AI-chatbot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI's chatbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | En af verdens mest populære beskedtjenester. Den åbner med Omarchys WhatsApp Slim-udvidelse, som får den til at følge dit tema og klapper chatlisten sammen, når vinduet er smalt |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-menuen | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` for et nyt opslag) | Hvor nyhederne bryder |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Verdens mest populære videoplatform |
| [Netflix](https://www.netflix.com/) | Omarchy-menuen | Følger med på nye installationer |
| [Zoom](https://zoom.us/) | Omarchy-menuen | Det mest populære videochatsystem i USA. Omarchy indkapsler Zooms webklient, og Zoom-mødelinks åbner direkte i den. Møder på 40 minutter kan afholdes uden en betalende konto |
| [Discord](https://discord.com/) | Omarchy-menuen | Hvor de fleste gaming- og open source-fællesskaber holder til, herunder [Omarchys eget](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) er også en webapp, på `Super + Shift + M`. Kina-udgaven erstatter de tjenester, der ikke virker i Fastlandskina, med lokale; se [start af apps](10-hotkeys.md#launching-apps).

## Microsoft-apps

Vælg _Installer > Tjeneste > Microsoft_ for at tilføje Outlook, Word, Excel, PowerPoint, Teams og OneDrive som webapps. Hver app har sin egen starter og åbner direkte ved hjælp af de kommercielle Microsoft 365-URL'er og din eksisterende browserprofil. De åbner i de samme rammeløse vinduer som Omarchys andre webapps; de installerer ikke den separate Teams for Linux-klient.

Fjern pakken med _Fjern > Tjenester > Microsoft_, eller fjern enkelte apps med _Fjern > Webapp_. Du kan også installere kun de apps, du ønsker, via _Installer > Webapp_.

### Andre Microsoft-skyer og arbejdsprofiler

Til en offentlig eller suveræn sky skal du redigere URL'en på `Exec=`-linjen i den relevante starter under `~/.local/share/applications/`, såsom `Microsoft Teams.desktop`, ved hjælp af den URL, din organisation har leveret. Skriv ethvert bogstaveligt `%` på den linje som `%%`. Ændringerne træder i kraft ved næste start. Hvis du kører pakkeinstallationsprogrammet igen, erstatter det dets startere med standard-URL'erne.

For at holde arbejdslogins adskilt skal du tilføje et browserdatabibliotek til hver starters `Exec=`-linje:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Erstat eksempelbiblioteket med en absolut sti efter eget valg, og brug den samme sti til alle seks startere for at dele arbejdslogins imellem dem. Webappsene bruger Omarchys valgte understøttede browser og falder tilbage til Chrome og derefter Chromium, når standardbrowseren ikke understøttes.
