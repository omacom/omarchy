# Schermafbeeldingen en opnamen

Alles wat je van het scherm kunt pakken, hangt aan de `Print Screen`-toets. Eén toets op zichzelf maakt een afbeelding, en de modifiers leveren een opname, een kleur of de tekst in een gebied. Als je toetsenbord helemaal geen `Print Screen`-toets heeft, maakt `Super + Ctrl + Alt + C` dezelfde schermafbeelding, en `Super + Ctrl + C` opent de hele set als menu.

| Sneltoets | Functie |
| ------ | -------- |
| `Print Screen` | Schermafbeelding |
| `Super + Ctrl + Alt + C` | Schermafbeelding |
| `Alt + Print Screen` | Schermopname (of stop de opname die loopt) |
| `Super + Shift + Ctrl + Alt + C` | Schermopname zonder audio, zonder het menu (druk opnieuw om te stoppen) |
| `Super + Print Screen` | Kleurenkiezer |
| `Super + Ctrl + Print Screen` | Tekst uit een gebied halen |
| `Super + Ctrl + C` | Opnamemenu |
| `Super + Ctrl + .` | Een afbeelding of video transcoderen |

## Schermafbeeldingen

Druk op `Print Screen` (of `Super + Ctrl + Alt + C`) en Omasnap, het hulpmiddel voor schermafbeeldingen van Omarchy, legt de monitor met focus vast voordat de overlay verschijnt, zodat er niets onder je verschuift terwijl je richt. Sleep een gebied in vrije vorm, klik op een venster om het vast te leggen, of klik op open ruimte om de hele monitor vast te leggen. Druk op `S` voordat je tekent om een scrollend gebied vast te leggen. Van gedachten veranderd? Druk opnieuw op dezelfde toets om Omasnap te sluiten.

Nadat je een gebied hebt geselecteerd, slaat Omasnap de opname op, kopieert die naar het klembord en toont een melding met de miniatuur, net zoals een opgeslagen schermopname doet. Kies Open om de opgeslagen afbeelding in je afbeeldingenviewer te bekijken, of Edit om er aantekeningen aan toe te voegen.

De annotatie-editor kan pijlen, lijnen, vormen, markeringen, genummerde aanduidingen, tekst en veilige zwartlakkingen tekenen. De editor kan ook een deel van de afbeelding bijsnijden of eruit knippen, de tekst eruit halen en een achtergrond toevoegen. Druk in de editor op `Return` om de voltooide PNG te kopiëren en op te slaan, op `Ctrl + C` om die te kopiëren zonder op te slaan, of op `Ctrl + S` om die op te slaan zonder te kopiëren.

Opgeslagen schermafbeeldingen komen standaard terecht in `~/Pictures/Screenshots`, met een naam zoals `screenshot-2026-08-13_14-22-05-firefox.png`. Stel de omgevingsvariabele `OMASNAP_SCREENSHOT_DIR` in om een andere map te gebruiken. Zie [de FAQ](51-faq.md) voor waar je omgevingsvariabelen moet plaatsen. Omasnap maakt de map aan wanneer het de eerste afbeelding opslaat. Stel `[output] autosave = false` in in `~/.config/omasnap/omasnap.conf` om automatisch opslaan uit te schakelen; opnamen worden dan alleen gekopieerd en 7 seconden in een voorbeeld getoond dat je met de pinknop of `Ctrl + P` op het scherm kunt houden.

Vanuit de terminal opent `omarchy screenshot` dezelfde overlay, en je kunt de startmodus kiezen: `omarchy capture screenshot region`, `windows`, `fullscreen` of `scroll`. Een tweede argument `copy` of `save` stuurt de afbeelding rechtstreeks naar die bestemming. Om te bewerken vóór de uitvoer, gebruik je `omarchy screenshot --editor=overlay` voor een editor op volledig scherm of `omarchy screenshot --editor=window` voor een apart venster.

### De kiezer met het toetsenbord bedienen

Zolang de selectie openstaat, hoef je de muis helemaal niet te gebruiken:

| Toets | Functie |
| --- | -------- |
| `S` | Scrollend-gebiedmodus in- of uitschakelen |
| `Super + Arrow keys` | Tussen vensters bewegen in de venstermodus |
| `Return` | Het gemarkeerde venster vastleggen |
| `Ctrl + A` | De volledige monitor met focus vastleggen |
| `R` | Het laatst getekende gebied in deze sessie herstellen |
| `Esc` | Omasnap sluiten |

Deze bindingen bestaan alleen zolang Omasnap openstaat, dus ze kunnen nergens mee botsen in je eigen configuratie.

## Schermopname

`Alt + Print Screen` opent _Trigger > Capture > Screenrecord_, dat vraagt wat je op de soundtrack wilt: geen audio, desktopaudio, desktop plus microfoon, of desktop plus microfoon plus webcam. Die laatste optie verschijnt alleen als je echt een camera hebt aangesloten. Kies er een en de opnamekiezer van Omarchy laat je een gebied slepen of op een venster of monitor klikken. Om het menu over te slaan en meteen zonder audio op te nemen, druk je op `Super + Shift + Ctrl + Alt + C`.

Het resultaat is een MP4 in `~/Videos`, met de naam `screenrecording-2026-08-13_14-22-05.mp4`. Stel `OMARCHY_SCREENRECORD_DIR` in om dat te wijzigen, maar let op: anders dan de map voor schermafbeeldingen moet deze map al bestaan, anders weigert de opname te starten.

Opnemen gebeurt met gpu-screen-recorder, dat op de GPU codeert met 60fps en indien nodig terugvalt op de CPU. Alles groter dan 4K wordt opgenomen in 4K, zodat het bestand overal afspeelt. Op GPU's die hij niet ondersteunt, zoals die van Apple Silicon, neemt Omarchy in plaats daarvan op met wf-recorder.

