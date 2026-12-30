# Textextrahering och diktering

Två sätt att få fram text utan att skriva den: plocka ut den ur vad som helst på skärmen, eller tala in den.

### Textextrahering

Tryck på `Super + Ctrl + Print Screen` för att välja ett område på skärmen för textextrahering. Tesseract, en OCR-motor (textigenkänning) med öppen källkod, omvandlar sedan snabbt det markerade området till text och placerar den på urklippet. Sedan trycker du bara på `Super + V` för att klistra in. Den finns också under _Trigger > Capture_ i Omarchy-menyn, tillsammans med resten av [verktygen för skärmfångst](14-screenshots-recording.md).

Det här är mycket användbart för att plocka adresser ur bildsidfötter eller telefonnummer som är inbäddade i rubriker på webbplatser.

![En avisering som bekräftar att texten från markeringen kopierades till urklippet](images/text-extraction.webp)

### Diktering

Håll ned `Right Alt` och tala, så visas den dikterade texten i det fokuserade inmatningsområdet. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Fyra dikteringsbackends (programmen som utför transkriberingen) stöds, och samma snabbtangenter fungerar med var och en av dem. Välj en via _Setup > Defaults > Dictation_ i Omarchy-menyn. Att välja en backend installerar den om det behövs och gör den till standard för diktering.

| Backend | Hur det fungerar | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standardvalet vid nya installationer på alla andra språk, med molnbearbetning utan nedladdning av offlinemodeller | Dess eget inställningsfönster, där du väljer moln- eller lokal bearbetning. Det hålls uppdaterat av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standardvalet vid nya installationer på arabiska, kinesiska, nederländska, engelska, franska, tyska, grekiska, italienska, japanska, koreanska, polska, portugisiska, spanska och vietnamesiska, och det hör av sig självt vilket av dem du talar. Körs helt på din dator, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där det körs på NPU. Tar också bort "öh"-ljud och falska starter | Inget att ställa in. Det skriver allt på en gång när du slutar, eller medan du talar med `omarchy dictation live on`. Medan det lyssnar pausas musik och videor, en mikrofonikon visas i den övre listen och ett sken följer din röst längs fönstrets nederkant |
| [Voxtype](https://voxtype.io/) | Körs på din dator. Laddar en engelsk basmodell som tar upp 150MB | Byt modell med `voxtype setup model`, och andra inställningar i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Körs på din dator. Laddar ner sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från ikonen i systemfältet i den övre listen eller genom att köra `hex` för att byta modell och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att veta om tangenterna:

- `Right Alt` startar också diktering när det används tillsammans med en annan modifierare, så använd `Left Alt` för snabbtangenter som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, inklusive när en sådan layout är en du växlar till, håller du det nedtryckt för sig självt en stund för att diktera. Om AltGr trycks ned tillsammans med en annan tangent skriver den fortfarande ut sitt tecken.
- Att välja Superwhisper inaktiverar dess egen snabbtangent för att hålla ned, och ställer in dess egen växlingstangent till `Ctrl + Alt + Space`, så att den hålls separat från Omarchys inspelningstangenter. Superwhisper kräver minst en egen inspelningssnabbtangent, och dess snabbtangent för avbrytning förblir tillgänglig. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för tryck-för-att-tala eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort eventuella äldre dikteringsbindningar under _Setup > Keyboard > Keybindings_.

För dina egna snabbtangenter och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden hanterar inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backends kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` i `PATH` som accepterar `start`, `stop` och `toggle` och returnerar snabbt, med en status som inte är noll vid fel. `stop` måste lyckas när leverantören är overksam eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den föregående backenden och sparar valet.
- Backendnamn använder små bokstäver, siffror och bindestreck.
- Lägg till ett menyalternativ i Defaults via ett menytillägg för Omarchy för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
