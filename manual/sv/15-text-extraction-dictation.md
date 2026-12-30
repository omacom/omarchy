# Textextrahering & diktering

Två sätt att få fram text utan att skriva den: hämta den från vad som helst på skärmen, eller säg den högt.

### Textextrahering

Tryck på `Super + Ctrl + Print Screen` för att välja ett område på skärmen för textextrahering. Tesseract, en OCR-motor (textigenkänning) med öppen källkod, omvandlar sedan snabbt markeringen till text och lägger den i urklipp. Sedan trycker du bara på `Super + V` för att klistra in. Funktionen finns också under _Trigger > Capture_ i Omarchy-menyn, tillsammans med resten av [fångstverktygen](14-screenshots-recording.md).

Det är mycket användbart för att hämta adresser ur sidfötter på bilder eller telefonnummer som är inbäddade i rubriker på webbplatser.

![En avisering som bekräftar att text från markeringen kopierades till urklipp](images/text-extraction.webp)

### Diktering

Håll nere `Right Alt` och tala, så visas den dikterade texten i det fokuserade inmatningsfältet. Eller tryck på `Alt + Space` för att börja diktera och tryck igen för att stoppa.

Fyra dikteringsbackendar (programmen som utför transkriberingen) stöds, och samma kortkommandon fungerar med alla. Välj en via _Setup > Defaults > Dictation_ i Omarchy-menyn. Att välja en backend installerar den vid behov och gör den till standard för diktering.

| Backend | Så fungerar den | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standardvalet vid nya installationer på alla andra språk, med molnbearbetning utan nedladdningar av offlinemodeller | Dess eget inställningsfönster, där du väljer moln- eller lokal bearbetning. Den hålls uppdaterad av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standardvalet vid nya installationer på arabiska, kinesiska, nederländska, engelska, franska, tyska, grekiska, italienska, japanska, koreanska, polska, portugisiska, spanska och vietnamesiska, och den hör själv vilket av dem du talar. Körs helt på din dator, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där den körs på NPU:n. Tar också bort "um"-ljud och felstarter | Inget att ställa in. Den skriver medan du talar, eller allt på en gång när du stoppar med `omarchy dictation live off`. Medan den lyssnar pausas musik och videor, en mikrofonikon visas i den övre panelen och ett sken följer din röst längs fönstrets nederkant |
| [Voxtype](https://voxtype.io/) | Körs på din dator. Läser in en grundläggande engelsk modell som tar upp 150MB | Byt modell med `voxtype setup model`, och andra inställningar i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Körs på din dator. Hämtar sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från brickikonen i den övre panelen eller genom att köra `hex` för att byta modell och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att veta om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierare, så använd `Left Alt` för kortkommandon som kräver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, även när en sådan layout är en som du växlar till, håller du den nere för sig själv en stund för att diktera. AltGr som trycks tillsammans med en annan tangent skriver fortfarande sitt tecken.
- Att välja Superwhisper inaktiverar dess eget kortkommando för att hålla nere och ställer in dess eget växlingskommando till `Ctrl + Alt + Space`, så att det hålls avskilt från Omarchys inspelningstangenter. Superwhisper kräver minst ett eget inspelningskortkommando, och dess kortkommando för att avbryta förblir tillgängligt. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för push-to-talk eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra tangenterna för appar och panelen tar du bort eventuella gamla dikteringsbindningar under _Setup > Keyboard > Keybindings_.

För dina egna kortkommandon och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden hanterar inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backendar kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` i `PATH` som accepterar `start`, `stop` och `toggle` och återvänder direkt, med en status som inte är noll vid fel. `stop` måste lyckas när leverantören är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den föregående backenden och sparar valet.
- Backend-namn använder gemener, siffror och bindestreck.
- Lägg till en menypost för Defaults via ett tillägg för Omarchy-menyn för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