Terwijl je opneemt, verschijnt er een kleine indicator in de bovenbalk. Klik erop om te stoppen. Je kunt ook stoppen door opnieuw op `Alt + Print Screen` te drukken, of met het item _Stop Screenrecording_ onder _Trigger > Capture > Screenrecord_, dat alleen verschijnt zolang er echt iets wordt opgenomen.

Stoppen ruimt eerst een beetje op voordat je het bestand krijgt: het eerste frame wordt eraf geknipt, en als er audio is, wordt de luidheid daarvan geëgaliseerd (tot -14 LUFS) en de plop aan het begin weggedempt. Daarna verschijnt een melding met een miniatuur uit de opname. Kies _Open_ om het bestand in Omaview af te spelen, of _Cut_ om het in Omacut bij te snijden.

### Zichtbare sneltoetsen

Maak je een screencast? Zet _Trigger > Toggle > Visible Hotkeys On_ aan (of voer `omarchy toggle visible-hotkeys` uit), en elke sneltoets die je indrukt verschijnt op het scherm als een rij toetsen. Alleen combinaties met `Super`, `Ctrl` of `Alt` worden getoond, nooit wat je typt, dus een wachtwoord belandt niet in de opname. _Visible Hotkeys Off_ op dezelfde plek zet het weer uit.

### De webcam-overlay

Wanneer je opneemt met een webcam, verschijnt de camera als een vastgezet, bijgesneden portretvenster in de rechteronderhoek van wat je ook opneemt. Als hij bovenop iets staat dat je nodig hebt, pas je onderweg de grootte aan:

| Sneltoets | Functie |
| ------ | -------- |
| `Super + Alt + [` | De webcam-overlay kleiner maken |
| `Super + Alt + ]` | De webcam-overlay groter maken |

Er zijn drie formaten (klein, medium en groot) en de sneltoetsen stappen ertussen. Medium is de standaard. Ze zijn proportioneel ten opzichte van de opname, dus de camera neemt hetzelfde deel van het beeld in, of je nu een 1080p-monitor of een 6K-monitor opneemt. En als je een gebied hebt opgenomen in plaats van een volledig scherm, verankert de overlay aan de hoek van dat gebied in plaats van aan die van de monitor, zodat hij binnen de opname blijft.

Je kunt het ook rechtstreeks aanroepen met `omarchy capture webcam resize small`, of met `reset` om terug te gaan naar medium.

## Je scherm delen in een gesprek

Wanneer je op de deelknop in een videogesprek drukt, of dat nu in Google Meet, Zoom, Teams of Slack in de browser of als webapp is, opent Omarchy zijn eigen kiezer en vraagt het wat de andere kant moet zien. De kiezer volgt je thema en toont een voorbeeld van elke keuze.

1. Begin met delen vanuit het gesprek, op dezelfde manier als op elk ander systeem.
2. Kies wat je wilt delen: een van je schermen (dat is het tabblad waarop de kiezer opent), één venster, of een gebied dat je met slepen markeert.
3. Klik op het voorbeeld. Eén klik is genoeg.

Stop met delen vanuit het gesprek zelf.

Dezelfde kiezer verschijnt voor elke andere app die je scherm wil vastleggen.

## Tekst, QR-codes en kleuren

`Super + Ctrl + Print Screen` selecteert een gebied en zet de tekst erin op het klembord. Dat wordt behandeld in [teksextractie](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ doet dezelfde truc voor QR-codes. Selecteer het gebied met de code erin, en de gedecodeerde waarde gaat naar het klembord. Het zoekt alleen naar QR-codes, niet naar andere streepjescodes.

De gedecodeerde waarde gaat naar het klembord en nergens anders heen. Hij wordt niet afgedrukt, hij staat niet in de melding, en hij blijft niet hangen in de [klembordgeschiedenis](11-unified-clipboard-history.md#clipboard-history). QR-codes dragen routinematig geheimen met zich mee, zoals de installatiecode voor tweefactorauthenticatie, en die wil je niet in een log. Plakken werkt nog steeds prima.

`Super + Print Screen` (of _Trigger > Capture > Color_) verandert de cursor in een pipet. Klik ergens op het scherm en de kleur belandt op het klembord. Druk opnieuw op de sneltoets om terug te gaan zonder iets te kiezen.

## Transcoderen voordat je deelt

Een schermopname in 4K of een rauwe HEIC van je telefoon is vaak te groot om zomaar te versturen. `Super + Ctrl + .` (of _Trigger > Transcode_) lost dat op. Het biedt je een fuzzy bestandskiezer over `~/Pictures` en `~/Videos`, en vraagt daarna om een formaat en een grootte.

Afbeeldingen gaan naar jpg of png op hoog, medium of laag, wat de breedte begrenst op 3160, 2160 en 1080 pixels. Video's gaan naar mp4 of een geanimeerde gif op 4k, 1080p of 720p. Het geconverteerde bestand wordt naast het origineel geschreven met de resolutie in de naam (`demo-1080p.mp4`), en het pad wordt als bestands-URI naar het klembord gekopieerd, zodat je het rechtstreeks kunt plakken in een app die bestanden accepteert via slepen en neerzetten.

Het werkt ook vanuit de terminal, als je al weet wat je wilt: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Er is ook `omarchy transcode ascii`, dat een afbeelding omzet in ASCII-kunst. Die is vooral voor [branding](42-branding.md).

## Ergens naartoe versturen

Zodra je het bestand hebt, opent `Super + Ctrl + S` het Share-menu en stuurt het via LocalSend naar een ander apparaat op je netwerk. Zie daarvoor [LocalSend](20-guis.md#localsend).
