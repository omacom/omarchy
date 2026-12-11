# Skrivebordsapper

Dette er de grafiske appene som følger med Omarchy, til tingene du helst ikke vil gjøre i en terminal. De fleste starter du fra Omarchy-menyen (`Super + Space`, skriv deretter navnet), og de du bruker daglig, har sin egen hurtigtast. Nettlesere har [sitt eget kapittel](18-browsers.md), og det har også [webapper](19-web-apps.md) og [terminalapper](29-tuis.md).

## Filer og disker

### Files

Files (Folio) er den grafiske filbehandleren. `Super + Shift + F` åpner den, og `Super + Shift + Alt + F` åpner den i mappen terminalen din står i, noe som sparer deg for mye klikking. `Ctrl + L` lar deg skrive inn en sti, og hvis du trykker `Space` på en fil, får du en forhåndsvisning i full størrelse uten å åpne den.

![Files som viser mappen Pictures i kolonner med en forhåndsvisning og detaljer for det valgte bildet](images/guis-folio.webp)

Koble til en USB-pinne eller et SD-kort, så monteres det automatisk og dukker bare opp i sidepanelet. For alt mer avansert — formatering av en stasjon, sjekk av SMART-helse, oppretting av partisjoner — starter du _Disks_ fra Omarchy-menyen (`Super + Space`). SMART er stasjonens egen helserapport.

En kryptert stasjon ber om passordet sitt når den kobles til. Slik får du en til å låse seg opp av seg selv:

1. Legg til en nøkkelfil på den med `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Finn UUID-en til den krypterte partisjonen med `lsblk -dno UUID /dev/sdX1`.
3. Legg nøkkelfilen i `~/.config/omarchy/drive-keys/<UUID>`, kun lesbar for deg (`chmod 600`).

Hvis den nøkkelfilen mangler eller avvises, blir du bedt om passordet som vanlig.

Dobbeltklikking følger fornuftige standardvalg: bilder, videoer og musikk åpnes i Omaview, PDF-er i Document Viewer, Markdown i Omawrite og ren tekst i editoren din, Plain med mindre du velger en annen under _Setup > Defaults > Editor_.

#### Andre datamaskiner, nettverksdelinger og telefoner

Maskiner på [Tailscale](36-networking.md#tailscale)-nettverket ditt dukker opp av seg selv i sidepanelet i Files og åpnes over SFTP. Det er den enkleste måten å nå dine egne datamaskiner på.

En Windows-deling eller en NAS krever én kommando i en terminal først. Omarchy leveres med det som trengs for å montere dem, men Files har ingen knapp for det:

```
gio mount smb://nas.local/photos
```

Den ber om brukernavn og passord hvis delingen krever det. Delingen dukker deretter opp som en mappe under `/run/user/$UID/gvfs/`, som du kan åpne i Files ved å trykke `Ctrl + L` og skrive inn den stien, og feste med `Ctrl + P` så den er ett klikk unna neste gang. NFS fungerer på samme måte med `nfs://server/path`. `gio mount -u smb://nas.local/photos` kobler den fra.

En Android-telefon fungerer på samme måte over en USB-kabel. Sett telefonen til _File transfer_ når den spør hva kabelen skal brukes til, kjør deretter `gio mount -li` for å se adressen dens (den begynner med `mtp://`), monter den med `gio mount`, så dukker lagringen dens opp i samme mappe.

iPhones støttes ikke over kabel. Bruk [LocalSend](#localsend) i stedet, som fungerer med enhver telefon på samme Wi-Fi og ikke trenger kabel i det hele tatt.

#### Å åpne en fil i en annen app

For å åpne en enkelt fil i noe annet enn standardappen høyreklikker du på den i Files (eller trykker `Alt + Enter`) og velger å åpne den med en annen app.

Nettleser, terminal og editor velger du under _Setup > Defaults_ i Omarchy-menyen, og alle apper følger det valget.

For alle andre filtyper endrer du standarden fra en terminal. Si at du vil at PDF-er skal åpnes i Chrome i stedet for Document Viewer:

1. Spør hva slags fil det er: `xdg-mime query filetype ~/Documents/report.pdf` svarer `application/pdf`.
2. Finn navnet på appen: `ls /usr/share/applications ~/.local/share/applications` lister alle apper som en `.desktop`-fil, og Chrome sin er `google-chrome.desktop`.
3. Sett de to sammen: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` viser hva som er satt akkurat nå.

### Disktree

Når stasjonen fyller seg opp og du ikke aner hva som spiser den, starter du [Disktree](https://github.com/tobi/disktree) fra Omarchy-menyen (`Super + Space`). Den viser et grafisk tre-kart over hjemmemappen din. Større blokker tar mer plass; gå inn i mapper med tastaturet eller musa, marker hva som skal bort, og se over valgene dine før du fjerner noe. Kjør `disktree --disk` for å skanne hele disken.

## Skriving og kontor

### Plain

[Plain](https://github.com/omacom/plain) er Omarchys egen dødsenkle teksteditor for konfigurasjonsfiler, med vanlige taster som `Ctrl + S`, `Ctrl + Z` og `Ctrl + F`. Den er standardeditor på nye installasjoner, så det er den som åpner konfigurasjons- og tekstfiler med mindre du velger en annen under _Setup > Defaults > Editor_.

![Plain som redigerer en Lua-konfigurasjonsfil med en filliste i sidepanelet](images/guis-plain.webp)

Du starter Plain med `Super + Shift + N`, eller som _Text Editor_ via Omarchy-menyen (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) er Omarchys egen dødsenkle skriveapp for Markdown. Ingen hvelv, ingen utvidelser, bare deg og ordene.

Du starter Omawrite med `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) er en gratis notatapp med svært gode utvidelsesmuligheter som bruker enkle Markdown-filer til lagring.

