# Skrivbordsappar

Det här är de grafiska appar som följer med Omarchy, för sådant du hellre slipper göra i en terminal. De flesta startar du från Omarchy-menyn (`Super + Space`, skriv sedan namnet), och de du använder dagligen har en egen snabbtangent. Webbläsare har [ett eget kapitel](18-browsers.md), precis som [webbappar](19-web-apps.md) och [terminalappar](29-tuis.md).

## Filer och diskar

### Filer

Files (Folio) är den grafiska filhanteraren. `Super + Shift + F` öppnar den, och `Super + Shift + Alt + F` öppnar den i den katalog din terminal befinner sig i, vilket sparar en hel del klickande. Med `Ctrl + L` kan du skriva en sökväg, och om du trycker på `Space` på en fil förhandsvisas den i full storlek utan att öppnas.

![Files som visar mappen Pictures i kolumner med en förhandsvisning och detaljer för den valda bilden](images/guis-folio.webp)

Anslut ett USB-minne eller ett SD-kort så monteras det automatiskt, så det dyker helt enkelt upp i sidofältet. För allt mer avancerat — formatera en enhet, kontrollera SMART-hälsa, skapa partitioner — startar du _Disks_ från Omarchy-menyn (`Super + Space`). SMART är enhetens egen hälsorapport.

En krypterad enhet ber om sitt lösenord när den ansluts. Så här får du en att låsas upp av sig själv:

1. Lägg till en nyckelfil till den med `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Ta reda på UUID för den krypterade partitionen med `lsblk -dno UUID /dev/sdX1`.
3. Placera nyckelfilen i `~/.config/omarchy/drive-keys/<UUID>`, läsbar endast av dig (`chmod 600`).

Om den nyckelfilen saknas eller nekas tillträde blir du ombedd att ange lösenordet som vanligt.

Dubbelklick följer vettiga standardval: bilder, videor och musik öppnas i Omaview, PDF:er i Document Viewer, Markdown i Omawrite och vanlig text i din redigerare, Plain om du inte väljer en annan under _Setup > Defaults > Editor_.

#### Andra datorer, nätverksresurser och telefoner

Maskiner i ditt [Tailscale](36-networking.md#tailscale)-nätverk dyker upp av sig själva i sidofältet i Files och öppnas via SFTP. Det är det enklaste sättet att nå dina egna datorer.

En Windows-resurs eller en NAS kräver först ett kommando i en terminal. Omarchy levereras med det som behövs för att montera dem, men Files har ingen knapp för det:

```
gio mount smb://nas.local/photos
```

Den ber om ett användarnamn och lösenord om resursen kräver det. Resursen visas sedan som en mapp under `/run/user/$UID/gvfs/`, som du kan öppna i Files genom att trycka på `Ctrl + L` och skriva den sökvägen, och fästa med `Ctrl + P` så att den bara är ett klick bort nästa gång. NFS fungerar på samma sätt med `nfs://server/path`. `gio mount -u smb://nas.local/photos` kopplar bort den.

En Android-telefon fungerar på samma sätt via en USB-kabel. Ställ in telefonen på _File transfer_ när den frågar vad kabeln ska användas till, kör sedan `gio mount -li` för att se dess adress (den börjar med `mtp://`), montera den med `gio mount`, så visas dess lagringsutrymme i samma mapp.

iPhone stöds inte via kabel. Använd [LocalSend](#localsend) i stället, som fungerar med vilken telefon som helst i samma Wi-Fi och inte kräver någon kabel alls.

#### Öppna en fil i en annan app

För att öppna en fil i något annat än standardappen högerklickar du på den i Files (eller trycker på `Alt + Enter`) och väljer att öppna den med en annan app.

Din webbläsare, terminal och redigerare väljer du under _Setup > Defaults_ i Omarchy-menyn, och alla appar följer det valet.

För alla andra typer av filer ändrar du standardvalet från en terminal. Säg att du vill att PDF:er ska öppnas i Chrome i stället för Document Viewer:

1. Fråga vilken typ av fil det är: `xdg-mime query filetype ~/Documents/report.pdf` svarar `application/pdf`.
2. Ta reda på appens namn: `ls /usr/share/applications ~/.local/share/applications` listar alla appar som `.desktop`-filer, och Chromes är `google-chrome.desktop`.
3. Slå ihop de två: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` visar vad som är inställt just nu.

### Disktree

När enheten fylls upp och du inte har en aning om vad som äter upp den startar du [Disktree](https://github.com/tobi/disktree) från Omarchy-menyn (`Super + Space`). Den visar en grafisk trädkarta över din hemkatalog. Större block tar upp mer utrymme; navigera in i kataloger med tangentbordet eller musen, markera det som ska bort och granska dina val innan du tar bort något. Kör `disktree --disk` för att skanna hela disken.

## Skrivande och kontor

### Plain

[Plain](https://github.com/omacom/plain) är Omarchys egen dödligt enkla textredigerare för konfigurationsfiler, med vanliga tangenter som `Ctrl + S`, `Ctrl + Z` och `Ctrl + F`. Det är standardredigeraren på nya installationer, så det är den som öppnar konfigurations- och textfiler om du inte väljer en annan under _Setup > Defaults > Editor_.

![Plain som redigerar en Lua-konfigurationsfil med en fillista i sidofältet](images/guis-plain.webp)

Du startar Plain med `Super + Shift + N`, eller som _Text Editor_ via Omarchy-menyn (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) är Omarchys egen dödligt enkla skrivapp för Markdown. Inga valv, inga tillägg, bara du och orden.

Du startar Omawrite med `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) är en kostnadsfri och mycket utbyggbar anteckningsapp som använder enkla Markdown-filer för lagring.

