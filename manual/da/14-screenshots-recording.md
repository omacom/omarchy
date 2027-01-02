# Skærmbilleder og optagelse

Alt, hvad du kan tage fra skærmen, hænger på `Print Screen`-tasten. En tast alene tager et billede, og modifikatortasterne tager en optagelse, en farve eller teksten i en region. Hvis dit tastatur slet ikke har en `Print Screen`-tast, tager `Super + Ctrl + Alt + C` det samme skærmbillede, og `Super + Ctrl + C` åbner hele sættet som en menu.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Skærmbillede |
| `Super + Ctrl + Alt + C` | Skærmbillede |
| `Alt + Print Screen` | Skærmoptagelse (eller stop den, der kører) |
| `Super + Shift + Ctrl + Alt + C` | Skærmoptagelse uden lyd, uden om menuen (tryk igen for at stoppe) |
| `Super + Print Screen` | Farvevælger |
| `Super + Ctrl + Print Screen` | Udtræk tekst fra en region |
| `Super + Ctrl + C` | Menuen Capture |
| `Super + Ctrl + .` | Transkod et billede eller en video |

## Skærmbilleder

Tryk på `Print Screen` (eller `Super + Ctrl + Alt + C`), og Omasnap, Omarchys værktøj til skærmbilleder, optager den fokuserede skærm, før dens overlay vises, så ingenting flytter sig under dig, mens du sigter. Træk en region i fri form, klik på et vindue for at optage det, eller klik på et tomt område for at optage hele skærmen. Tryk på `S`, før du tegner, for at optage en rullende region. Har du ombestemt dig? Tryk på den samme tast igen for at lukke Omasnap.

Når du har valgt et område, gemmer Omasnap optagelsen, kopierer den til udklipsholderen og viser en notifikation med dens miniaturebillede, ligesom en gemt skærmoptagelse gør. Vælg Open for at se det gemte billede i din billedfremviser, eller Edit for at annotere det.

Annotationseditoren kan tegne pile, linjer, figurer, fremhævninger, nummererede markører, tekst og sikre sløringer. Den kan også beskære eller klippe en del af billedet ud, udtrække dets tekst og tilføje en baggrund. I editoren skal du trykke på `Return` for at kopiere og gemme den færdige PNG, `Ctrl + C` for at kopiere den uden at gemme eller `Ctrl + S` for at gemme den uden at kopiere.

