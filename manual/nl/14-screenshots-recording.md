# Schermafbeeldingen & opname

Alles wat je van het scherm kunt pakken, hangt aan de `Print Screen`-toets. Eén toets op zichzelf maakt een foto, en de modificatietoetsen maken een opname, pakken een kleur of halen de tekst uit een regio. Als je toetsenbord helemaal geen `Print Screen`-toets heeft, maakt `Super + Ctrl + Alt + C` dezelfde schermafbeelding, en `Super + Ctrl + C` opent de hele set als menu.

| Sneltoets | Functie |
| ------ | -------- |
| `Print Screen` | Schermafbeelding |
| `Super + Ctrl + Alt + C` | Schermafbeelding |
| `Alt + Print Screen` | Schermopname (of stop de opname die draait) |
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, zonder het menu (druk nogmaals om te stoppen) |
| `Super + Print Screen` | Kleurkiezer |
| `Super + Ctrl + Print Screen` | Tekst uit een regio halen |
| `Super + Ctrl + C` | Menu Vastleggen |
| `Super + Ctrl + .` | Een foto of video transcoderen |

## Schermafbeeldingen

Druk op `Print Screen` (of `Super + Ctrl + Alt + C`) en Omasnap, de tool voor schermafbeeldingen van Omarchy, legt de monitor met focus vast voordat zijn overlay verschijnt, zodat er niets onder je verschuift terwijl je mikt. Sleep een regio in vrije vorm, klik op een venster om dat vast te leggen, of klik op open ruimte om de hele monitor vast te leggen. Druk op `S` voordat je tekent om een scrollende regio vast te leggen. Van gedachten veranderd? Druk nogmaals op dezelfde toets om Omasnap af te sluiten.

Nadat je een gebied hebt geselecteerd, slaat Omasnap de opname op, kopieert hij die naar het klembord en toont hij een melding met de miniatuur ervan, net zoals bij een opgeslagen schermopname. Kies Open om de opgeslagen opname in je afbeeldingenviewer te bekijken, of Edit om er aantekeningen op te maken.

De annotatie-editor kan pijlen, lijnen, vormen, markeringen, genummerde markeringen, tekst en veilige zwartlakkingen tekenen. Hij kan ook een deel van de afbeelding bijsnijden of eruit knippen, de tekst eruit halen en een achtergrond toevoegen. Druk in de editor op `Return` om de voltooide PNG te kopiëren en op te slaan, op `Ctrl + C` om hem te kopiëren zonder op te slaan, of op `Ctrl + S` om hem op te slaan zonder te kopiëren.

Opgeslagen schermafbeeldingen komen standaard terecht in `~/Pictures/Screenshots`, met een naam zoals `screenshot-2026-08-13_14-22-05-firefox.png`. Stel de omgevingsvariabele `OMASNAP_SCREENSHOT_DIR` in om een andere map te gebruiken. Zie [de FAQ](51-faq.md) voor waar je omgevingsvariabelen neerzet. Omasnap maakt de map aan wanneer hij de eerste opname opslaat. Stel `[output] autosave = false` in in `~/.config/omasnap/omasnap.conf` om automatisch opslaan uit te schakelen; opnamen worden dan alleen gekopieerd en 7 seconden in een voorbeeld getoond dat je met de pinknop of `Ctrl + P` op het scherm kunt houden.

Vanuit de terminal opent `omarchy screenshot` dezelfde overlay, en je kunt de startmodus kiezen: `omarchy capture screenshot region`, `windows`, `fullscreen` of `scroll`. Een tweede argument `copy` of `save` stuurt de opname rechtstreeks naar die bestemming. Gebruik om vóór de uitvoer te bewerken `omarchy screenshot --editor=overlay` voor een editor op volledig scherm of `omarchy screenshot --editor=window` voor een apart venster.

### De kiezer met het toetsenbord bedienen

Terwijl de selectie openstaat, hoef je de muis helemaal niet te gebruiken:

