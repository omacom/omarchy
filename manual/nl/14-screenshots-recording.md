# Schermafbeeldingen & schermopnames

Alles wat je van het scherm kunt plukken, hangt aan de `Print Screen`-toets. Die toets alleen maakt een foto, en de modificatietoetsen maken een opname, pakken een kleur of halen de tekst uit een gebied. Als je toetsenbord helemaal geen `Print Screen`-toets heeft, maakt `Super + Ctrl + Alt + C` dezelfde schermafbeelding, en `Super + Ctrl + C` opent de hele set als menu.

| Sneltoets | Functie |
| ------ | -------- |
| `Print Screen` | Schermafbeelding |
| `Super + Ctrl + Alt + C` | Schermafbeelding |
| `Alt + Print Screen` | Schermopname (of stop de opname die loopt) |
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, zonder menu (druk nogmaals om te stoppen) |
| `Super + Print Screen` | Kleurkiezer |
| `Super + Ctrl + Print Screen` | Tekst uit een gebied halen |
| `Super + Ctrl + C` | Vastlegmenu |
| `Super + Ctrl + .` | Een afbeelding of video transcoderen |

## Schermafbeeldingen

Druk op `Print Screen` (of `Super + Ctrl + Alt + C`) en Omasnap, de schermafbeeldingstool van Omarchy, legt de gefocuste monitor vast voordat de overlay verschijnt, zodat er niets onder je verschuift terwijl je richt. Sleep een gebied in vrije vorm, klik op een venster om het vast te leggen, of klik op lege ruimte om de hele monitor vast te leggen. Druk op `S` voordat je tekent om een scrollend gebied vast te leggen. Van gedachten veranderd? Druk nogmaals op dezelfde toets om Omasnap te sluiten.

Nadat je een gebied hebt geselecteerd, slaat Omasnap de opname op, kopieert die naar het klembord en toont een melding met de miniatuur ervan, net als bij een opgeslagen schermopname. Kies Open om de opgeslagen opname in je afbeeldingsviewer te bekijken, of Edit om die te annoteren.

De annotatie-editor kan pijlen, lijnen, vormen, markeringen, genummerde markeringen, tekst en veilige zwartlakkingen tekenen. Hij kan ook een deel van de afbeelding bijsnijden of uitsnijden, de tekst eruit halen en een achtergrond toevoegen. Druk in de editor op `Return` om de voltooide PNG te kopiëren en op te slaan, op `Ctrl + C` om die te kopiëren zonder op te slaan, of op `Ctrl + S` om die op te slaan zonder te kopiëren.

Opgeslagen schermafbeeldingen komen standaard terecht in `~/Pictures/Screenshots`, met een naam zoals `screenshot-2026-08-13_14-22-05-firefox.png`. Stel de omgevingsvariabele `OMASNAP_SCREENSHOT_DIR` in om een andere map te gebruiken. Zie [de FAQ](51-faq.md) voor waar je omgevingsvariabelen plaatst. Omasnap maakt de map aan wanneer hij de eerste opname opslaat. Stel `[output] autosave = false` in in `~/.config/omasnap/omasnap.conf` om automatisch opslaan uit te schakelen; opnames worden dan alleen gekopieerd en 7 seconden in een voorbeeld getoond dat je met de pinknop of `Ctrl + P` op het scherm kunt vastzetten.

Vanaf de terminal opent `omarchy screenshot` dezelfde overlay, en je kunt de startmodus kiezen: `omarchy capture screenshot region`, `windows`, `fullscreen`, of `scroll`. Een tweede argument `copy` of `save` stuurt de opname rechtstreeks naar die bestemming. Om te bewerken vóór de uitvoer, gebruik je `omarchy screenshot --editor=overlay` voor een editor op volledig scherm of `omarchy screenshot --editor=window` voor een apart venster.

### De kiezer met het toetsenbord bedienen

Zolang de selectie openstaat, hoef je de muis helemaal niet te gebruiken:

| Toets | Functie |
| --- | -------- |
| `S` | Modus voor scrollend gebied in-/uitschakelen |
| `Super + Arrow keys` | Tussen vensters bewegen in venstermodus |
| `Return` | Het gemarkeerde venster vastleggen |
| `Ctrl + A` | De volledige gefocuste monitor vastleggen |
| `R` | Het laatst getekende gebied in deze sessie herstellen |
| `Esc` | Omasnap sluiten |

Deze bindingen bestaan alleen zolang Omasnap openstaat, dus ze kunnen nergens mee botsen in je eigen configuratie.

## Schermopnames

`Alt + Print Screen` opent _Trigger > Capture > Screenrecord_, dat vraagt wat je op de soundtrack wilt: geen audio, desktopaudio, desktop plus microfoon, of desktop plus microfoon plus webcam. Die laatste verschijnt alleen als je ook echt een camera hebt aangesloten. Kies er een en met de opnamekiezer van Omarchy sleep je een gebied of klik je op een venster of monitor. Om het menu over te slaan en meteen zonder audio op te nemen, druk je op `Super + Shift + Ctrl + Alt + C`.

Het resultaat is een MP4 in `~/Videos`, met de naam `screenrecording-2026-08-13_14-22-05.mp4`. Stel `OMARCHY_SCREENRECORD_DIR` in om dat te wijzigen, maar let op: anders dan de map voor schermafbeeldingen moet deze al bestaan, anders weigert de opname te starten.

