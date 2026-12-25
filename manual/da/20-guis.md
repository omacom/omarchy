# Skrivebordsapps

Det er de grafiske apps, der følger med Omarchy, til de ting, du hellere vil slippe for at gøre i en terminal. De fleste starter fra Omarchy-menuen (`Super + Space`, skriv så navnet), og dem, du bruger hver dag, har deres egen genvejstast. Browsere har [deres eget kapitel](18-browsers.md), ligesom [webapps](19-web-apps.md) og [terminalapps](29-tuis.md).

## Filer og diske

### Files

Files (Folio) er den grafiske filhåndtering. `Super + Shift + F` åbner den, og `Super + Shift + Alt + F` åbner den i den mappe, din terminal befinder sig i, hvilket sparer en masse klik. Med `Ctrl + L` kan du skrive en sti, og hvis du trykker på `Space` på en fil, får du en forhåndsvisning af den i fuld størrelse uden at åbne den.

![Files, der viser mappen Pictures i kolonner med en forhåndsvisning og detaljer om det valgte billede](images/guis-folio.webp)

Sæt en USB-nøgle eller et SD-kort i, så bliver det monteret automatisk og dukker bare op i sidebjælken. Til alt det mere indviklede — at formatere et drev, tjekke SMART-tilstand, oprette partitioner — skal du starte _Disks_ fra Omarchy-menuen (`Super + Space`). SMART er drevets egen tilstandsrapport.

Et krypteret drev beder om sin adgangskode, når det bliver tilsluttet. Sådan får du et til at låse op af sig selv:

1. Føj en nøglefil til det med `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Find UUID'en for den krypterede partition med `lsblk -dno UUID /dev/sdX1`.
3. Læg nøglefilen i `~/.config/omarchy/drive-keys/<UUID>`, så kun du kan læse den (`chmod 600`).

Hvis den nøglefil mangler eller bliver afvist, bliver du bedt om adgangskoden som sædvanlig.

Dobbeltklik følger fornuftige standarder: billeder, videoer og musik åbner i Omaview, PDF'er i Document Viewer, Markdown i Omawrite og almindelig tekst i din editor, Plain, medmindre du vælger en anden under _Setup > Defaults > Editor_.

#### Andre computere, netværksdelinger og telefoner

Maskiner på dit [Tailscale](36-networking.md#tailscale)-netværk dukker op af sig selv i sidebjælken i Files og åbner over SFTP. Det er den nemmeste måde at nå dine egne computere på.

En Windows-deling eller en NAS kræver først én kommando i en terminal. Omarchy leveres med det, der skal til for at montere dem, men Files har ingen knap til det:

```
gio mount smb://nas.local/photos
```

Den beder om et brugernavn og en adgangskode, hvis delingen kræver dem. Delingen vises derefter som en mappe under `/run/user/$UID/gvfs/`, som du kan åbne i Files ved at trykke på `Ctrl + L` og skrive den sti, og fastgøre med `Ctrl + P`, så den er ét klik væk næste gang. NFS fungerer på samme måde med `nfs://server/path`. `gio mount -u smb://nas.local/photos` afbryder forbindelsen til den.

En Android-telefon fungerer på samme måde over et USB-kabel. Sæt telefonen til _File transfer_, når den spørger, hvad kablet skal bruges til, kør så `gio mount -li` for at se dens adresse (den starter med `mtp://`), monter den med `gio mount`, og dens lager vises i den samme mappe.

iPhones understøttes ikke over et kabel. Brug [LocalSend](#localsend) i stedet, som fungerer med enhver telefon på det samme Wi-Fi og slet ikke kræver noget kabel.

#### Sådan åbner du en fil i en anden app

Hvis du vil åbne en enkelt fil i noget andet end standarden, skal du højreklikke på den i Files (eller trykke på `Alt + Enter`) og vælge at åbne den med en anden app.

Din browser, terminal og editor vælges under _Setup > Defaults_ i Omarchy-menuen, og hver app følger det valg.

For enhver anden type fil ændrer du standarden fra en terminal. Sig, at du vil have PDF'er til at åbne i Chrome i stedet for Document Viewer:

1. Spørg, hvilken slags fil det er: `xdg-mime query filetype ~/Documents/report.pdf` svarer `application/pdf`.
2. Find appens navn: `ls /usr/share/applications ~/.local/share/applications` viser hver app som en `.desktop`-fil, og Chromes er `google-chrome.desktop`.
3. Sæt de to sammen: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` viser, hvad der er indstillet lige nu.

### Disktree

Når drevet bliver fyldt, og du ikke aner, hvad der æder pladsen, skal du starte [Disktree](https://github.com/tobi/disktree) fra Omarchy-menuen (`Super + Space`). Den viser et grafisk treemap over din hjemmemappe. Større blokke fylder mere; gå ind i mapper med tastaturet eller musen, markér det, der skal væk, og gennemgå dine valg, før du fjerner noget. Kør `disktree --disk` for at scanne hele disken.

## Skrivning og kontor

### Plain

[Plain](https://github.com/omacom/plain) er Omarchys egen superenkle teksteditor til konfigurationsfiler, med almindelige taster som `Ctrl + S`, `Ctrl + Z` og `Ctrl + F`. Den er standardeditoren på nye installationer, så det er den, der åbner konfigurations- og tekstfiler, medmindre du vælger en anden under _Setup > Defaults > Editor_.

![Plain, der redigerer en Lua-konfigurationsfil med en filliste i sidebjælken](images/guis-plain.webp)

Du starter Plain med `Super + Shift + N`, eller som _Text Editor_ via Omarchy-menuen (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) er Omarchys egen superenkle Markdown-skriveapp. Ingen vaults, ingen plugins, bare dig og ordene.

Du starter Omawrite med `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) er en gratis noteapp, der kan udvides i høj grad, og som bruger enkle Markdown-filer til lagring.

