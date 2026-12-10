# Meldingen & Berichten

Meldingen van apps en van Omarchy zelf komen terecht in de rechterbovenhoek van het scherm met focus. Berichten zijn meldingen die je zelf opvraagt met een sneltoets: de datum en tijd, de batterijstatus en het huidige weer.

## Meldingen

Meldingen van dezelfde app of site stapelen zich op in een stapel, zodat een praatgraag Slack-kanaal je mislukte build niet van het scherm duwt. Beweeg met je muis over een stapel om hem uit te waaieren; er schuift niets nieuws onder je aanwijzer terwijl je leest. Klik op een kaart om te springen naar waar hij vandaan kwam. Klik met de rechtermuisknop, klik met de middelste muisknop of klik op de ✕ om hem te sluiten.

Kaarten bieden wat ze bij zich hebben: _Copy code_ voor verificatiecodes (buiten de [klembordgeschiedenis](11-unified-clipboard-history.md) gehouden en na een minuut gewist), plus alle knoppen die de app aanbiedt. Links in de tekst van een melding openen wanneer je erop klikt.

### Sneltoetsen voor meldingen

| Sneltoets | Functie |
| --- | --- |
| `Super + ,` | Sluit de nieuwste melding, of open waar hij naar verwijst wanneer hij die optie biedt |
| `Super + Alt + ,` | Sluit alleen de laatste |
| `Super + Shift + ,` | Sluit ze allemaal |
| `Super + Shift + Alt + ,` | Open de geschiedenis |
| `Super + Ctrl + ,` | Bedien meldingen met het toetsenbord |
| `Super + Ctrl + Alt + ,` | Demp meldingen, of stop met dempen |

Met `Super + Ctrl + ,` gebruik je meldingen zonder de muis. De nieuwste melding is geselecteerd en de knoppen ervan zijn genummerd: druk op een nummer om er een te gebruiken, `Return` om op de melding te klikken, `↑` en `↓` om tussen meldingen te bewegen, `Delete` om er een te sluiten en `Esc` om het toetsenbord terug te geven. Na een paar seconden zonder activiteit laat hij ook vanzelf los.

### Meldingen dempen

`Super + Ctrl + Alt + ,` dempt meldingen (niet storen). Er springt niets op zolang het aan staat, en de indicator met de doorgestreepte bel staat in de bovenbalk om je eraan te herinneren waarom het bureaublad stil is geworden. Het staat ook onder _Trigger > Toggle_ in het Omarchy-menu, met de andere [schakelaars](16-toggles-idle-screensaver.md).

Drie soorten berichten komen er nog wel doorheen: Omarchy's eigen bevestigingen voor iets dat je net hebt gedaan ("Theme changed", "Screenshot saved"), kritieke waarschuwingen die vanaf de opdrachtregel zijn verzonden, en verificatiecodes. Chat-apps die alles als kritiek markeren om zich aan je op te dringen, komen daar niet voor in aanmerking.

Meldingen worden op dezelfde manier tegengehouden zolang een venster op dat scherm schermvullend is, zodat een game of een video niet wordt onderbroken.

Er gaat echter niets verloren. Zet de laatste paar weer op het scherm, tegengehouden of niet, met `Super + Shift + Alt + ,`. De geschiedenis wordt een dag bewaard.

## Berichten via sneltoetsen

### Datum & tijd

`Super + Ctrl + Alt + T`

![Een bericht met de dag, tijd, datum en het weeknummer](images/notice-datetime.webp)

### Weer

`Super + Ctrl + Alt + W`

![Een weerbericht met de huidige temperatuur, wind, luchtvochtigheid en een driedaagse voorspelling](images/notice-weather.webp)

De locatie wordt gedetecteerd op basis van je IP-adres, wat meestal dicht genoeg in de buurt komt, maar niet altijd. Je kunt hem vastzetten met `omarchy weather location --set Malibu`, of er exact over zijn door coördinaten toe te voegen: `omarchy weather location --set Malibu 34.0259,-118.7798`. Voer `omarchy weather location` op zichzelf uit om te zien waar hij denkt dat je bent, en `--clear` om terug te gaan naar automatische detectie.

Eenheden (°C of °F) volgen het land van de vastgezette plaats wanneer er een is opgeslagen, en het kiezen van een zoeksuggestie slaat het land ervan voor je op. Geef vanaf de terminal een landcode van twee letters mee: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` houdt Melbourne in °C, zelfs wanneer je systeemtaal US English is. Zonder een opgeslagen land volgen de eenheden het land dat de weerdienst meldt, en daarna de taal en opmaak van je systeem.

### Batterij

`Super + Ctrl + Alt + B`

![Een bericht met het batterijpercentage, de tijd tot volledig opgeladen en het stroomverbruik](images/notice-battery.webp)
