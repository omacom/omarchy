# Skärmbilder & inspelning

Allt du kan plocka från skärmen hänger på `Print Screen`-tangenten. Tangenten ensam tar en bild, och med modifierare tar du en inspelning, en färg eller texten inuti ett område. Om ditt tangentbord inte har någon `Print Screen`-tangent alls tar `Super + Ctrl + Alt + C` samma skärmbild, och `Super + Ctrl + C` öppnar hela uppsättningen som en meny.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Skärmbild |
| `Super + Ctrl + Alt + C` | Skärmbild |
| `Alt + Print Screen` | Skärminspelning (eller stoppa den som körs) |
| `Super + Shift + Ctrl + Alt + C` | Skärminspelning utan ljud, hoppar över menyn (tryck igen för att stoppa) |
| `Super + Print Screen` | Färgväljare |
| `Super + Ctrl + Print Screen` | Extrahera text från ett område |
| `Super + Ctrl + C` | Fångstmeny |
| `Super + Ctrl + .` | Omkoda en bild eller video |

## Skärmbilder

Tryck på `Print Screen` (eller `Super + Ctrl + Alt + C`) så fångar Omasnap, Omarchys verktyg för skärmbilder, den fokuserade skärmen innan dess överlägg visas, så att ingenting flyttar sig under dig medan du siktar. Dra ett område i fri form, klicka på ett fönster för att fånga det eller klicka på öppen yta för att fånga hela skärmen. Tryck på `S` innan du ritar för att fånga ett rullande område. Ångrat dig? Tryck på samma tangent igen för att stänga Omasnap.

När du har valt ett område sparar Omasnap fångsten, kopierar den till urklippet och visar en avisering med dess miniatyrbild, precis som en sparad skärminspelning gör. Välj Open för att visa den sparade bilden i din bildvisare eller Edit för att annotera den.

Redigeraren för annoteringar kan rita pilar, linjer, former, markeringar, numrerade markörer, text och säkra maskeringar. Den kan också beskära eller klippa ut en del av bilden, extrahera dess text och lägga till en bakgrund. I redigeraren trycker du på `Return` för att kopiera och spara den färdiga PNG:n, `Ctrl + C` för att kopiera den utan att spara eller `Ctrl + S` för att spara den utan att kopiera.

Sparade skärmbilder hamnar som standard i `~/Pictures/Screenshots`, med ett namn som `screenshot-2026-08-13_14-22-05-firefox.png`. Ställ in miljövariabeln `OMASNAP_SCREENSHOT_DIR` för att använda en annan katalog. Se [FAQ:n](51-faq.md) för var du ska placera miljövariabler. Omasnap skapar katalogen när det sparar den första bilden. Ställ in `[output] autosave = false` i `~/.config/omasnap/omasnap.conf` för att inaktivera automatisk sparning; fångsterna kopieras då bara och visas i en förhandsvisning i 7 sekunder som du kan behålla på skärmen med dess nålknapp eller `Ctrl + P`.

Från terminalen öppnar `omarchy screenshot` samma överlägg, och du kan välja dess startläge: `omarchy capture screenshot region`, `windows`, `fullscreen` eller `scroll`. Ett andra argument med `copy` eller `save` skickar bilden direkt till den destinationen. För att redigera före utmatning använder du `omarchy screenshot --editor=overlay` för en redigerare i helskärm eller `omarchy screenshot --editor=window` för ett separat fönster.

### Styra väljaren från tangentbordet

Medan markeringen är uppe behöver du inte använda musen alls:

| Key | Function |
| --- | -------- |
| `S` | Växla läget för rullande område |
| `Super + Arrow keys` | Flytta mellan fönster i fönsterläge |
| `Return` | Fånga det markerade fönstret |
| `Ctrl + A` | Fånga hela den fokuserade skärmen |
| `R` | Återställ det senaste området som ritades i den här sessionen |
| `Esc` | Stäng Omasnap |

De här bindningarna finns bara medan Omasnap är öppet, så de kan inte krocka med någonting i din egen konfiguration.

## Skärminspelning

`Alt + Print Screen` öppnar _Trigger > Fånga > Skärminspelning_, som frågar vad du vill ha på ljudspåret: inget ljud, skrivbordsljud, skrivbord plus mikrofon eller skrivbord plus mikrofon plus webbkamera. Det sista alternativet visas bara om du faktiskt har en kamera inkopplad. Välj ett så låter Omarchys inspelningsväljare dig dra ett område eller klicka på ett fönster eller en skärm. Tryck på `Super + Shift + Ctrl + Alt + C` för att hoppa över menyn och spela in utan ljud direkt.

Resultatet är en MP4 i `~/Videos`, med namnet `screenrecording-2026-08-13_14-22-05.mp4`. Ställ in `OMARCHY_SCREENRECORD_DIR` för att ändra det, men observera att den här katalogen, till skillnad från katalogen för skärmbilder, måste finnas redan, annars vägrar inspelningen att starta.

Inspelningen körs på gpu-screen-recorder, som kodar på GPU:n i 60fps och faller tillbaka på CPU:n om den måste. Allt större än 4K spelas in i 4K, så att filen går att spela upp överallt. På GPU:er som den inte stöder, som Apple Silicons, spelar Omarchy in med wf-recorder i stället.

Medan du spelar in visas en liten indikator i den övre listen. Klicka på den för att stoppa. Du kan också stoppa med `Alt + Print Screen` igen eller med posten _Stoppa skärminspelning_ under _Trigger > Fånga > Skärminspelning_, som bara visas medan någonting faktiskt spelas in.

