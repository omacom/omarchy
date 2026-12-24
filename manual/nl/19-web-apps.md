# Webapps

Een webapp is een website in een eigen venster zonder rand, met een eigen vermelding in het Omarchy-menu en het app-overzicht en, als je wilt, een eigen sneltoets. Het voelt als een app, maar er zit je browser onder. Omarchy wordt geleverd met een reeks ervan, en je kunt elke site toevoegen.

## Je eigen toevoegen

Voeg een webapp toe via _Installeren > Webapp_ in het Omarchy-menu (`Super + Space`). Het vraagt je om de appnaam, de URL van de app en de URL van het pictogram, als het het pictogram niet zelf van de site kan ophalen. Je vindt geweldige PNG-pictogrammen voor veel populaire webapps op [Dashboard Icons](https://dashboardicons.com).

Hij is daarna toegankelijk via het Omarchy-menu (`Super + Space`). Om hem een sneltoets te geven, of een van de bestaande te wijzigen, ga je naar _Instellingen > Toetsenbord > Toetsbindingen_.

Als je een webapp wilt verwijderen, ga je gewoon naar _Verwijderen > Webapp_ in het Omarchy-menu.

Twee dingen om te weten:

- Het is het beste om met een gewone browser in te loggen op al je accounts voordat je de webapps gebruikt. Het venster zonder rand werkt niet goed met 1Password, dus het is makkelijker als je al bent ingelogd.
- Wanneer je in een webapp zit, kun je de huidige URL naar het klembord kopiëren met `Alt + Shift + L`.

## De webapps die standaard zijn geïnstalleerd

| Webapp | Sneltoets | Wat het is |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` voor een nieuwe e-mail) | Een e-maildienst die een geweldig alternatief is voor mensen die Gmail, Outlook of Apple Mail zat zijn. Hij is gemaakt door [37signals](https://37signals.com/), waar Omarchy is ontstaan |
| HEY Calendar | `Super + Shift + C` | De agenda die bij HEY hoort |
| [Basecamp](https://basecamp.com/) | Omarchy-menu | Een projectmanagementdienst die kleine teams helpt sneller te werken, met alles op één plek in plaats van een allegaartje van Trello, Slack, Asana, Notion of wat dan ook. Ook gemaakt door 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | De populairste AI-chatbot ter wereld |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | De chatbot van xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Een van de populairste berichtendiensten ter wereld. Hij opent met de WhatsApp Slim-extensie van Omarchy, waardoor hij je thema volgt en de chatlijst inklapt wanneer het venster smal is |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-menu | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` voor een nieuw bericht) | Waar nieuws als eerste naar buiten komt |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Het populairste videoplatform ter wereld |
| [Netflix](https://www.netflix.com/) | Omarchy-menu | Inbegrepen bij nieuwe installaties |
| [Zoom](https://zoom.us/) | Omarchy-menu | Het populairste videochatsysteem dat in de VS wordt gebruikt. Omarchy verpakt de webclient van Zoom, en links naar Zoom-vergaderingen openen direct daarin. Vergaderingen van 40 minuten kunnen worden gehouden zonder betalend account |
| [Discord](https://discord.com/) | Omarchy-menu | Waar de meeste gaming- en opensourcecommunity's rondhangen, inclusief [die van Omarchy zelf](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) is ook een webapp, met `Super + Shift + M`. De China-editie vervangt de diensten die op het Chinese vasteland niet werken door lokale diensten; zie [apps starten](10-hotkeys.md#launching-apps).

## Microsoft-apps

Selecteer _Installeren > Service > Microsoft_ om Outlook, Word, Excel, PowerPoint, Teams en OneDrive toe te voegen als webapps. Elke app heeft zijn eigen starter en opent direct, met de commerciële Microsoft 365-URL's en je bestaande browserprofiel. Ze openen in dezelfde vensters zonder rand als de andere webapps van Omarchy; ze installeren niet de aparte Teams for Linux-client.

Verwijder de bundel met _Verwijderen > Services > Microsoft_, of verwijder afzonderlijke apps met _Verwijderen > Webapp_. Je kunt ook alleen de apps installeren die je wilt via _Installeren > Webapp_.

### Andere Microsoft-clouds en werkprofielen

Voor een overheids- of soevereine cloud bewerk je de URL op de `Exec=`-regel in de relevante starter onder `~/.local/share/applications/`, zoals `Microsoft Teams.desktop`, met de URL die je organisatie heeft verstrekt. Schrijf elke letterlijke `%` in die regel als `%%`. Wijzigingen zijn van kracht bij de volgende start. Als je het bundelinstallatieprogramma opnieuw uitvoert, vervangt dat zijn starters door de standaard-URL's.

Om aanmeldingen voor werk gescheiden te houden, voeg je een map voor browsergegevens toe aan de `Exec=`-regel van elke starter:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Vervang de voorbeeldmap door een absoluut pad naar keuze en gebruik hetzelfde pad voor alle zes starters om aanmeldingen voor werk tussen hen te delen. De webapps gebruiken de door Omarchy geselecteerde ondersteunde browser, en vallen terug op Chrome, daarna op Chromium, wanneer de standaardbrowser niet wordt ondersteund.
