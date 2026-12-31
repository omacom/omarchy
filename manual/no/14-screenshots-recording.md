# Skjermbilder og opptak

Alt du kan hente fra skjermen, henger på `Print Screen`-tasten. Tasten alene tar et bilde, og modifikatortastene tar et opptak, en farge eller teksten i et område. Hvis tastaturet ditt ikke har noen `Print Screen`-tast i det hele tatt, tar `Super + Ctrl + Alt + C` det samme skjermbildet, og `Super + Ctrl + C` åpner hele settet som en meny.

| Hurtigtast | Funksjon |
| ------ | -------- |
| `Print Screen` | Skjermbilde |
| `Super + Ctrl + Alt + C` | Skjermbilde |
| `Alt + Print Screen` | Skjermopptak (eller stopp det som kjører) |
| `Super + Shift + Ctrl + Alt + C` | Skjermopptak uten lyd, uten menyen (trykk igjen for å stoppe) |
| `Super + Print Screen` | Fargevelger |
| `Super + Ctrl + Print Screen` | Hent ut tekst fra et område |
| `Super + Ctrl + C` | Fangstmeny |
| `Super + Ctrl + .` | Transkod et bilde eller en video |

## Skjermbilder

Trykk `Print Screen` (eller `Super + Ctrl + Alt + C`), så tar Omasnap, Omarchys verktøy for skjermbilder, et bilde av den fokuserte skjermen før overlegget vises, slik at ingenting flytter seg under deg mens du sikter. Dra et område i fri form, klikk på et vindu for å fange det, eller klikk på åpen plass for å fange hele skjermen. Trykk `S` før du tegner for å fange et rullende område. Har du ombestemt deg? Trykk samme tast igjen for å lukke Omasnap.

Etter at du har valgt et område, lagrer Omasnap bildet, kopierer det til utklippstavlen og viser et varsel med miniatyrbildet sitt, slik et lagret skjermopptak gjør. Velg Open for å se det lagrede bildet i bildeviseren din, eller Edit for å kommentere det.

Redigeringsverktøyet for merknader kan tegne piler, linjer, former, uthevinger, nummererte markører, tekst og sikre skjulinger. Det kan også beskjære eller klippe ut en del av bildet, hente ut teksten i det og legge til en bakgrunn. I redigeringsverktøyet trykker du `Return` for å kopiere og lagre den ferdige PNG-en, `Ctrl + C` for å kopiere den uten å lagre, eller `Ctrl + S` for å lagre den uten å kopiere.

Lagrede skjermbilder havner i `~/Pictures/Screenshots` som standard, med et navn som `screenshot-2026-08-13_14-22-05-firefox.png`. Sett miljøvariabelen `OMASNAP_SCREENSHOT_DIR` for å bruke en annen mappe. Se [spørsmål og svar](51-faq.md) for hvor du legger miljøvariabler. Omasnap oppretter mappen når den lagrer det første bildet. Sett `[output] autosave = false` i `~/.config/omasnap/omasnap.conf` for å skru av automatisk lagring; bildene blir da bare kopiert og vist i en forhåndsvisning i 7 sekunder, som du kan holde på skjermen med festeknappen eller `Ctrl + P`.

Fra terminalen åpner `omarchy screenshot` det samme overlegget, og du kan velge startmodus: `omarchy capture screenshot region`, `windows`, `fullscreen` eller `scroll`. Et annet argument med `copy` eller `save` sender bildet rett til det målet. For å redigere før utdata bruker du `omarchy screenshot --editor=overlay` for et redigeringsverktøy i fullskjerm eller `omarchy screenshot --editor=window` for et eget vindu.

### Styre velgeren fra tastaturet

Mens valget er oppe, trenger du ikke bruke musen i det hele tatt:

| Tast | Funksjon |
| --- | -------- |
| `S` | Slå modus for rullende område av/på |
| `Super + Arrow keys` | Flytt mellom vinduer i vindusmodus |
| `Return` | Fang det markerte vinduet |
| `Ctrl + A` | Fang hele den fokuserte skjermen |
| `R` | Gjenopprett det siste området som ble tegnet i denne økten |
| `Esc` | Lukk Omasnap |

Disse bindingene finnes bare mens Omasnap er åpen, så de kan ikke kollidere med noe i din egen konfigurasjon.

## Skjermopptak

`Alt + Print Screen` åpner _Trigger > Capture > Screenrecord_, som spør hva du vil ha på lydsporet: ingen lyd, skrivebordslyd, skrivebord pluss mikrofon, eller skrivebord pluss mikrofon pluss webkamera. Det siste alternativet vises bare hvis du faktisk har et kamera koblet til. Velg ett, så lar Omarchys velger for opptak deg dra et område eller klikke på et vindu eller en skjerm. For å hoppe over menyen og ta opp uten lyd med en gang trykker du `Super + Shift + Ctrl + Alt + C`.

Resultatet er en MP4 i `~/Videos`, med navnet `screenrecording-2026-08-13_14-22-05.mp4`. Sett `OMARCHY_SCREENRECORD_DIR` for å endre det, men merk at i motsetning til mappen for skjermbilder må denne finnes fra før, ellers nekter opptaket å starte.

Opptak kjører på gpu-screen-recorder, som koder på GPU-en ved 60fps og faller tilbake til CPU-en hvis den må. Alt som er større enn 4K, tas opp i 4K, så filen kan spilles av overalt. På GPU-er den ikke støtter, for eksempel Apple Silicon sin, tar Omarchy i stedet opp med wf-recorder.

