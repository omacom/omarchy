# Nettapper

En nettapp er et nettsted i sitt eget rammeløse vindu, med sin egen oppføring i Omarchy-menyen og appoversikten og, hvis du vil, sin egen hurtigtast. Den føles som en app, men det er nettleseren din under. Omarchy leveres med et sett av dem, og du kan legge til et hvilket som helst nettsted.

## Legge til dine egne

Legg til en nettapp med _Installer > Nettapp_ i Omarchy-menyen (`Super + Space`). Den vil be deg om appnavnet, appens URL og ikonets URL, hvis den ikke kan hente ikonet fra selve nettstedet. Du finner flotte PNG-ikoner for mange populære nettapper på [Dashboard Icons](https://dashboardicons.com).

Den blir deretter tilgjengelig via Omarchy-menyen (`Super + Space`). Hvis du vil gi den en hurtigtast, eller endre en av de eksisterende, går du til _Oppsett > Tastatur > Tastebindinger_.

Hvis du vil fjerne en nettapp, går du bare til _Fjern > Nettapp_ i Omarchy-menyen.

To ting du bør vite:

- Det er best å logge inn på alle kontoene dine i en vanlig nettleser før du bruker nettappene. Det rammeløse vinduet fungerer ikke bra med 1Password, så det er enklere å være logget inn allerede.
- Når du er i en nettapp, kan du kopiere den gjeldende URL-en til utklippstavlen med `Alt + Shift + L`.

## Nettappene som følger med

| Nettapp | Hurtigtast | Hva det er |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` for en ny e-post) | En e-posttjeneste som er et godt alternativ for folk som er lei av Gmail, Outlook eller Apple Mail. Den er laget av [37signals](https://37signals.com/), der Omarchy oppsto |
| HEY Calendar | `Super + Shift + C` | Kalenderen som følger med HEY |
| [Basecamp](https://basecamp.com/) | Omarchy-menyen | En tjeneste for prosjektstyring som hjelper små team med å jobbe raskere, med alt på ett sted i stedet for et virvar av Trello, Slack, Asana, Notion eller hva som helst. Også laget av 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Den mest populære AI-chatboten i verden |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI sin chatbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | En av de mest populære meldingstjenestene i verden. Den åpnes med Omarchy sin WhatsApp Slim-utvidelse, som får den til å følge temaet ditt og slår sammen chattelisten når vinduet er smalt |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-menyen | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` for et nytt innlegg) | Der nyhetene først kommer ut |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Den mest populære videoplattformen i verden |
| [Netflix](https://www.netflix.com/) | Omarchy-menyen | Inkludert på nye installasjoner |
| [Zoom](https://zoom.us/) | Omarchy-menyen | Det mest populære videochatsystemet som brukes i USA. Omarchy pakker inn Zoom sin nettklient, og Zoom-møtelenker åpnes rett i den. Møter på 40 minutter kan holdes uten en betalende konto |
| [Discord](https://discord.com/) | Omarchy-menyen | Der de fleste spill- og åpen kildekode-fellesskap holder til, inkludert [Omarchy sitt eget](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) er også en nettapp, på `Super + Shift + M`. Kina-utgaven bytter ut tjenestene som ikke fungerer i Fastlands-Kina, med lokale tjenester; se [starte apper](10-hotkeys.md#launching-apps).

## Microsoft-apper

Velg _Installer > Tjeneste > Microsoft_ for å legge til Outlook, Word, Excel, PowerPoint, Teams og OneDrive som nettapper. Hver app har sin egen starter og åpnes direkte, med de kommersielle Microsoft 365-URL-ene og den eksisterende nettleserprofilen din. De åpnes i de samme rammeløse vinduene som Omarchy sine andre nettapper; de installerer ikke den separate Teams for Linux-klienten.

Fjern pakken med _Fjern > Tjeneste > Microsoft_, eller fjern enkeltapper med _Fjern > Nettapp_. Du kan også installere bare appene du vil ha, via _Installer > Nettapp_.

### Andre Microsoft-skyer og arbeidsprofiler

For en offentlig eller suveren sky redigerer du URL-en på `Exec=`-linjen i den aktuelle starteren under `~/.local/share/applications/`, for eksempel `Microsoft Teams.desktop`, med URL-en organisasjonen din har gitt deg. Skriv et bokstavelig `%` på den linjen som `%%`. Endringene trer i kraft ved neste start. Hvis du kjører pakkeinstallasjonsprogrammet på nytt, erstattes starterne med standard-URL-ene.

For å holde pålogginger på jobb atskilt legger du til en mappe for nettleserdata på slutten av `Exec=`-linjen i hver starter:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Erstatt eksempelmappen med en absolutt sti du velger selv, og bruk den samme stien for alle seks starterne for å dele pålogginger på jobb mellom dem. Nettappene bruker Omarchy sin valgte støttede nettleser, og faller tilbake til Chrome, deretter Chromium, når standardnettleseren ikke støttes.
