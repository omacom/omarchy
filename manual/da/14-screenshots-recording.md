# Skærmbilleder og optagelse

Alt, du kan hente fra skærmen, hænger på `Print Screen`-tasten. Én tast alene tager et billede, og modifikatortasterne tager en optagelse, en farve eller teksten i et område. Hvis dit tastatur slet ikke har en `Print Screen`-tast, tager `Super + Ctrl + Alt + C` det samme skærmbillede, og `Super + Ctrl + C` åbner hele sættet som en menu.

| Hotkey | Funktion |
| ------ | -------- |
| `Print Screen` | Skærmbillede |
| `Super + Ctrl + Alt + C` | Skærmbillede |
| `Alt + Print Screen` | Skærmoptagelse (eller stop den, der kører) |
| `Super + Shift + Ctrl + Alt + C` | Skærmoptagelse uden lyd, spring menuen over (tryk igen for at stoppe) |
| `Super + Print Screen` | Farvevælger |
| `Super + Ctrl + Print Screen` | Udtræk tekst fra et område |
| `Super + Ctrl + C` | Optagemenu |
| `Super + Ctrl + .` | Omkod et billede eller en video |

## Skærmbilleder

Tryk på `Print Screen` (eller `Super + Ctrl + Alt + C`), og Omasnap, Omarchys værktøj til skærmbilleder, optager den fokuserede skærm, før dens overlay vises, så ingenting flytter sig under dig, mens du sigter. Træk et område i fri form, klik på et vindue for at optage det, eller klik på et tomt område for at optage hele skærmen. Tryk på `S`, før du tegner, for at optage et rulleområde. Har du ombestemt dig? Tryk på den samme tast igen for at lukke Omasnap.

Når du har valgt et område, gemmer Omasnap optagelsen, kopierer den til udklipsholderen og viser en meddelelse med dens miniature, ligesom en gemt skærmoptagelse gør. Vælg Open for at se det gemte billede i din billedfremviser eller Edit for at kommentere det.

Kommentareditoren kan tegne pile, linjer, figurer, fremhævninger, nummererede markører og tekst samt sikre sløringer. Den kan også beskære eller skære en del af billedet ud, udtrække dets tekst og tilføje en baggrund. Tryk på `Return` i editoren for at kopiere og gemme den færdige PNG, `Ctrl + C` for at kopiere den uden at gemme eller `Ctrl + S` for at gemme den uden at kopiere.

