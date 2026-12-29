# GUI:er

## Filer

Filer (Folio) är den grafiska filhanteraren. `Super + Shift + F` öppnar den, och `Super + Shift + Alt + F` öppnar den i den katalog som din terminal befinner sig i, vilket sparar en massa klickande. `Ctrl + L` låter dig skriva en sökväg, och att trycka på `Space` på en fil förhandsvisar den i full storlek utan att öppna den.

Stick in ett USB-minne eller ett SD-kort så monteras det automatiskt, så att det bara dyker upp i sidofältet. För allt mer avancerat — att formatera en enhet, kontrollera SMART-hälsa, skapa partitioner — starta _Disks_ från programstartaren (`Super + Space`).

En krypterad enhet ber om sitt lösenord när den ansluts. För att få en att låsas upp på egen hand lägger du till en nyckelfil till den med `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` och placerar den nyckelfilen i `~/.config/omarchy/drive-keys/<UUID>`, namngiven efter det UUID som `lsblk -dno UUID /dev/sdX1` skriver ut för den krypterade partitionen, och läsbar endast av dig (`chmod 600`). Om den nyckelfilen saknas eller nekas tillfrågas du om lösenordet som vanligt.

Dubbelklick följer vettiga standardval: bilder, videor och musik öppnas i Omaview, PDF:er i Document Viewer, Markdown i Omawrite och ren text i din redigerare, Plain om du inte väljer en annan under _Setup > Defaults > Editor_.

## Disktree

