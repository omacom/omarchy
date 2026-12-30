# Textextrahering och diktering

Två sätt att få fram text utan att skriva den: plocka ut den ur vad som helst på skärmen, eller säg den högt.

### Textextrahering

Tryck på `Super + Ctrl + Print Screen` för att välja ett område på skärmen för textextrahering. Tesseract, en OCR-motor (för textigenkänning) med öppen källkod, omvandlar sedan snabbt markeringen till text och lägger den på urklippet. Sedan trycker du bara på `Super + V` för att klistra in. Det finns också under _Utlösare > Fånga_ i Omarchy-menyn, tillsammans med resten av [fångstverktygen](14-screenshots-recording.md).

Det är väldigt praktiskt för att plocka adresser ur sidfötter på bilder eller telefonnummer som ligger inbakade i rubriker på webbplatser.

![En notis som bekräftar att texten från markeringen kopierades till urklippet](images/text-extraction.webp)

### Diktering

Håll ned `Right Alt` och prata, så dyker den dikterade texten upp i det fokuserade inmatningsfältet. Eller tryck på `Alt + Space` för att börja diktera och igen för att sluta.

Fyra dikteringsbackends (programmen som gör transkriberingen) stöds, och samma kortkommandon fungerar med varenda en. Välj en via _Inställningar > Diktering > Motor_ i Omarchy-menyn. När du väljer en backend installeras den vid behov och blir standard för diktering.

| Backend | Hur den fungerar | Inställningar |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på nyinstallationer på alla andra språk, där ett tryck på `Alt + Space` första gången installerar den (en nedladdning på 65MB). Använder molnbearbetning utan nedladdningar av offlinemodeller | Dess eget inställningsfönster, där du väljer moln- eller lokal bearbetning. Den hålls uppdaterad av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standard på nyinstallationer på arabiska, kinesiska, nederländska, engelska, franska, tyska, grekiska, italienska, japanska, koreanska, polska, portugisiska, spanska och vietnamesiska, och den hör själv vilket av dem du talar. Körs helt och hållet på din maskin, utan konto eller bakgrundstjänst. En nedladdning på 430MB, plus cirka 440MB på Intel Panther Lake, där den körs på NPU:n. Tar också bort "eh"-ljud och felstarter | Inget att ställa in. Den skriver allt på en gång när du slutar, eller medan du talar med _Inställningar > Diktering > Live_. Namn i fönstret du dikterar i blir rätt, eftersom den läser fönstret medan du pratar, utan att lagra eller skicka något. Lista andra namn och termer den får fel under _Inställningar > Diktering > Ord_, ett per rad. Medan den lyssnar pausas musik och videor, en mikrofonikon visas i den övre raden och ett sken följer din röst längs fönstrets nederkant |
| [Voxtype](https://voxtype.io/) | Körs på din maskin. Läser in en engelsk grundmodell som tar upp 150MB | Byt modell med `voxtype setup model`, och andra inställningar i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Körs på din maskin. Laddar ned sin talmodell under installationen och körs som användartjänsten `hex.service` | Öppna dess fönster från fackikonen i den övre raden eller genom att köra `hex` för att byta modell och andra inställningar |

Kör `omarchy default dictation` för att se vilken som är vald.

Några saker att känna till om tangenterna:

- `Right Alt` startar också diktering när den används tillsammans med en annan modifierare, så använd `Left Alt` för kortkommandon som behöver Alt.
- På tangentbordslayouter där `Right Alt` är AltGr, även när en sådan layout är en du växlar till, håller du den nere för sig själv ett ögonblick för att diktera. AltGr nedtryckt tillsammans med en annan tangent skriver fortfarande ut sitt tecken.
- När du väljer Superwhisper inaktiveras dess eget håll-nere-kortkommando och dess eget växlingskommando sätts till `Ctrl + Alt + Space`, så att det hålls åtskilt från Omarchys inspelningstangenter. Superwhisper kräver minst ett eget inspelningskortkommando, och dess avbrytarkortkommando förblir tillgängligt. Ingen Superwhisper-konfiguration behövs i `~/.config/hypr/`.
- Om du ställde in diktering innan `Alt + Space` blev standard kan du fortfarande ha `F9` för tryck-för-att-tala eller `Super + Ctrl + X` för att växla diktering. Agentpanelen använder också `Super + Ctrl + X`. För att frigöra de tangenterna för appar och panelen tar du bort alla äldre dikteringsbindningar under _Inställningar > Tangentbord > Tangentbindningar_.

För dina egna kortkommandon och skript använder du `omarchy dictation start`, `omarchy dictation stop` och `omarchy dictation toggle`. Den valda backenden sköter inspelningen och transkriberingen.

### Lägga till en annan backend

Ytterligare backends kan integreras utan att ändra Omarchy:

- Tillhandahåll en körbar fil med namnet `omarchy-dictation-<backend>` på `PATH` som accepterar `start`, `stop` och `toggle` och returnerar direkt, med en status som inte är noll vid fel. `stop` måste lyckas när leverantören är inaktiv eller otillgänglig.
- Tillhandahåll `omarchy-install-dictation-<backend>` för installation; `omarchy default dictation <backend>` startar den. Den konfigurerar leverantören och anropar `omarchy-dictation-use <backend>` efter lyckad installation, vilket stoppar den föregående backenden och sparar valet.
- Backendnamn använder små bokstäver, siffror och bindestreck.
- Lägg till ett menyalternativ under `setup.dictation.engine` via ett Omarchy-menytillägg för att anropa den väljaren.
- Valfri skrivbordsintegration kan ligga i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
