# Textextraktion & diktering

Två sätt att få fram text utan att skriva den: plocka ut den ur vad som helst på skärmen, eller säg den.

### Textextraktion

Tryck på `Super + Ctrl + Print Screen` för att markera ett område på skärmen för textextraktion. Tesseract, en OCR-motor (textigenkänning) med öppen källkod, omvandlar sedan snabbt markeringen till text och lägger den i urklipp. Sedan trycker du bara på `Super + V` för att klistra in. Den finns också under _Trigger > Capture_ i Omarchy-menyn, tillsammans med resten av [fångstverktygen](14-screenshots-recording.md).

Det här är väldigt användbart för att plocka adresser ur bildfötter eller telefonnummer inbäddade i rubriker på webbplatser.

![En avisering som bekräftar att text från markeringen kopierades till urklipp](images/text-extraction.webp)

### Diktering

Håll nere `Right Alt` och prata, så visas den dikterade texten i det fokuserade inmatningsfältet. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Fyra dikteringsbackendar (programmen som utför transkriberingen) stöds, och samma kortkommandon fungerar med varenda en. Välj en via _Setup > Dictation > Engine_ i Omarchy-menyn. När du väljer en backend installeras den vid behov och blir standard för diktering.

| Backend | Hur det fungerar | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standardvalet vid nya installationer på alla andra språk, använder molnbearbetning utan nedladdning av offlinemodeller | Dess eget inställningsfönster, där du väljer moln- eller lokal bearbetning. Den hålls uppdaterad av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standardvalet vid nya installationer på arabiska, kinesiska, nederländska, engelska, franska, tyska, grekiska, italienska, japanska, koreanska, polska, portugisiska, spanska och vietnamesiska, och den hör själv vilket av dem du pratar. Körs helt på din maskin, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där den körs på NPU:n. Tar också bort "eh"-ljud och omtagningar | Inget att ställa in. Den skriver allt på en gång när du slutar, eller medan du pratar med _Setup > Dictation > Live_. Lista namn och termer den uppfattar fel under _Setup > Dictation > Words_, ett per rad. Medan den lyssnar pausas musik och videor, en mikrofonikon visas i den övre listen och ett sken följer din röst längs fönstrets nedre kant |
| [Voxtype](https://voxtype.io/) | Körs på din maskin. Läser in en grundläggande engelsk modell som tar upp 150MB | Byt modell med `voxtype setup model`, och andra inställningar i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Körs på din maskin. Laddar ner sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från brickikonen i den övre listen eller genom att köra `hex` för att byta modell och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att veta om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierartangent, så använd `Left Alt` för kortkommandon som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, bland annat när en sådan layout är en du växlar till, håller du den nere ensam en stund för att diktera. AltGr som trycks tillsammans med en annan tangent skriver fortfarande sitt tecken.
- När du väljer Superwhisper inaktiveras dess eget kortkommando för håll-och-prata och dess eget växlingskommando sätts till `Ctrl + Alt + Space`, så att det hålls separat från Omarchys inspelningstangenter. Superwhisper kräver minst ett eget inspelningskortkommando, och dess avbrytarkortkommando förblir tillgängligt. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för push-to-talk eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort eventuella äldre dikteringsbindningar under _Setup > Keyboard > Keybindings_.

För dina egna kortkommandon och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden hanterar inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backendar kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` på `PATH` som accepterar `start`, `stop` och `toggle` och returnerar direkt, med en status som inte är noll vid fel. `stop` måste lyckas när leverantören är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den tidigare backenden och sparar valet.
- Backendnamn använder små bokstäver, siffror och bindestreck.
- Lägg till ett menyalternativ under `setup.dictation.engine` via ett Omarchy-menytillägg för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