Obsidian er gratis til alle formål, herunder privat, kommerciel og nonprofit brug. Den tilbyder også en [kommerciel tilføjelse til synkronisering](https://obsidian.md/sync) med mobilapps på iOS og Android (se [priser](https://obsidian.md/pricing)).

Du starter Obsidian med `Super + Shift + O`. Hvis den skal følge dit Omarchy-tema, skal du vælge Omarchy-temaet via _Appearance > Themes_ inde i appen.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) er en komplet kontorpakke med tekstbehandling, regneark, præsentationer, tegneprogram og mere. Den er kompatibel med filer fra Microsoft Office, så det er en god måde at kunne åbne de Word-dokumenter på.

Du starter LibreOffice via Omarchy-menuen (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) er Omarchys egen præsentationsapp. Dit deck er en enkelt Markdown-fil med sine billeder og videoer ved siden af: skriv hvert slide under en live forhåndsvisning, træk slides på plads i rækkefølge, præsentér så i fuldskærm eller eksportér til PDF og PowerPoint. Den bruger endda dit Omarchy-tema.

![Hype, der redigerer et slide, med slidethumbnails til venstre og slidets Markdown under forhåndsvisningen](images/guis-hype.webp)

Du starter Hype via Omarchy-menuen (`Super + Space`). Tryk på `?` inde i den for at se hver genvejstast.

### Signed

