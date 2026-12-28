# Textextraktion & diktering

Två sätt att få fram text utan att skriva den: dra ut den från vad som helst på skärmen, eller säg den.

### Textextraktion

Tryck på `Super + Ctrl + Print Screen` för att välja ett område på skärmen för textextraktion. Tesseract, en OCR-motor (textigenkänning) med öppen källkod, omvandlar sedan snabbt det valda området till text och lägger den i urklipp. Sedan trycker du bara på `Super + V` för att klistra in. Den finns också under _Trigger > Capture_ i Omarchy-menyn, tillsammans med resten av [inspelningsverktygen](14-screenshots-recording.md).

Det här är väldigt användbart för att hämta adresser ur sidfötter på bilder eller telefonnummer inbäddade i rubriker på webbplatser.

![En avisering som bekräftar att text från det valda området kopierades till urklipp](images/text-extraction.webp)

### Diktering

Håll ned `Right Alt` och prata, så visas den dikterade texten i det fokuserade inmatningsfältet när du släpper. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Fyra dikteringsbackend-motorer (programmen som utför transkriberingen) stöds, och samma kortkommandon fungerar med var och en av dem. Välj en via _Setup > Defaults > Dictation_ i Omarchy-menyn. När du väljer en backend installeras den om det behövs och görs till standard för diktering.

| Backend | Så fungerar det | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standardvalet vid nya installationer, med molnbearbetning utan nedladdningar av offline-modeller | Dess eget inställningsfönster, där du väljer bearbetning i molnet eller lokalt. Den hålls uppdaterad av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Körs helt på din maskin, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där den körs på NPU:n. Tar också bort "um"-ljud och påbörjade meningar som avbryts | Inget att ställa in. Medan den lyssnar visas en mikrofonikon i det övre fältet och ett sken följer din röst längs fönstrets nederkant |
| [Voxtype](https://voxtype.io/) | Körs på din maskin. Läser in en grundläggande engelsk modell som tar upp 150MB | Byt modell med `voxtype setup model`, och andra inställningar i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Körs på din maskin. Hämtar sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från brickikonen i det övre fältet eller genom att köra `hex` för att byta modell och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att känna till om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierartangent, så använd `Left Alt` för kortkommandon som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, inklusive när en sådan layout är en du växlar till, håller du den nedtryckt ensam en stund för att diktera. AltGr som trycks ned tillsammans med en annan tangent skriver fortfarande sitt tecken.
- Att välja Superwhisper inaktiverar dess eget kortkommando för att hålla ned och sätter dess eget växlingskommando till `Ctrl + Alt + Space`, så att det hålls åtskilt från Omarchys inspelningstangenter. Superwhisper kräver minst ett eget inspelningskortkommando, och dess avbrytande kortkommando förblir tillgängligt. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för push-to-talk eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort eventuella gamla dikteringsbindningar under _Setup > Keyboard > Keybindings_.

För dina egna kortkommandon och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backend-motorn hanterar inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backend-motorer kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` i `PATH` som accepterar `start`, `stop` och `toggle` och returnerar snabbt, med en status som inte är noll vid fel. `stop` måste lyckas när leverantören är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installationen; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den föregående backend-motorn och sparar valet.
- Backend-namn använder gemener, siffror och bindestreck.
- Lägg till ett menyalternativ i Defaults via ett Omarchy-menytillägg för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
