# Textextrahering & diktering

Två sätt att få fram text utan att skriva den: dra ut den från vad som helst på skärmen, eller säg den högt.

### Textextrahering

Tryck på `Super + Ctrl + Print Screen` för att välja ett område på skärmen för textextrahering. Tesseract, en OCR-motor (textigenkänning) med öppen källkod, omvandlar sedan snabbt det området till text och lägger det i urklippet. Sedan trycker du bara på `Super + V` för att klistra in. Det finns också under _Trigger > Capture_ i Omarchy-menyn, tillsammans med resten av [fångstverktygen](14-screenshots-recording.md).

Det här är väldigt användbart för att fånga adresser ur bildsidfötter eller telefonnummer inbäddade i rubriker på webbplatser.

![Ett meddelande som bekräftar att text från det markerade området kopierades till urklippet](images/text-extraction.webp)

### Diktering

Håll ned `Right Alt` och prata, så visas den dikterade texten i det fokuserade inmatningsområdet när du släpper. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Fyra dikteringsbackends (programmen som transkriberar) stöds, och samma snabbtangenter fungerar med allihop. Välj en via _Setup > Defaults > Dictation_ i Omarchy-menyn. När du väljer en backend installeras den om det behövs och görs till standard för diktering.

| Backend | Hur det fungerar | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på nya installationer, använder molnbehandling utan nedladdningar av offlinemodeller | Dess eget inställningsfönster, där du väljer moln- eller lokal behandling. Den hålls uppdaterad av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Körs helt på din maskin, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där den körs på NPU:n. Tar också bort "öh" och omtagningar | Inget att ställa in. Medan den lyssnar pausas musik och videor, en mikrofonikon visas i den övre listen och ett sken följer din röst längs fönstrets nedre kant |
| [Voxtype](https://voxtype.io/) | Körs på din maskin. Laddar en grundläggande engelsk modell som tar upp 150MB | Byt modell med `voxtype setup model`, och andra inställningar i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Körs på din maskin. Laddar ned sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från fackikonen i den övre listen eller genom att köra `hex` för att byta modell och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att veta om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierare, så använd `Left Alt` för snabbtangenter som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, inklusive när en sådan layout är en du växlar till, håll den nere ensam en stund för att diktera. AltGr som trycks ned tillsammans med en annan tangent skriver fortfarande sitt tecken.
- När du väljer Superwhisper inaktiveras dess egen håll-snabbtangent och dess egen växling ställs in på `Ctrl + Alt + Space`, så att den hålls åtskild från Omarchys inspelningstangenter. Superwhisper kräver minst en egen inspelningssnabbtangent, och dess avbryt-snabbtangent förblir tillgänglig. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för push-to-talk eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort eventuella äldre dikteringsbindningar under _Setup > Keyboard > Keybindings_.

För dina egna snabbtangenter och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden hanterar inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backends kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` i `PATH` som accepterar `start`, `stop` och `toggle` och returnerar direkt, med en status som inte är noll vid fel. `stop` måste lyckas när providern är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar providern och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den föregående backenden och sparar valet.
- Backendnamn använder små bokstäver, siffror och bindestreck.
- Lägg till en post i Defaults-menyn via ett tillägg till Omarchy-menyn för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
