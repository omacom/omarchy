# GUI-er

## Filer

Files (Folio) er den grafiske filbehandleren. `Super + Shift + F` åpner den, og `Super + Shift + Alt + F` åpner den i mappen terminalen din befinner seg i, noe som sparer deg for mye klikking. `Ctrl + L` lar deg skrive inn en sti, og ved å trykke `Space` på en fil forhåndsvises den i full størrelse uten å åpnes.

Koble til en USB-minnepenn eller et SD-kort, så monteres det automatisk, så det bare dukker opp i sidefeltet. For mer avanserte ting — formatering av en stasjon, sjekk av SMART-helse, oppretting av partisjoner — start _Disks_ fra appstarteren (`Super + Space`).

En kryptert stasjon ber om passordet sitt når den kobles til. For å få en til å låse opp av seg selv, legg en nøkkelfil til den med `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` og plasser den nøkkelfilen på `~/.config/omarchy/drive-keys/<UUID>`, navngitt etter UUID-en som `lsblk -dno UUID /dev/sdX1` skriver ut for den krypterte partisjonen, og kun lesbar av deg (`chmod 600`). Hvis den nøkkelfilen mangler eller avvises, blir du bedt om passordet som vanlig.

Dobbeltklikk følger fornuftige standarder: bilder, videoer og musikk åpnes i Omaview, PDF-er i Document Viewer, Markdown i Omawrite, og ren tekst i redigeringsprogrammet ditt, Plain med mindre du velger et annet under _Setup > Defaults > Editor_.

## Disktree

