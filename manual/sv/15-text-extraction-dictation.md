# Textextraktion och diktering

Två sätt att få text utan att skriva den: dra ut den från vad som helst på skärmen, eller säg den.

### Textextraktion

Tryck på `Super + Ctrl + Print Screen` för att markera ett område på skärmen för textextraktion. Tesseract, en OCR-motor (textigenkänning) med öppen källkod, omvandlar sedan snabbt markeringen till text och placerar den i urklippet. Sedan trycker du bara på `Super + V` för att klistra in. Det finns också under _Trigger > Capture_ i Omarchy-menyn, tillsammans med resten av [inspelningsverktygen](14-screenshots-recording.md).

Det är väldigt praktiskt för att hämta adresser ur bildsidfötter eller telefonnummer inbäddade i rubriker på webbplatser.

![Ett meddelande som bekräftar att text från markeringen kopierades till urklippet](images/text-extraction.webp)

### Diktering

Håll ned `Right Alt` och prata, så visas den dikterade texten i det fokuserade inmatningsfältet när du släpper. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Fyra dikteringsbackends (programmen som utför transkriberingen) stöds, och samma kortkommandon fungerar med alla. Välj en via _Setup > Defaults > Dictation_ i Omarchy-menyn. När du väljer en backend installeras den vid behov och görs till standard för diktering.

| Backend | Hur det fungerar | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standardvalet vid nya installationer, med molnbearbetning utan nedladdningar av offlinemodeller | Dess eget inställningsfönster, där du väljer moln- eller lokal bearbetning. Det hålls uppdaterat av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Körs helt på din maskin, utan konto eller bakgrundstjänst. En nedladdning på 420MB. Tar också bort "um" och omtagningar, endast på engelska | Inget att ställa in. En mikrofonikon visas i översta fältet medan den lyssnar |
| [Voxtype](https://voxtype.io/) | Körs på din maskin. Laddar en engelsk basmodell som tar upp 150MB | Ändra modellen med `voxtype setup model`, och andra inställningar i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Körs på din maskin. Laddar ner sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från fackikonen i översta fältet eller genom att köra `hex` för att ändra modellen och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att veta om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierartangent, så använd `Left Alt` för kortkommandon som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, inklusive när en sådan layout är en du växlar till, håll den nere ensam en stund för att diktera. AltGr som trycks tillsammans med en annan tangent skriver fortfarande dess tecken.
- När du väljer Superwhisper inaktiveras dess eget kortkommando för att hålla nere och dess eget växlingskommando ställs in på `Ctrl + Alt + Space`, så att det hålls separat från Omarchys inspelningstangenter. Superwhisper kräver minst ett eget inspelningskortkommando, och dess avbrytningskortkommando förblir tillgängligt. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för push-to-talk eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort eventuella gamla dikteringsbindningar under _Setup > Keyboard > Keybindings_.

För dina egna kortkommandon och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden hanterar inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backends kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` på `PATH` som accepterar `start`, `stop` och `toggle` och returnerar snabbt, med en status som inte är noll vid fel. `stop` måste lyckas när leverantören är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar föregående backend och sparar valet.
- Backendnamn använder små bokstäver, siffror och bindestreck.
- Lägg till ett menyalternativ i Defaults via ett Omarchy-menytillägg för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