När enheten fylls upp och du inte har en aning om vad som äter upp den startar du [Disktree](https://github.com/tobi/disktree) från programstartaren (`Super + Space`). Det visar en grafisk träkarta över din hemkatalog. Större block tar upp mer utrymme; gå in i kataloger med tangentbordet eller musen, markera det som ska bort och granska dina val innan du tar bort något. Kör `disktree --disk` för att skanna hela disken.

## Obsidian

[Obsidian](https://obsidian.md/) är ett kostnadsfritt och mycket utbyggbart anteckningsprogram som använder enkla Markdown-filer för lagring.

Obsidian är kostnadsfritt för alla syften, inklusive personligt, kommersiellt och ideellt bruk.

Obsidian erbjuder också ett [kommersiellt tillägg för synkronisering](https://obsidian.md/sync) med mobilappar på iOS och Android. (https://obsidian.md/pricing).

Du startar Obsidian med `Super + Shift + O`. För att använda temasykronisering måste du välja temat `Omarchy` under inställningar.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) är Omarchys eget dödssimpla skrivprogram för Markdown. Inga valv, inga insticksprogram, bara du och orden.

Du startar Omawrite med `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) är Omarchys eget dödssimpla textredigeringsprogram för konfigurationsfiler, med vanliga tangenter som `Ctrl + S`, `Ctrl + Z` och `Ctrl + F`. Det är standardredigeraren på nya installationer, så det är den som öppnar konfigurations- och textfiler om du inte väljer en annan under _Setup > Defaults > Editor_.

Du startar Plain med `Super + Shift + N`, eller som _Text Editor_ via programstartaren (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) skapar bilder, videoklipp och låtar på din egen maskin med Omarchys [lokala modeller](17-ai.md#local-models). Beskriv en bild och se den dyka upp, ändra den sedan genom att säga vad som ska ändras.

Du startar Fantasi via programstartaren (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spelar oändlig musik i den genre du väljer, skapad på din egen maskin av den lokala musikmodellen.

Du startar Flowtunes via programstartaren (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) är ett grundläggande bildredigeringsverktyg som är utmärkt för att beskära, ändra storlek och andra grundläggande manipulationer. Förvänta dig bara inte ett Photoshop-alternativ. Men det har fortfarande en Magic Wand och lager!

Du startar Pinta via programstartaren (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) är ett temaprogram som kan extrahera färger från en bakgrundsbild och förvandla dem till ett komplett, sammanhängande tema. Det är det enklaste sättet att [skapa ditt eget tema](43-making-your-own-theme.md).

Du startar Aether via programstartaren (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) låter dig skicka filer till andra enheter på samma nätverk som kör appen, som Apples AirDrop. Det är dock plattformsoberoende, så du kan skicka filer till och från Windows, macOS, Android, iOS och naturligtvis Linux.

Du kan öppna Share-menyn med `Super + Ctrl + S` eller under _Trigger > Share_ i Omarchy-menyn. Den ger dig fyra alternativ:

- **Clipboard** skickar det du har kopierat som en textfil. Utmärkt för att få en länk eller ett stycke kod till din telefon utan att mejla dig själv.
- **File** öppnar en filväljare där du kan välja flera på en gång.
- **Folder** skickar en hel katalog.
- **Receive** öppnar LocalSend på riktigt så att en annan enhet kan skicka något till dig.

Samma sak fungerar från terminalen med `omarchy share clipboard`, `omarchy share file [path]` och `omarchy share folder [path]`. Utelämna sökvägen så får du väljaren.

Du kan också skicka direkt från filhanteraren: högerklicka på ett urval i Filer och dela det med LocalSend.

Omarchys brandvägg är stängd som standard förutom för LocalSends port, så detta fungerar direkt på en ny installation. Se [security](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) är ett komplett kontorspaket med ordbehandlare, kalkylblad, presentationer, ritprogram och mer. Det är kompatibelt med filer från Microsoft Office, så det här är ett utmärkt sätt att kunna öppna de där Word-dokumenten.

Du startar LibreOffice via programstartaren (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) är Omarchys eget dödssimpla presentationsprogram. Din presentation är en enda Markdown-fil med dess bilder och videor bredvid den: skriv varje bild under en realtidsförhandsvisning, dra bilderna till rätt ordning och presentera sedan i helskärm eller exportera till PDF och PowerPoint. Det plockar till och med upp ditt Omarchy-tema.

Du startar Hype via programstartaren (`Super + Space`). Tryck på `?` inuti det för att se varje genväg.

## Signed

[Signed](https://github.com/omacom/signed) är Omarchys eget dödssimpla sätt att signera PDF:er och fylla i dem. Placera din sparade signatur, text och dagens datum var som helst på en sida och spara sedan en signerad kopia bredvid originalet. Se [Filling out PDFs](27-filling-out-pdfs.md) för hur du gör.

Du startar Signed via programstartaren (`Super + Space`), eller öppnar en PDF med det från filhanteraren.

## Game Vibes

Game Vibes, i programstartaren (`Super + Space`), är där Omarchys små spel bor: Checkmate, ett 3D-schackspel mot en vän eller den inbyggda motståndaren; Cards, Klondike-patiens; Death Wish, ett pixelprecist plattformsspel med tio rum fulla av spikar och sågar; och Neon Swarm, ett arkadskjutspel. Varje spel är en enda webbsida som följer ditt tema. Välj ett med pilarna och `Enter`, och kom tillbaka till listan med `Esc` från ett spels titelsskärm eller `Q` medan det är pausat. Det öppnas i helskärm: `Super + F` gör det till ett fönster, och `Super + W` stänger det. Tryck på `N` i listan för att starta ett nytt spel med din agent, eller `V` på ett spel för att öppna det med agentchatten bredvid det och fortsätta arbeta på det live.

Spelen du skapar med en agent dyker också upp här: välj _Make something cool → Game_ i agentpanelen och beskriv ett, eller namnge ett spel som redan finns i Game Vibes för att fortsätta arbeta på det. Agenten kopierar det till `~/Games/vibes`, där det är ditt att ändra, och öppnar det när det är klart. Du kan själv göra den kopian med `omarchy games vibes copy <game>`. Ett spel som någon annan delar installeras som ett tema: välj _Install > Gaming > Game Vibes_ och klistra in dess git-adress, eller kör `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ tar bort ett igen, och _Update > Game Vibes Games_ hämtar nya versioner. Spel använder kopian av three.js som följer med Omarchy, så de spelas utan en anslutning.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) är Omarchys eget dödssimpla miniräknare, som öppnas i ett flytande fönster.

Du startar Omacalc med `Super + Shift + Q` (eller miniräknartangenten, om ditt tangentbord har en).

## Signal

[Signal](https://signal.org/) är pionjären inom E2E-krypterad meddelandehantering, och ett utmärkt kommunikationsalternativ för alla som föredrar att inte gå via ett av de stora teknikjättarna.

Du startar Signal med `Super + Shift + G`. Det ingår inte i basinstallationen, så första gången du trycker på det kommer Omarchy att erbjuda sig att installera det åt dig (det finns också under _Install > Service_ i Omarchy-menyn).

## Omaview

[Omaview](https://github.com/omacom/omaview) är Omarchys eget dödssimpla bildvisningsprogram och mediaspelare: ett fönster för dina foton, videor och musik. Öppna ett foto så stegar piltangenterna genom resten av dess mapp, `N` och `P` gör det för vad som helst, och `Ctrl + M` visar hela mappen som ett rutnät. Det visar också HEIC-, AVIF- och JPEG XL-foton, och fortsätter där du slutade i allt som är långt.

Tryck på `F` för helskärm, `E` för att redigera en bild i Omasnap eller trimma en video i Omacut, `Ctrl + P` för att skriva ut en bild och `Delete` för att flytta en fil till papperskorgen (`Ctrl + Z` hämtar tillbaka den). Tryck på `?` inuti det för att se varje genväg.

Du startar Omaview som _Media Viewer_ via programstartaren (`Super + Space`), eller bara dubbelklickar på en bild, video eller låt i filhanteraren.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) är Omarchys eget dödssimpla videotrimmningsprogram. När allt du behöver är att klippa bort början och slutet på ett klipp slår det att starta ett fullfjädrat videoredigeringsprogram.

Du startar Omacut via programstartaren (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) är Omarchys eget dödssimpla webbkamerainspelningsprogram. Välj din kamera och mikrofon en gång, tryck sedan på `Space` för att spela in, och igen för att pausa och återuppta samma tagning. Det spelar alltid in med din kameras högsta upplösning, med en mikrofonmätare i realtid så att du kan kontrollera dina nivåer innan du börjar.

Stoppa tagningen så öppnas den direkt i en inbyggd redigerare. Dubbelklicka på ett klipp för att dela det, dra i handtagen för att trimma varje del och ta bort de delar du inte vill ha. Spara det sedan som en MP4. Din originalinspelning behålls tills du kasserar den, så du kan alltid komma tillbaka och klippa den annorlunda.

Du startar Monologue via programstartaren (`Super + Space`).
