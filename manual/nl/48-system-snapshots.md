# Momentopnamen van het systeem

Een momentopname is een bewaarde kopie van je systeem waar je weer in kunt opstarten als er iets kapotgaat. Omarchy maakt er automatisch een voor elke update, dus een slechte update is nooit meer dan één herstart verwijderd van ongedaan gemaakt worden. Je kunt er op elk moment zelf een maken met `omarchy snapshot create`.

Een momentopname dekt het systeem, niet je eigen bestanden. Het brengt het rootbestandssysteem terug, waar het besturingssysteem en de pakketten ervan leven, maar niet `/home`. Dus het is de oplossing voor een kapotte systeemupdate, en geen manier om verloren persoonlijke bestanden terug te halen. Daarvoor heb je je eigen back-up nodig: zie [momentopnamen zijn geen back-ups](#snapshots-are-not-backups).

## Welke bootloader heb je?

De bootloader is het kleine programma dat Omarchy start als de machine wordt aangezet, en het is ook waar momentopnamen bij het opstarten worden weergegeven. Omarchy gebruikt een van twee, en de stappen verschillen. Voer `omarchy boot backend` uit om te zien welke je hebt:

| Dit wordt weergegeven | Je hebt | Te vinden op |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nieuwe UEFI-installaties |
| `limine` | Limine | Oudere installaties, BIOS-machines en Intel Macs |

## Met systemd-boot

1. **Start de momentopname op.** Kies _System > Snapshots_ in het Omarchy-menu (`Super + Space`) en kies de momentopname waar je in wilt opstarten. De machine start er één keer in opnieuw op. Als het systeem niet ver genoeg start om dat te doen, houd dan `Space` ingedrukt terwijl de machine start om het opstartmenu te zien, waar elke momentopname wordt weergegeven, de nieuwste eerst, met de Omarchy-versie en datum ervan.
2. **Probeer het uit.** Een momentopname start op met een tijdelijke laag erbovenop, dus je kunt het normaal gebruiken, maar alles wat je wijzigt is weg bij de volgende herstart.
3. **Maak het je systeem.** Klik op de melding die verschijnt als je inlogt, kies _System > Snapshots > Restore This Snapshot_, of voer `omarchy snapshot restore` uit. Het herstel gebeurt terwijl de machine opnieuw opstart.

Het systeem zoals het was vóór het herstel blijft in het opstartmenu staan als _Before restore_, en `omarchy snapshot restore backup` zet het terug.

Vanuit de terminal:

| Commando | Wat het doet |
| --- | --- |
| `omarchy snapshot list` | Geeft een lijst van de momentopnamen waar je in kunt opstarten |
| `omarchy snapshot boot 12` | Start één keer opnieuw op in momentopname 12 |
| `omarchy snapshot restore 12` | Maakt momentopname 12 bij de volgende herstart tot het systeem |
| `omarchy snapshot restore --cancel` | Bedenkt je vóór die herstart |

## Met Limine

1. **Open het opstartmenu.** Het blijft standaard verborgen, dus druk op een willekeurige toets zodra Limine start om het tevoorschijn te halen.
2. **Start de momentopname op.** Kies de momentopname waar je in wilt opstarten op basis van de datum en versie. De versie van Omarchy ten tijde van de momentopname wordt linksonder in de hoek weergegeven.

![Het Limine-opstartmenu met een lijst van gedateerde momentopnamen onder Omarchy](images/snapshots-bootloader.webp)

3. **Maak het je systeem.** Zodra je bent ingelogd, verschijnt er een melding die je vertelt dat je in een opstartbare momentopname zit. Klik erop om het herstel te starten, of voer `omarchy snapshot restore` uit.

![Een melding die zegt dat je in een momentopname zit en dat je die moet herstellen voordat je opnieuw opstart](images/snapshots-restore.webp)

Een Limine-installatie gaat over naar systemd-boot wanneer je _Setup > Security > Secure Boot_ uitvoert (zie [Secure Boot](49-security.md#secure-boot)). Die overgang kan niet ongedaan worden gemaakt en verwijdert de momentopnamen die ervoor zijn gemaakt, dus zorg eerst dat je er geen van nodig hebt.

## Wat een herstel niet aanraakt

Omdat `/home` niet wordt teruggerold, kunnen twee dingen je verrassen na een herstel:

- **Je `~/.config`-map blijft zoals hij is.** Als je terugrolt naar een eerdere versie van een bibliotheek of applicatie die zijn configuratiebestanden in een nieuwer formaat opslaat, moet je dat handmatig oplossen.
- **Omarchy's registratie van welke migraties zijn uitgevoerd blijft ook behouden.** Die leeft in je thuismap, dus migraties die zijn uitgevoerd nadat de momentopname is gemaakt blijven gemarkeerd als uitgevoerd, ook al zijn de wijzigingen die ze aan het rootbestandssysteem hebben aangebracht teruggedraaid, en de volgende `omarchy update` voert ze niet opnieuw uit. Dus als je na een herstel opnieuw bijwerkt en iets dat een eerdere update had ingesteld nog steeds ontbreekt, is dat waarschijnlijk de reden.

## Momentopnamen zijn geen back-ups

Momentopnamen beschermen het systeem, niet je werk. Ze bevatten je thuismap niet, en ze leven op dezelfde schijf als al het andere, dus ze kunnen geen bestand terughalen dat je hebt verwijderd, en ze zijn weg als de schijf sterft of de laptop wordt gestolen. Omarchy maakt geen back-up van je bestanden voor je. Je moet een manier kiezen en die instellen.

De dingen die het waard zijn om te bewaren zitten allemaal in je thuismap: je documenten, afbeeldingen en projecten, je instellingen in `~/.config`, en je sleutels in `~/.ssh`. Drie eenvoudige manieren om een tweede kopie te bewaren:

- **Synchroniseer naar de cloud.** Installeer Dropbox met _Install > Service > Dropbox_ en bewaar je documenten in de map ervan. Zie [commerciële apps en diensten](22-commercial-apps-services.md).
- **Kopieer naar een externe schijf.** Sluit hem aan en controleer waar hij in Files verschijnt. Als hij wordt aangekoppeld op `/run/media/$USER/Backup`, voer dan `rsync -a ~/ "/run/media/$USER/Backup/home/"` uit. Latere uitvoeringen kopiëren gewijzigde bestanden en bewaren bestanden die je van de laptop hebt verwijderd. Gebruik een versleutelde schijf als je gevoelige bestanden zoals SSH-sleutels kopieert.
- **Kopieer naar een andere machine.** Dezelfde `rsync` werkt over SSH: `rsync -a ~/Work/ nas:Work/`. Voor een map die je continu gespiegeld wilt hebben terwijl je werkt, zie `rsw` in [shellfuncties](28-shell-functions.md).

Code is het veiligst als je die naar een git-remote pusht. Voor welke instellingenbestanden van jou zijn om te bewaren, zie [dotfiles](44-dotfiles.md).

Welke je ook kiest, een back-up die in dezelfde tas zit als de laptop dekt maar de helft van wat er mis kan gaan.
