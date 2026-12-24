# Skrivebordsapper

Dette er de grafiske appene som følger med Omarchy, for de tingene du helst ikke vil gjøre i en terminal. De fleste starter fra Omarchy-menyen (`Super + Space`, så skriver du navnet), og de du vil bruke daglig, har sin egen hurtigtast. Nettlesere har [sitt eget kapittel](18-browsers.md), det samme har [nettapper](19-web-apps.md) og [terminalapper](29-tuis.md).

## Filer og disker

### Files

Files (Folio) er den grafiske filbehandleren. `Super + Shift + F` åpner den, og `Super + Shift + Alt + F` åpner den i mappen terminalen din står i, noe som sparer deg for mye klikking. `Ctrl + L` lar deg skrive inn en sti, og hvis du trykker `Space` på en fil, får du en forhåndsvisning i full størrelse uten å åpne den.

![Files viser mappen Pictures i kolonner med en forhåndsvisning og detaljer for det valgte bildet](images/guis-folio.webp)

Sett inn en USB-pinne eller et SD-kort, så monteres den automatisk, så den bare dukker opp i sidefeltet. For alt mer avansert — formatering av en disk, sjekk av SMART-helse, oppretting av partisjoner — starter du _Disks_ fra Omarchy-menyen (`Super + Space`). SMART er diskens egen helserapport.

En kryptert disk ber om passordet sitt når den kobles til. Slik får du den til å låse seg opp på egen hånd:

1. Legg en nøkkelfil til den med `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Finn UUID-en til den krypterte partisjonen med `lsblk -dno UUID /dev/sdX1`.
3. Legg nøkkelfilen i `~/.config/omarchy/drive-keys/<UUID>`, kun lesbar for deg (`chmod 600`).

Hvis den nøkkelfilen mangler eller blir avvist, blir du bedt om passordet som vanlig.

Dobbeltklikk følger fornuftige standarder: bilder, videoer og musikk åpnes i Omaview, PDF-er i Document Viewer, Markdown i Omawrite og ren tekst i tekstredigeringsprogrammet ditt, Plain med mindre du velger et annet under _Setup > Defaults > Editor_.

#### Andre datamaskiner, nettverksressurser og telefoner

Maskiner på [Tailscale](36-networking.md#tailscale)-nettverket ditt dukker opp i sidefeltet i Files på egen hånd og åpnes over SFTP. Det er den enkleste måten å nå dine egne datamaskiner på.

En Windows-ressurs eller en NAS krever først én kommando i en terminal. Omarchy leveres med det som trengs for å montere dem, men Files har ingen knapp for det:

```
gio mount smb://nas.local/photos
```

Den ber om brukernavn og passord hvis ressursen krever dem. Ressursen dukker deretter opp som en mappe under `/run/user/$UID/gvfs/`, som du kan åpne i Files ved å trykke `Ctrl + L` og skrive inn den stien, og feste med `Ctrl + P` så den er ett klikk unna neste gang. NFS fungerer på samme måte med `nfs://server/path`. `gio mount -u smb://nas.local/photos` kobler den fra.

En Android-telefon fungerer på samme måte over en USB-kabel. Sett telefonen til _File transfer_ når den spør hva kabelen skal brukes til, kjør deretter `gio mount -li` for å se adressen dens (den begynner med `mtp://`), monter den med `gio mount`, så dukker lagringen dens opp i samme mappe.

iPhone-er støttes ikke over kabel. Bruk [LocalSend](#localsend) i stedet, som fungerer med enhver telefon på samme Wi-Fi og ikke trenger kabel i det hele tatt.

#### Åpne en fil i en annen app

For å åpne én fil i noe annet enn standarden høyreklikker du den i Files (eller trykker `Alt + Enter`) og velger å åpne den med en annen app.

Nettleseren, terminalen og tekstredigeringsprogrammet ditt velges under _Setup > Defaults_ i Omarchy-menyen, og alle apper følger det valget.

For alle andre filtyper endrer du standarden fra en terminal. Si at du vil at PDF-er skal åpnes i Chrome i stedet for Document Viewer:

1. Spør hva slags fil det er: `xdg-mime query filetype ~/Documents/report.pdf` svarer `application/pdf`.
2. Finn navnet på appen: `ls /usr/share/applications ~/.local/share/applications` lister alle apper som en `.desktop`-fil, og Chrome sin er `google-chrome.desktop`.
3. Sett de to sammen: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` viser hva som er satt akkurat nå.

### Disktree

Når disken fylles opp og du ikke aner hva som spiser den, starter du [Disktree](https://github.com/tobi/disktree) fra Omarchy-menyen (`Super + Space`). Den viser et grafisk trekart over hjemmemappen din. Større blokker tar mer plass; gå inn i mapper med tastaturet eller musen, marker hva som skal bort, og se over valgene dine før du fjerner noe som helst. Kjør `disktree --disk` for å skanne hele disken.

## Skriving og kontor

### Plain

[Plain](https://github.com/omacom/plain) er Omarchys egen dødsenkle tekstredigerer for konfigurasjonsfiler, med vanlige taster som `Ctrl + S`, `Ctrl + Z` og `Ctrl + F`. Den er standardredigereren på nye installasjoner, så den er det som åpner config- og tekstfiler med mindre du velger en annen under _Setup > Defaults > Editor_.

![Plain redigerer en Lua-konfigurasjonsfil med en filliste i sidefeltet](images/guis-plain.webp)

Du starter Plain med `Super + Shift + N`, eller som _Text Editor_ via Omarchy-menyen (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) er Omarchys egen dødsenkle skriveapp for Markdown. Ingen hvelv, ingen utvidelser, bare du og ordene.

Du starter Omawrite med `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) er en gratis og svært utvidbar notatapp som bruker enkle Markdown-filer til lagring.