Obsidian er gratis til alle formål, inkludert personlig, kommersiell og ideell bruk. Den tilbyr også et [kommersielt tillegg for synkronisering](https://obsidian.md/sync) med mobilapper på iOS og Android (se [priser](https://obsidian.md/pricing)).

Du starter Obsidian med `Super + Shift + O`. For å få den til å følge Omarchy-temaet ditt velger du Omarchy-temaet via _Appearance > Themes_ inne i appen.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) er en komplett kontorpakke med tekstbehandler, regneark, presentasjoner, tegneprogram og mer. Den er kompatibel med filer fra Microsoft Office, så dette er en fin måte å kunne åpne de Word-dokumentene på.

Du starter LibreOffice via Omarchy-menyen (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) er Omarchys egen presentasjonsapp. Presentasjonen din er én enkelt Markdown-fil med bildene og videoene sine ved siden av: skriv hvert lysbilde under en sanntids forhåndsvisning, dra lysbildene i rekkefølge, og presenter deretter i fullskjerm eller eksporter til PDF og PowerPoint. Den plukker til og med opp Omarchy-temaet ditt.

![Hype som redigerer et lysbilde, med miniatyrbilder av lysbilder til venstre og lysbildets Markdown under forhåndsvisningen](images/guis-hype.webp)

Du starter Hype via Omarchy-menyen (`Super + Space`). Trykk `?` inne i den for å se alle hurtigtastene.

### Signed