Gemte skærmbilleder lander som standard i `~/Pictures/Screenshots` med et navn som `screenshot-2026-08-13_14-22-05-firefox.png`. Sæt miljøvariablen `OMASNAP_SCREENSHOT_DIR` for at bruge en anden mappe. Se [FAQ'en](51-faq.md) for, hvor du skal placere miljøvariabler. Omasnap opretter mappen, når den gemmer det første billede. Sæt `[output] autosave = false` i `~/.config/omasnap/omasnap.conf` for at deaktivere automatisk lagring; optagelser bliver derefter kun kopieret og vist i en forhåndsvisning i 7 sekunder, som du kan holde på skærmen med dens fastgørelsesknap eller `Ctrl + P`.

Fra terminalen åbner `omarchy screenshot` det samme overlay, og du kan vælge dens starttilstand: `omarchy capture screenshot region`, `windows`, `fullscreen` eller `scroll`. Et andet argument med `copy` eller `save` sender billedet direkte til den destination. For at redigere før output skal du bruge `omarchy screenshot --editor=overlay` til en editor i fuld skærm eller `omarchy screenshot --editor=window` til et separat vindue.

### Styr vælgeren fra tastaturet

Mens markeringen er oppe, behøver du slet ikke bruge musen:

| Key | Funktion |
| --- | -------- |
| `S` | Slå rulleområde-tilstand til/fra |
| `Super + Arrow keys` | Bevæg dig mellem vinduer i vinduestilstand |
| `Return` | Optag det fremhævede vindue |
| `Ctrl + A` | Optag hele den fokuserede skærm |
| `R` | Gendan det sidst tegnede område i denne session |
| `Esc` | Luk Omasnap |

Disse bindinger findes kun, mens Omasnap er åben, så de kan ikke kollidere med noget i din egen konfiguration.

## Skærmoptagelse

`Alt + Print Screen` åbner _Trigger > Capture > Screenrecord_, som spørger, hvad du vil have på lydsporet: ingen lyd, skrivebordslyd, skrivebord plus mikrofon eller skrivebord plus mikrofon plus webcam. Den sidste vises kun, hvis du rent faktisk har et kamera sat til. Vælg én, og Omarchys optagevælger lader dig trække et område eller klikke på et vindue eller en skærm. For at springe menuen over og optage uden lyd med det samme skal du trykke på `Super + Shift + Ctrl + Alt + C`.

Resultatet er en MP4 i `~/Videos` med navnet `screenrecording-2026-08-13_14-22-05.mp4`. Sæt `OMARCHY_SCREENRECORD_DIR` for at ændre det, men bemærk, at i modsætning til mappen til skærmbilleder skal denne allerede findes, ellers nægter optagelsen at starte.

Optagelsen kører på gpu-screen-recorder, som koder på GPU'en ved 60fps og falder tilbage på CPU'en, hvis den er nødt til det. Alt større end 4K optages ved 4K, så filen kan afspilles overalt. På GPU'er, som den ikke understøtter, f.eks. Apple Silicons, optager Omarchy i stedet med wf-recorder.

Mens du optager, vises en lille indikator i den øverste bjælke. Klik på den for at stoppe. Du kan også stoppe igen med `Alt + Print Screen` eller med punktet _Stop Screenrecording_ under _Trigger > Capture > Screenrecord_, som kun vises, mens noget rent faktisk optager.

Når du stopper, rydder den lidt op, før den giver dig filen: Det første billede trimmes væk, og hvis der er lyd, udjævnes dens lydstyrke (til -14 LUFS), og poppet helt i starten dæmpes væk. Derefter vises en meddelelse med en miniature fra optagelsen. Vælg _Open_ for at afspille filen i Omaview eller _Cut_ for at trimme den i Omacut.

### Synlige genvejstaster

Laver du en screencast? Slå _Trigger > Toggle > Visible Hotkeys On_ til (eller kør `omarchy toggle visible-hotkeys`), og hver genvejstast, du trykker på, vises på skærmen som en række taster. Kun kombinationer med `Super`, `Ctrl` eller `Alt` vises, aldrig det, du skriver, så en adgangskode ikke ender i optagelsen. _Visible Hotkeys Off_ samme sted slår det fra igen.

### Webcam-overlayet

Når du optager med et webcam, vises kameraet som et fastgjort, beskåret portrætvindue i nederste højre hjørne af det, du optager. Hvis det ligger oven på noget, du har brug for, kan du ændre størrelsen på det undervejs:

| Hotkey | Funktion |
| ------ | -------- |
| `Super + Alt + [` | Gør webcam-overlayet mindre |
| `Super + Alt + ]` | Gør webcam-overlayet større |

Der er tre størrelser (lille, mellem og stor), og genvejstasterne går trinvis mellem dem. Mellem er standarden. De er proportionale med optagelsen, så kameraet fylder den samme del af billedet, uanset om du optager en 1080p-skærm eller en 6K-skærm. Og hvis du optog et område i stedet for en hel skærm, forankres overlayet til det områdes hjørne i stedet for skærmens, så det bliver inde i billedet.

Du kan også kalde det direkte med `omarchy capture webcam resize small` eller `reset` for at gå tilbage til mellem.

## Deling af din skærm i et opkald

Når du trykker på delingsknappen i et videoopkald, uanset om det er i Google Meet, Zoom, Teams eller Slack i browseren eller som webapp, åbner Omarchy sin egen vælger og spørger, hvad den anden side skal se. Den følger dit tema og viser en forhåndsvisning af hvert valg.

1. Start deling fra opkaldet på samme måde, som du ville gøre på ethvert andet system.
2. Vælg, hvad du vil dele: en af dine skærme (det er den fane, vælgeren åbner på), et enkelt vindue eller et område, du trækker ud.
3. Klik på forhåndsvisningen. Ét klik er nok.

Stop delingen fra selve opkaldet.

Den samme vælger kommer frem for enhver anden app, der beder om at optage din skærm.

## Tekst, QR-koder og farver

`Super + Ctrl + Print Screen` vælger et område og lægger teksten i det på udklipsholderen. Det er dækket i [tekstudtræk](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ laver det samme trick for QR-koder. Vælg området med koden i, og den afkodede værdi ryger på udklipsholderen. Den leder kun efter QR-koder, ikke andre stregkoder.

Den afkodede værdi ryger på udklipsholderen og ingen andre steder. Den udskrives ikke, den står ikke i meddelelsen, og den bliver ikke hængende i [udklipsholderhistorikken](11-unified-clipboard-history.md#clipboard-history). QR-koder bærer rutinemæssigt på hemmeligheder, f.eks. opsætningskoden til tofaktorgodkendelse, og den vil du ikke have i en log. Indsættelse virker stadig fint.

`Super + Print Screen` (eller _Trigger > Capture > Color_) forvandler markøren til en pipette. Klik på hvad som helst på skærmen, og farven lander på udklipsholderen. Tryk på genvejstasten igen for at bakke ud uden at vælge.

## Omkodning, før du deler

En 4K-skærmoptagelse eller en rå HEIC fra din telefon er ofte for stor til bare at sende. `Super + Ctrl + .` (eller _Trigger > Transcode_) ordner det. Den tilbyder dig en fuzzy filvælger over `~/Pictures` og `~/Videos` og spørger derefter om format og størrelse.

Billeder går til jpg eller png ved høj, mellem eller lav, som begrænser bredden til 3160, 2160 og 1080 pixels. Videoer går til mp4 eller en animeret gif ved 4k, 1080p eller 720p. Den konverterede fil skrives ved siden af originalen med opløsningen i navnet (`demo-1080p.mp4`), og stien kopieres til udklipsholderen som en fil-URI, så du kan indsætte den direkte i en app, der tager imod fildrop.

Det virker også fra terminalen, hvis du allerede ved, hvad du vil have: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Der er også `omarchy transcode ascii`, som forvandler et billede til ASCII-kunst. Den er mest til [branding](42-branding.md).

## Send det et sted hen

Når du har filen, åbner `Super + Ctrl + S` menuen Share og sender den til en anden enhed på dit netværk via LocalSend. Se [LocalSend](20-guis.md#localsend) for det.