När du stoppar görs lite städning innan du får filen: den första bildrutan trimmas bort, och om det finns ljud jämnas dess ljudstyrka ut (till -14 LUFS) och poppet allra i början tystas bort. Sedan visas en avisering med en miniatyrbild från inspelningen. Välj _Öppna_ för att spela upp filen i Omaview eller _Klipp_ för att trimma den i Omacut.

### Synliga snabbtangenter

Gör du en skärminspelning för att visa någonting? Slå på _Trigger > Växla > Synliga snabbtangenter på_ (eller kör `omarchy toggle visible-hotkeys`), så visas varje snabbtangent du trycker på på skärmen som en rad tangenter. Bara kombinationer med `Super`, `Ctrl` eller `Alt` visas, aldrig det du skriver, så ett lösenord hamnar inte i inspelningen. _Synliga snabbtangenter av_ på samma ställe stänger av det igen.

### Webbkameraöverlägget

När du spelar in med en webbkamera visas kameran som ett fastnålat, beskuret porträttfönster i det nedre högra hörnet av det du spelar in. Om den ligger ovanpå någonting du behöver kan du ändra storlek på den i farten:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Gör webbkameraöverlägget mindre |
| `Super + Alt + ]` | Gör webbkameraöverlägget större |

Det finns tre storlekar (liten, medel och stor) och snabbtangenterna stegar mellan dem. Medel är standard. De är proportionella mot inspelningen, så kameran tar upp samma andel av bildrutan oavsett om du spelar in en 1080p-skärm eller en 6K-skärm. Och om du spelade in ett område i stället för en hel skärm förankras överlägget i det områdets hörn i stället för skärmens, så det stannar innanför bilden.

Du kan också anropa det direkt med `omarchy capture webcam resize small`, eller `reset` för att gå tillbaka till medel.

## Dela din skärm i ett samtal

När du trycker på dela-knappen i ett videosamtal, oavsett om det är i Google Meet, Zoom, Teams eller Slack i webbläsaren eller som webbapp, öppnar Omarchy sin egen väljare och frågar vad den andra sidan ska se. Den följer ditt tema och visar en förhandsvisning av varje val.

1. Börja dela från samtalet, på samma sätt som du skulle göra på något annat system.
2. Välj vad du ska dela: en av dina skärmar (det är fliken som väljaren öppnas på), ett enskilt fönster eller ett område som du drar fram.
3. Klicka på förhandsvisningen. Ett klick räcker.

Sluta dela från själva samtalet.

Samma väljare dyker upp för alla andra appar som ber om att få fånga din skärm.

## Text, QR-koder och färger

`Super + Ctrl + Print Screen` markerar ett område och lägger texten i det i urklippet. Det tas upp i [textextrahering](15-text-extraction-dictation.md#text-extraction).

_Trigger > Fånga > QR-kod_ gör samma trick för QR-koder. Markera området med koden i det, så går det avkodade värdet till urklippet. Den letar bara efter QR-koder, inte andra streckkoder.

Det avkodade värdet går till urklippet och ingen annanstans. Det skrivs inte ut, det finns inte i aviseringen och det stannar inte kvar i [urklippshistoriken](11-unified-clipboard-history.md#clipboard-history). QR-koder bär rutinmässigt på hemligheter, som installationskoden för tvåfaktorsautentisering, och du vill inte ha det i en logg. Att klistra in fungerar fortfarande fint.

`Super + Print Screen` (eller _Trigger > Fånga > Färg_) förvandlar markören till en pipett. Klicka på någonting på skärmen så hamnar färgen i urklippet. Tryck på snabbtangenten igen för att backa ut utan att välja.

## Omkodning innan du delar

En 4K-skärminspelning eller en rå HEIC från din telefon är ofta för stor för att bara skicka. `Super + Ctrl + .` (eller _Trigger > Omkoda_) fixar det. Den erbjuder dig en filväljare med suddig sökning över `~/Pictures` och `~/Videos` och frågar sedan efter ett format och en storlek.

Bilder går till jpg eller png i hög, medel eller låg, som begränsar bredden till 3160, 2160 och 1080 pixlar. Videor går till mp4 eller en animerad gif i 4k, 1080p eller 720p. Den konverterade filen skrivs bredvid originalet med upplösningen i namnet (`demo-1080p.mp4`), och sökvägen kopieras till urklippet som en fil-URI, så du kan klistra in den direkt i en app som tar emot filsläpp.

Det fungerar från terminalen också, om du redan vet vad du vill ha: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Det finns också `omarchy transcode ascii`, som förvandlar en bild till ASCII-konst. Den är mest till för [varumärkesprofilering](42-branding.md).

### Uppskalning och transkribering

Två kommandon till använder [lokala modeller](32-ai.md#local-models), så ingenting lämnar din maskin:

- `omarchy media upscale photo.png --5k` gör en bild större och sparar den bredvid originalet. Ställ in modellen först med `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` skriver ut det som sägs i en inspelning eller video, och `omarchy media transcribe talk.mp4 -o talk.srt` gör undertexter. Ställ in modellen först med `omarchy models use best voice`.

## Skicka den någonstans

När du har filen öppnar `Super + Ctrl + S` Dela-menyn och skickar den till en annan enhet på ditt nätverk via LocalSend. Se [LocalSend](20-guis.md#localsend) för det.