[Signed](https://github.com/omacom/signed) er Omarchys egen måte å signere PDF-er og fylle dem ut på. Plasser den lagrede signaturen din, tekst og dagens dato hvor som helst på en side, og lagre deretter en signert kopi ved siden av originalen. Se [Å fylle ut PDF-er](21-filling-out-pdfs.md) for hvordan.

![Signed med en leieavtale fylt ut med datoer og en signatur](images/guis-signed.webp)

Du starter Signed via Omarchy-menyen (`Super + Space`), eller åpner en PDF med den fra filbehandleren.

## Bilder, video og musikk

### Omaview

[Omaview](https://github.com/omacom/omaview) er Omarchys egen bildeviser og mediespiller: ett vindu for bildene, videoene og musikken din. Åpne et bilde, så blar piltastene gjennom resten av mappen, `N` og `P` gjør det for alt, og `Ctrl + M` viser hele mappen som et rutenett. Den viser også HEIC-, AVIF- og JPEG XL-bilder, og fortsetter der du slapp i alt som er langt.

![Omaview som viser en mappe med bilder som et rutenett av miniatyrbilder](images/guis-omaview.webp)

Trykk `F` for fullskjerm, `E` for å redigere et bilde i Omasnap eller trimme en video i Omacut, `Ctrl + P` for å skrive ut et bilde og `Delete` for å flytte en fil til Trash (`Ctrl + Z` henter den tilbake). Trykk `?` inne i den for å se alle hurtigtastene.

Du starter Omaview som _Media Viewer_ via Omarchy-menyen (`Super + Space`), eller dobbeltklikker bare på et bilde, en video eller en sang i filbehandleren.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) er Omarchys egen videotrimmer. Når alt du trenger er å kutte starten og slutten av et klipp, slår den å fyre opp en full videoredigerer.

Du starter Omacut via Omarchy-menyen (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) er Omarchys egen webkameraopptaker. Velg kamera og mikrofon én gang, trykk deretter `Space` for å ta opp, og igjen for å sette samme opptak på pause og fortsette det. Den tar alltid opp i kameraets høyeste oppløsning, med et sanntids mikrofonmeter så du kan sjekke nivåene dine før du starter.

Stopp opptaket, så åpnes det med en gang i en innebygd editor. Dobbeltklikk på et klipp for å dele det, dra i håndtakene for å trimme hver del, og fjern delene du ikke vil ha. Lagre det deretter som en MP4. Originalopptaket ditt beholdes til du forkaster det, så du kan alltid komme tilbake og klippe det annerledes.

Du starter Monologue via Omarchy-menyen (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) er et grunnleggende bilderedigeringsverktøy som er flott til beskjæring, endring av størrelse og andre grunnleggende justeringer. Bare ikke forvent et Photoshop-alternativ. Men den har fortsatt Magic Wand og lag!

Du starter Pinta via Omarchy-menyen (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) lager bilder, videoklipp og sanger på din egen maskin med Omarchys [lokale modeller](32-ai.md#local-models). Beskriv et bilde og se det dukke opp, og endre det deretter ved å si hva som skal endres.

![Fantasi som viser et generert bilde med tidligere resultater nedover siden](images/guis-fantasi.webp)

Du starter Fantasi via Omarchy-menyen (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spiller endeløs musikk i sjangeren du velger, laget på din egen maskin av den lokale musikkmodellen.

![Flowtunes som spiller en lo-fi-låt med en bølgeform og avspillingskontroller](images/guis-flowtunes.webp)

Du starter Flowtunes via Omarchy-menyen (`Super + Space`).

## Deling og meldinger

### LocalSend

[LocalSend](https://localsend.org/) lar deg sende filer til andre enheter på samme nettverk som kjører appen, som Apples AirDrop. Den er imidlertid på tvers av plattformer, så du kan sende filer til og fra Windows, macOS, Android, iOS og selvfølgelig Linux.

Du kan åpne Share-menyen med `Super + Ctrl + S` eller under _Trigger > Share_ i Omarchy-menyen. Den gir deg fire alternativer:

- **Clipboard** sender det du har kopiert, som en tekstfil. Flott for å få en lenke eller et utdrag over på telefonen uten å sende e-post til deg selv.
- **File** åpner en filvelger der du kan velge flere samtidig.
- **Folder** sender en hel mappe.
- **Receive** åpner selve LocalSend så en annen enhet kan sende noe til deg.

Det samme fungerer fra terminalen med `omarchy share clipboard`, `omarchy share file [path]` og `omarchy share folder [path]`. Utelat stien, så får du filvelgeren.

Du kan også sende rett fra filbehandleren: høyreklikk på et hvilket som helst utvalg i Files og del det med LocalSend.

Omarchys brannmur er lukket som standard bortsett fra LocalSends port, så dette fungerer rett ut av boksen på en fersk installasjon. Se [sikkerhet](49-security.md).

### Signal

[Signal](https://signal.org/) er pioneren innen ende-til-ende-krypterte meldinger, og et flott kommunikasjonsalternativ for alle som helst vil unngå å gå gjennom et av de store teknologikonglomeratene.

Du starter Signal med `Super + Shift + G`. Den er ikke en del av basisinstallasjonen, så første gang du trykker den, tilbyr Omarchy å installere den for deg (den finnes også under _Install > Service_ i Omarchy-menyen).

## Verktøy og spill

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) er Omarchys egen kalkulator, som åpnes i et flytende vindu.

Du starter Omacalc med `Super + Shift + Q` (eller kalkulatortasten, hvis tastaturet ditt har en).

### Aether

[Aether](https://github.com/bjarneo/aether) er en temaapp som kan hente ut farger fra et bakgrunnsbilde og gjøre dem om til et komplett, sammenhengende tema. Det er den enkleste måten å [lage ditt eget tema](43-making-your-own-theme.md) på.

Du starter Aether via Omarchy-menyen (`Super + Space`).

### Game Vibes

Game Vibes, i Omarchy-menyen (`Super + Space`), er der Omarchys små spill bor. Hvert av dem er én enkelt nettside som følger temaet ditt:

![Game Vibes-startprogrammet med Cards valgt og flere spill til høyre](images/guis-game-vibes.webp)

- **Checkmate** er et 3D-sjakkspill mot en venn eller den innebygde motstanderen.
- **Cards** er Klondike-kabal.
- **Death Wish** er et pikselpresist plattformspill med ti rom fulle av pigger og sager.
- **Neon Swarm** er et arkadeskytespill.

Game Vibes åpnes i fullskjerm: `Super + F` gjør den til et vindu, og `Super + W` lukker den.

| Tast | Funksjon |
| --- | --- |
| Piler og `Return` | Velg et spill |
| `Esc` fra tittelskjermen til et spill, eller `Q` mens det er satt på pause | Kom tilbake til listen |
| `N` i listen | Start et nytt spill med [agenten](32-ai.md) din |
| `V` på et spill | Åpne det med agentchatten ved siden av og fortsett å jobbe med det direkte |

Spillene du lager med en agent, dukker også opp her: velg _Make something cool > Game_ i agentpanelet og beskriv et, eller nevn et spill som allerede finnes i Game Vibes for å fortsette å jobbe med det. Agenten kopierer det til `~/Games/vibes`, der det er ditt å endre, og åpner det når det er ferdig. Du kan lage den kopien selv med `omarchy games vibes copy <game>`.

Et spill noen andre deler, installeres som et tema: velg _Install > Gaming > Game Vibes_ og lim inn git-adressen, eller kjør `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ fjerner et igjen, og _Update > Game Vibes Games_ henter nye versjoner. Spill bruker kopien av three.js som følger med Omarchy, så de kan spilles uten tilkobling.
