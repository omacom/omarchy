# Notiser

Aviseringar hamnar i det övre högra hörnet på den fokuserade skärmen. Du kan också snabbt komma åt datum och tid, batteristatus och aktuellt väder med hjälp av snabbnotiserna via kortkommandon.

## Aviseringar

Aviseringar från samma app eller webbplats staplas i en hög, så att en pratglad Slack-kanal inte knuffar bort ditt byggfel från skärmen. Hovra över en hög för att fälla ut den; inget nytt glider in under pekaren medan du läser. Klicka på ett kort för att hoppa till var det kom ifrån, högerklicka, mittenklicka eller tryck på ✕ för att avfärda det.

Korten erbjuder det de innehåller: _Kopiera kod_ för verifieringskoder (hålls utanför [urklippshistoriken](08-unified-clipboard-history.md) och rensas efter en minut), plus eventuella knappar som appen tillhandahåller. Länkar i texten i en avisering öppnas när du klickar på dem.

`Super + ,` avfärdar den nyaste aviseringen, eller öppnar det den pekar på när den erbjuder det, `Super + Alt + ,` avfärdar bara den sista, `Super + Shift + ,` avfärdar dem alla, och `Super + Shift + Alt + ,` öppnar historiken. För att använda dem utan musen trycker du på `Super + Ctrl + ,`. Den nyaste aviseringen väljs och dess knappar numreras: tryck på en siffra för att använda en, `Enter` för att klicka på aviseringen, `↑` och `↓` för att flytta mellan aviseringar, `Delete` för att avfärda en och `Esc` för att lämna tillbaka tangentbordet. Den släpper också av sig själv efter några sekunders inaktivitet.

Att tysta aviseringar håller dem tillbaka, förutom Omarchys egna bekräftelser, nödlarm och verifieringskoder, som du bad om för en stund sedan. Aviseringar hålls tillbaka på samma sätt medan ett fönster är i helskärm på den skärmen, så att ett spel eller en video inte avbryts. Sätt tillbaka de senaste på skärmen igen, oavsett om de hållits tillbaka eller inte, med `Super + Shift + Alt + ,`. Historiken sparas i ett dygn.

## Snabbnotiser via kortkommandon

### Datum & tid

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Väder

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Platsen upptäcks från din IP-adress, vilket vanligtvis är tillräckligt nära, men inte alltid. Du kan precisera den med `omarchy weather location --set Malibu`, eller vara exakt genom att lägga till koordinater: `omarchy weather location --set Malibu 34.0259,-118.7798`. Kör `omarchy weather location` på egen hand för att se var den tror att du befinner dig, och `--clear` för att gå tillbaka till automatisk upptäckt.

Enheter följer landet för den fästa platsen när ett sådant är sparat, och att välja ett sökförslag sparar dess land åt dig. Från CLI anger du en kod med två bokstäver: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` behåller Melbourne i °C på en `en_US`-session även när wttr.in inte är tillgängligt. Utan ett sparat land följer enheterna landet som wttr.in rapporterar, och därefter sessionens locale.

### Batteri

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
