# FAQ

Korte antwoorden op de vragen die mensen in hun eerste weken stellen, met een link naar het hoofdstuk met het volledige verhaal. Als iets kapot is in plaats van onbekend, zie [Problemen oplossen](50-troubleshooting.md).

## Eerste dag

### Hoe open ik het menu of start ik een app?

Druk op `Super + Space`. Dat opent het Omarchy-menu, dat ook de app-launcher is: begin met het typen van de naam van een app en druk op `Enter`. `Super + Alt + Space` toont elke app als een raster. Zie [vensters en werkruimtes](08-navigation.md).

### Hoe sluit ik een venster?

`Super + W`. Zie [vensters en werkruimtes](08-navigation.md) voor verplaatsen, formaat wijzigen en de rest.

### Hoe zie ik alle sneltoetsen?

`Super + K` toont alle belangrijkste op het scherm. Zie [sneltoetsen](10-hotkeys.md) voor het volledige overzicht.

### Hoe installeer ik een app?

Kies _Install > Package_ in het Omarchy-menu en typ de naam ervan. Als die er niet is, probeer _Install > AUR_. Zie [software installeren en verwijderen](17-other-packages.md).

### Hoe kom ik van alle extra software af?

Als je programma's zoals Obsidian of LibreOffice of een van de andere vooraf geïnstalleerde spullen niet wilt, kun je die heel eenvoudig verwijderen:

- **Eén pakket tegelijk:** voer _Remove > Package_ uit om elk pakket te zien dat is geïnstalleerd. Selecteer met `Tab` wat je wilt verwijderen en verwijder daarna alles wat je hebt geselecteerd met `Return`.
- **Webapps:** gebruik _Remove > Web App_ om vooraf geïnstalleerde webapps die je niet wilt te verwijderen.
- **Alles in één keer:** voer _Remove > Preinstalls_ uit om alle vooraf geïnstalleerde extra's (webapps, TUI's en optionele applicaties) in één keer op te ruimen. De sneltoetsen waarmee je ze startte, verdwijnen met ze mee, dus je houdt een schone lei aan bindingen over die je onder _Setup > Keyboard > Keybindings_ met je eigen bindingen kunt vullen.

### Hoe maak ik een update ongedaan die is misgegaan?

Start opnieuw op in de snapshot die Omarchy vóór de update heeft gemaakt. Zie [systeemsnapshots](48-system-snapshots.md).

### Hoe wijzig ik mijn wachtwoord?

_Update > Password_ in het Omarchy-menu wijzigt je inlogwachtwoord en het schijfwachtwoord samen. Zie [beveiliging](49-security.md#changing-your-passwords).

### Hoe draai ik Omarchy naast Windows?

Zie [dual boot met Windows](04-dual-boot-install.md). Om Windows in plaats daarvan binnen Omarchy te draaien, zie [Windows VM](24-windows-vm.md).

## Toetsenbord, klok en regio

### Hoe wissel ik tussen toetsenbordindelingen?

Kies de indelingen die je wilt onder _Setup > Keyboard > Layouts_ in het Omarchy-menu, druk daarna op `Super + I` om erdoorheen te gaan en op `Super + Shift + I` om terug te gaan. De bovenbalk toont je huidige indeling zodra je er meer dan één hebt, en je kunt er ook op klikken om te wisselen. Zie [Toetsenbord, muis, trackpad](35-keyboard-mouse-trackpad.md).

### Hoe wijzig ik de kloknotatie naar 12-uurs?

Klik met de rechtermuisknop op de klok in de bovenbalk om door de gangbare notaties te gaan, waaronder de 12-uursnotaties. Je kunt de notatie ook direct instellen:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Hiermee wordt zondag 10:55 AM weergegeven.

### Hoe wijzig ik mijn tijdzone?

Voer _Setup > Region > Timezone_ in het Omarchy-menu uit en kies uit de lijst. Als je reist, merkt Omarchy dat de lokale tijd anders is en biedt het aan om over te schakelen. Als de tijdzone klopt maar de klok zelf is verlopen, herstart _Update > Time_ de tijdsynchronisatie voor je.

## Netwerk en schijven

### Hoe wijzig ik mijn DNS, deel ik mijn Wi-Fi of controleer ik mijn verbindingssnelheid?

DNS staat onder _Setup > Network > DNS_, _Setup > Network > QR Code_ toont een code die een telefoon kan scannen om verbinding te maken met je Wi-Fi, en _Trigger > Speed Test > Network_ meet je verbinding. Zie [netwerken](36-networking.md).

### Hoe controleer ik hoe snel mijn schijf is?

_Trigger > Speed Test > Disk_ meet live de lees- en schrijfsnelheid op je schijf, of `omarchy disk speedtest` vanaf de terminal.

## Printers en beeldschermen

### Hoe voeg ik een printer toe?

Printen is ingesteld en werkt direct uit de doos, maar printers op het netwerk verschijnen niet vanzelf, dus je voegt elke printer zelf toe:

1. Open _Print Settings_ vanuit het raster met apps (`Super + Alt + Space`).
2. Kies _Add_ en geef het even de tijd om te zoeken. Een printer die via USB is aangesloten en de meeste netwerkprinters worden voor je gevonden.
3. Als die van jou niet in de lijst staat, kies dan _Network Printer > Internet Printing Protocol (ipp)_ en voer het adres ervan in. Het eigen display van de printer of de webpagina ervan vertelt je wat dat is, meestal iets als `192.168.1.50` met een wachtrij van `ipp/print`.
4. Kies _Forward_ en kies een driver. Een moderne printer werkt het beste met het driverloze profiel _IPP Everywhere_ en een oudere wil de eigen driver van het model.

Klik met de rechtermuisknop op een printer en kies _Set as Default_ om te kiezen welke printer je apps als eerste gebruiken, en _Properties_ om papierformaat, dubbelzijdig printen en kwaliteit in te stellen.

Printen naar een PDF-bestand werkt helemaal zonder printer.

### Hoe krijg ik de speakers + webcam werkend op mijn Apple Studio Display?

Je zou denken dat alles gewoon zou moeten werken door USB-C aan te sluiten, maar helaas is dat niet het geval. De oplossing die ik heb gevonden om het betrouwbaar te laten werken, is [the WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) gebruiken. Dan werken speakers en webcam als een zonnetje.

Helderheidsregeling voor Apple-beeldschermen (zowel Studio als XDR) is ingebouwd, op de gewone helderheidstoetsen van het toetsenbord. Zie [monitoren](34-monitors.md#apple-displays).

## Bestanden

### Hoe wijzig ik waar screenshots of schermopnames worden opgeslagen?

Opgeslagen screenshots gaan standaard naar `~/Pictures/Screenshots`. Om een andere map te gebruiken, voeg je dit toe aan een bestand onder `~/.config/uwsm/env.d/` (zoals `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Hetzelfde kun je doen voor schermopnames met `OMARCHY_SCREENRECORD_DIR`.

Omasnap, de screenshottool, maakt zijn screenshotmap automatisch aan. Maak de map voor schermopnames zelf aan en herstart daarna Omarchy om een van beide wijzigingen van kracht te laten worden.