Opnemen gebeurt met gpu-screen-recorder, dat op de GPU encodeert met 60fps en indien nodig terugvalt op de CPU. Alles groter dan 4K wordt opgenomen in 4K, zodat het bestand overal afspeelt. Op GPU's die het programma niet ondersteunt, zoals die van Apple Silicon, neemt Omarchy in plaats daarvan op met wf-recorder.

Tijdens het opnemen verschijnt er een kleine indicator in de bovenbalk. Klik erop om te stoppen. Je kunt ook stoppen door nogmaals op `Alt + Print Screen` te drukken, of met het item _Stop Screenrecording_ onder _Trigger > Capture > Screenrecord_, dat alleen verschijnt zolang er daadwerkelijk iets wordt opgenomen.

Stoppen ruimt eerst nog wat op voordat je het bestand krijgt: het eerste frame wordt weggeknipt, en als er audio is, wordt de luidheid ervan geëgaliseerd (tot -14 LUFS) en wordt de plop aan het begin gedempt. Daarna verschijnt er een melding met een miniatuur uit de opname. Kies _Open_ om het bestand in Omaview af te spelen, of _Cut_ om het in Omacut bij te snijden.

### De webcam-overlay

Wanneer je opneemt met een webcam, verschijnt de camera als een vastgezet, bijgesneden portretvenster in de rechteronderhoek van wat je opneemt. Als hij bovenop iets staat dat je nodig hebt, pas je de grootte direct aan:

| Sneltoets | Functie |
| ------ | -------- |
| `Super + Alt + [` | De webcam-overlay kleiner maken |
| `Super + Alt + ]` | De webcam-overlay groter maken |

Er zijn drie groottes (klein, medium en groot) en de sneltoetsen stappen ertussen. Medium is de standaard. Ze zijn proportioneel ten opzichte van de opname, dus de camera neemt hetzelfde deel van het frame in, of je nu een 1080p-monitor of een 6K-monitor opneemt. En als je een gebied hebt opgenomen in plaats van een volledig scherm, verankert de overlay zich aan de hoek van dat gebied in plaats van die van de monitor, zodat hij binnen de opname blijft.

Je kunt hem ook rechtstreeks aanroepen met `omarchy capture webcam resize small`, of met `reset` om terug te gaan naar medium.

## Je scherm delen in een gesprek

Als je in een videogesprek op de deelknop drukt, of dat nu in Google Meet, Zoom, Teams of Slack in de browser of als webapp is, opent Omarchy zijn eigen kiezer en vraagt wat de andere kant moet zien. Hij volgt je thema en toont een voorbeeld van elke keuze.

1. Begin met delen vanuit het gesprek, op dezelfde manier als op elk ander systeem.
2. Kies wat je wilt delen: een van je schermen (dat is het tabblad waarmee de kiezer opent), één venster, of een gebied dat je uitsleept.
3. Klik op het voorbeeld. Eén klik is genoeg.

Stop met delen vanuit het gesprek zelf.

Dezelfde kiezer verschijnt voor elke andere app die vraagt om je scherm vast te leggen.

## Tekst, QR-codes en kleuren

`Super + Ctrl + Print Screen` selecteert een gebied en zet de tekst erin op het klembord. Dat wordt behandeld in [tekstextractie](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ doet dezelfde truc voor QR-codes. Selecteer het gebied met de code erin, en de gedecodeerde waarde gaat naar het klembord. Het programma zoekt alleen naar QR-codes, niet naar andere streepjescodes.

De gedecodeerde waarde gaat naar het klembord en nergens anders heen. Hij wordt niet afgedrukt, staat niet in de melding en blijft niet hangen in de [klembordgeschiedenis](11-unified-clipboard-history.md#clipboard-history). QR-codes bevatten routinematig geheimen, zoals de instelcode voor tweefactorauthenticatie, en die wil je niet in een logboek hebben. Plakken werkt nog steeds prima.

`Super + Print Screen` (of _Trigger > Capture > Color_) verandert de cursor in een pipet. Klik op iets op het scherm en de kleur belandt op het klembord. Druk nogmaals op de sneltoets om terug te gaan zonder iets te kiezen.

## Transcoderen voordat je deelt

Een schermopname in 4K of een onbewerkte HEIC van je telefoon is vaak te groot om zomaar te versturen. `Super + Ctrl + .` (of _Trigger > Transcode_) lost dat op. Het biedt je een bestandskiezer met fuzzy zoeken over `~/Pictures` en `~/Videos`, en vraagt daarna om een formaat en een grootte.

Afbeeldingen gaan naar jpg of png op hoog, medium of laag, wat de breedte begrenst op 3160, 2160 en 1080 pixels. Video's gaan naar mp4 of een geanimeerde gif op 4k, 1080p of 720p. Het geconverteerde bestand wordt naast het origineel geschreven met de resolutie in de naam (`demo-1080p.mp4`), en het pad wordt als bestands-URI naar het klembord gekopieerd, zodat je het rechtstreeks kunt plakken in een app die neergezette bestanden accepteert.

Het werkt ook vanaf de terminal, als je al weet wat je wilt: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Er is ook `omarchy transcode ascii`, dat een afbeelding omzet in ASCII-kunst. Die is vooral voor [huisstijl](42-branding.md).

## Ergens naartoe sturen

Zodra je het bestand hebt, opent `Super + Ctrl + S` het menu Delen en stuurt het via LocalSend naar een ander apparaat op je netwerk. Zie [LocalSend](20-guis.md#localsend) daarvoor.
