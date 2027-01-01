# Textextrahering & diktering

Två sätt att få fram text utan att skriva den: plocka den från vad som helst på skärmen, eller säg den.

### Textextrahering

Tryck på `Super + Ctrl + Print Screen` för att välja ett område på skärmen för textextrahering. Tesseract, en OCR-motor (för textigenkänning) med öppen källkod, omvandlar sedan snabbt det valda området till text och lägger den på urklippet. Sedan trycker du bara på `Super + V` för att klistra in. Det finns också under _Trigger > Capture_ i Omarchy-menyn, tillsammans med resten av [fångstverktygen](14-screenshots-recording.md).

Det här är väldigt användbart när du vill plocka adresser ur bildsidfötter eller telefonnummer som är inbäddade i rubriker på webbplatser.

![En avisering som bekräftar att text från det valda området kopierades till urklippet](images/text-extraction.webp)

### Diktering

Håll ned `Right Alt` och prata, så visas den dikterade texten i det fokuserade inmatningsfältet. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Två dikteringsbackends (programmen som utför transkriberingen) stöds, och samma snabbtangenter fungerar med båda. Välj en via _Setup > Dictation > Engine_ i Omarchy-menyn. När du väljer en backend installeras den om det behövs och görs till standard för diktering.

| Backend | Hur det fungerar | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på nyinstallationer på alla andra språk, där ett tryck på `Alt + Space` första gången installerar det (en nedladdning på 65MB). Använder molnbearbetning utan nedladdningar av offlinemodeller | Dess eget inställningsfönster, där du väljer moln- eller lokal bearbetning. Det hålls uppdaterat av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standard på nyinstallationer på arabiska, kinesiska, nederländska, engelska, franska, tyska, grekiska, italienska, japanska, koreanska, polska, portugisiska, spanska och vietnamesiska, och det hör själv vilket av dem du talar. Körs helt på din dator, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där det körs på NPU:n. Tar också bort "eh"-ljud och omtagningar | Inget att ställa in. Det skriver allt på en gång när du slutar, eller medan du pratar med _Setup > Dictation > Live_. Namn i fönstret du dikterar i blir rätt, eftersom det läser fönstret medan du pratar, utan att lagra eller skicka något. Lista andra namn och termer som det uppfattar fel under _Setup > Dictation > Words_, ett per rad. Medan det lyssnar pausas musik och videor, en mikrofonikon visas i den övre raden och ett sken följer din röst längs fönstrets nedre kant |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att veta om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierartangent, så använd `Left Alt` för snabbtangenter som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, inklusive när en sådan layout är en du växlar till, håller du den nedtryckt ensam en stund för att diktera. AltGr nedtryckt tillsammans med en annan tangent skriver fortfarande sitt tecken.
- Att välja Superwhisper inaktiverar dess egen hållsnabbtangent och ställer in dess egen växlingstangent till `Ctrl + Alt + Space`, så att den hålls separat från Omarchys inspelningstangenter. Superwhisper kräver minst en egen inspelningssnabbtangent, och dess avbrytningssnabbtangent förblir tillgänglig. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för push-to-talk eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort eventuella gamla dikteringsbindningar under _Setup > Keyboard > Keybindings_.

För dina egna snabbtangenter och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden hanterar inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backends kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` på `PATH` som accepterar `start`, `stop` och `toggle` och returnerar snabbt, med en statuskod som inte är noll vid fel. `stop` måste lyckas när leverantören är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den tidigare backenden och sparar valet.
- Backendnamn använder gemener, siffror och bindestreck.
- Lägg till en menypost under `setup.dictation.engine` via ett Omarchy-menytillägg för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
