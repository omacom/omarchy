# Textextraktion och diktering

Två sätt att få fram text utan att skriva den: plocka ut den ur vad som helst på skärmen, eller säg den.

### Textextraktion

Tryck på `Super + Ctrl + Print Screen` för att markera ett område på skärmen för textextraktion. Tesseract, en OCR-motor (textigenkänning) med öppen källkod, omvandlar sedan snabbt markeringen till text och lägger den i urklippet. Sedan trycker du bara på `Super + V` för att klistra in. Den finns också under _Utlösare > Fånga_ i Omarchy-menyn, tillsammans med resten av [fångstverktygen](14-screenshots-recording.md).

Det här är väldigt användbart för att plocka adresser ur sidfötter på bilder eller telefonnummer som ligger inbäddade i rubriker på webbplatser.

![En avisering som bekräftar att text från markeringen kopierades till urklippet](images/text-extraction.webp)

### Diktering

Håll ned `Right Alt` och prata, så visas den dikterade texten i det fokuserade inmatningsfältet. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Tre dikteringsbackends (programmen som transkriberar) stöds, och samma snabbtangenter fungerar med allihop. Välj en via _Inställningar > Diktering > Motor_ i Omarchy-menyn. När du väljer en backend installeras den om det behövs och görs till standard för diktering.

| Backend | Hur den fungerar | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på nyinstallationer på alla andra språk, där ett tryck på `Alt + Space` första gången installerar den (en nedladdning på 65MB). Använder molnbearbetning utan nedladdning av offline-modeller | Ett eget inställningsfönster, där du väljer moln- eller lokal bearbetning. Den hålls uppdaterad av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standard på nyinstallationer på arabiska, kinesiska, nederländska, engelska, franska, tyska, grekiska, italienska, japanska, koreanska, polska, portugisiska, spanska och vietnamesiska, och den hör själv vilket av dem du talar. Körs helt på din egen dator, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där den körs på NPU. Tar också bort ”um”-ljud och felsägningar | Inget att ställa in. Den skriver allt på en gång när du slutar, eller medan du talar med _Inställningar > Diktering > Live_. Namn i fönstret du dikterar i blir rätt, eftersom den läser fönstret medan du pratar, utan att lagra eller skicka något. Lista andra namn och termer som den uppfattar fel under _Inställningar > Diktering > Ord_, ett per rad. Medan den lyssnar pausas musik och videor, en mikrofonikon visas i den övre raden och ett sken följer din röst längs fönstrets nederkant |
| [Hex](https://anoma.ly/hex/) | Körs på din egen dator. Laddar ned sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från fackikonen i den övre raden eller genom att köra `hex` för att ändra modellen och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att veta om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierartangent, så använd `Left Alt` för snabbtangenter som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, även när en sådan layout är en du växlar till, håller du den nedtryckt för sig själv en stund för att diktera. AltGr tillsammans med en annan tangent skriver fortfarande ut sitt tecken.
- När du väljer Superwhisper inaktiveras dess egen håll-snabbtangent och dess egen växlingsfunktion sätts till `Ctrl + Alt + Space`, så att den hålls skild från Omarchys inspelningstangenter. Superwhisper kräver minst en egen inspelningssnabbtangent, och dess avbrytningssnabbtangent förblir tillgänglig. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för push-to-talk eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort eventuella gamla dikteringsbindningar under _Inställningar > Tangentbord > Tangentbindningar_.

För egna snabbtangenter och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden sköter inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backends kan integreras utan att Omarchy ändras:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` i `PATH` som accepterar `start`, `stop` och `toggle` och returnerar direkt, med en status som inte är noll vid fel. `stop` måste lyckas när leverantören är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den föregående backenden och sparar valet.
- Backend-namn använder små bokstäver, siffror och bindestreck.
- Lägg till en menypost under `setup.dictation.engine` via ett Omarchy-menytillägg för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
