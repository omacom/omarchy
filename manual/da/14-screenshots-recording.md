# Skærmbilleder & optagelse

Alt, du kan hente fra skærmen, hænger på `Print Screen`-tasten. Én tast alene tager et billede, og modifikatortasterne tager en optagelse, en farve eller teksten i et område. Hvis dit tastatur slet ikke har en `Print Screen`-tast, tager `Super + Ctrl + Alt + C` det samme skærmbillede, og `Super + Ctrl + C` åbner hele sættet som en menu.

| Genvejstast | Funktion |
| ------ | -------- |
| `Print Screen` | Skærmbillede |
| `Super + Ctrl + Alt + C` | Skærmbillede |
| `Alt + Print Screen` | Skærmoptagelse (eller stop den, der kører) |
| `Super + Shift + Ctrl + Alt + C` | Skærmoptagelse uden lyd, uden om menuen (tryk igen for at stoppe) |
| `Super + Print Screen` | Farvevælger |
| `Super + Ctrl + Print Screen` | Udtræk tekst fra et område |
| `Super + Ctrl + C` | Optagemenu |
| `Super + Ctrl + .` | Transkod et billede eller en video |

## Skærmbilleder

Tryk på `Print Screen` (eller `Super + Ctrl + Alt + C`), så optager Omasnap, Omarchys værktøj til skærmbilleder, den fokuserede skærm, før dens overlay vises, så intet flytter sig under dig, mens du sigter. Træk et område i fri form, klik på et vindue for at optage det, eller klik på et åbent område for at optage hele skærmen. Tryk på `S`, før du tegner, for at optage et rullende område. Har du ombestemt dig? Tryk på den samme tast igen for at lukke Omasnap.

Efter du har valgt et område, gemmer Omasnap optagelsen, kopierer den til udklipsholderen og viser en notifikation med dens miniature, ligesom en gemt skærmoptagelse gør. Vælg Åbn for at se det gemte billede i din billedfremviser, eller Rediger for at annotere det.

Annoteringseditoren kan tegne pile, linjer, former, fremhævninger, nummererede markører, tekst og sikre sløringer. Den kan også beskære eller skære en del af billedet ud, udtrække dets tekst og tilføje en baggrund. I editoren skal du trykke på `Return` for at kopiere og gemme den færdige PNG, `Ctrl + C` for at kopiere den uden at gemme eller `Ctrl + S` for at gemme den uden at kopiere.