Når stasjonen fylles opp og du aner ikke hva som spiser den opp, start [Disktree](https://github.com/tobi/disktree) fra appstarteren (`Super + Space`). Den viser et grafisk trekart over hjemmemappen din. Større blokker tar opp mer plass; naviger inn i mapper med tastaturet eller musen, marker det som skal bort, og se over valgene dine før du fjerner noe. Kjør `disktree --disk` for å skanne hele disken.

## Obsidian

[Obsidian](https://obsidian.md/) er en gratis og svært utvidbar notatapplikasjon som bruker enkle Markdown-filer til lagring.

Obsidian er gratis til alle formål, inkludert personlig, kommersiell og ideell bruk.

Obsidian tilbyr også et [kommersielt tillegg for synkronisering](https://obsidian.md/sync) med mobilapper på iOS og Android. (https://obsidian.md/pricing).

Du starter Obsidian med `Super + Shift + O`. For å bruke temasynkronisering må du velge `Omarchy`-temaet under innstillinger.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) er Omarchys egen dødssimple Markdown-skriveapp. Ingen hvelv, ingen plugins, bare deg og ordene.

Du starter Omawrite med `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) er Omarchys egen dødssimple teksteditor for konfigurasjonsfiler, med vanlige taster som `Ctrl + S`, `Ctrl + Z` og `Ctrl + F`. Den er standardeditoren på nye installasjoner, så det er den som åpner konfig- og tekstfiler med mindre du velger en annen under _Setup > Defaults > Editor_.

Du starter Plain med `Super + Shift + N`, eller som _Text Editor_ via appstarteren (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) lager bilder, videoklipp og sanger på din egen maskin med Omarchys [lokale modeller](17-ai.md#local-models). Beskriv et bilde og se det dukke opp, og endre det deretter ved å si hva som skal endres.

Du starter Fantasi via appstarteren (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spiller endeløs musikk i sjangeren du velger, laget på din egen maskin av den lokale musikkmodellen.

Du starter Flowtunes via appstarteren (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) er et grunnleggende bilderedigeringsverktøy som er flott til beskjæring, endring av størrelse og andre grunnleggende manipulasjoner. Bare ikke forvent et Photoshop-alternativ. Men den har fortsatt Magic Wand og lag!

Du starter Pinta via appstarteren (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) er en temaapplikasjon som kan trekke ut farger fra et bakgrunnsbilde og gjøre dem om til et komplett, sammenhengende tema. Det er den enkleste måten å [lage ditt eget tema](43-making-your-own-theme.md) på.

Du starter Aether via appstarteren (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) lar deg sende filer til andre enheter på samme nettverk som kjører appen, som Apples AirDrop. Den er imidlertid på tvers av plattformer, så du kan sende filer til og fra Windows, macOS, Android, iOS og selvfølgelig Linux.

Du kan åpne Share-menyen på `Super + Ctrl + S` eller under _Trigger > Share_ i Omarchy-menyen. Den gir deg fire alternativer:

- **Clipboard** sender det du har kopiert som en tekstfil. Flott for å få en lenke eller et utdrag over på telefonen uten å sende e-post til deg selv.
- **File** åpner en filvelger der du kan velge flere samtidig.
- **Folder** sender en hel mappe.
- **Receive** åpner selve LocalSend slik at en annen enhet kan sende noe til deg.

Det samme fungerer fra terminalen med `omarchy share clipboard`, `omarchy share file [path]` og `omarchy share folder [path]`. Utelat stien, så får du filvelgeren.

Du kan også sende direkte fra filbehandleren: høyreklikk på et utvalg i Files og del det med LocalSend.

Omarchys brannmur er lukket som standard unntatt for LocalSends port, så dette fungerer rett ut av boksen på en fersk installasjon. Se [sikkerhet](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) er en komplett kontorpakke med tekstbehandler, regneark, presentasjoner, tegneapplikasjon og mer. Den er kompatibel med filer fra Microsoft Office, så dette er en fin måte å kunne åpne de Word-dokumentene på.

Du starter LibreOffice via appstarteren (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) er Omarchys egen dødssimple presentasjonsapp. Presentasjonen din er en enkelt Markdown-fil med bildene og videoene ved siden av den: skriv hvert lysbilde under en direkte forhåndsvisning, dra lysbildene i rekkefølge, og presenter deretter i fullskjerm eller eksporter til PDF og PowerPoint. Den plukker til og med opp Omarchy-temaet ditt.

Du starter Hype via appstarteren (`Super + Space`). Trykk `?` inne i den for å se alle snarveier.

## Signed

[Signed](https://github.com/omacom/signed) er Omarchys egen dødssimple måte å signere PDF-er og fylle dem ut på. Plasser den lagrede signaturen din, tekst og dagens dato hvor som helst på en side, og lagre deretter en signert kopi ved siden av originalen. Se [Fylle ut PDF-er](27-filling-out-pdfs.md) for hvordan.

Du starter Signed via appstarteren (`Super + Space`), eller åpner en PDF med den fra filbehandleren.

## Game Vibes

Game Vibes, i appstarteren (`Super + Space`), er der Omarchys små spill bor: Checkmate, et 3D-sjakkspill mot en venn eller den innebygde motstanderen; Cards, Klondike-kabal; Death Wish, et pikselpresist plattformspill med ti rom fulle av pigger og sager; og Neon Swarm, et arkadeskytespill. Hvert av dem er en enkelt nettside som følger temaet ditt. Velg ett med pilene og `Enter`, og kom tilbake til listen med `Esc` fra et spills tittelskjerm eller `Q` mens det er satt på pause. Det åpnes i fullskjerm: `Super + F` gjør det til et vindu, og `Super + W` lukker det. Trykk `N` i listen for å starte et nytt spill med agenten din, eller `V` på et spill for å åpne det med agentchatten ved siden av og fortsette å jobbe med det i sanntid.

Spillene du lager med en agent dukker også opp her: velg _Make something cool → Game_ i agentpanelet og beskriv et, eller navngi et spill som allerede er i Game Vibes for å fortsette å jobbe med det. Agenten kopierer det til `~/Games/vibes`, der det er ditt å endre, og åpner det når det er ferdig. Du kan lage den kopien selv med `omarchy games vibes copy <game>`. Et spill noen andre deler installeres som et tema: velg _Install > Gaming > Game Vibes_ og lim inn git-adressen, eller kjør `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ fjerner et igjen, og _Update > Game Vibes Games_ henter nye versjoner. Spill bruker kopien av three.js som følger med Omarchy, så de kan spilles uten tilkobling.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) er Omarchys egen dødssimple kalkulator, som åpnes i et flytende vindu.

Du starter Omacalc med `Super + Shift + Q` (eller kalkulatortasten, hvis tastaturet ditt har en).

## Signal

[Signal](https://signal.org/) er pioneren innen E2E-kryptert meldingsutveksling, og et flott kommunikasjonsalternativ for alle som helst ikke vil gå gjennom et av de store teknologikonsernene.

Du starter Signal med `Super + Shift + G`. Den er ikke en del av baseinstallasjonen, så første gang du trykker på det, vil Omarchy tilby å installere den for deg (den finnes også under _Install > Service_ i Omarchy-menyen).

## Omaview

[Omaview](https://github.com/omacom/omaview) er Omarchys egen dødssimple bildeviser og mediespiller: ett vindu for bildene, videoene og musikken din. Åpne et bilde, så går piltastene gjennom resten av mappen, `N` og `P` gjør det for hva som helst, og `Ctrl + M` viser hele mappen som et rutenett. Den viser også HEIC-, AVIF- og JPEG XL-bilder, og fortsetter der du slapp i alt som er langt.

Trykk `F` for fullskjerm, `E` for å redigere et bilde i Omasnap eller trimme en video i Omacut, `Ctrl + P` for å skrive ut et bilde, og `Delete` for å flytte en fil til papirkurven (`Ctrl + Z` henter den tilbake). Trykk `?` inne i den for å se alle snarveier.

Du starter Omaview som _Media Viewer_ via appstarteren (`Super + Space`), eller bare dobbeltklikker på et bilde, en video eller en sang i filbehandleren.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) er Omarchys egen dødssimple videotrimmer. Når alt du trenger er å klippe av starten og slutten av et klipp, slår det å fyre opp et fullt videoredigeringsprogram.

Du starter Omacut via appstarteren (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) er Omarchys egen dødssimple webkameraopptaker. Velg kamera og mikrofon én gang, og trykk deretter `Space` for å ta opp, og igjen for å sette på pause og gjenoppta samme opptak. Den tar alltid opp i kameraets høyeste oppløsning, med en mikrofonmåler i sanntid slik at du kan sjekke nivåene før du starter.

Stopp opptaket, så åpnes det med en gang i en innebygd editor. Dobbeltklikk på et klipp for å dele det, dra i håndtakene for å trimme hvert stykke, og fjern delene du ikke vil ha. Lagre det deretter som en MP4. Originalopptaket ditt beholdes til du forkaster det, så du kan alltid komme tilbake og klippe det annerledes.

Du starter Monologue via appstarteren (`Super + Space`).