| Toets | Functie |
| --- | -------- |
| `S` | Modus voor scrollende regio aan/uit |
| `Super + Arrow keys` | Tussen vensters bewegen in venstermodus |
| `Return` | Het gemarkeerde venster vastleggen |
| `Ctrl + A` | De volledige monitor met focus vastleggen |
| `R` | De laatste regio herstellen die in deze sessie is getekend |
| `Esc` | Omasnap afsluiten |

Deze bindingen bestaan alleen terwijl Omasnap open is, dus ze kunnen nergens mee botsen in je eigen configuratie.

## Schermopname

`Alt + Print Screen` opent _Trigger > Capture > Screenrecord_, dat vraagt wat je op de soundtrack wilt: geen audio, desktopaudio, desktop plus microfoon, of desktop plus microfoon plus webcam. Die laatste verschijnt alleen als je echt een camera hebt aangesloten. Kies er een en de opnamekiezer van Omarchy laat je een regio slepen of op een venster of monitor klikken. Druk op `Super + Shift + Ctrl + Alt + C` om het menu over te slaan en meteen zonder audio op te nemen.

Het resultaat is een MP4 in `~/Videos`, met de naam `screenrecording-2026-08-13_14-22-05.mp4`. Stel `OMARCHY_SCREENRECORD_DIR` in om dat te wijzigen, maar let op: anders dan de map voor schermafbeeldingen moet deze map al bestaan, anders weigert de opname te starten.

Opnemen gebeurt met gpu-screen-recorder, dat op de GPU encodeert met 60fps en indien nodig terugvalt op de CPU. Alles groter dan 4K wordt opgenomen in 4K, zodat het bestand overal afspeelt. Op GPU's die hij niet ondersteunt, zoals die van Apple Silicon, neemt Omarchy in plaats daarvan op met wf-recorder.

Terwijl je opneemt, verschijnt er een kleine indicator in de bovenbalk. Klik erop om te stoppen. Je kunt ook stoppen door nogmaals op `Alt + Print Screen` te drukken, of met het item _Stop Screenrecording_ onder _Trigger > Capture > Screenrecord_, dat alleen verschijnt terwijl er daadwerkelijk iets wordt opgenomen.

Stoppen ruimt nog wat op voordat het je het bestand geeft: het eerste frame wordt weggeknipt, en als er audio is, wordt de luidheid ervan gelijkgetrokken (naar -14 LUFS) en wordt de plop aan het allereerste begin gedempt. Daarna verschijnt een melding met een miniatuur uit de opname. Kies _Open_ om het bestand in Omaview af te spelen, of _Cut_ om het in Omacut bij te snijden.

### Zichtbare sneltoetsen

Maak je een screencast? Zet _Trigger > Toggle > Visible Hotkeys On_ aan (of voer `omarchy toggle visible-hotkeys` uit), en elke sneltoets die je indrukt verschijnt op het scherm als een rij toetsen. Alleen combinaties met `Super`, `Ctrl` of `Alt` worden getoond, nooit wat je typt, dus een wachtwoord belandt niet in de opname. _Visible Hotkeys Off_ op dezelfde plek zet het weer uit.

### De webcamoverlay

Wanneer je met een webcam opneemt, verschijnt de camera als een vastgezet, bijgesneden portretvenster in de rechteronderhoek van wat je ook opneemt. Zit hij bovenop iets dat je nodig hebt, pas dan ter plekke de grootte aan:

| Sneltoets | Functie |
| ------ | -------- |
| `Super + Alt + [` | De webcamoverlay kleiner maken |
| `Super + Alt + ]` | De webcamoverlay groter maken |

Er zijn drie formaten (klein, middel en groot) en de sneltoetsen stappen ertussen. Middel is de standaard. Ze zijn proportioneel aan de opname, dus de camera neemt hetzelfde deel van het frame in, of je nu een 1080p-monitor of een 6K-monitor opneemt. En als je een regio hebt opgenomen in plaats van een volledig scherm, verankert de overlay zich aan de hoek van die regio in plaats van die van de monitor, zodat hij binnen de opname blijft.

