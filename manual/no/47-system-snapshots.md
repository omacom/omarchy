# Systemøyeblikksbilder

Vi oppretter øyeblikksbilder automatisk ved hver Omarchy-oppdatering, men hvis du vil opprette dine egne, kan du bruke `omarchy-snapshot create`.

Hvordan du starter og gjenoppretter et øyeblikksbilde, avhenger av oppstartslasteren maskinen din starter med. Nye UEFI-installasjoner bruker systemd-boot; eldre installasjoner, BIOS-maskiner og Intel-Macer bruker Limine. `omarchy-boot-backend` forteller deg hvilken du har. En eldre installasjon flytter til systemd-boot når du kjører _Setup > Security > Secure Boot_ (se [Secure Boot](48-security.md#secure-boot)). Den flyttingen kan ikke angres og sletter øyeblikksbildene som ble tatt før den, så pass på at du ikke trenger noen av dem først.

## Med systemd-boot

Velg _System > Snapshots_ i Omarchy-menyen og velg øyeblikksbildet du vil starte i. Maskinen starter på nytt i det én gang. Eller hold inne Space mens maskinen starter for å se oppstartsmenyen, der hvert øyeblikksbilde er listet med nyeste først, med Omarchy-versjon og dato.

Et øyeblikksbilde starter med et midlertidig lag på toppen, så du kan bruke det som normalt, men alt du endrer, er borte ved neste omstart. For å beholde det, gjør det til systemet ditt: klikk på varselet som vises når du logger inn, velg _System > Snapshots > Restore This Snapshot_, eller kjør `omarchy-snapshot restore`. Gjenopprettingen skjer mens maskinen starter på nytt. Systemet slik det var før, blir liggende i oppstartsmenyen som _Before restore_, og `omarchy-snapshot restore backup` setter det tilbake.

Fra terminalen:

- `omarchy-snapshot list` lister øyeblikksbildene du kan starte fra;
- `omarchy-snapshot boot 12` starter på nytt i øyeblikksbilde 12 én gang;
- `omarchy-snapshot restore 12` gjør øyeblikksbilde 12 til systemet ved neste omstart, og `omarchy-snapshot restore --cancel` lar deg ombestemme deg før den omstarten.

## Med Limine

For å starte og gjenopprette et øyeblikksbilde velger du det fra Limine-oppstartslasteren. Oppstartsmenyen er skjult som standard, så trykk på en hvilken som helst tast så snart Limine starter for å få den frem.

Fra den skjermen velger du øyeblikksbildet du vil starte i, basert på dato og versjon. Versjonen av Omarchy på tidspunktet for øyeblikksbildet kan sees i nederste venstre hjørne.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Når du kommer inn, dukker det opp et varsel som forteller deg at du er i et oppstartbart øyeblikksbilde, og hvis du klikker på det, starter gjenopprettingsprosessen. Alternativt kan du bruke `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Hva en gjenoppretting dekker

En gjenoppretting bringer tilbake rotfilsystemet ditt, men ikke `/home`-en din. Så det fungerer for å rulle tilbake en ødelagt systemoppdatering, men ikke for å gjenopprette tapte personlige filer.

Det betyr også at `~/.config`-mappen din beholdes som den er. Så hvis du ruller tilbake til en tidligere versjon av et bibliotek eller en applikasjon som lagrer konfigurasjonsfiler i et nytt format, må du ordne det manuelt.

Det samme gjelder Omarchys egen oversikt over hvilke migrasjoner som allerede har kjørt: den ligger i hjemmemappen din, så den overlever gjenopprettingen. Migrasjoner som kjørte etter at øyeblikksbildet ble tatt, forblir markert som ferdige, selv om endringene de gjorde i rotfilsystemet, har blitt rullet tilbake, og neste `omarchy update` vil ikke kjøre dem igjen. Så hvis du oppdaterer igjen etter en gjenoppretting og noe en tidligere oppdatering hadde satt opp, fortsatt mangler, er det den sannsynlige grunnen.
