# Meldingen & mededelingen

Meldingen van apps en van Omarchy zelf verschijnen in de rechterbovenhoek van het scherm met focus, tenzij je thema ze ergens anders plaatst. Mededelingen zijn meldingen die je zelf opvraagt met een sneltoets: de datum en tijd, de batterijstatus en het huidige weer.

## Meldingen

Meldingen van dezelfde app of site stapelen zich op tot een stapeltje, zodat een druk Slack-kanaal je mislukte build niet van het scherm duwt. Beweeg met je muis over een stapeltje om het uit te waaieren; er schuift niets nieuws onder je aanwijzer terwijl je aan het lezen bent. Klik op een kaart om naar de bron te springen. Klik met de rechtermuisknop, met de middelste knop, of klik op de ✕ om hem te sluiten.

Kaarten bieden wat ze bij zich hebben: _Code kopiëren_ voor verificatiecodes (die blijven buiten de [klembordgeschiedenis](11-unified-clipboard-history.md) en worden na een minuut gewist), plus alle knoppen die de app aanbiedt. Links in de tekst van een melding openen wanneer je erop klikt.

### Sneltoetsen voor meldingen

| Sneltoets | Functie |
| --- | --- |
| `Super + ,` | Sluit de nieuwste melding, of open waar hij naar verwijst als hij dat aanbiedt |
| `Super + Alt + ,` | Sluit alleen de laatste |
| `Super + Shift + ,` | Sluit ze allemaal |
| `Super + Shift + Alt + ,` | Open de geschiedenis |
| `Super + Ctrl + ,` | Bedien meldingen met het toetsenbord |
| `Super + Ctrl + Alt + ,` | Demp meldingen, of stop met dempen |

Met `Super + Ctrl + ,` gebruik je meldingen zonder muis. De nieuwste melding is geselecteerd en de knoppen ervan zijn genummerd: druk op een nummer om er een te gebruiken, `Return` om op de melding te klikken, `↑` en `↓` om tussen meldingen te wisselen, `Delete` om er een te sluiten en `Esc` om het toetsenbord weer vrij te geven. Na een paar seconden zonder activiteit laat hij ook vanzelf los.

### Meldingen dempen

`Super + Ctrl + Alt + ,` dempt meldingen (niet storen). Er springt niets op zolang het aanstaat, en de doorgestreepte bel in de bovenbalk herinnert je eraan waarom het bureaublad zo stil is geworden. Het staat ook onder _Trigger > Toggle_ in het Omarchy-menu, bij de andere [schakelaars](16-toggles-idle-screensaver.md).

Drie soorten berichten komen er nog wel door: Omarchy's eigen bevestigingen van iets wat je net hebt gedaan ("Thema gewijzigd", "Schermafbeelding opgeslagen"), kritieke waarschuwingen die vanaf de commandoregel zijn verzonden, en verificatiecodes. Chat-apps die alles als kritiek markeren om zich bij je naar binnen te dringen, tellen niet mee.

Meldingen worden op dezelfde manier tegengehouden zolang een venster op dat scherm in volledig scherm staat, zodat een game of een video niet wordt onderbroken.

Er gaat echter niets verloren. Zet de laatste paar weer op het scherm, tegengehouden of niet, met `Super + Shift + Alt + ,`. De geschiedenis wordt een dag bewaard.

## Mededelingen via sneltoets

### Datum & tijd

`Super + Ctrl + Alt + T`

![Een mededeling met de dag, tijd, datum en het weeknummer](images/notice-datetime.webp)

### Weer

`Super + Ctrl + Alt + W`

![Een weermededeling met de huidige temperatuur, wind, luchtvochtigheid en een voorspelling voor drie dagen](images/notice-weather.webp)

De locatie wordt bepaald aan de hand van je IP-adres, wat meestal dichtbij genoeg is, maar niet altijd. Je kunt hem vastzetten met `omarchy weather location --set Malibu`, of er heel precies over zijn door coördinaten toe te voegen: `omarchy weather location --set Malibu 34.0259,-118.7798`. Voer `omarchy weather location` op zichzelf uit om te zien waar hij denkt dat je bent, en `--clear` om terug te gaan naar automatische detectie.

Eenheden (°C of °F) volgen het land van de vastgezette plaats wanneer er een is opgeslagen, en als je een zoeksuggestie kiest, wordt het land daarvan voor je bewaard. Geef vanaf de terminal een landcode van twee letters mee: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` houdt Melbourne in °C, zelfs wanneer je systeemtaal US English is. Zonder opgeslagen land volgen de eenheden het land dat de weerdienst meldt, en daarna de taal en notaties van je systeem.

### Batterij

`Super + Ctrl + Alt + B`

![Een mededeling met het batterijpercentage, de tijd tot volledig opgeladen en het stroomverbruik](images/notice-battery.webp)
