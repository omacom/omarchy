# Textutvinning & diktering

Två sätt att få fram text utan att skriva den: dra ut den ur vad som helst på skärmen, eller säg den högt.

### Textutvinning

Tryck på `Super + Ctrl + Print Screen` för att välja ett område på skärmen för textutvinning. Tesseract, en OCR-motor (textigenkänning) med öppen källkod, omvandlar sedan snabbt markeringen till text och lägger den i urklippet. Sedan trycker du bara på `Super + V` för att klistra in. Den finns också under _Utlösare > Fånga_ i Omarchy-menyn, tillsammans med resten av [fångstverktygen](14-screenshots-recording.md).

Det här är väldigt användbart för att plocka adresser ur bildsidfötter eller telefonnummer som ligger inbäddade i rubriker på webbplatser.

![En avisering som bekräftar att text från markeringen kopierades till urklippet](images/text-extraction.webp)

### Diktering

Håll ned `Right Alt` och prata, så dyker den dikterade texten upp i det fokuserade inmatningsfältet när du släpper. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Fyra dikterings-backends (programmen som sköter transkriberingen) stöds, och samma kortkommandon fungerar med alla. Välj en via _Inställningar > Standardval > Diktering_ i Omarchy-menyn. När du väljer en backend installeras den om det behövs och görs till standard för diktering.

| Backend | Så fungerar den | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standardvalet vid nya installationer på alla andra språk, med molnbearbetning utan nedladdningar av offline-modeller | Ett eget inställningsfönster, där du väljer moln- eller lokal bearbetning. Den hålls uppdaterad av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standardvalet vid nya installationer på arabiska, kinesiska, nederländska, engelska, franska, tyska, grekiska, italienska, japanska, koreanska, polska, portugisiska, spanska och vietnamesiska, och den hör själv vilket av dem du talar. Körs helt och hållet på din dator, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där den körs på NPU:n. Tar även bort "ehm" och omtagningar | Ingenting att ställa in. Medan den lyssnar pausas musik och videor, en mikrofonikon visas i den övre panelen och ett sken följer din röst längs fönstrets nederkant |
| [Voxtype](https://voxtype.io/) | Körs på din dator. Laddar en engelsk basmodell som tar upp 150MB | Byt modell med `voxtype setup model`, och andra inställningar i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Körs på din dator. Laddar ned sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från ikonen i systemfältet i den övre panelen eller genom att köra `hex` för att byta modell och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att känna till om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierare, så använd `Left Alt` för kortkommandon som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, även när en sådan layout är en du växlar till, håller du den nedtryckt för sig själv ett ögonblick för att diktera. AltGr nedtryckt tillsammans med en annan tangent skriver fortfarande ut sitt tecken.
- När du väljer Superwhisper inaktiveras dess eget håll-kortkommando och dess eget växlingskommando sätts till `Ctrl + Alt + Space`, så att det hålls separat från Omarchys inspelningstangenter. Superwhisper kräver minst ett eget inspelningskortkommando, och dess avbryt-kortkommando förblir tillgängligt. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för tryck-för-att-tala eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort eventuella äldre dikteringsbindningar under _Inställningar > Tangentbord > Tangentbindningar_.

För dina egna kortkommandon och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden sköter inspelningen och transkriberingen.

### Lägga till ytterligare en backend

Ytterligare backends kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` i `PATH` som accepterar `start`, `stop` och `toggle` och returnerar direkt, med en status som inte är noll vid fel. `stop` måste lyckas när leverantören är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den föregående backenden och sparar valet.
- Backend-namn använder små bokstäver, siffror och bindestreck.
- Lägg till en menypost för Standardval via ett Omarchy-menytillägg för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