Obsidian er gratis til alle formål, inkludert personlig, kommersiell og ideell bruk. Den tilbyr også et [kommersielt tillegg for synkronisering](https://obsidian.md/sync) med mobilapper på iOS og Android (se [priser](https://obsidian.md/pricing)).

Du starter Obsidian med `Super + Shift + O`. For at den skal følge Omarchy-temaet ditt velger du Omarchy-temaet via _Appearance > Themes_ inne i appen.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) er en komplett kontorpakke med tekstbehandler, regneark, presentasjoner, tegneprogram og mer. Den er kompatibel med filer fra Microsoft Office, så dette er en fin måte å kunne åpne de Word-dokumentene på.

Du starter LibreOffice via Omarchy-menyen (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) er Omarchys egen presentasjonsapp. Lysbildesettet ditt er én enkelt Markdown-fil med bildene og videoene sine ved siden av: skriv hvert lysbilde under en sanntids forhåndsvisning, dra lysbilder på plass i rekkefølge, og presenter deretter i fullskjerm eller eksporter til PDF og PowerPoint. Den plukker til og med opp Omarchy-temaet ditt.

![Hype redigerer et lysbilde, med miniatyrbilder av lysbilder til venstre og Markdown-en til lysbildet under forhåndsvisningen](images/guis-hype.webp)

Du starter Hype via Omarchy-menyen (`Super + Space`). Trykk `?` inne i den for å se alle hurtigtaster.

### Signed

