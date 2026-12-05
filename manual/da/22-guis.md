# GUIs

## Files

Files (Folio) er den grafiske filhåndtering. `Super + Shift + F` åbner den, og `Super + Shift + Alt + F` åbner den i den mappe, din terminal befinder sig i, hvilket sparer en masse klik. Med `Ctrl + L` kan du skrive en sti, og hvis du trykker på `Space` på en fil, får du en forhåndsvisning i fuld størrelse uden at åbne den.

Sæt et USB-stik eller et SD-kort i, og det monteres automatisk, så det bare dukker op i sidebjælken. Til alt det mere avancerede — formatering af et drev, kontrol af SMART-tilstand, oprettelse af partitioner — skal du starte _Disks_ fra appstarteren (`Super + Space`).

Et krypteret drev beder om sin adgangskode, når det tilsluttes. Hvis det skal låse sig selv op, skal du tilføje en nøglefil til det med `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` og lægge den nøglefil i `~/.config/omarchy/drive-keys/<UUID>`, navngivet efter den UUID, som `lsblk -dno UUID /dev/sdX1` udskriver for den krypterede partition, og kun læsbar for dig (`chmod 600`). Hvis den nøglefil mangler eller afvises, bliver du bedt om adgangskoden som sædvanlig.

Dobbeltklik følger fornuftige standarder: billeder, videoer og musik åbnes i Omaview, PDF'er i Document Viewer, Markdown i Omawrite og almindelig tekst i din editor, Plain, medmindre du vælger en anden under _Setup > Defaults > Editor_.

## Disktree

