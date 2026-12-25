# Webbappar

En webbapp är en webbplats i ett eget fönster utan ram, med en egen post i Omarchy-menyn och apprutnätet och, om du vill, ett eget kortkommando. Den känns som en app, men det är din webbläsare under skalet. Omarchy levereras med ett gäng av dem, och du kan lägga till vilken webbplats som helst.

## Lägg till dina egna

Lägg till en webbapp med _Installera > Webbapp_ i Omarchy-menyn (`Super + Space`). Den ber dig om appens namn, appens URL och ikonens URL, om den inte kan hämta ikonen från webbplatsen själv. Du kan hitta utmärkta PNG-ikoner för många populära webbappar på [Dashboard Icons](https://dashboardicons.com).

Den blir sedan tillgänglig via Omarchy-menyn (`Super + Space`). Om du vill ge den ett kortkommando, eller ändra ett av de befintliga, går du till _Inställningar > Tangentbord > Kortkommandon_.

Om du vill ta bort en webbapp går du bara till _Ta bort > Webbapp_ i Omarchy-menyn.

Två saker att känna till:

- Det är bäst att logga in på alla dina konton i en vanlig webbläsare innan du använder webbapparna. Fönstret utan ram fungerar inte bra med 1Password, så det är enklare att redan vara inloggad.
- När du är i en webbapp kan du kopiera den aktuella URL:en till urklipp med `Alt + Shift + L`.

## Webbapparna som kommer installerade

| Webbapp | Kortkommando | Vad det är |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-post | `Super + Shift + E` (`Super + Shift + Alt + E` för ett nytt e-postmeddelande) | En e-posttjänst som är ett utmärkt alternativ för folk som tröttnat på Gmail, Outlook eller Apple Mail. Den är gjord av [37signals](https://37signals.com/), där Omarchy har sitt ursprung |
| HEY Calendar | `Super + Shift + C` | Kalendern som följer med HEY |
| [Basecamp](https://basecamp.com/) | Omarchy-menyn | En projektledningstjänst som hjälper små team att röra sig snabbare, med allt på ett ställe i stället för ett hopkok av Trello, Slack, Asana, Notion eller vad som helst. Också gjord av 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Världens mest populära AI-chattbot |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI:s chattbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | En av världens mest populära meddelandetjänster. Den öppnas med Omarchys WhatsApp Slim-tillägg, som gör att den följer ditt tema och fäller ihop chattlistan när fönstret är smalt |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy-menyn | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` för ett nytt inlägg) | Där nyheterna bryter igenom |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Världens mest populära videoplattform |
| [Netflix](https://www.netflix.com/) | Omarchy-menyn | Ingår vid nya installationer |
| [Zoom](https://zoom.us/) | Omarchy-menyn | Det mest populära videochattsystemet i USA. Omarchy kapslar in Zooms webbklient, och Zoom-möteslänkar öppnas direkt i den. Möten på 40 minuter kan hållas utan ett betalkonto |
| [Discord](https://discord.com/) | Omarchy-menyn | Där de flesta spel- och öppen källkodsgemenskaperna hänger, inklusive [Omarchys egen](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) är också en webbapp, på `Super + Shift + M`. Kinautgåvan byter ut tjänsterna som inte fungerar i Fastlandskina mot lokala; se [starta appar](10-hotkeys.md#launching-apps).

## Microsoft-appar

Välj _Installera > Tjänst > Microsoft_ för att lägga till Outlook, Word, Excel, PowerPoint, Teams och OneDrive som webbappar. Varje app har sin egen startare och öppnas direkt, med de kommersiella Microsoft 365-URL:erna och din befintliga webbläsarprofil. De öppnas i samma fönster utan ram som Omarchys andra webbappar; de installerar inte den separata Teams for Linux-klienten.

Ta bort paketet med _Ta bort > Tjänst > Microsoft_, eller ta bort enskilda appar med _Ta bort > Webbapp_. Du kan också installera bara de appar du vill ha via _Installera > Webbapp_.

### Andra Microsoft-moln och arbetsprofiler

För ett myndighetsmoln eller ett suveränt moln redigerar du URL:en på `Exec=`-raden i den relevanta startaren under `~/.local/share/applications/`, till exempel `Microsoft Teams.desktop`, med den URL som din organisation har angett. Skriv varje bokstavligt `%` på den raden som `%%`. Ändringarna gäller vid nästa start. Om du kör paketinstalleraren igen ersätts dess startare med standard-URL:erna.

För att hålla arbetsinloggningar åtskilda lägger du till en webbläsardatakatalog i slutet av varje startares `Exec=`-rad:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Ersätt exempelkatalogen med en absolut sökväg som du väljer själv och använd samma sökväg för alla sex startarna för att dela arbetsinloggningar mellan dem. Webbapparna använder Omarchys valda webbläsare som stöds och faller tillbaka på Chrome, sedan Chromium, när standardwebbläsaren inte stöds.
