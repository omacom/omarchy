# Skärmbilder & inspelning

Allt du kan fånga från skärmen hänger på `Print Screen`-tangenten. Tangenten ensam tar en bild, och med modifierare tar du en inspelning, en färg eller texten i en region. Om ditt tangentbord inte har någon `Print Screen`-tangent alls tar `Super + Ctrl + Alt + C` samma skärmbild, och `Super + Ctrl + C` öppnar hela uppsättningen som en meny.

| Kortkommando | Funktion |
| ------ | -------- |
| `Print Screen` | Skärmbild |
| `Super + Ctrl + Alt + C` | Skärmbild |
| `Alt + Print Screen` | Skärminspelning (eller stoppa den som körs) |
| `Super + Shift + Ctrl + Alt + C` | Skärminspelning utan ljud, hoppar över menyn (tryck igen för att stoppa) |
| `Super + Print Screen` | Färgväljare |
| `Super + Ctrl + Print Screen` | Extrahera text från en region |
| `Super + Ctrl + C` | Fångstmeny |
| `Super + Ctrl + .` | Transkodera en bild eller video |

## Skärmbilder

Tryck på `Print Screen` (eller `Super + Ctrl + Alt + C`) så fångar Omasnap, Omarchys verktyg för skärmbilder, den fokuserade skärmen innan dess överlägg visas, så ingenting flyttar sig under dig medan du siktar. Dra en region i fri form, klicka på ett fönster för att fånga det, eller klicka på öppen yta för att fånga hela skärmen. Tryck på `S` innan du ritar för att fånga en rullande region. Ångrat dig? Tryck på samma tangent igen för att stänga Omasnap.

Efter att du har valt ett område sparar Omasnap fångsten, kopierar den till urklipp och visar en avisering med dess miniatyrbild, precis som en sparad skärminspelning gör. Välj Open för att visa den sparade bilden i din bildvisare, eller Edit för att annotera den.

Annoteringsredigeraren kan rita pilar, linjer, former, markeringar, numrerade markörer, text och säkra maskeringar. Den kan också beskära eller klippa ut en del av bilden, extrahera dess text och lägga till en bakgrund. I redigeraren trycker du på `Return` för att kopiera och spara den färdiga PNG:n, `Ctrl + C` för att kopiera den utan att spara, eller `Ctrl + S` för att spara den utan att kopiera.

Sparade skärmbilder hamnar som standard i `~/Pictures/Screenshots`, med ett namn som `screenshot-2026-08-13_14-22-05-firefox.png`. Ställ in miljövariabeln `OMASNAP_SCREENSHOT_DIR` för att använda en annan katalog. Se [FAQ-sidan](51-faq.md) för var du ska placera miljövariabler. Omasnap skapar katalogen när det sparar den första bilden. Ställ in `[output] autosave = false` i `~/.config/omasnap/omasnap.conf` för att inaktivera automatisk sparning; fångster kopieras då bara, och visas i en förhandsgranskning i 7 sekunder som du kan hålla kvar på skärmen med dess fästknapp eller `Ctrl + P`.

Från terminalen öppnar `omarchy screenshot` samma överlägg, och du kan välja dess startläge: `omarchy capture screenshot region`, `windows`, `fullscreen` eller `scroll`. Ett andra argument med `copy` eller `save` skickar bilden direkt till den destinationen. För att redigera före utdata använder du `omarchy screenshot --editor=overlay` för en redigerare i fullskärm eller `omarchy screenshot --editor=window` för ett separat fönster.

### Styra väljaren från tangentbordet

Medan markeringen är uppe behöver du inte använda musen alls:

| Tangent | Funktion |
| --- | -------- |
| `S` | Växla läget för rullande region |
| `Super + Arrow keys` | Flytta mellan fönster i Window-läget |
| `Return` | Fånga det markerade fönstret |
| `Ctrl + A` | Fånga hela den fokuserade skärmen |
| `R` | Återställ den senaste regionen som ritades under denna session |
| `Esc` | Stäng Omasnap |

De här bindningarna finns bara medan Omasnap är öppet, så de kan inte krocka med något i din egen konfiguration.

## Skärminspelning

`Alt + Print Screen` öppnar _Trigger > Capture > Screenrecord_, som frågar vad du vill ha på ljudspåret: inget ljud, skrivbordsljud, skrivbord plus mikrofon, eller skrivbord plus mikrofon plus webbkamera. Det sista alternativet visas bara om du faktiskt har en kamera inkopplad. Välj ett, så låter Omarchys inspelningsväljare dig dra en region eller klicka på ett fönster eller en skärm. För att hoppa över menyn och spela in utan ljud direkt trycker du på `Super + Shift + Ctrl + Alt + C`.

Resultatet är en MP4 i `~/Videos`, med namnet `screenrecording-2026-08-13_14-22-05.mp4`. Ställ in `OMARCHY_SCREENRECORD_DIR` för att ändra det, men observera att den här katalogen, till skillnad från katalogen för skärmbilder, måste finnas redan, annars vägrar inspelningen att starta.