[Signed](https://github.com/omacom/signed) er Omarchys egen måte å signere PDF-er og fylle dem ut på. Plasser den lagrede signaturen din, tekst og dagens dato hvor som helst på en side, og lagre deretter en signert kopi ved siden av originalen. Se [Fylle ut PDF-er](21-filling-out-pdfs.md) for hvordan.

![Signed med en leiekontrakt fylt ut med datoer og en signatur](images/guis-signed.webp)

Du starter Signed via Omarchy-menyen (`Super + Space`), eller åpner en PDF med den fra filbehandleren.

## Bilder, video og musikk

### Omaview

[Omaview](https://github.com/omacom/omaview) er Omarchys egen bildeviser og mediespiller: ett vindu for bildene, videoene og musikken din. Åpne et bilde, så blar piltastene gjennom resten av mappen dens, `N` og `P` gjør det for hva som helst, og `Ctrl + M` viser hele mappen som et rutenett. Den viser også HEIC-, AVIF- og JPEG XL-bilder, og fortsetter der du slapp i alt som er langt.

![Omaview viser en mappe med bilder som et rutenett av miniatyrbilder](images/guis-omaview.webp)

Trykk `F` for fullskjerm, `E` for å redigere et bilde i Omasnap eller trimme en video i Omacut, `Ctrl + P` for å skrive ut et bilde og `Delete` for å flytte en fil til papirkurven (`Ctrl + Z` henter den tilbake). Trykk `?` inne i den for å se alle hurtigtaster.

Du starter Omaview som _Media Viewer_ via Omarchy-menyen (`Super + Space`), eller dobbeltklikker bare på et bilde, en video eller en sang i filbehandleren.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) er Omarchys egen videotrimmer. Når alt du trenger er å kutte av starten og slutten på et klipp, slår den å fyre opp et fullverdig videoredigeringsprogram.

Du starter Omacut via Omarchy-menyen (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) er Omarchys egen webkameraopptaker. Velg kameraet og mikrofonen din én gang, trykk deretter `Space` for å ta opp, og igjen for å ta pause og fortsette samme opptak. Den tar alltid opp i kameraets høyeste oppløsning, med en sanntids mikrofonmåler så du kan sjekke nivåene dine før du starter.

Stopp opptaket, så åpner det seg med en gang i en innebygd redigerer. Dobbeltklikk på et klipp for å dele det, dra i håndtakene for å trimme hvert stykke, og fjern delene du ikke vil ha. Lagre det deretter som en MP4. Originalopptaket ditt beholdes til du forkaster det, så du alltid kan komme tilbake og klippe det annerledes.

Du starter Monologue via Omarchy-menyen (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) lager bilder, videoklipp og sanger på din egen maskin med Omarchys [lokale modeller](32-ai.md#local-models). Beskriv et bilde og se det dukke opp, og endre det deretter ved å si hva som bør endres.

![Fantasi viser et generert bilde med tidligere resultater nedover siden](images/guis-fantasi.webp)

Du starter Fantasi via Omarchy-menyen (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) spiller endeløs musikk i sjangeren du velger, laget på din egen maskin av den lokale musikkmodellen.

![Flowtunes spiller en lo-fi-låt med en bølgeform og avspillingskontroller](images/guis-flowtunes.webp)

Du starter Flowtunes via Omarchy-menyen (`Super + Space`).

## Deling og meldinger

### LocalSend

[LocalSend](https://localsend.org/) lar deg sende filer til andre enheter på samme nettverk som kjører appen, som Apples AirDrop. Den er imidlertid på tvers av plattformer, så du kan sende filer til og fra Windows, macOS, Android, iOS og selvfølgelig Linux.

Du kan åpne Share-menyen med `Super + Ctrl + S` eller under _Trigger > Share_ i Omarchy-menyen. Den gir deg fire valg:

- **Clipboard** sender det du har kopiert, som en tekstfil. Perfekt for å få en lenke eller et utdrag over på telefonen uten å sende e-post til deg selv.
- **File** åpner en filvelger der du kan velge flere samtidig.
- **Folder** sender en hel mappe.
- **Receive** åpner LocalSend på ordentlig, så en annen enhet kan sende noe til deg.

Det samme fungerer fra terminalen med `omarchy share clipboard`, `omarchy share file [path]` og `omarchy share folder [path]`. Utelat stien, så får du velgeren.

Du kan også sende rett fra filbehandleren: høyreklikk på et utvalg i Files og del det med LocalSend.

Omarchys brannmur er som standard lukket bortsett fra porten til LocalSend, så dette fungerer rett ut av boksen på en fersk installasjon. Se [sikkerhet](49-security.md).

### Signal

[Signal](https://signal.org/) er pioneren innen ende-til-ende-krypterte meldinger, og et flott kommunikasjonsvalg for alle som helst ikke vil gå gjennom en av de store teknologigigantene.

Du starter Signal med `Super + Shift + G`. Den er ikke en del av basisinstallasjonen, så første gang du trykker den, vil Omarchy tilby å installere den for deg (den finnes også under _Install > Service_ i Omarchy-menyen).

## Verktøy og spill

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) er Omarchys egen kalkulator, som åpnes i et flytende vindu.

Du starter Omacalc med `Super + Shift + Q` (eller kalkulatortasten, hvis tastaturet ditt har en).

### Aether

[Aether](https://github.com/bjarneo/aether) er en temaapp som kan hente farger fra et bakgrunnsbilde og gjøre dem om til et komplett, sammenhengende tema. Det er den enkleste måten å [lage ditt eget tema](43-making-your-own-theme.md) på.

Du starter Aether via Omarchy-menyen (`Super + Space`).

### Game Vibes

Game Vibes, i Omarchy-menyen (`Super + Space`), er der de små spillene til Omarchy bor. Hvert er én enkelt nettside som følger temaet ditt:

![Game Vibes-startprogrammet med Cards valgt og flere spill til høyre](images/guis-game-vibes.webp)

- **Checkmate** er et 3D-sjakkspill mot en venn eller den innebygde motstanderen.
- **Cards** er Klondike-kabal.
- **Death Wish** er et pikselpresist plattformspill med ti rom fulle av pigger og sager.
- **Neon Swarm** er et arkadeskytespill.

Game Vibes åpnes i fullskjerm: `Super + F` gjør det til et vindu, og `Super + W` lukker det.

| Tast | Funksjon |
| --- | --- |
| Piler og `Return` | Velg et spill |
| `Esc` fra tittelskjermen til et spill, eller `Q` mens det er satt på pause | Kom tilbake til listen |
| `N` i listen | Start et nytt spill med [agenten](32-ai.md) din |
| `T` i listen | Bytt temaet til startprogrammet: Cracktro, Synthwave, Arcade eller Terminal |
| `V` på et spill | Åpne det med agentchatten ved siden av og fortsett å jobbe med det live |

Spillene du lager med en agent, dukker også opp her: velg _Make something cool > Game_ i agentpanelet og beskriv ett, eller nevn et spill som allerede finnes i Game Vibes, for å fortsette å jobbe med det. Agenten kopierer det til `~/Games/vibes`, der det er ditt å endre, og åpner det når det er ferdig. Du kan lage den kopien selv med `omarchy games vibes copy <game>`.

Et spill noen andre deler, installeres som et tema: velg _Install > Gaming > Game Vibes_ og lim inn git-adressen dens, eller kjør `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ fjerner ett igjen, og _Update > Game Vibes Games_ henter nye versjoner. Spill bruker kopien av three.js som følger med Omarchy, så de kan spilles uten tilkobling.