Mens du tar opp, dukker det opp en liten indikator i topplinjen. Klikk på den for å stoppe. Du kan også stoppe med `Alt + Print Screen` igjen, eller med oppføringen _Stop Screenrecording_ under _Trigger > Capture > Screenrecord_, som bare vises mens noe faktisk tas opp.

Når du stopper, gjøres det litt rydding før du får filen: den første rammen trimmes bort, og hvis det er lyd, jevnes lydstyrken ut (til -14 LUFS) og smellet helt i starten dempes bort. Deretter dukker det opp et varsel med et miniatyrbilde fra opptaket. Velg _Open_ for å spille av filen i Omaview, eller _Cut_ for å trimme den i Omacut.

### Synlige hurtigtaster

Skal du lage en skjermvideo? Slå på _Trigger > Toggle > Visible Hotkeys On_ (eller kjør `omarchy toggle visible-hotkeys`), så vises hver hurtigtast du trykker, på skjermen som en rad med taster. Bare kombinasjoner med `Super`, `Ctrl` eller `Alt` vises, aldri det du skriver, så et passord havner ikke i opptaket. _Visible Hotkeys Off_ på samme sted skrur det av igjen.

### Overlegget for webkamera

Når du tar opp med et webkamera, vises kameraet som et festet, beskåret portrettvindu i hjørnet nederst til høyre i det du tar opp. Hvis det ligger oppå noe du trenger, kan du endre størrelsen på det i farten:

| Hurtigtast | Funksjon |
| ------ | -------- |
| `Super + Alt + [` | Gjør overlegget for webkamera mindre |
| `Super + Alt + ]` | Gjør overlegget for webkamera større |

Det finnes tre størrelser (liten, middels og stor), og hurtigtastene går mellom dem. Middels er standarden. De er proporsjonale med opptaket, så kameraet tar opp samme andel av rammen enten du tar opp en 1080p-skjerm eller en 6K-skjerm. Og hvis du tok opp et område i stedet for en hel skjerm, forankres overlegget til hjørnet i det området i stedet for skjermens, så det holder seg inne i bildet.

Du kan også kalle det direkte med `omarchy capture webcam resize small`, eller `reset` for å gå tilbake til middels.

## Dele skjermen din i en samtale

Når du trykker på deleknappen i en videosamtale, enten det er i Google Meet, Zoom, Teams eller Slack i nettleseren eller som en webapp, åpner Omarchy sin egen velger og spør hva den andre siden skal se. Den følger temaet ditt, og viser en forhåndsvisning av hvert valg.

1. Start delingen fra samtalen, på samme måte som du ville gjort på et hvilket som helst annet system.
2. Velg hva du vil dele: en av skjermene dine (det er fanen velgeren åpner på), et enkelt vindu eller et område du drar ut.
3. Klikk på forhåndsvisningen. Ett klikk er nok.

Stopp delingen fra selve samtalen.

Den samme velgeren dukker opp for enhver annen app som ber om å fange skjermen din.

## Tekst, QR-koder og farger

`Super + Ctrl + Print Screen` velger et område og legger teksten i det på utklippstavlen. Det er dekket i [tekstuttrekking](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ gjør det samme trikset for QR-koder. Velg området med koden i, så går den avkodede verdien til utklippstavlen. Den ser bare etter QR-koder, ikke andre strekkoder.

Den avkodede verdien går til utklippstavlen og ingen andre steder. Den skrives ikke ut, den er ikke i varselet, og den blir ikke liggende i [utklippstavlehistorikken](11-unified-clipboard-history.md#clipboard-history). QR-koder bærer rutinemessig på hemmeligheter, som oppsettkoden for tofaktorautentisering, og den vil du ikke ha i en logg. Å lime inn fungerer fortsatt fint.

`Super + Print Screen` (eller _Trigger > Capture > Color_) gjør markøren om til en pipette. Klikk på hva som helst på skjermen, så havner fargen på utklippstavlen. Trykk på hurtigtasten igjen for å trekke deg ut uten å velge.

## Transkoding før du deler

Et skjermopptak i 4K eller en rå HEIC fra telefonen din er ofte for stor til å bare sende. `Super + Ctrl + .` (eller _Trigger > Transcode_) fikser det. Den tilbyr deg en filvelger med frittekstsøk over `~/Pictures` og `~/Videos`, og spør deretter etter et format og en størrelse.

Bilder går til jpg eller png i høy, middels eller lav, som begrenser bredden til 3160, 2160 og 1080 piksler. Videoer går til mp4 eller en animert gif i 4k, 1080p eller 720p. Den konverterte filen skrives ved siden av originalen med oppløsningen i navnet (`demo-1080p.mp4`), og banen kopieres til utklippstavlen som en fil-URI, så du kan lime den rett inn i en app som tar imot filslipp.

Det fungerer fra terminalen også, hvis du allerede vet hva du vil ha: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Det finnes også `omarchy transcode ascii`, som gjør et bilde om til ASCII-kunst. Den er mest for [merkevarebygging](42-branding.md).

## Sende det et sted

Når du har fått filen, åpner `Super + Ctrl + S` Del-menyen og sender den til en annen enhet på nettverket ditt via LocalSend. Se [LocalSend](20-guis.md#localsend) for det.