Når drevet fyldes op, og du ikke aner, hvad der æder pladsen, skal du starte [Disktree](https://github.com/tobi/disktree) fra appstarteren (`Super + Space`). Den viser et grafisk treemap over din hjemmemappe. Større blokke fylder mere; gå ind i mapper med tastaturet eller musen, markér det, der skal væk, og gennemse dine valg, før du fjerner noget. Kør `disktree --disk` for at scanne hele disken.

## Obsidian

[Obsidian](https://obsidian.md/) er en gratis og meget udvidelig noteapp, der bruger enkle Markdown-filer til lagring.

Obsidian er gratis til alle formål, herunder personlig, kommerciel og nonprofitbrug.

Obsidian tilbyder også en [kommerciel tilføjelse til synkronisering](https://obsidian.md/sync) med mobilapps på iOS og Android. (https://obsidian.md/pricing).

Du starter Obsidian med `Super + Shift + O`. For at bruge temasyncronisering skal du vælge temaet `Omarchy` under indstillinger.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) er Omarchys egen dødensimple Markdown-skriveapp. Ingen vaults, ingen plugins, bare dig og ordene.

Du starter Omawrite med `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) er Omarchys egen dødensimple teksteditor til konfigurationsfiler, med almindelige taster som `Ctrl + S`, `Ctrl + Z` og `Ctrl + F`. Den er standardeditoren på nye installationer, så det er den, der åbner konfigurations- og tekstfiler, medmindre du vælger en anden under _Setup > Defaults > Editor_.

Du starter Plain med `Super + Shift + N`, eller som _Text Editor_ via appstarteren (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) laver billeder, videoklip og sange på din egen maskine med Omarchys [lokale modeller](17-ai.md#local-models). Beskriv et billede og se det dukke op, og ændr det derefter ved at sige, hvad der skal ændres.

Du starter Fantasi via appstarteren (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spiller endeløs musik i den genre, du vælger, lavet på din egen maskine af den lokale musikmodel.

Du starter Flowtunes via appstarteren (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) er et grundlæggende billedredigeringsværktøj, der er fantastisk til at beskære, ændre størrelse og andre grundlæggende manipulationer. Forvent bare ikke et Photoshop-alternativ. Men den har stadig Magic Wand og lag!

Du starter Pinta via appstarteren (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) er en temaapp, der kan udtrække farver fra et baggrundsbillede og gøre dem til et komplet, sammenhængende tema. Det er den nemmeste måde at [lave dit eget tema](43-making-your-own-theme.md) på.

Du starter Aether via appstarteren (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) lader dig sende filer til andre enheder på samme netværk, der kører appen, ligesom Apple's AirDrop. Den er dog på tværs af platforme, så du kan sende filer til og fra Windows, macOS, Android, iOS og selvfølgelig Linux.

Du kan åbne menuen Share med `Super + Ctrl + S` eller under _Trigger > Share_ i Omarchy-menuen. Den giver dig fire muligheder:

- **Clipboard** sender det, du har kopieret, som en tekstfil. Fantastisk til at få et link eller et kodestykke over på din telefon uden at maile til dig selv.
- **File** åbner en filvælger, hvor du kan vælge flere på én gang.
- **Folder** sender en hel mappe.
- **Receive** åbner selve LocalSend, så en anden enhed kan sende noget til dig.

Det samme virker fra terminalen med `omarchy share clipboard`, `omarchy share file [path]` og `omarchy share folder [path]`. Udelad stien, og du får vælgeren.

Du kan også sende direkte fra filhåndteringen: højreklik på en markering i Files og del den med LocalSend.

Omarchys firewall er lukket som standard undtagen for LocalSends port, så det virker ud af boksen på en frisk installation. Se [sikkerhed](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) er en komplet kontorpakke med tekstbehandling, regneark, præsentationer, tegneprogram og meget mere. Den er kompatibel med filer fra Microsoft Office, så det er en fantastisk måde at kunne åbne de Word-dokumenter på.

Du starter LibreOffice via appstarteren (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) er Omarchys egen dødensimple præsentationsapp. Dit deck er en enkelt Markdown-fil med dens billeder og videoer ved siden af: skriv hver slide under en live forhåndsvisning, træk slides på plads i rækkefølge, og præsentér derefter i fuldskærm eller eksportér til PDF og PowerPoint. Den opfanger endda dit Omarchy-tema.

Du starter Hype via appstarteren (`Super + Space`). Tryk på `?` inde i den for at se alle genveje.

## Signed

[Signed](https://github.com/omacom/signed) er Omarchys egen dødensimple måde at underskrive PDF'er og udfylde dem på. Sæt din gemte underskrift, tekst og dags dato hvor som helst på en side, og gem derefter en underskrevet kopi ved siden af originalen. Se [Udfyldning af PDF'er](27-filling-out-pdfs.md) for at se hvordan.

Du starter Signed via appstarteren (`Super + Space`), eller åbner en PDF med den fra filhåndteringen.

## Game Vibes

Game Vibes, i appstarteren (`Super + Space`), er der, hvor Omarchys små spil bor: Checkmate, et 3D-skakspil mod en ven eller den indbyggede modstander; Cards, Klondike-kabale; Death Wish, en pixelpræcis platformer med ti rum fulde af pigge og save; og Neon Swarm, et arkadeskydespil. Hvert spil er en enkelt webside, der følger dit tema. Vælg et med pilene og `Enter`, og kom tilbage til listen med `Esc` fra et spils titelskærm eller `Q`, mens det er sat på pause. Det åbner i fuldskærm: `Super + F` gør det til et vindue, og `Super + W` lukker det. Tryk på `N` i listen for at starte et nyt spil med din agent, eller `V` på et spil for at åbne det med agentchatten ved siden af og blive ved med at arbejde på det live.

De spil, du laver med en agent, dukker også op her: vælg _Make something cool → Game_ i agentpanelet og beskriv et, eller navngiv et spil, der allerede er i Game Vibes, for at blive ved med at arbejde på det. Agenten kopierer det til `~/Games/vibes`, hvor det er dit at ændre, og åbner det, når det er færdigt. Du kan selv lave den kopi med `omarchy games vibes copy <game>`. Et spil, som en anden deler, installeres ligesom et tema: vælg _Install > Gaming > Game Vibes_ og indsæt dets git-adresse, eller kør `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ fjerner et igen, og _Update > Game Vibes Games_ henter nye versioner. Spil bruger den kopi af three.js, der følger med Omarchy, så de kan spilles uden en forbindelse.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) er Omarchys egen dødensimple lommeregner, som åbner i et flydende vindue.

Du starter Omacalc med `Super + Shift + Q` (eller lommeregnertasten, hvis dit tastatur har en).

## Signal

[Signal](https://signal.org/) er pioneren inden for E2E-krypteret beskedtjeneste og en fantastisk kommunikationsmulighed for alle, der helst ikke vil gå gennem et af de store teknologikonglomerater.

Du starter Signal med `Super + Shift + G`. Det er ikke en del af basisinstallationen, så første gang du bruger den genvej, tilbyder Omarchy at installere det for dig (det findes også under _Install > Service_ i Omarchy-menuen).

## Omaview

[Omaview](https://github.com/omacom/omaview) er Omarchys egen dødensimple billedfremviser og medieafspiller: ét vindue til dine fotos, videoer og musik. Åbn et foto, og piletasterne bladrer gennem resten af dets mappe, `N` og `P` gør det for alt, og `Ctrl + M` viser hele mappen som et gitter. Den viser også HEIC-, AVIF- og JPEG XL-fotos og fortsætter, hvor du slap, i alt det lange.

Tryk på `F` for fuldskærm, `E` for at redigere et billede i Omasnap eller trimme en video i Omacut, `Ctrl + P` for at udskrive et billede og `Delete` for at flytte en fil til papirkurven (`Ctrl + Z` bringer den tilbage). Tryk på `?` inde i den for at se alle genveje.

Du starter Omaview som _Media Viewer_ via appstarteren (`Super + Space`), eller dobbeltklikker bare på et billede, en video eller en sang i filhåndteringen.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) er Omarchys egen dødensimple videotrimmer. Når alt, du har brug for, er at klippe begyndelsen og slutningen af et klip, slår den at fyre op for en fuld videoredigeringsapp.

Du starter Omacut via appstarteren (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) er Omarchys egen dødensimple webkameraoptager. Vælg dit kamera og din mikrofon én gang, tryk derefter på `Space` for at optage og igen for at sætte den samme optagelse på pause og genoptage den. Den optager altid i dit kameras højeste opløsning, med en live mikrofonmåler, så du kan tjekke dine niveauer, før du starter.

Stop optagelsen, og den åbner med det samme i en indbygget editor. Dobbeltklik på et klip for at dele det, træk i håndtagene for at trimme hvert stykke, og fjern de dele, du ikke vil have. Gem det derefter som MP4. Din originale optagelse gemmes, indtil du kasserer den, så du altid kan komme tilbage og klippe den anderledes.

Du starter Monologue via appstarteren (`Super + Space`).
