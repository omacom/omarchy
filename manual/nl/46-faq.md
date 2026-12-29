# FAQ

### Hoe wissel ik tussen toetsenbordindelingen?

Kies de indelingen die je wilt onder _Setup > Keyboard > Keyboard Inputs_ in het Omarchy-menu, druk vervolgens op `Super + I` om erdoorheen te bladeren en op `Super + Shift + I` om terug te gaan. De balk toont je huidige indeling zodra je er meer dan één hebt, en je kunt er ook op klikken om te wisselen. Zie [Toetsenbord, muis, trackpad](34-keyboard-mouse-trackpad.md) voor meer informatie.

### Hoe verander ik de kloknotatie naar 12-uurs?

Klik met de rechtermuisknop op de klok in de balk om door de gangbare notaties te bladeren, inclusief de 12-uursnotaties. Je kunt de notatie ook direct instellen:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Dit geeft zondag 10:55 AM weer.

### Hoe verander ik mijn tijdzone?

Voer _Setup > Region > Timezone_ uit in het Omarchy-menu en kies uit de lijst. Als de tijdzone klopt maar de klok zelf is verlopen, herstart _Update > Time_ de tijdsynchronisatie voor je.

### Hoe wijzig ik mijn DNS, deel ik mijn Wi-Fi of controleer ik mijn verbindingssnelheid?

Die vind je allemaal bij [netwerken](35-networking.md).

### Hoe controleer ik hoe snel mijn schijf is?

_Trigger > Speed Test > Disk Speed Test_ meet live de lees- en schrijfsnelheid van je schijf, of gebruik `omarchy disk speedtest` vanuit de terminal.

### Hoe voeg ik een printer toe?

Afdrukken is direct ingesteld en klaar voor gebruik, en je voegt elke printer zelf toe vanuit _Print Settings_ in de app launcher (`Super + Alt + Space`).

Kies _Add_ en geef het even de tijd om te zoeken: een printer die via USB is aangesloten en de meeste netwerkprinters worden voor je gevonden. Staat die van jou niet in de lijst, kies dan _Network Printer > Internet Printing Protocol (ipp)_ en voer het adres in — het display van de printer zelf of de webpagina ervan vertelt je wat dat is, meestal iets als `192.168.1.50` met een wachtrij van `ipp/print`. _Forward_ biedt vervolgens een driver aan, waarbij een moderne printer het beste werkt met het driverloze _IPP Everywhere_-profiel en een oudere printer de eigen driver van het model wil.

Klik met de rechtermuisknop op een printer en kies _Set as Default_ om te bepalen welke printer je apps als eerste gebruiken, en _Properties_ om papierformaat, duplex en kwaliteit in te stellen.

Automatische detectie, waarbij printers op het netwerk verschijnen zonder dat ze zijn toegevoegd, is tijdelijk uitgeschakeld terwijl eraan wordt gewerkt. Daarom moet je de eerste stap hierboven zelf uitvoeren in plaats van dat het automatisch gebeurt. Afdrukken naar een PDF-bestand werkt zonder enige printer.

### Hoe verander ik waar screenshots of schermopnamen worden opgeslagen?

Opgeslagen screenshots gaan standaard naar `~/Pictures/Screenshots`. Om een andere map te gebruiken, voeg je dit toe aan een bestand onder `~/.config/uwsm/env.d/` (zoals `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Hetzelfde kun je doen voor schermopnamen met `OMARCHY_SCREENRECORD_DIR`.

Omasnap maakt de map voor screenshots automatisch aan. Maak de map voor schermopnamen zelf aan en herstart Omarchy daarna zodat beide omgevingswijzigingen van kracht worden.

### Hoe krijg ik de luidsprekers + webcam aan de praat op mijn Apple Studio Display?

Je zou denken dat het allemaal gewoon moet werken door USB C aan te sluiten, maar helaas is dat niet het geval. De oplossing die ik heb gevonden om het betrouwbaar te laten werken, is [de WJESOG DisplayPort + USB-A => USB-C-kabel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) gebruiken. Dan werken de luidsprekers en webcam als een zonnetje.

Onthoud dat je in Omarchy ingebouwde helderheidsregeling hebt voor de Apple Displays (zowel Studio als XDR) met de gewone helderheidstoetsen van het toetsenbord.

### Hoe kom ik van alle extra software af?

Als je programma's zoals Obsidian of LibreOffice of andere vooraf geïnstalleerde spullen niet wilt, kun je ze heel eenvoudig verwijderen.

Voer _Remove > Package_ uit om elk geïnstalleerd pakket te zien. Vervolgens kun je elk pakket dat je wilt verwijderen selecteren met tab en alles wat je hebt geselecteerd beginnen te verwijderen met return.

En je kunt _Remove > Web App_ in het Omarchy-menu gebruiken om vooraf geïnstalleerde web apps die je niet wilt te verwijderen.

Of voer _Remove > Preinstalls_ uit om alle vooraf geïnstalleerde extra's — web apps, TUI's en optionele applicaties — in één keer op te ruimen. De sneltoetsen waarmee ze werden gestart, verdwijnen mee, dus je houdt een schone lei aan sneltoetsen over die je kunt vullen met je eigen sneltoetsen in `~/.config/hypr/bindings.lua`.

---

Voor fouten en dingen die stuk zijn, zie [het gedeelte Probleemoplossing](45-troubleshooting.md).
