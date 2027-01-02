# Webapps

Een webapp is een website in een eigen venster zonder rand, met een eigen vermelding in het Omarchy-menu en het app-overzicht en, als je wilt, een eigen sneltoets. Het voelt als een app, maar eronder draait je browser. Omarchy wordt geleverd met een reeks ervan, en je kunt elke site toevoegen.

## Je eigen webapps toevoegen

Voeg een webapp toe via _Installeren > Webapp_ in het Omarchy-menu (`Super + Space`). Er wordt je gevraagd om de naam van de app, de URL van de app en de URL van het pictogram, als het pictogram niet van de site zelf kan worden opgehaald. Voor veel populaire webapps vind je uitstekende PNG-pictogrammen op [Dashboard Icons](https://dashboardicons.com).

De webapp is daarna toegankelijk via het Omarchy-menu (`Super + Space`). Om hem een sneltoets te geven, of een van de bestaande sneltoetsen te wijzigen, ga je naar _Instellingen > Toetsenbord > Sneltoetsen_.

Als je een webapp wilt verwijderen, ga je gewoon naar _Verwijderen > Webapp_ in het Omarchy-menu.

Twee dingen die je moet weten:

- Je kunt je het beste bij al je accounts aanmelden met een gewone browser voordat je de webapps gebruikt. Het venster zonder rand werkt niet goed met 1Password, dus het is makkelijker als je al bent aangemeld.
- Als je in een webapp zit, kun je de huidige URL met `Alt + Shift + L` naar het klembord kopiëren.

## De webapps die standaard zijn geïnstalleerd

| Webapp | Sneltoets | Wat het is |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` voor een nieuwe e-mail) | Een e-maildienst die een uitstekend alternatief is voor mensen die Gmail, Outlook of Apple Mail zat zijn. Gemaakt door [37signals](https://37signals.com/), waar Omarchy is ontstaan |
| HEY Calendar | `Super + Shift + C` | De agenda die bij HEY hoort |
| [Basecamp](https://basecamp.com/) | Omarchy-menu | Een projectmanagementdienst die kleine teams helpt sneller te werken, met alles op één plek in plaats van een ratjetoe van Trello, Slack, Asana, Notion of wat dan ook. Ook gemaakt door 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | De populairste AI-chatbot ter wereld |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | De chatbot van xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Een van de populairste berichtendiensten ter wereld. Opent met Omarchy's WhatsApp Slim-extensie, waardoor hij je thema volgt en de chatlijst inklapt als het venster smal is |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` voor een nieuw bericht) | Waar het nieuws als eerste verschijnt |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Het populairste videoplatform ter wereld |
| [Netflix](https://www.netflix.com/) | Omarchy-menu | Inbegrepen bij nieuwe installaties |
| [Zoom](https://zoom.us/) | Omarchy-menu | Het populairste videochatsysteem dat in de VS wordt gebruikt. Omarchy verpakt de webclient van Zoom, en links naar Zoom-vergaderingen openen er direct in. Vergaderingen van 40 minuten kunnen zonder betaald account worden gehouden |
| [Discord](https://discord.com/) | Omarchy-menu | Waar de meeste gaming- en opensourcecommunity's rondhangen, inclusief [die van Omarchy zelf](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) is ook een webapp, op `Super + Shift + M`. De China-editie vervangt de diensten die op het Chinese vasteland niet werken door lokale diensten; zie [apps starten](10-hotkeys.md#launching-apps).

## Google-apps

Nieuwe installaties worden geleverd met een _Google Services_-starter in het Omarchy-menu. Open hem en hij wordt vervangen door de onderstaande webapps.

Selecteer _Installeren > Dienst > Google_ om Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets en Slides als webapps toe te voegen. Verwijder de bundel met _Verwijderen > Dienst > Google_, of verwijder afzonderlijke apps met _Verwijderen > Webapp_. _Verwijderen > Vooraf geïnstalleerde apps_ laat de bundel intact.

Twee ervan hebben sneltoetsen, die de site openen ongeacht of je de bundel hebt geïnstalleerd: `Super + Shift + Ctrl + G` voor Messages en `Super + Shift + P` voor Photos.

## Microsoft-apps

Selecteer _Installeren > Dienst > Microsoft_ om Outlook, Word, Excel, PowerPoint, Teams en OneDrive als webapps toe te voegen. Elke app heeft zijn eigen starter en opent direct, met de commerciële Microsoft 365-URL's en je bestaande browserprofiel. Ze openen in dezelfde vensters zonder rand als de andere webapps van Omarchy; ze installeren niet de aparte Teams for Linux-client.

Verwijder de bundel met _Verwijderen > Dienst > Microsoft_, of verwijder afzonderlijke apps met _Verwijderen > Webapp_. Je kunt ook alleen de apps installeren die je wilt via _Installeren > Webapp_.

### Andere Microsoft-clouds en werkprofielen

Bewerk voor een overheids- of soevereine cloud de URL op de `Exec=`-regel in de relevante starter onder `~/.local/share/applications/`, zoals `Microsoft Teams.desktop`, met de URL die je organisatie heeft verstrekt. Schrijf elke letterlijke `%` in die regel als `%%`. Wijzigingen gelden vanaf de volgende start. Als je het bundelinstallatieprogramma opnieuw uitvoert, vervangt het zijn starters door de standaard-URL's.

Om je bij werkaccounts apart aan te melden, voeg je een map voor browsergegevens toe aan de `Exec=`-regel van elke starter:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Vervang de voorbeeldmap door een absoluut pad naar keuze en gebruik hetzelfde pad voor alle zes starters om je werkaccounts ertussen te delen. De webapps gebruiken de door Omarchy geselecteerde ondersteunde browser en vallen terug op Chrome en daarna Chromium als de standaardbrowser niet wordt ondersteund.