Obsidian är kostnadsfritt för alla ändamål, inklusive personligt, kommersiellt och ideellt bruk. Det erbjuder också ett [kommersiellt tillägg för synkronisering](https://obsidian.md/sync) med mobilappar på iOS och Android (se [priser](https://obsidian.md/pricing)).

Du startar Obsidian med `Super + Shift + O`. För att få den att följa ditt Omarchy-tema väljer du Omarchy-temat via _Appearance > Themes_ inuti appen.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) är ett komplett kontorspaket med ordbehandlare, kalkylblad, presentationer, ritprogram med mera. Det är kompatibelt med filer från Microsoft Office, så det här är ett utmärkt sätt att kunna öppna de där Word-dokumenten.

Du startar LibreOffice via Omarchy-menyn (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) är Omarchys egen presentationsapp. Din presentation är en enda Markdown-fil med dess bilder och videor bredvid: skriv varje bild under en liveförhandsvisning, dra bilderna i ordning, presentera sedan i helskärm eller exportera till PDF och PowerPoint. Den plockar till och med upp ditt Omarchy-tema.

![Hype som redigerar en bild, med miniatyrer av bilderna till vänster och bildens Markdown under förhandsvisningen](images/guis-hype.webp)

Du startar Hype via Omarchy-menyn (`Super + Space`). Tryck på `?` inuti den för att se alla snabbtangenter.

### Signed

