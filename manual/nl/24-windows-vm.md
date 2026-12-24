# Windows VM

Als er een Windows-programma is dat je per se moet hebben, zoals Microsoft Office, kun je Windows 11 in een virtuele machine (VM) draaien, rechtstreeks op je Omarchy-desktop. Het is bedoeld voor gewone applicaties: er is geen GPU-passthrough, dus het is niet geschikt voor gamen of videobewerking. Het is beschikbaar op x86_64- en aarch64-machines (Windows 11 on Arm installeren op aarch64, inclusief Apple Silicon-Macs met Omarchy).

## Installeren

Controleer twee dingen voordat je begint:

- **Virtualisatie.** Je machine heeft KVM nodig, de virtualisatie die in Linux is ingebouwd en die de meeste machines ondersteunen. Op x86_64 staat het soms uitgeschakeld in de BIOS; op aarch64 moet Linux opstarten met toegang tot de hypervisormodus (EL2). Het installatieprogramma laat het je weten als KVM niet beschikbaar is.
- **Schijfruimte.** Je hebt nodig wat je aan Windows geeft, plus ongeveer 10GB voor de image zelf.

Vervolgens:

1. Kies _Install > Windows_ in het Omarchy-menu (`Super + Space`).
2. Geef aan hoeveel RAM, hoeveel CPU-cores en hoeveel schijfruimte je wilt overdragen (64GB of meer is een verstandige ondergrens).
3. Kies een Windows-gebruikersnaam en -wachtwoord. Laat die leeg en je krijgt `docker` / `admin`.
4. Wacht tot de download klaar is. 10-15 minuten is normaal, en je kunt de voortgang in de browser volgen op `http://127.0.0.1:8006`. De browser vraagt om dezelfde gebruikersnaam en hetzelfde wachtwoord voordat de console wordt geopend.

![Een Windows-desktop met Outlook geopend, draaiend in een venster op Omarchy](images/windows-vm.webp)

## Gebruiken

Zodra het geïnstalleerd is, start je _Windows_ vanuit het Omarchy-menu (`Super + Space`). Dat start de VM als die nog niet draait en verbindt je er in volledig scherm mee via RDP, het eigen remote desktop-protocol van Windows. Geef het 15-30 seconden bij een koude start.

De sessie voert geluid, je microfoon en een gedeeld klembord mee, dus tekst kopiëren tussen Linux en Windows werkt gewoon. De resolutie volgt je venster, en Omarchy geeft de schaling van je beeldscherm door, dus het is geen wazige puinhoop op een HiDPI-scherm.

Wanneer je het venster sluit, wordt de VM automatisch afgesloten. Als je hem liever laat draaien, bijvoorbeeld omdat je er iets in hebt draaien, start hem dan met `omarchy windows vm launch --keep-alive`.

De overige bediening zit op hetzelfde commando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Bestanden delen

De map `~/Windows` in je thuismap wordt automatisch gedeeld met de VM. Zet daar bestanden in als je wilt dat ze toegankelijk zijn voor Windows. De eigen virtuele schijf van de VM staat in `~/.windows`.

Windows kan verder niets op je bestandssysteem bereiken, dus je bent veilig voor al het kwaads aan de Windows-kant. Niets op je netwerk kan Windows ook bereiken: de poorten antwoorden alleen op localhost, en de webconsole op poort 8006 vraagt om de Windows-gebruikersnaam en het wachtwoord, dus een ander lokaal account kan de VM niet aansturen.

Beide mappen kunnen symlinks zijn naar mappen van jou, wat handig is als je de virtuele schijf op een grotere schijf wilt zetten. Het installatieprogramma meet de vrije ruimte op het bestandssysteem waar `~/.windows` daadwerkelijk op staat. Houd de twee als aparte mappen, en zet de ene niet in de andere: bij verwijderen wordt de schijfmap leeggemaakt en de gedeelde map bewaard, en Omarchy weigert iets te verwijderen als het de twee niet uit elkaar kan houden.

## Licenties

De geïnstalleerde versie is Windows 11 Pro, niet geactiveerd. Je hebt je eigen licentiesleutel nodig om de afgeschermde functies te gebruiken.

Als deze computer met Windows werd geleverd, staat de OEM-sleutel nog steeds in de firmware, zelfs na het installeren van Omarchy. Print hem met `omarchy windows key`. Die sleutel is gebonden aan deze machine. Hij activeert Windows dat opnieuw op deze hardware is geïnstalleerd, maar hij activeert de VM meestal niet.

## Wijzigen of verwijderen

Om de toewijzing van resources later te wijzigen, voer je `omarchy windows vm install` uit in een terminal; daarmee wordt de configuratie van de VM herschreven op basis van je antwoorden.

Het Docker Compose-bestand van de VM staat op `/var/lib/omarchy/windows/docker-compose.yml` en is eigendom van root, dus een proces dat als jou draait, kan het niet herschrijven. Als je het met de hand moet bewerken (bijvoorbeeld om een USB-apparaat te koppelen), bewerk het dan met `sudo` en bekijk alle opties op [het Dockur Windows-project](https://github.com/dockur/windows).

Om er helemaal vanaf te komen, gebruik je _Remove > Windows_ in het Omarchy-menu. Dat verwijdert de schijf van de VM in `~/.windows` en alles wat in Windows is geïnstalleerd, dus kopieer eerst alles wat je nodig hebt uit de VM. Je gedeelde map `~/Windows` wordt met rust gelaten.
