# Webapps

Een webapp is een website in een eigen venster zonder rand, met een eigen vermelding in het Omarchy-menu en het apps-overzicht en, als je wilt, een eigen sneltoets. Het voelt als een app, maar eronder draait je browser. Omarchy wordt geleverd met een set webapps, en je kunt elke site toevoegen.

## Je eigen webapps toevoegen

Voeg een webapp toe via _Install > Web App_ in het Omarchy-menu (`Super + Space`). Het vraagt je om de naam van de app, de URL van de app en de URL van het pictogram, als het pictogram niet van de site zelf kan worden opgehaald. Op [Dashboard Icons](https://dashboardicons.com) vind je geweldige PNG-pictogrammen voor veel populaire webapps.

Daarna is de webapp toegankelijk via het Omarchy-menu (`Super + Space`). Om hem een sneltoets te geven, of een van de bestaande sneltoetsen te wijzigen, ga je naar _Setup > Keyboard > Keybindings_.

Als je een webapp wilt verwijderen, ga je gewoon naar _Remove > Web App_ in het Omarchy-menu.

Twee dingen die je moet weten:

- Je kunt het beste eerst met een gewone browser inloggen op al je accounts voordat je de webapps gebruikt. Het venster zonder rand werkt niet goed met 1Password, dus het is makkelijker als je al bent ingelogd.
- Als je in een webapp zit, kun je de huidige URL met `Alt + Shift + L` naar het klembord kopiëren.

## De webapps die meegeleverd worden

| Webapp | Sneltoets | Wat het is |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` voor een nieuwe e-mail) | Een e-maildienst die een geweldig alternatief is voor mensen die Gmail, Outlook of Apple Mail zat zijn. Gemaakt door [37signals](https://37signals.com/), waar Omarchy is ontstaan |
| HEY Calendar | `Super + Shift + C` | De kalender die bij HEY hoort |
| [Basecamp](https://basecamp.com/) | Omarchy-menu | Een dienst voor projectbeheer die kleine teams helpt sneller te werken, met alles op één plek in plaats van een mengelmoes van Trello, Slack, Asana, Notion of wat dan ook. Ook gemaakt door 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | De populairste AI-chatbot ter wereld |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | De chatbot van xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Een van de populairste berichtendiensten ter wereld. Opent met Omarchy's WhatsApp Slim-extensie, waardoor WhatsApp je thema volgt en de chatlijst inklapt als het venster smal is |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-menu | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` voor een nieuw bericht) | Waar het nieuws als eerste naar buiten komt |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Het populairste videoplatform ter wereld |
| [Netflix](https://www.netflix.com/) | Omarchy-menu | Inbegrepen bij nieuwe installaties |
| [Zoom](https://zoom.us/) | Omarchy-menu | Het populairste videochatsysteem dat in de VS wordt gebruikt. Omarchy verpakt Zoom's webclient, en Zoom-vergaderlinks openen er direct in. Vergaderingen van 40 minuten kunnen zonder betaald account worden gehouden |
| [Discord](https://discord.com/) | Omarchy-menu | Waar de meeste gaming- en open source-community's rondhangen, waaronder [die van Omarchy zelf](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) is ook een webapp, met `Super + Shift + M`. De China-editie vervangt de diensten die in het vasteland van China niet werken door lokale diensten; zie [apps starten](10-hotkeys.md#launching-apps).

## Microsoft-apps

Selecteer _Install > Service > Microsoft_ om Outlook, Word, Excel, PowerPoint, Teams en OneDrive als webapps toe te voegen. Elke app heeft een eigen starter en opent direct, met de commerciële Microsoft 365-URL's en je bestaande browserprofiel. Ze openen in dezelfde vensters zonder rand als Omarchy's andere webapps; ze installeren de aparte Teams for Linux-client niet.

Verwijder de bundel met _Remove > Service > Microsoft_, of verwijder afzonderlijke apps met _Remove > Web App_. Je kunt ook alleen de apps installeren die je wilt via _Install > Web App_.

### Andere Microsoft-clouds en werkprofielen

Voor een overheidscloud of soevereine cloud bewerk je de URL op de `Exec=`-regel in de betreffende starter onder `~/.local/share/applications/`, zoals `Microsoft Teams.desktop`, met de URL die je organisatie heeft verstrekt. Schrijf elke letterlijke `%` in die regel als `%%`. Wijzigingen worden bij de volgende start van kracht. Als je het installatieprogramma van de bundel opnieuw uitvoert, vervangt het de starters door de standaard-URL's.

Om aanmeldingen voor werk gescheiden te houden, voeg je een map voor browsergegevens toe aan de `Exec=`-regel van elke starter:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Vervang de voorbeeldmap door een absoluut pad naar keuze en gebruik hetzelfde pad voor alle zes starters om aanmeldingen voor werk tussen hen te delen. De webapps gebruiken de door Omarchy geselecteerde ondersteunde browser en vallen terug op Chrome en daarna Chromium als de standaardbrowser niet wordt ondersteund.