[Signed](https://github.com/omacom/signed) er Omarchys egen måde at underskrive PDF'er og udfylde dem på. Placér din gemte underskrift, tekst og dagens dato hvor som helst på en side, gem så en underskrevet kopi ved siden af originalen. Se [Sådan udfylder du PDF'er](21-filling-out-pdfs.md) for at se hvordan.

![Signed med en lejeaftale udfyldt med datoer og en underskrift](images/guis-signed.webp)

Du starter Signed via Omarchy-menuen (`Super + Space`), eller åbner en PDF med den fra filhåndteringen.

## Billeder, video og musik

### Omaview

[Omaview](https://github.com/omacom/omaview) er Omarchys egen billedfremviser og medieafspiller: ét vindue til dine fotos, videoer og musik. Åbn et foto, og piletasterne går gennem resten af dets mappe, `N` og `P` gør det for alt, og `Ctrl + M` viser hele mappen som et gitter. Den viser også HEIC-, AVIF- og JPEG XL-fotos og fortsætter, hvor du slap, i alt det lange.

![Omaview, der viser en mappe med billeder som et gitter af thumbnails](images/guis-omaview.webp)

Tryk på `F` for fuldskærm, `E` for at redigere et billede i Omasnap eller trimme en video i Omacut, `Ctrl + P` for at udskrive et billede og `Delete` for at flytte en fil til papirkurven (`Ctrl + Z` henter den tilbage). Tryk på `?` inde i den for at se hver genvejstast.

Du starter Omaview som _Media Viewer_ via Omarchy-menuen (`Super + Space`), eller dobbeltklikker bare på et billede, en video eller en sang i filhåndteringen.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) er Omarchys egen videotrimmer. Når alt, hvad du har brug for, er at klippe starten og slutningen af et klip, slår den at fyre en fuld videoeditor op.

Du starter Omacut via Omarchy-menuen (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) er Omarchys egen webcamoptager. Vælg dit kamera og din mikrofon én gang, tryk så på `Space` for at optage, og igen for at sætte den samme optagelse på pause og genoptage den. Den optager altid i dit kameras højeste opløsning, med en live mikrofonmåler, så du kan tjekke dine niveauer, før du går i gang.

Stop optagelsen, så åbner den med det samme i en indbygget editor. Dobbeltklik på et klip for at dele det, træk i håndtagene for at trimme hvert stykke, og fjern de dele, du ikke vil have. Gem den så som en MP4. Din originale optagelse bliver gemt, indtil du kasserer den, så du altid kan vende tilbage og klippe den anderledes.

Du starter Monologue via Omarchy-menuen (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) laver billeder, videoklip og sange på din egen maskine med Omarchys [lokale modeller](32-ai.md#local-models). Beskriv et billede og se det dukke op, ændr det så ved at sige, hvad der skal ændres.

![Fantasi, der viser et genereret billede med tidligere resultater ned langs siden](images/guis-fantasi.webp)

Du starter Fantasi via Omarchy-menuen (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) afspiller endeløs musik i den genre, du vælger, lavet på din egen maskine af den lokale musikmodel.

![Flowtunes, der afspiller et lo-fi-nummer med en bølgeform og afspilningskontroller](images/guis-flowtunes.webp)

Du starter Flowtunes via Omarchy-menuen (`Super + Space`).

## Deling og beskeder

### LocalSend

[LocalSend](https://localsend.org/) lader dig sende filer til andre enheder på det samme netværk, der kører appen, ligesom Apples AirDrop. Den er dog på tværs af platforme, så du kan sende filer til og fra Windows, macOS, Android, iOS og selvfølgelig Linux.

Du kan åbne menuen Share på `Super + Ctrl + S` eller under _Trigger > Share_ i Omarchy-menuen. Den giver dig fire muligheder:

- **Clipboard** sender, hvad end du har kopieret, som en tekstfil. Perfekt til at få et link eller et uddrag over på din telefon uden at sende en e-mail til dig selv.
- **File** åbner en filvælger, hvor du kan vælge flere på én gang.
- **Folder** sender en hel mappe.
- **Receive** åbner selve LocalSend, så en anden enhed kan sende noget til dig.

Det samme fungerer fra terminalen med `omarchy share clipboard`, `omarchy share file [path]` og `omarchy share folder [path]`. Udelader du stien, får du vælgeren.

Du kan også sende direkte fra filhåndteringen: højreklik på et hvilket som helst valg i Files og del det med LocalSend.

Omarchys firewall er lukket som standard undtagen for LocalSends port, så det fungerer fra starten på en ny installation. Se [sikkerhed](49-security.md).

### Signal

[Signal](https://signal.org/) er pioneren inden for end-to-end-krypterede beskeder og en god kommunikationsmulighed for enhver, der foretrækker ikke at gå gennem et af de store techkonglomerater.

Du starter Signal med `Super + Shift + G`. Den er ikke en del af basisinstallationen, så første gang du trykker på den, tilbyder Omarchy at installere den for dig (den findes også under _Install > Service_ i Omarchy-menuen).

## Værktøjer og spil

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) er Omarchys egen lommeregner, som åbner i et flydende vindue.

Du starter Omacalc med `Super + Shift + Q` (eller lommeregnertasten, hvis dit tastatur har en).

### Aether

[Aether](https://github.com/bjarneo/aether) er en temaapp, der kan udtrække farver fra et baggrundsbillede og omdanne dem til et komplet, sammenhængende tema. Det er den nemmeste måde at [lave dit eget tema](43-making-your-own-theme.md) på.

Du starter Aether via Omarchy-menuen (`Super + Space`).

### Game Vibes

Game Vibes, i Omarchy-menuen (`Super + Space`), er der, hvor Omarchys små spil bor. Hvert er en enkelt webside, der følger dit tema:

![Game Vibes-launcheren med Cards valgt og flere spil til højre](images/guis-game-vibes.webp)

- **Checkmate** er et 3D-skakspil mod en ven eller den indbyggede modstander.
- **Cards** er Klondike-kabale.
- **Death Wish** er en pixelpræcis platformer med ti rum fulde af pigge og save.
- **Neon Swarm** er et arkadeskydespil.

Game Vibes åbner i fuldskærm: `Super + F` gør den til et vindue, og `Super + W` lukker den.

| Tast | Funktion |
| --- | --- |
| Pile og `Return` | Vælg et spil |
| `Esc` fra et spils titelskærm, eller `Q`, mens det er sat på pause | Gå tilbage til listen |
| `N` i listen | Start et nyt spil med din [agent](32-ai.md) |
| `T` i listen | Skift launcherens tema: Cracktro, Synthwave, Arcade eller Terminal |
| `V` på et spil | Åbn det med agentchatten ved siden af og fortsæt med at arbejde på det live |

De spil, du laver med en agent, dukker også op her: vælg _Make something cool > Game_ i agentpanelet og beskriv et, eller navngiv et spil, der allerede er i Game Vibes, for at fortsætte med at arbejde på det. Agenten kopierer det til `~/Games/vibes`, hvor det er dit at ændre, og åbner det, når det er færdigt. Du kan selv lave den kopi med `omarchy games vibes copy <game>`.

Et spil, som en anden deler, installeres ligesom et tema: vælg _Install > Gaming > Game Vibes_ og indsæt dets git-adresse, eller kør `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ fjerner et igen, og _Update > Game Vibes Games_ henter nye versioner. Spil bruger den kopi af three.js, der følger med Omarchy, så de kan spilles uden en forbindelse.
