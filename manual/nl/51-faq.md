# Veelgestelde vragen

Korte antwoorden op de vragen die mensen in hun eerste weken stellen, met een link naar het hoofdstuk met het volledige verhaal. Als er iets kapot is in plaats van onbekend, zie [Probleemoplossing](50-troubleshooting.md).

## Eerste dag

### Hoe open ik het menu of start ik een app?

Druk op `Super + Space`. Daarmee open je het Omarchy-menu, dat ook de appstarter is: begin met het typen van de naam van een app en druk op `Enter`. Met `Super + Alt + Space` zie je elke app als raster. Zie [vensters en werkruimten](08-navigation.md).

### Hoe sluit ik een venster?

`Super + W`. Zie [vensters en werkruimten](08-navigation.md) voor verplaatsen, formaat wijzigen en de rest.

### Hoe zie ik alle sneltoetsen?

`Super + K` toont alle belangrijke op het scherm. Zie [sneltoetsen](10-hotkeys.md) voor het volledige overzicht.

### Hoe installeer ik een app?

Kies _Installeren > Pakket_ in het Omarchy-menu en typ de naam ervan. Als die er niet staat, probeer dan _Installeren > AUR_. Zie [software installeren en verwijderen](17-other-packages.md).

### Hoe kom ik van al die extra software af?

Als je programma's zoals Obsidian of LibreOffice of andere vooraf geïnstalleerde spullen niet wilt, kun je die heel eenvoudig verwijderen:

- **Eén pakket tegelijk:** voer _Verwijderen > Pakket_ uit om elk pakket te zien dat is geïnstalleerd. Selecteer met `Tab` wat je wilt verwijderen en verwijder daarna alles wat je hebt geselecteerd met `Return`.
- **Webapps:** gebruik _Verwijderen > Webapp_ om vooraf geïnstalleerde webapps die je niet wilt te verwijderen.
- **Alles tegelijk:** voer _Verwijderen > Vooraf geïnstalleerd_ uit om alle vooraf geïnstalleerde extra's (webapps, TUI's en optionele applicaties) in één keer op te ruimen. De sneltoetsen waarmee je ze startte, verdwijnen ermee, dus je houdt een schone lei aan toetsbindingen over die je onder _Instellen > Toetsenbord > Toetsbindingen_ met je eigen bindingen kunt vullen.

### Hoe maak ik een update die verkeerd ging ongedaan?

Start opnieuw op in de snapshot die Omarchy vóór de update heeft gemaakt. Zie [systeemsnapshots](48-system-snapshots.md).

### Hoe wijzig ik mijn wachtwoord?

_Bijwerken > Wachtwoord_ in het Omarchy-menu wijzigt je inlogwachtwoord en het schijfwachtwoord samen. Zie [beveiliging](49-security.md#changing-your-passwords).

### Hoe draai ik Omarchy naast Windows?

Zie [dual boot met Windows](04-dual-boot-install.md). Om Windows in plaats daarvan binnen Omarchy te draaien, zie [Windows VM](24-windows-vm.md).

## Toetsenbord, klok en regio

### Hoe wissel ik tussen toetsenbordindelingen?

Kies de indelingen die je wilt onder _Instellen > Toetsenbord > Indelingen_ in het Omarchy-menu en druk daarna op `Super + I` om erdoorheen te bladeren, en op `Super + Shift + I` om terug te gaan. De bovenbalk toont je huidige indeling zodra je er meer dan één hebt, en je kunt er ook op klikken om te wisselen. Zie [Toetsenbord, muis, trackpad](35-keyboard-mouse-trackpad.md).

### Hoe wijzig ik de kloknotatie naar 12-uurs?

Klik met de rechtermuisknop op de klok in de bovenbalk om door de gangbare notaties te bladeren, waaronder de 12-uursnotaties. Je kunt de notatie ook direct instellen:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Hiermee wordt zondag 10:55 AM weergegeven.

### Hoe wijzig ik mijn tijdzone?

Voer _Instellen > Regio > Tijdzone_ uit in het Omarchy-menu en kies uit de lijst. Als de tijdzone klopt maar de klok zelf is verlopen, herstart _Bijwerken > Tijd_ de tijdsynchronisatie voor je.

## Netwerk en schijven

### Hoe wijzig ik mijn DNS, deel ik mijn Wi-Fi of controleer ik mijn verbindingssnelheid?

DNS staat onder _Instellen > Netwerk > DNS_, _Instellen > Netwerk > QR-code_ toont een code die een telefoon kan scannen om verbinding te maken met je Wi-Fi, en _Activeren > Snelheidstest > Netwerk_ meet je verbinding. Zie [netwerken](36-networking.md).

### Hoe controleer ik hoe snel mijn schijf is?

_Activeren > Snelheidstest > Schijf_ meet live de lees- en schrijfsnelheid op je schijf, of `omarchy disk speedtest` vanaf de terminal.

## Printers en beeldschermen

### Hoe voeg ik een printer toe?

Printen is direct uit de doos ingesteld en actief, maar printers op het netwerk verschijnen niet vanzelf, dus je voegt elke printer zelf toe:

1. Open _Printinstellingen_ vanuit het appsraster (`Super + Alt + Space`).
2. Kies _Toevoegen_ en geef het even de tijd om te zoeken. Een printer die via USB is aangesloten en de meeste netwerkprinters worden voor je gevonden.
3. Als die van jou niet in de lijst staat, kies dan _Netwerkprinter > Internet Printing Protocol (ipp)_ en voer het adres ervan in. Het eigen scherm van de printer of de webpagina ervan vertelt je wat dat is, meestal iets als `192.168.1.50` met een wachtrij van `ipp/print`.
4. Kies _Vooruit_ en kies een stuurprogramma. Een moderne printer werkt het beste op het driverloze _IPP Everywhere_-profiel, en een oudere wil het eigen stuurprogramma van het model.

Klik met de rechtermuisknop op een printer en kies _Als standaard instellen_ om te kiezen welke je apps als eerste gebruiken, en _Eigenschappen_ om papierformaat, dubbelzijdig printen en kwaliteit in te stellen.

Printen naar een PDF-bestand werkt helemaal zonder printer.

### Hoe krijg ik de luidsprekers + webcam werkend op mijn Apple Studio Display?

Je zou denken dat alles gewoon zou moeten werken als je USB-C aansluit, maar helaas is dat niet het geval. De oplossing die ik heb gevonden om het betrouwbaar werkend te krijgen, is het gebruik van [de WJESOG DisplayPort + USB-A => USB-C-kabel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Daarna werken luidsprekers en webcam als een zonnetje.

Helderheidsregeling voor Apple-beeldschermen (zowel Studio als XDR) is ingebouwd, op de gewone helderheidstoetsen van het toetsenbord. Zie [beeldschermen](34-monitors.md#apple-displays).

## Bestanden

### Hoe wijzig ik waar screenshots of schermopnamen worden opgeslagen?

Opgeslagen screenshots gaan standaard naar `~/Pictures/Screenshots`. Om een andere map te gebruiken, voeg je dit toe aan een bestand onder `~/.config/uwsm/env.d/` (zoals `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Je kunt hetzelfde doen voor schermopnamen met `OMARCHY_SCREENRECORD_DIR`.

Omasnap, de screenshottool, maakt zijn screenshotmap automatisch aan. Maak de map voor schermopnamen zelf aan en herstart daarna Omarchy om een van beide wijzigingen van kracht te laten worden.
