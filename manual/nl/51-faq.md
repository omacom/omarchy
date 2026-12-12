# FAQ

Korte antwoorden op de vragen die mensen in hun eerste weken stellen, met een link naar het hoofdstuk met het volledige verhaal. Als er iets stuk is in plaats van onbekend, zie [Probleemoplossing](50-troubleshooting.md).

## Eerste dag

### Hoe open ik het menu of start ik een app?

Druk op `Super + Space`. Daarmee open je het Omarchy-menu, dat ook de app-launcher is: begin met het typen van de naam van een app en druk op `Enter`. `Super + Alt + Space` toont elke app in een raster. Zie [vensters en werkruimtes](08-navigation.md).

### Hoe sluit ik een venster?

`Super + W`. Zie [vensters en werkruimtes](08-navigation.md) voor verplaatsen, formaat wijzigen en de rest.

### Hoe zie ik alle sneltoetsen?

`Super + K` toont alle belangrijke sneltoetsen op het scherm. Zie [sneltoetsen](10-hotkeys.md) voor het volledige overzicht.

### Hoe installeer ik een app?

Kies _Installeren > Pakket_ in het Omarchy-menu en typ de naam ervan. Staat die er niet bij, probeer dan _Installeren > AUR_. Zie [software installeren en verwijderen](17-other-packages.md).

### Hoe kom ik van alle extra software af?

Als je programma's zoals Obsidian of LibreOffice of andere vooraf geïnstalleerde dingen niet wilt, kun je ze heel eenvoudig verwijderen:

- **Eén pakket tegelijk:** voer _Verwijderen > Pakket_ uit om elk geïnstalleerd pakket te zien. Selecteer met `Tab` alles wat je wilt verwijderen en verwijder daarna alles wat je hebt geselecteerd met `Return`.
- **Webapps:** gebruik _Verwijderen > Webapp_ om vooraf geïnstalleerde webapps die je niet wilt te verwijderen.
- **Alles in één keer:** voer _Verwijderen > Vooraf geïnstalleerde software_ uit om alle vooraf geïnstalleerde extra's (webapps, TUI's en optionele applicaties) in één keer op te ruimen. De sneltoetsen waarmee je ze startte verdwijnen ermee, zodat je met een schone lei aan bindings overblijft die je onder _Instellingen > Toetsenbord > Sneltoetsen_ kunt vullen met je eigen bindings.

### Hoe maak ik een update die misging ongedaan?

Start opnieuw op in de snapshot die Omarchy vóór de update heeft gemaakt. Zie [systeemsnapshots](48-system-snapshots.md).

### Hoe wijzig ik mijn wachtwoord?

_Bijwerken > Wachtwoord_ in het Omarchy-menu wijzigt je inlogwachtwoord en het schijfwachtwoord samen. Zie [beveiliging](49-security.md#changing-your-passwords).

### Hoe draai ik Omarchy naast Windows?

Zie [dual-boot met Windows](04-dual-boot-install.md). Om Windows in plaats daarvan binnen Omarchy te draaien, zie [Windows VM](24-windows-vm.md).

## Toetsenbord, klok en regio

### Hoe schakel ik tussen toetsenbordindelingen?

Kies de gewenste indelingen onder _Instellingen > Toetsenbord > Toetsenbordinvoeren_ in het Omarchy-menu, druk daarna op `Super + I` om erdoorheen te bladeren, en op `Super + Shift + I` om terug te gaan. De bovenbalk toont je huidige indeling zodra je er meer dan één hebt, en je kunt er ook op klikken om te schakelen. Zie [Toetsenbord, muis, trackpad](35-keyboard-mouse-trackpad.md).

### Hoe verander ik de kloknotatie naar 12-uurs?

Klik met de rechtermuisknop op de klok in de bovenbalk om door de gangbare notaties te bladeren, waaronder de 12-uursnotaties. Je kunt de notatie ook direct instellen:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Dit wordt weergegeven als zondag 10:55 AM.

### Hoe wijzig ik mijn tijdzone?

Voer _Instellingen > Regio > Tijdzone_ uit in het Omarchy-menu en kies uit de lijst. Als de tijdzone klopt maar de klok zelf is verlopen, herstart _Bijwerken > Tijd_ de tijdsynchronisatie voor je.

## Netwerk en schijven

### Hoe wijzig ik mijn DNS, deel ik mijn Wi-Fi of controleer ik mijn verbindingssnelheid?

DNS staat onder _Instellingen > Netwerk > DNS_, _Instellingen > Netwerk > QR Code_ toont een code die een telefoon kan scannen om verbinding te maken met je Wi-Fi, en _Trigger > Snelheidstest > Netwerksnelheidstest_ meet je verbinding. Zie [netwerken](36-networking.md).

### Hoe controleer ik hoe snel mijn schijf is?

_Trigger > Snelheidstest > Schijfsnelheidstest_ meet de live lees- en schrijfsnelheid op je schijf, of `omarchy disk speedtest` vanuit de terminal.

## Printers en beeldschermen

### Hoe voeg ik een printer toe?

Afdrukken is kant-en-klaar ingesteld en werkt meteen, maar printers op het netwerk verschijnen niet vanzelf, dus je voegt elke printer zelf toe:

1. Open _Print Settings_ vanuit het app-raster (`Super + Alt + Space`).
2. Kies _Toevoegen_ en geef het even de tijd om te zoeken. Een printer die via USB is aangesloten, en de meeste netwerkprinters, worden voor je gevonden.
3. Staat die van jou niet in de lijst, kies dan _Netwerkprinter > Internet Printing Protocol (ipp)_ en voer het adres in. Op het display van de printer zelf of op de webpagina ervan staat wat dat is, meestal iets zoals `192.168.1.50` met een wachtrij van `ipp/print`.
4. Kies _Volgende_ en kies een driver. Een moderne printer werkt het best met het driverloze profiel _IPP Everywhere_, en een oudere printer wil de eigen driver van het model.

Klik met de rechtermuisknop op een printer en kies _Als standaard instellen_ om te kiezen welke printer je apps als eerste gebruiken, en _Eigenschappen_ om papierformaat, dubbelzijdig afdrukken en kwaliteit in te stellen.

Afdrukken naar een PDF-bestand werkt helemaal zonder printer.

### Hoe krijg ik de speakers + webcam aan de praat op mijn Apple Studio Display?

Je zou denken dat het allemaal gewoon zou moeten werken door USB-C aan te sluiten, maar helaas is dat niet het geval. De oplossing die ik heb gevonden om het betrouwbaar te laten werken, is [de WJESOG DisplayPort + USB-A => USB-C-kabel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) gebruiken. Dan werken speakers en webcam als een zonnetje.

Helderheidsregeling voor Apple-displays (zowel Studio als XDR) is ingebouwd, op de gewone helderheidstoetsen van het toetsenbord. Zie [monitoren](34-monitors.md#apple-displays).

## Bestanden

### Hoe verander ik waar screenshots of schermopnames worden opgeslagen?

Opgeslagen screenshots gaan standaard naar `~/Pictures/Screenshots`. Om een andere map te gebruiken, voeg je dit toe aan een bestand onder `~/.config/uwsm/env.d/` (zoals `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Ditzelfde kun je doen voor schermopnames met `OMARCHY_SCREENRECORD_DIR`.

Omasnap, de screenshot-tool, maakt zijn screenshotmap automatisch aan. Maak de map voor schermopnames zelf aan en herstart daarna Omarchy om een van beide wijzigingen van kracht te laten worden.