[Signed](https://github.com/omacom/signed) är Omarchys eget sätt att signera PDF:er och fylla i dem. Placera din sparade signatur, text och dagens datum var som helst på en sida och spara sedan en signerad kopia bredvid originalet. Se [Fylla i PDF:er](21-filling-out-pdfs.md) för hur du gör.

![Signed med ett hyresavtal ifyllt med datum och en signatur](images/guis-signed.webp)

Du startar Signed via Omarchy-menyn (`Super + Space`), eller öppnar en PDF med den från filhanteraren.

## Bilder, video och musik

### Omaview

[Omaview](https://github.com/omacom/omaview) är Omarchys egen bildvisare och mediespelare: ett fönster för dina foton, videor och din musik. Öppna ett foto så stegar piltangenterna igenom resten av dess mapp, `N` och `P` gör det för vad som helst, och `Ctrl + M` visar hela mappen som ett rutnät. Den visar också HEIC-, AVIF- och JPEG XL-foton, och fortsätter där du slutade i allt som är långt.

![Omaview som visar en mapp med bilder som ett rutnät av miniatyrer](images/guis-omaview.webp)

Tryck på `F` för helskärm, `E` för att redigera en bild i Omasnap eller trimma en video i Omacut, `Ctrl + P` för att skriva ut en bild och `Delete` för att flytta en fil till Trash (`Ctrl + Z` tar tillbaka den). Tryck på `?` inuti den för att se alla snabbtangenter.

Du startar Omaview som _Media Viewer_ via Omarchy-menyn (`Super + Space`), eller dubbelklickar bara på en bild, video eller låt i filhanteraren.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) är Omarchys egen videotrimmare. När allt du behöver är att klippa bort början och slutet av ett klipp slår den att starta en fullfjädrad videoredigerare.

Du startar Omacut via Omarchy-menyn (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) är Omarchys egen webbkamerainspelare. Välj din kamera och mikrofon en gång, tryck sedan på `Space` för att spela in, och igen för att pausa och återuppta samma tagning. Den spelar alltid in med kamerans högsta upplösning, med en livemikrofonmätare så att du kan kontrollera dina nivåer innan du börjar.

Avsluta tagningen så öppnas den direkt i en inbyggd redigerare. Dubbelklicka på ett klipp för att dela det, dra i handtagen för att trimma varje del och ta bort de delar du inte vill ha. Spara det sedan som en MP4. Din originalinspelning behålls tills du kastar den, så du kan alltid komma tillbaka och klippa den annorlunda.

Du startar Monologue via Omarchy-menyn (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) är ett grundläggande bildredigeringsverktyg som är utmärkt för beskärning, storleksändring och annan grundläggande bearbetning. Förvänta dig bara inte ett alternativ till Photoshop. Men den har ändå en Magic Wand och lager!

Du startar Pinta via Omarchy-menyn (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) skapar bilder, videoklipp och låtar på din egen maskin med Omarchys [lokala modeller](32-ai.md#local-models). Beskriv en bild och se den dyka upp, ändra den sedan genom att säga vad som ska ändras.

![Fantasi som visar en genererad bild med tidigare resultat längs sidan](images/guis-fantasi.webp)

Du startar Fantasi via Omarchy-menyn (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spelar oändlig musik i den genre du väljer, skapad på din egen maskin av den lokala musikmodellen.

![Flowtunes som spelar en lo-fi-låt med en vågform och uppspelningskontroller](images/guis-flowtunes.webp)

Du startar Flowtunes via Omarchy-menyn (`Super + Space`).

## Delning och meddelanden

### LocalSend

[LocalSend](https://localsend.org/) låter dig skicka filer till andra enheter i samma nätverk som kör appen, som Apples AirDrop. Den är dock plattformsoberoende, så du kan skicka filer till och från Windows, macOS, Android, iOS och naturligtvis Linux.

Du kan öppna Share-menyn med `Super + Ctrl + S` eller under _Trigger > Share_ i Omarchy-menyn. Den ger dig fyra alternativ:

- **Clipboard** skickar det du har kopierat som en textfil. Utmärkt för att få en länk eller ett stycke kod till din telefon utan att mejla dig själv.
- **File** öppnar en filväljare där du kan välja flera samtidigt.
- **Folder** skickar en hel katalog.
- **Receive** öppnar LocalSend på riktigt så att en annan enhet kan skicka något till dig.

Samma sak fungerar från terminalen med `omarchy share clipboard`, `omarchy share file [path]` och `omarchy share folder [path]`. Utelämna sökvägen så får du väljaren.

Du kan också skicka direkt från filhanteraren: högerklicka på ett urval i Files och dela det med LocalSend.

Omarchys brandvägg är stängd som standard förutom för LocalSends port, så det här fungerar direkt på en ny installation. Se [säkerhet](49-security.md).

### Signal

[Signal](https://signal.org/) är pionjären inom end-to-end-krypterade meddelanden, och ett utmärkt kommunikationsalternativ för alla som föredrar att inte gå via någon av de stora teknikjättarna.

Du startar Signal med `Super + Shift + G`. Den ingår inte i grundinstallationen, så första gången du trycker på det kommer Omarchy att erbjuda sig att installera den åt dig (den finns också under _Install > Service_ i Omarchy-menyn).

## Verktyg och spel

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) är Omarchys egen miniräknare, som öppnas i ett flytande fönster.

Du startar Omacalc med `Super + Shift + Q` (eller miniräknartangenten, om ditt tangentbord har en sådan).

### Aether

[Aether](https://github.com/bjarneo/aether) är en temaapp som kan extrahera färger från en bakgrundsbild och förvandla dem till ett komplett, sammanhängande tema. Det är det enklaste sättet att [skapa ditt eget tema](43-making-your-own-theme.md).

Du startar Aether via Omarchy-menyn (`Super + Space`).

### Game Vibes

Game Vibes, i Omarchy-menyn (`Super + Space`), är där Omarchys små spel bor. Varje spel är en enda webbsida som följer ditt tema:

![Game Vibes-startprogrammet med Cards valt och fler spel till höger](images/guis-game-vibes.webp)

- **Checkmate** är ett 3D-schackspel mot en vän eller den inbyggda motståndaren.
- **Cards** är Klondike-patiens.
- **Death Wish** är ett pixelprecist plattformsspel med tio rum fulla av spikar och sågar.
- **Neon Swarm** är ett arkadskjutspel.

Game Vibes öppnas i helskärm: `Super + F` gör det till ett fönster, och `Super + W` stänger det.

| Tangent | Funktion |
| --- | --- |
| Pilar och `Return` | Välj ett spel |
| `Esc` från ett spels titelsskärm, eller `Q` medan det är pausat | Gå tillbaka till listan |
| `N` i listan | Starta ett nytt spel med din [agent](32-ai.md) |
| `V` på ett spel | Öppna det med agentchatten bredvid och fortsätt arbeta på det live |

Spelen du skapar med en agent dyker också upp här: välj _Make something cool > Game_ i agentpanelen och beskriv ett, eller namnge ett spel som redan finns i Game Vibes för att fortsätta arbeta på det. Agenten kopierar det till `~/Games/vibes`, där det är ditt att ändra, och öppnar det när det är klart. Du kan göra den kopian själv med `omarchy games vibes copy <game>`.

Ett spel som någon annan delar installeras som ett tema: välj _Install > Gaming > Game Vibes_ och klistra in dess git-adress, eller kör `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ tar bort ett igen, och _Update > Game Vibes Games_ hämtar nya versioner. Spel använder den kopia av three.js som följer med Omarchy, så de går att spela utan en anslutning.
