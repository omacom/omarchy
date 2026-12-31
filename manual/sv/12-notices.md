# Aviseringar & notiser

Aviseringar från appar och från Omarchy självt hamnar i det övre högra hörnet på den fokuserade skärmen, om inte ditt tema placerar dem någon annanstans. Notiser är aviseringar du ber om med en snabbtangent: datum och tid, batteristatus och aktuellt väder.

## Aviseringar

Aviseringar från samma app eller webbplats staplas i en kortlek, så att en pratglad Slack-kanal inte knuffar bort meddelandet om ditt misslyckade bygge från skärmen. Hovra över en kortlek för att fälla ut den; inget nytt glider in under pekaren medan du läser. Klicka på ett kort för att hoppa dit det kom ifrån. Högerklicka, mittenklicka eller tryck på ✕ för att avfärda det.

Korten erbjuder det de bär med sig: _Kopiera kod_ för verifieringskoder (hålls utanför [urklippshistoriken](11-unified-clipboard-history.md) och rensas efter en minut), plus eventuella knappar som appen tillhandahåller. Länkar i en aviserings text öppnas när du klickar på dem.

### Snabbtangenter för aviseringar

| Snabbtangent | Funktion |
| --- | --- |
| `Super + ,` | Avfärda den nyaste aviseringen, eller öppna det den pekar på när den erbjuder det |
| `Super + Alt + ,` | Avfärda bara den senaste |
| `Super + Shift + ,` | Avfärda allihop |
| `Super + Shift + Alt + ,` | Öppna historiken |
| `Super + Ctrl + ,` | Styr aviseringar med tangentbordet |
| `Super + Ctrl + Alt + ,` | Tysta aviseringar, eller sluta tysta dem |

`Super + Ctrl + ,` låter dig använda aviseringar utan musen. Den nyaste aviseringen är vald och dess knappar är numrerade: tryck på en siffra för att använda en, `Return` för att klicka på aviseringen, `↑` och `↓` för att flytta mellan aviseringar, `Delete` för att avfärda en och `Esc` för att lämna tillbaka tangentbordet. Den släpper också taget av sig själv efter några sekunders inaktivitet.

### Tysta aviseringar

`Super + Ctrl + Alt + ,` tystar aviseringar (stör ej). Inget dyker upp medan den är på, och indikatorn med den överstrukna klockan sitter i den övre listen för att påminna dig om varför skrivbordet har blivit tyst. Den finns också under _Trigger > Toggle_ i Omarchy-menyn, tillsammans med de andra [växlarna](16-toggles-idle-screensaver.md).

Tre slags meddelanden släpps ändå igenom: Omarchys egna bekräftelser på något du just gjorde ("Tema ändrat", "Skärmbild sparad"), kritiska varningar som skickas från kommandoraden och verifieringskoder. Chattappar som markerar allt som kritiskt för att tvinga sig in framför dig kvalificerar sig inte.

Aviseringar hålls tillbaka på samma sätt medan ett fönster är i fullskärm på den skärmen, så att ett spel eller en video inte avbryts.

Inget går förlorat, dock. Ta fram de senaste igen på skärmen, vare sig de har hållits tillbaka eller inte, med `Super + Shift + Alt + ,`. Historiken sparas i ett dygn.

## Notiser med snabbtangenter

### Datum & tid

`Super + Ctrl + Alt + T`

![En notis som visar dag, tid, datum och veckonummer](images/notice-datetime.webp)

### Väder

`Super + Ctrl + Alt + W`

![En vädernotis med aktuell temperatur, vind, luftfuktighet och en tredagarsprognos](images/notice-weather.webp)

Platsen upptäcks från din IP-adress, vilket vanligtvis är tillräckligt nära, men inte alltid. Du kan precisera den med `omarchy weather location --set Malibu`, eller vara exakt genom att lägga till koordinater: `omarchy weather location --set Malibu 34.0259,-118.7798`. Kör `omarchy weather location` för sig själv för att se var den tror att du är, och `--clear` för att gå tillbaka till automatisk upptäckt.

Enheter (°C eller °F) följer det fästa ställets land när ett sådant är sparat, och när du väljer ett sökförslag sparas dess land åt dig. Från terminalen skickar du med en landskod på två bokstäver: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` behåller Melbourne i °C även när ditt systemspråk är amerikansk engelska. Utan ett sparat land följer enheterna landet som vädertjänsten rapporterar, och därefter ditt systems språk och format.

### Batteri

`Super + Ctrl + Alt + B`

![En notis som visar batteriprocent, tid till fulladdat och strömförbrukning](images/notice-battery.webp)
