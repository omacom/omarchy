# Meldingen

Notificaties komen terecht in de rechterbovenhoek van het scherm met focus. Je hebt ook snel toegang tot de datum en tijd, de batterijstatus en het huidige weer met de sneltoetsmeldingen.

## Notificaties

Notificaties van dezelfde app of site stapelen zich op tot een stapel, zodat een druk Slack-kanaal je bouwfout niet van het scherm duwt. Beweeg met je muis over een stapel om hem uit te waaieren; er schuift niets nieuws onder je aanwijzer terwijl je leest. Klik op een kaart om naar de plek te springen waar hij vandaan kwam, klik met de rechtermuisknop, klik met de middelste muisknop of druk op de ✕ om hem te sluiten.

Kaarten bieden wat ze bij zich dragen: _Code kopiëren_ voor verificatiecodes (buiten de [klembordgeschiedenis](08-unified-clipboard-history.md) gehouden en na een minuut gewist), plus alle knoppen die de app aanbiedt. Links in de tekst van een notificatie openen wanneer je erop klikt.

Met `Super + ,` sluit je de nieuwste notificatie, of open je waar hij naar verwijst als hij die mogelijkheid biedt, met `Super + Alt + ,` sluit je alleen de laatste, met `Super + Shift + ,` sluit je ze allemaal, en met `Super + Shift + Alt + ,` open je de geschiedenis. Om ze zonder muis te gebruiken, druk je op `Super + Ctrl + ,`. De nieuwste notificatie is geselecteerd en de knoppen zijn genummerd: druk op een nummer om er een te gebruiken, `Enter` om op de notificatie te klikken, `↑` en `↓` om tussen notificaties te bewegen, `Delete` om er een te sluiten en `Esc` om het toetsenbord terug te geven. Na een paar seconden zonder activiteit laat hij ook vanzelf los.

Het dempen van notificaties houdt ze tegen, behalve Omarchy's eigen bevestigingen, noodmeldingen en verificatiecodes, waar je een moment geleden zelf om hebt gevraagd. Notificaties worden op dezelfde manier tegengehouden terwijl een venster op dat scherm volledig scherm is, zodat een game of een video niet wordt onderbroken. Zet de laatste paar weer op het scherm, tegengehouden of niet, met `Super + Shift + Alt + ,`. De geschiedenis wordt een dag bewaard.

## Sneltoetsmeldingen

### Datum en tijd

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Weer

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

De locatie wordt bepaald aan de hand van je IP-adres, wat meestal dichtbij genoeg is, maar niet altijd. Je kunt hem vastzetten met `omarchy weather location --set Malibu`, of er exact over zijn door coördinaten toe te voegen: `omarchy weather location --set Malibu 34.0259,-118.7798`. Voer `omarchy weather location` op zichzelf uit om te zien waar hij denkt dat je bent, en `--clear` om terug te gaan naar automatische detectie.

Eenheden volgen het land van de vastgezette plaats wanneer er een is opgeslagen, en het kiezen van een zoeksuggestie slaat het land daarvan voor je op. Geef vanuit de CLI een code van twee letters door: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` houdt Melbourne in °C op een `en_US`-sessie, zelfs wanneer wttr.in niet beschikbaar is. Zonder een opgeslagen land volgen eenheden het door wttr.in gerapporteerde land, en daarna de locale van de sessie.

### Batterij

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