Gemte skærmbilleder lander som standard i `~/Pictures/Screenshots` med et navn som `screenshot-2026-08-13_14-22-05-firefox.png`. Indstil miljøvariablen `OMASNAP_SCREENSHOT_DIR` for at bruge en anden mappe. Se [FAQ'en](51-faq.md) for, hvor miljøvariable skal placeres. Omasnap opretter mappen, når den gemmer det første billede. Indstil `[output] autosave = false` i `~/.config/omasnap/omasnap.conf` for at deaktivere automatisk lagring; optagelser kopieres derefter kun og vises i en forhåndsvisning i 7 sekunder, som du kan holde på skærmen med dens fastgørelsesknap eller `Ctrl + P`.

Fra terminalen åbner `omarchy screenshot` det samme overlay, og du kan vælge dens starttilstand: `omarchy capture screenshot region`, `windows`, `fullscreen` eller `scroll`. Et andet argument med `copy` eller `save` sender billedet direkte til den destination. Hvis du vil redigere før output, skal du bruge `omarchy screenshot --editor=overlay` til en editor i fuld skærm eller `omarchy screenshot --editor=window` til et separat vindue.

### Styring af vælgeren fra tastaturet

Mens markeringen er oppe, behøver du slet ikke bruge musen:

| Key | Function |
| --- | -------- |
| `S` | Slå tilstand for rullende region til/fra |
| `Super + Arrow keys` | Flyt mellem vinduer i vinduestilstand |
| `Return` | Optag det fremhævede vindue |
| `Ctrl + A` | Optag hele den fokuserede skærm |
| `R` | Gendan den sidste region, der blev tegnet i denne session |
| `Esc` | Luk Omasnap |

Disse bindinger findes kun, mens Omasnap er åben, så de kan ikke kollidere med noget i din egen konfiguration.

## Skærmoptagelse

`Alt + Print Screen` åbner _Trigger > Capture > Screenrecord_, som spørger, hvad du vil have på lydsporet: ingen lyd, skrivebordslyd, skrivebord plus mikrofon eller skrivebord plus mikrofon plus webcam. Den sidste vises kun, hvis du rent faktisk har et kamera tilsluttet. Vælg en, og Omarchys optagelsesvælger lader dig trække en region eller klikke på et vindue eller en skærm. Hvis du vil springe menuen over og optage uden lyd med det samme, skal du trykke på `Super + Shift + Ctrl + Alt + C`.

Resultatet er en MP4 i `~/Videos` med navnet `screenrecording-2026-08-13_14-22-05.mp4`. Indstil `OMARCHY_SCREENRECORD_DIR` for at ændre det, men bemærk, at i modsætning til mappen til skærmbilleder skal denne allerede findes, ellers nægter optagelsen at starte.

Optagelse kører på gpu-screen-recorder, som koder på GPU'en ved 60fps og falder tilbage på CPU'en, hvis den er nødt til det. Alt større end 4K optages i 4K, så filen kan afspilles overalt. På GPU'er, den ikke understøtter, f.eks. Apple Silicons, optager Omarchy i stedet med wf-recorder.

Mens du optager, vises en lille indikator i den øverste bjælke. Klik på den for at stoppe. Du kan også stoppe med `Alt + Print Screen` igen eller med punktet _Stop Screenrecording_ under _Trigger > Capture > Screenrecord_, som kun vises, mens noget rent faktisk optager.

Når du stopper, rydder den lidt op, før den giver dig filen: Den første frame trimmes væk, og hvis der er lyd, udjævnes dens lydstyrke (til -14 LUFS), og poppet helt i starten dæmpes væk. Derefter vises en notifikation med et miniaturebillede fra optagelsen. Vælg _Open_ for at afspille filen i Omaview eller _Cut_ for at trimme den i Omacut.

### Synlige genvejstaster

Laver du en screencast? Slå _Trigger > Toggle > Visible Hotkeys On_ til (eller kør `omarchy toggle visible-hotkeys`), og hver genvejstast, du trykker på, vises på skærmen som en række taster. Kun kombinationer med `Super`, `Ctrl` eller `Alt` vises, aldrig det, du skriver, så en adgangskode ikke ender i optagelsen. _Visible Hotkeys Off_ samme sted slår det fra igen.

### Webcam-overlayet

Når du optager med et webcam, vises kameraet som et fastgjort, beskåret portrætvindue i nederste højre hjørne af det, du optager. Hvis det ligger oven på noget, du har brug for, kan du ændre dets størrelse med det samme:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Gør webcam-overlayet mindre |
| `Super + Alt + ]` | Gør webcam-overlayet større |

Der er tre størrelser (lille, mellem og stor), og genvejstasterne går mellem dem. Mellem er standarden. De er proportionale med optagelsen, så kameraet fylder den samme andel af framen, uanset om du optager en 1080p-skærm eller en 6K-skærm. Og hvis du optog en region i stedet for en hel skærm, forankres overlayet til den regions hjørne i stedet for skærmens, så det bliver inde i billedet.

Du kan også kalde det direkte med `omarchy capture webcam resize small` eller `reset` for at gå tilbage til mellem.

## Deling af din skærm i et opkald

Når du trykker på delingsknappen i et videoopkald, uanset om det er i Google Meet, Zoom, Teams eller Slack i browseren eller som webapp, åbner Omarchy sin egen vælger og spørger, hvad den anden side skal se. Den følger dit tema og viser en forhåndsvisning af hvert valg.

1. Start deling fra opkaldet, på samme måde som du ville gøre det på ethvert andet system.
2. Vælg, hvad du vil dele: en af dine skærme (det er den fane, vælgeren åbner på), et enkelt vindue eller en region, du trækker ud.
3. Klik på forhåndsvisningen. Ét klik er nok.

Stop deling fra selve opkaldet.

Den samme vælger vises for enhver anden app, der beder om at optage din skærm.

## Tekst, QR-koder og farver

`Super + Ctrl + Print Screen` vælger en region og lægger teksten i den på udklipsholderen. Det er dækket i [tekstudtrækning](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ gør det samme trick for QR-koder. Vælg regionen med koden i, og den afkodede værdi går til udklipsholderen. Den leder kun efter QR-koder, ikke andre stregkoder.

Den afkodede værdi går til udklipsholderen og ingen andre steder. Den udskrives ikke, den er ikke i notifikationen, og den bliver ikke hængende i [udklipsholderhistorikken](11-unified-clipboard-history.md#clipboard-history). QR-koder bærer rutinemæssigt hemmeligheder, som opsætningskoden til tofaktorgodkendelse, og den vil du ikke have i en log. Indsættelse virker stadig fint.

`Super + Print Screen` (eller _Trigger > Capture > Color_) forvandler markøren til en pipette. Klik på hvad som helst på skærmen, og farven lander på udklipsholderen. Tryk på genvejstasten igen for at bakke ud uden at vælge.

## Transkodning, før du deler

En 4K-skærmoptagelse eller en rå HEIC fra din telefon er ofte for stor til bare at sende. `Super + Ctrl + .` (eller _Trigger > Transcode_) fikser det. Den giver dig en fuzzy-fil­vælger over `~/Pictures` og `~/Videos` og spørger derefter om et format og en størrelse.

Billeder går til jpg eller png i høj, mellem eller lav, som begrænser bredden til 3160, 2160 og 1080 pixels. Videoer går til mp4 eller en animeret gif i 4k, 1080p eller 720p. Den konverterede fil skrives ved siden af originalen med opløsningen i navnet (`demo-1080p.mp4`), og stien kopieres til udklipsholderen som en fil-URI, så du kan indsætte den direkte i en app, der tager imod fildrop.

Det virker også fra terminalen, hvis du allerede ved, hvad du vil have: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Der er også `omarchy transcode ascii`, som forvandler et billede til ASCII-kunst. Den er mest til [branding](42-branding.md).

### Opskalering og transskribering

To kommandoer mere bruger [lokale modeller](32-ai.md#local-models), så ingenting forlader din maskine:

- `omarchy media upscale photo.png --5k` gør et billede større og gemmer det ved siden af originalen. Opsæt modellen først med `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` udskriver det, der bliver sagt i en optagelse eller video, og `omarchy media transcribe talk.mp4 -o talk.srt` laver undertekster. Opsæt modellen først med `omarchy models use best voice`.

## Send det et sted hen

Når du har filen, åbner `Super + Ctrl + S` menuen Share og sender den til en anden enhed på dit netværk via LocalSend. Se [LocalSend](20-guis.md#localsend) for det.