Inspelningen körs på gpu-screen-recorder, som kodar på GPU:n i 60fps och faller tillbaka på CPU:n om den måste. Allt som är större än 4K spelas in i 4K, så filen går att spela upp överallt. På GPU:er som den inte stöder, som Apple Silicons, spelar Omarchy in med wf-recorder i stället.

Medan du spelar in visas en liten indikator i den övre panelen. Klicka på den för att stoppa. Du kan också stoppa med `Alt + Print Screen` igen, eller med posten _Stop Screenrecording_ under _Trigger > Capture > Screenrecord_, som bara visas medan något faktiskt spelas in.

När du stoppar städar den lite innan den lämnar över filen: den första bildrutan trimmas bort, och om det finns ljud jämnas dess ljudstyrka ut (till -14 LUFS) och poppet alldeles i början tystas. Sedan visas en avisering med en miniatyrbild från inspelningen. Välj _Open_ för att spela upp filen i Omaview, eller _Cut_ för att trimma den i Omacut.

### Webbkameraöverlägget

När du spelar in med en webbkamera visas kameran som ett fastnålat, beskuret porträttfönster i det nedre högra hörnet av det du spelar in. Om den ligger ovanpå något du behöver kan du ändra storlek på den i farten:

| Kortkommando | Funktion |
| ------ | -------- |
| `Super + Alt + [` | Gör webbkameraöverlägget mindre |
| `Super + Alt + ]` | Gör webbkameraöverlägget större |

Det finns tre storlekar (liten, medel och stor) och kortkommandona stegar mellan dem. Medel är standard. De är proportionella mot inspelningen, så kameran tar upp samma andel av bildrutan oavsett om du spelar in en skärm i 1080p eller en i 6K. Och om du spelade in en region i stället för en hel skärm förankras överlägget i den regionens hörn i stället för skärmens, så det stannar innanför bilden.

Du kan också anropa det direkt med `omarchy capture webcam resize small`, eller `reset` för att gå tillbaka till medel.

## Dela din skärm i ett samtal

När du trycker på dela-knappen i ett videosamtal, oavsett om det är i Google Meet, Zoom, Teams eller Slack i webbläsaren eller som webbapp, öppnar Omarchy sin egen väljare och frågar vad den andra sidan ska se. Den följer ditt tema och visar en förhandsgranskning av varje val.

1. Börja dela från samtalet, på samma sätt som du skulle göra på något annat system.
2. Välj vad du vill dela: en av dina skärmar (det är fliken väljaren öppnas på), ett enskilt fönster eller en region som du drar fram.
3. Klicka på förhandsgranskningen. Ett klick räcker.

Sluta dela från själva samtalet.

Samma väljare kommer upp för varje annan app som ber om att få fånga din skärm.

## Text, QR-koder och färger

`Super + Ctrl + Print Screen` markerar en region och lägger texten i den på urklipp. Det täcks i [textextrahering](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ gör samma trick för QR-koder. Markera regionen med koden i, så går det avkodade värdet till urklipp. Den letar bara efter QR-koder, inte andra streckkoder.

Det avkodade värdet går till urklipp och ingen annanstans. Det skrivs inte ut, det finns inte i aviseringen, och det stannar inte kvar i [urklippshistoriken](11-unified-clipboard-history.md#clipboard-history). QR-koder bär rutinmässigt på hemligheter, som installationskoden för tvåfaktorsautentisering, och det vill du inte ha i en logg. Att klistra in fungerar fortfarande utmärkt.

`Super + Print Screen` (eller _Trigger > Capture > Color_) förvandlar markören till en pipett. Klicka på vad som helst på skärmen så hamnar färgen på urklipp. Tryck på kortkommandot igen för att backa ut utan att välja.

## Transkodera innan du delar

En skärminspelning i 4K eller en rå HEIC från din telefon är ofta för stor för att bara skicka. `Super + Ctrl + .` (eller _Trigger > Transcode_) fixar det. Den erbjuder dig en luddig filväljare över `~/Pictures` och `~/Videos`, och frågar sedan efter ett format och en storlek.

Bilder går till jpg eller png i hög, medel eller låg, vilket begränsar bredden till 3160, 2160 och 1080 pixlar. Videor går till mp4 eller en animerad gif i 4k, 1080p eller 720p. Den konverterade filen skrivs bredvid originalet med upplösningen i namnet (`demo-1080p.mp4`), och sökvägen kopieras till urklipp som en fil-URI, så du kan klistra in den direkt i en app som tar emot filsläpp.

Det fungerar från terminalen också, om du redan vet vad du vill ha: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Det finns också `omarchy transcode ascii`, som förvandlar en bild till ASCII-konst. Den är mest till för [varumärkesprofilering](42-branding.md).

## Skicka det någonstans

När du har filen öppnar `Super + Ctrl + S` menyn Share och skickar den till en annan enhet på ditt nätverk via LocalSend. Se [LocalSend](20-guis.md#localsend) för det.