Gemte skærmbilleder havner som standard i `~/Pictures/Screenshots`, med et navn som f.eks. `screenshot-2026-08-13_14-22-05-firefox.png`. Angiv miljøvariablen `OMASNAP_SCREENSHOT_DIR` for at bruge en anden mappe. Se [FAQ'en](51-faq.md) for, hvor du skal placere miljøvariabler. Omasnap opretter mappen, når den gemmer det første billede. Angiv `[output] autosave = false` i `~/.config/omasnap/omasnap.conf` for at deaktivere automatisk lagring; optagelser kopieres derefter kun og vises i en forhåndsvisning i 7 sekunder, som du kan holde på skærmen med dens fastgør-knap eller `Ctrl + P`.

Fra terminalen åbner `omarchy screenshot` det samme overlay, og du kan vælge dens starttilstand: `omarchy capture screenshot region`, `windows`, `fullscreen` eller `scroll`. Et andet argument med `copy` eller `save` sender billedet direkte til den destination. Hvis du vil redigere før output, skal du bruge `omarchy screenshot --editor=overlay` for en editor i fuld skærm eller `omarchy screenshot --editor=window` for et separat vindue.

### Styring af vælgeren fra tastaturet

Mens markeringen er fremme, behøver du slet ikke bruge musen:

| Tast | Funktion |
| --- | -------- |
| `S` | Slå tilstanden for rullende område til/fra |
| `Super + Arrow keys` | Flyt mellem vinduer i vinduestilstand |
| `Return` | Optag det fremhævede vindue |
| `Ctrl + A` | Optag hele den fokuserede skærm |
| `R` | Gendan det sidste område, der blev tegnet i denne session |
| `Esc` | Luk Omasnap |

Disse bindinger findes kun, mens Omasnap er åben, så de kan ikke kollidere med noget i din egen konfiguration.

## Skærmoptagelse

`Alt + Print Screen` åbner _Trigger > Optag > Skærmoptagelse_, som spørger, hvad du vil have på lydsporet: ingen lyd, skrivebordslyd, skrivebord plus mikrofon eller skrivebord plus mikrofon plus webcam. Den sidste mulighed vises kun, hvis du rent faktisk har et kamera tilsluttet. Vælg en, og Omarchys optagelsesvælger lader dig trække et område eller klikke på et vindue eller en skærm. Hvis du vil springe menuen over og optage uden lyd med det samme, skal du trykke på `Super + Shift + Ctrl + Alt + C`.

Resultatet er en MP4 i `~/Videos` med navnet `screenrecording-2026-08-13_14-22-05.mp4`. Angiv `OMARCHY_SCREENRECORD_DIR` for at ændre det, men bemærk, at i modsætning til mappen til skærmbilleder skal denne allerede findes, ellers nægter optagelsen at starte.

Optagelse kører på gpu-screen-recorder, som encoder på GPU'en ved 60fps og falder tilbage til CPU'en, hvis den er nødt til det. Alt, der er større end 4K, optages i 4K, så filen kan afspilles overalt. På GPU'er, den ikke understøtter, som f.eks. Apple Silicons, optager Omarchy i stedet med wf-recorder.

Mens du optager, vises en lille indikator i den øverste bjælke. Klik på den for at stoppe. Du kan også stoppe med `Alt + Print Screen` igen eller med punktet _Stop skærmoptagelse_ under _Trigger > Optag > Skærmoptagelse_, som kun vises, mens der rent faktisk optages noget.

Når du stopper, ryddes der lidt op, før du får filen: Den første frame trimmes væk, og hvis der er lyd, udjævnes dens lydstyrke (til -14 LUFS), og poppet helt i starten dæmpes væk. Derefter vises en notifikation med en miniature fra optagelsen. Vælg _Åbn_ for at afspille filen i Omaview, eller _Klip_ for at trimme den i Omacut.

### Webcam-overlayet

Når du optager med et webcam, vises kameraet som et fastgjort, beskåret portrætvindue i nederste højre hjørne af det, du optager. Hvis det sidder oven på noget, du har brug for, kan du ændre dets størrelse med det samme:

| Genvejstast | Funktion |
| ------ | -------- |
| `Super + Alt + [` | Gør webcam-overlayet mindre |
| `Super + Alt + ]` | Gør webcam-overlayet større |

Der findes tre størrelser (lille, medium og stor), og genvejstasterne går trinvist mellem dem. Medium er standarden. De er proportionale med optagelsen, så kameraet fylder den samme andel af billedet, uanset om du optager en 1080p-skærm eller en 6K-skærm. Og hvis du optog et område i stedet for en hel skærm, forankres overlayet til det områdes hjørne i stedet for skærmens, så det bliver inde i billedet.

Du kan også kalde det direkte med `omarchy capture webcam resize small` eller `reset` for at gå tilbage til medium.

## Deling af din skærm i et opkald

Når du trykker på delingsknappen i et videoopkald, uanset om det er i Google Meet, Zoom, Teams eller Slack i browseren eller som webapp, åbner Omarchy sin egen vælger og spørger, hvad den anden side skal se. Den følger dit tema og viser en forhåndsvisning af hvert valg.

1. Start deling fra opkaldet på samme måde, som du ville gøre på ethvert andet system.
2. Vælg, hvad du vil dele: en af dine skærme (det er den fane, vælgeren åbner på), et enkelt vindue eller et område, du trækker ud.
3. Klik på forhåndsvisningen. Ét klik er nok.

Stop delingen fra selve opkaldet.

Den samme vælger vises for enhver anden app, der beder om at optage din skærm.

## Tekst, QR-koder og farver

`Super + Ctrl + Print Screen` vælger et område og lægger teksten i det på udklipsholderen. Det er dækket i [tekstudtræk](15-text-extraction-dictation.md#text-extraction).

_Trigger > Optag > QR Code_ gør det samme trick for QR-koder. Vælg området med koden i, og den afkodede værdi ryger på udklipsholderen. Den leder kun efter QR-koder, ikke andre stregkoder.

Den afkodede værdi ryger på udklipsholderen og ingen andre steder. Den udskrives ikke, den er ikke i notifikationen, og den bliver ikke hængende i [udklipsholderhistorikken](11-unified-clipboard-history.md#clipboard-history). QR-koder bærer rutinemæssigt hemmeligheder, som f.eks. opsætningskoden til to-faktor-godkendelse, og det vil du ikke have i en log. Indsættelse virker stadig fint.

`Super + Print Screen` (eller _Trigger > Optag > Farve_) forvandler markøren til en pipette. Klik på hvad som helst på skærmen, og farven havner på udklipsholderen. Tryk på genvejstasten igen for at bakke ud uden at vælge.

## Transkodning, før du deler

En 4K-skærmoptagelse eller en rå HEIC fra din telefon er ofte for stor til bare at sende. `Super + Ctrl + .` (eller _Trigger > Transkod_) løser det. Den tilbyder dig en fuzzy filvælger over `~/Pictures` og `~/Videos` og spørger derefter om et format og en størrelse.

Billeder går til jpg eller png i høj, medium eller lav, som begrænser bredden til 3160, 2160 og 1080 pixels. Videoer går til mp4 eller en animeret gif i 4k, 1080p eller 720p. Den konverterede fil skrives ved siden af originalen med opløsningen i navnet (`demo-1080p.mp4`), og stien kopieres til udklipsholderen som en fil-URI, så du kan indsætte den direkte i en app, der tager imod fildrop.

Det virker også fra terminalen, hvis du allerede ved, hvad du vil have: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Der findes også `omarchy transcode ascii`, som forvandler et billede til ASCII-kunst. Den er mest til [branding](42-branding.md).

## Send det et sted hen

Når du har filen, åbner `Super + Ctrl + S` Del-menuen og sender den til en anden enhed på dit netværk via LocalSend. Se [LocalSend](20-guis.md#localsend) for det.
