# Windows VM

Wanneer er een Windows-programma is dat je absoluut moet hebben, zoals Microsoft Office, kun je Windows 11 in een virtuele machine (VM) draaien, direct op je Omarchy-bureaublad. Het is bedoeld voor gewone toepassingen: er is geen GPU-passthrough, dus het is niet geschikt voor gaming of videobewerking. Het is alleen beschikbaar op x86_64-machines.

## Installeren

Controleer twee dingen voordat je begint:

- **Virtualisatie.** Je machine heeft KVM nodig, de virtualisatie die in Linux is ingebouwd en die de meeste machines ondersteunen. Het staat soms uitgeschakeld in de BIOS, en het installatieprogramma vertelt je als dat het geval is.
- **Schijfruimte.** Je hebt nodig wat je aan Windows geeft, plus ongeveer 10GB voor de image zelf.

Dan:

1. Kies _Install > Windows_ uit het Omarchy-menu (`Super + Space`).
2. Geef aan hoeveel RAM, hoeveel CPU-cores en hoeveel schijfruimte je wilt afstaan (64GB of meer is de verstandige ondergrens).
3. Kies een Windows-gebruikersnaam en wachtwoord. Laat die leeg en je krijgt `docker` / `admin`.
4. Wacht tot de download klaar is. 10-15 minuten is normaal, en je kunt de voortgang volgen in de browser op `http://127.0.0.1:8006`. De browser vraagt om dezelfde gebruikersnaam en hetzelfde wachtwoord voordat de console wordt geopend.

![Een Windows-bureaublad met Outlook geopend, draaiend in een venster op Omarchy](images/windows-vm.webp)

## Gebruiken

Eenmaal geïnstalleerd start je _Windows_ vanuit het Omarchy-menu (`Super + Space`). Dat start de VM als die nog niet draait en verbindt je ermee in volledig scherm via RDP, het eigen remote desktop-protocol van Windows. Geef het 15-30 seconden bij een koude start.

De sessie neemt geluid, je microfoon en een gedeeld klembord mee, dus tekst kopiëren tussen Linux en Windows werkt gewoon. De resolutie volgt je venster, en Omarchy geeft je beeldschermschaling door, zodat het geen wazige bende wordt op een HiDPI-scherm.

Wanneer je het venster sluit, wordt de VM automatisch afgesloten. Als je hem liever laat draaien, bijvoorbeeld omdat er iets in aan het werk is, start hem dan in plaats daarvan met `omarchy windows vm launch --keep-alive`.

De rest van de bediening zit op hetzelfde commando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Bestanden delen

De map `~/Windows` in je thuismap wordt automatisch gedeeld met de VM. Zet daar bestanden neer als je wilt dat Windows erbij kan. De eigen virtuele schijf van de VM staat in `~/.windows`.

Windows kan verder niets op je bestandssysteem bereiken, dus je bent veilig voor alles wat er aan de Windows-kant misgaat. Niets op je netwerk kan Windows ook bereiken: de poorten antwoorden alleen op localhost, en de webconsole op poort 8006 vraagt om de Windows-gebruikersnaam en het wachtwoord, zodat een ander lokaal account de VM niet kan bedienen.

Beide mappen kunnen symlinks zijn naar mappen van jou, wat handig is wanneer je de virtuele schijf op een grotere schijf wilt hebben. Het installatieprogramma meet de vrije ruimte op het bestandssysteem waar `~/.windows` daadwerkelijk staat. Houd de twee als aparte mappen, en zet de ene niet in de andere: bij verwijdering wordt de schijfmap geleegd en blijft de gedeelde map behouden, en Omarchy weigert iets te verwijderen als het de twee niet uit elkaar kan houden.

## Licentie

De geïnstalleerde versie is Windows 11 Pro, niet geactiveerd. Je hebt je eigen licentiesleutel nodig om de afgeschermde functies te gebruiken.

Als deze computer met Windows werd geleverd, staat de OEM-sleutel nog in de firmware, zelfs nadat je Omarchy hebt geïnstalleerd. Print hem met `omarchy windows key`. Die sleutel is gebonden aan deze machine. Hij activeert Windows dat opnieuw op deze hardware is geïnstalleerd, maar activeert de VM meestal niet.

## Wijzigen of verwijderen

Om de toewijzing van resources later te wijzigen, voer je `omarchy windows vm install` uit in een terminal; daarmee wordt de configuratie van de VM opnieuw geschreven op basis van je antwoorden.

Het Docker Compose-bestand van de VM staat op `/var/lib/omarchy/windows/docker-compose.yml` en is eigendom van root, zodat een proces dat als jou draait het niet kan herschrijven. Als je het handmatig moet bewerken (bijvoorbeeld om een USB-apparaat te koppelen), bewerk het dan met `sudo` en bekijk alle opties op [het Dockur Windows-project](https://github.com/dockur/windows).

Om het hele ding te verwijderen, gebruik je _Remove > Windows_ uit het Omarchy-menu. Dat verwijdert de schijf van de VM in `~/.windows` en alles wat in Windows is geïnstalleerd, dus kopieer eerst alles wat je nodig hebt uit de VM. Je gedeelde map `~/Windows` blijft met rust gelaten.
