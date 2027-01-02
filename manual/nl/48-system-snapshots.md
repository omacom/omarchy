# Systeemsnapshots

Een snapshot is een opgeslagen kopie van je systeem waar je weer mee kunt opstarten als er iets kapotgaat. Omarchy maakt er automatisch een vóór elke update, dus een slechte update is nooit meer dan één herstart verwijderd van ongedaan maken. Je kunt er op elk moment zelf een maken met `omarchy snapshot create`.

Een snapshot dekt het systeem, niet je eigen bestanden. Het zet het rootbestandssysteem terug, waar het besturingssysteem en de pakketten ervan staan, maar niet `/home`. Het is dus de oplossing voor een kapotte systeemupdate, en geen manier om verloren persoonlijke bestanden terug te halen. Daarvoor heb je een eigen back-up nodig: zie [snapshots zijn geen back-ups](#snapshots-are-not-backups).

## Welke bootloader heb je?

De bootloader is het kleine programma dat Omarchy start als de machine aangaat, en daar worden snapshots ook weergegeven bij het opstarten. Omarchy gebruikt een van de twee, en de stappen verschillen. Voer `omarchy boot backend` uit om te zien welke je hebt:

| Dit wordt weergegeven | Je hebt | Te vinden op |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nieuwe UEFI-installaties |
| `limine` | Limine | Oudere installaties, BIOS-machines en Intel Macs |

## Met systemd-boot

1. **Start op met de snapshot.** Kies _Systeem > Snapshots_ in het Omarchy-menu (`Super + Space`) en kies de snapshot waarmee je wilt opstarten. De machine start er één keer mee opnieuw op. Als het systeem daarvoor niet ver genoeg opstart, houd je `Space` ingedrukt terwijl de machine start om het opstartmenu te zien, waar elke snapshot wordt weergegeven, de nieuwste eerst, met de Omarchy-versie en datum ervan.
2. **Probeer het uit.** Een snapshot start op met een tijdelijke laag erbovenop, dus je kunt hem normaal gebruiken, maar alles wat je wijzigt is bij de volgende herstart weg.
3. **Maak er je systeem van.** Klik op de melding die verschijnt als je je aanmeldt, kies _Systeem > Snapshots > Herstel deze snapshot_, of voer `omarchy snapshot restore` uit. Het herstel gebeurt terwijl de machine opnieuw opstart.

Het systeem zoals het was vóór het herstel blijft in het opstartmenu staan als _Before restore_, en `omarchy snapshot restore backup` zet het terug.

Vanaf de terminal:

| Commando | Wat het doet |
| --- | --- |
| `omarchy snapshot list` | Geeft de snapshots weer waarmee je kunt opstarten |
| `omarchy snapshot boot 12` | Start één keer opnieuw op met snapshot 12 |
| `omarchy snapshot restore 12` | Maakt snapshot 12 bij de volgende herstart het systeem |
| `omarchy snapshot restore --cancel` | Verandert van gedachten vóór die herstart |

## Met Limine

1. **Open het opstartmenu.** Het blijft standaard verborgen, dus druk op een willekeurige toets zodra Limine start om het tevoorschijn te halen.
2. **Start op met de snapshot.** Kies de snapshot waarmee je wilt opstarten op basis van de datum en versie. De versie van Omarchy op het moment van de snapshot wordt linksonder weergegeven.

   ![Het Limine-opstartmenu met een lijst met gedateerde snapshots onder Omarchy](images/snapshots-bootloader.webp)

3. **Maak er je systeem van.** Zodra je bent aangemeld, verschijnt er een melding die je vertelt dat je in een opstartbare snapshot zit. Klik erop om het herstel te starten, of voer `omarchy snapshot restore` uit.

   ![Een melding die zegt dat je in een snapshot zit en die moet herstellen voordat je opnieuw opstart](images/snapshots-restore.webp)

Een Limine-installatie gaat over naar systemd-boot als je _Instellingen > Beveiliging > Secure Boot_ uitvoert (zie [Secure Boot](49-security.md#secure-boot)). Die overgang kan niet ongedaan worden gemaakt en verwijdert de snapshots die ervoor zijn gemaakt, dus zorg eerst dat je er geen daarvan nog nodig hebt.

## Wat een herstel niet aanraakt

Omdat `/home` niet wordt teruggezet, kunnen twee dingen je na een herstel verrassen:

- **Je map `~/.config` blijft zoals die is.** Als je teruggaat naar een eerdere versie van een bibliotheek of applicatie die zijn configuratiebestanden in een nieuwer formaat opslaat, moet je dat handmatig oplossen.
- **Omarchy's overzicht van welke migraties zijn uitgevoerd blijft ook behouden.** Het staat in je thuismap, dus migraties die zijn uitgevoerd nadat de snapshot was gemaakt, blijven als voltooid gemarkeerd, ook al zijn de wijzigingen die ze in het rootbestandssysteem hebben aangebracht teruggedraaid, en de volgende `omarchy update` voert ze niet opnieuw uit. Dus als je na een herstel opnieuw updatet en iets wat een eerdere update had ingesteld nog steeds ontbreekt, is dat waarschijnlijk de reden.

## Snapshots zijn geen back-ups

Snapshots beschermen het systeem, niet je werk. Ze bevatten je thuismap niet, en ze staan op dezelfde schijf als al het andere, dus ze kunnen een bestand dat je hebt verwijderd niet terughalen, en ze zijn weg als de schijf kapotgaat of de laptop wordt gestolen. Omarchy maakt geen back-up van je bestanden voor je. Je moet zelf een manier kiezen en die instellen.

De dingen die het waard zijn om te bewaren staan allemaal in je thuismap: je documenten, afbeeldingen en projecten, je instellingen in `~/.config`, en je sleutels in `~/.ssh`. Drie eenvoudige manieren om een tweede kopie te bewaren:

- **Synchroniseer naar de cloud.** Installeer Dropbox met _Installeren > Dienst > Dropbox_ en bewaar je documenten in de map ervan. Zie [commerciële apps en diensten](22-commercial-apps-services.md).
- **Kopieer naar een externe schijf.** Sluit hem aan en controleer waar hij verschijnt in Files. Als hij wordt gekoppeld op `/run/media/$USER/Backup`, voer je `rsync -a ~/ "/run/media/$USER/Backup/home/"` uit. Latere uitvoeringen kopiëren gewijzigde bestanden en bewaren bestanden die je van de laptop hebt verwijderd. Gebruik een versleutelde schijf als je gevoelige bestanden zoals SSH-sleutels kopieert.
- **Kopieer naar een andere machine.** Dezelfde `rsync` werkt via SSH: `rsync -a ~/Work/ nas:Work/`. Voor een map die je continu wilt spiegelen terwijl je werkt, zie `rsw` in [shellfuncties](28-shell-functions.md).

Code is het veiligst als je die naar een git-remote pusht. Voor welke instellingenbestanden van jou zijn om te bewaren, zie [dotfiles](44-dotfiles.md).

Welke je ook kiest, een back-up die in dezelfde tas als de laptop zit, dekt maar de helft van wat er mis kan gaan.
