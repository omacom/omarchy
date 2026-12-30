# Webbappar

En webbapp är en webbplats i ett eget fönster utan ram, med en egen post i Omarchy-menyn och apprutnätet och, om du vill, ett eget kortkommando. Den känns som en app, men det är din webbläsare under skalet. Omarchy levereras med en uppsättning av dem, och du kan lägga till vilken webbplats som helst.

## Lägga till egna

Lägg till en webbapp via _Install > Web App_ i Omarchy-menyn (`Super + Space`). Den kommer att fråga efter appens namn, appens URL och ikonens URL, om den inte kan hämta ikonen från webbplatsen själv. Du kan hitta bra PNG-ikoner för många populära webbappar på [Dashboard Icons](https://dashboardicons.com).

Den blir sedan tillgänglig via Omarchy-menyn (`Super + Space`). Vill du ge den ett kortkommando, eller ändra ett av de befintliga, går du till _Setup > Keyboard > Keybindings_.

Vill du ta bort en webbapp går du bara till _Remove > Web App_ i Omarchy-menyn.

Två saker att känna till:

- Det är bäst att logga in på alla dina konton i en vanlig webbläsare innan du använder webbapparna. Fönstret utan ram fungerar inte bra med 1Password, så det är enklare att redan vara inloggad.
- När du är i en webbapp kan du kopiera den aktuella URL:en till urklipp med `Alt + Shift + L`.

## Webbapparna som installeras från början

| Webbapp | Kortkommando | Vad det är |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` för ett nytt mejl) | En e-posttjänst som är ett bra alternativ för folk som har tröttnat på Gmail, Outlook eller Apple Mail. Den är gjord av [37signals](https://37signals.com/), där Omarchy har sitt ursprung |
| HEY Calendar | `Super + Shift + C` | Kalendern som följer med HEY |
| [Basecamp](https://basecamp.com/) | Omarchy-menyn | En tjänst för projektledning som hjälper små team att arbeta snabbare, med allt på ett ställe i stället för en salig röra av Trello, Slack, Asana, Notion eller vad det nu är. Också gjord av 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Världens mest populära AI-chattbot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI:s chattbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | En av världens mest populära meddelandetjänster. Den öppnas med Omarchys WhatsApp Slim-tillägg, som får den att följa ditt tema och fäller ihop chattlistan när fönstret är smalt |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` för ett nytt inlägg) | Där nyheterna kommer ut först |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Världens mest populära videoplattform |
| [Netflix](https://www.netflix.com/) | Omarchy-menyn | Ingår i nya installationer |
| [Zoom](https://zoom.us/) | Omarchy-menyn | Det mest populära videochattsystemet som används i USA. Omarchy kapslar in Zooms webbklient, och Zoom-möteslänkar öppnas direkt i den. 40-minutersmöten kan hållas utan ett betalkonto |
| [Discord](https://discord.com/) | Omarchy-menyn | Där de flesta spel- och öppen källkods-communityn hänger, inklusive [Omarchys egen](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) är också en webbapp, på `Super + Shift + M`. Kinautgåvan byter ut tjänsterna som inte fungerar i Fastlandskina mot lokala sådana; se [starta appar](10-hotkeys.md#launching-apps).

## Google-appar

Nya installationer kommer med en startare för _Google Services_ i Omarchy-menyn. Öppna den, så ersätts den av webbapparna nedan.

Välj _Install > Service > Google_ för att lägga till Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets och Slides som webbappar. Ta bort paketet med _Remove > Service > Google_, eller ta bort enskilda appar med _Remove > Web App_. _Remove > Preinstalls_ lämnar paketet kvar.

Två av dem har kortkommandon, som öppnar webbplatsen oavsett om du har installerat paketet eller inte: `Super + Shift + Ctrl + G` för Messages och `Super + Shift + P` för Photos.

## Microsoft-appar

Välj _Install > Service > Microsoft_ för att lägga till Outlook, Word, Excel, PowerPoint, Teams och OneDrive som webbappar. Varje app har en egen startare och öppnas direkt, med de kommersiella Microsoft 365-URL:erna och din befintliga webbläsarprofil. De öppnas i samma fönster utan ram som Omarchys andra webbappar; de installerar inte den separata Teams for Linux-klienten.

Ta bort paketet med _Remove > Service > Microsoft_, eller ta bort enskilda appar med _Remove > Web App_. Du kan också installera bara de appar du vill ha via _Install > Web App_.

### Andra Microsoft-moln och arbetsprofiler

För ett statligt eller suveränt moln redigerar du URL:en på `Exec=`-raden i den aktuella startaren under `~/.local/share/applications/`, till exempel `Microsoft Teams.desktop`, med den URL som din organisation har angett. Skriv varje bokstavligt `%` på den raden som `%%`. Ändringarna gäller vid nästa start. Kör du paketets installationsprogram igen ersätts dess startare med standard-URL:erna.

Vill du hålla arbetsinloggningar åtskilda lägger du till en datakatalog för webbläsaren i slutet av `Exec=`-raden i varje startare:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Ersätt exempelkatalogen med en absolut sökväg som du väljer själv och använd samma sökväg för alla sex startarna för att dela arbetsinloggningar mellan dem. Webbapparna använder den webbläsare som stöds och som Omarchy har valt, och faller tillbaka på Chrome, sedan Chromium, när standardwebbläsaren inte stöds.
