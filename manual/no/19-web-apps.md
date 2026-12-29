# Nettapper

En nettapp er et nettsted i sitt eget rammeløse vindu, med sin egen oppføring i Omarchy-menyen og appoversikten og, hvis du vil, sin egen hurtigtast. Det føles som en app, men det er nettleseren din under. Omarchy leveres med et sett av dem, og du kan legge til et hvilket som helst nettsted.

## Legge til dine egne

Legg til en nettapp med _Install > Web App_ i Omarchy-menyen (`Super + Space`). Den vil spørre deg om appnavnet, app-URL-en og ikon-URL-en, hvis den ikke kan hente ikonet fra selve nettstedet. Du kan få flotte PNG-ikoner for mange populære nettapper på [Dashboard Icons](https://dashboardicons.com).

Den blir da tilgjengelig via Omarchy-menyen (`Super + Space`). For å gi den en hurtigtast, eller endre en av de eksisterende, går du til _Setup > Keyboard > Keybindings_.

Hvis du vil fjerne en nettapp, går du bare til _Remove > Web App_ i Omarchy-menyen.

To ting å vite:

- Det er best å logge inn på alle kontoene dine med en vanlig nettleser før du bruker nettappene. Det rammeløse vinduet fungerer ikke godt med 1Password, så det er enklere å være logget inn allerede.
- Når du er i en nettapp, kan du kopiere gjeldende URL til utklippstavlen med `Alt + Shift + L`.

## Nettappene som er installert

| Nettapp | Hurtigtast | Hva det er |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` for en ny e-post) | En e-posttjeneste som er et godt alternativ for folk som er lei av Gmail, Outlook eller Apple Mail. Den er laget av [37signals](https://37signals.com/), der Omarchy oppstod |
| HEY Calendar | `Super + Shift + C` | Kalenderen som følger med HEY |
| [Basecamp](https://basecamp.com/) | Omarchy-menyen | En prosjektstyringstjeneste som hjelper små team med å jobbe raskere, med alt på ett sted i stedet for et virvar av Trello, Slack, Asana, Notion eller hva som helst. Også laget av 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Den mest populære AI-chatboten i verden |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAIs chatbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | En av de mest populære meldingstjenestene i verden. Den åpnes med Omarchys WhatsApp Slim-utvidelse, som får den til å følge temaet ditt og trekker sammen chatlisten når vinduet er smalt |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` for et nytt innlegg) | Der nyhetene bryter |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Den mest populære videoplattformen i verden |
| [Netflix](https://www.netflix.com/) | Omarchy-menyen | Inkludert på nye installasjoner |
| [Zoom](https://zoom.us/) | Omarchy-menyen | Det mest populære videochatsystemet som brukes i USA. Omarchy pakker inn Zooms nettklient, og Zoom-møtelenker åpnes rett i den. Møter på 40 minutter kan holdes uten en betalende konto |
| [Discord](https://discord.com/) | Omarchy-menyen | Der de fleste spill- og åpen kildekode-miljøer holder til, inkludert [Omarchys eget](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) er også en nettapp, på `Super + Shift + M`. Kina-utgaven bytter ut tjenestene som ikke fungerer på det kinesiske fastlandet, med lokale tjenester; se [starte apper](10-hotkeys.md#launching-apps).

## Google-apper

Nye installasjoner leveres med en _Google Services_-starter i Omarchy-menyen. Åpne den, og den erstattes av nettappene nedenfor.

Velg _Install > Service > Google_ for å legge til Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets og Slides som nettapper. Fjern pakken med _Remove > Service > Google_, eller fjern enkeltapper med _Remove > Web App_. _Remove > Preinstalls_ lar pakken bli værende.

To av dem har hurtigtaster, som åpner nettstedet enten du har installert pakken eller ikke: `Super + Shift + Ctrl + G` for Messages og `Super + Shift + P` for Photos.

## Microsoft-apper

Velg _Install > Service > Microsoft_ for å legge til Outlook, Word, Excel, PowerPoint, Teams og OneDrive som nettapper. Hver app har sin egen starter og åpnes direkte, med de kommersielle Microsoft 365-URL-ene og den eksisterende nettleserprofilen din. De åpnes i de samme rammeløse vinduene som Omarchys andre nettapper; de installerer ikke den separate Teams for Linux-klienten.

Fjern pakken med _Remove > Service > Microsoft_, eller fjern enkeltapper med _Remove > Web App_. Du kan også installere bare appene du vil ha, via _Install > Web App_.

### Andre Microsoft-skyer og jobbprofiler

For en offentlig eller suveren sky redigerer du URL-en på `Exec=`-linjen i den relevante starteren under `~/.local/share/applications/`, for eksempel `Microsoft Teams.desktop`, med URL-en organisasjonen din har oppgitt. Skriv ethvert bokstavelig `%` på den linjen som `%%`. Endringene gjelder fra neste oppstart. Hvis du kjører pakkeinstalleren igjen, erstattes starterne dens med standard-URL-ene.

For å holde jobbinnlogginger adskilt legger du til en nettleserdatamappe på slutten av hver starters `Exec=`-linje:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Erstatt eksempelmappen med en absolutt sti du velger selv, og bruk samme sti for alle de seks starterne for å dele jobbinnlogginger mellom dem. Nettappene bruker Omarchys valgte støttede nettleser, og faller tilbake til Chrome, deretter Chromium, når standardnettleseren ikke støttes.