Je kunt hem ook rechtstreeks aanroepen met `omarchy capture webcam resize small`, of met `reset` om terug te gaan naar middel.

## Je scherm delen in een gesprek

Wanneer je op de deelknop drukt in een videogesprek, of dat nu in Google Meet, Zoom, Teams of Slack is, in de browser of als webapp, opent Omarchy zijn eigen kiezer en vraagt hij wat de andere kant moet zien. Hij volgt je thema en toont van elke keuze een voorbeeld.

1. Start met delen vanuit het gesprek, op dezelfde manier als op elk ander systeem.
2. Kies wat je wilt delen: een van je schermen (dat is het tabblad waarop de kiezer opent), één venster, of een regio die je uitsleept.
3. Klik op het voorbeeld. Eén klik is genoeg.

Stop met delen vanuit het gesprek zelf.

Dezelfde kiezer verschijnt voor elke andere app die vraagt om je scherm vast te leggen.

## Tekst, QR-codes en kleuren

`Super + Ctrl + Print Screen` selecteert een regio en zet de tekst erin op het klembord. Dat wordt behandeld in [teksteextractie](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ doet dezelfde truc voor QR-codes. Selecteer de regio met de code erin, en de gedecodeerde waarde gaat naar het klembord. Hij zoekt alleen naar QR-codes, niet naar andere barcodes.

De gedecodeerde waarde gaat naar het klembord en nergens anders heen. Hij wordt niet afgedrukt, hij staat niet in de melding, en hij blijft niet hangen in de [klembordgeschiedenis](11-unified-clipboard-history.md#clipboard-history). QR-codes bevatten routinematig geheimen, zoals de installatiecode voor tweefactorauthenticatie, en die wil je niet in een log hebben. Plakken werkt nog steeds prima.

`Super + Print Screen` (of _Trigger > Capture > Color_) verandert de cursor in een pipet. Klik ergens op het scherm en de kleur belandt op het klembord. Druk nogmaals op de sneltoets om terug te gaan zonder iets te kiezen.

## Transcoderen voordat je deelt

Een schermopname in 4K of een ruwe HEIC van je telefoon is vaak te groot om zomaar te versturen. `Super + Ctrl + .` (of _Trigger > Transcode_) lost dat op. Het biedt je een fuzzy bestandskiezer over `~/Pictures` en `~/Videos`, en vraagt daarna om een formaat en een grootte.

Foto's gaan naar jpg of png op hoog, middel of laag, wat de breedte begrenst op 3160, 2160 en 1080 pixels. Video's gaan naar mp4 of een geanimeerde gif op 4k, 1080p of 720p. Het geconverteerde bestand wordt naast het origineel geschreven, met de resolutie in de naam (`demo-1080p.mp4`), en het pad wordt als bestands-URI naar het klembord gekopieerd, zodat je het rechtstreeks kunt plakken in een app die bestandsdrops accepteert.

Het werkt ook vanuit de terminal, als je al weet wat je wilt: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Er is ook `omarchy transcode ascii`, dat een afbeelding omzet in ASCII-art. Die is vooral voor [branding](42-branding.md).

### Opschalen en transcriberen

Twee andere commando's gebruiken [lokale modellen](32-ai.md#local-models), dus er verlaat niets je machine:

- `omarchy media upscale photo.png --5k` maakt een foto groter en slaat hem op naast het origineel. Stel eerst het model in met `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` drukt af wat er in een opname of video wordt gezegd, en `omarchy media transcribe talk.mp4 -o talk.srt` maakt ondertitels. Stel eerst het model in met `omarchy models use best voice`.

## Het ergens naartoe sturen

Zodra je het bestand hebt, opent `Super + Ctrl + S` het menu Delen en stuurt het via LocalSend naar een ander apparaat op je netwerk. Zie daarvoor [LocalSend](20-guis.md#localsend).
