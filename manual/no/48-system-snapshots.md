# Systemøyeblikksbilder

Et øyeblikksbilde er en lagret kopi av systemet ditt som du kan starte opp igjen i når noe går i stykker. Omarchy tar ett automatisk før hver oppdatering, så en dårlig oppdatering aldri er mer enn en omstart unna å bli angret. Du kan ta dine egne når som helst med `omarchy snapshot create`.

Et øyeblikksbilde dekker systemet, ikke dine egne filer. Det bringer tilbake rotfilsystemet, som er der operativsystemet og pakkene dets bor, men ikke `/home`. Så det er løsningen for en ødelagt systemoppdatering, og ikke en måte å få tilbake tapte personlige filer på. Til det trenger du en egen sikkerhetskopi: se [øyeblikksbilder er ikke sikkerhetskopier](#snapshots-are-not-backups).

## Hvilket oppstartsprogram har du?

Oppstartsprogrammet er det lille programmet som starter Omarchy når maskinen slås på, og det er også der øyeblikksbilder listes opp ved oppstart. Omarchy bruker ett av to, og fremgangsmåten er forskjellig. Kjør `omarchy boot backend` for å se hvilket du har:

| Den skriver ut | Du har | Finnes på |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nye UEFI-installasjoner |
| `limine` | Limine | Eldre installasjoner, BIOS-maskiner og Intel-Mac-er |

## Med systemd-boot

1. **Start øyeblikksbildet.** Velg _System > Snapshots_ i Omarchy-menyen (`Super + Space`) og velg øyeblikksbildet du vil starte opp i. Maskinen starter på nytt i det én gang. Hvis systemet ikke starter langt nok til det, holder du `Space` inne mens maskinen starter for å se oppstartsmenyen, der hvert øyeblikksbilde er listet med det nyeste først, sammen med Omarchy-versjon og dato.
2. **Prøv det ut.** Et øyeblikksbilde starter med et midlertidig lag på toppen, så du kan bruke det som vanlig, men alt du endrer er borte ved neste omstart.
3. **Gjør det til systemet ditt.** Klikk på varselet som vises når du logger inn, velg _System > Snapshots > Restore This Snapshot_, eller kjør `omarchy snapshot restore`. Gjenopprettingen skjer mens maskinen starter på nytt.

Systemet slik det var før gjenopprettingen, blir værende i oppstartsmenyen som _Before restore_, og `omarchy snapshot restore backup` setter det tilbake.

Fra terminalen:

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy snapshot list` | Lister øyeblikksbildene du kan starte opp i |
| `omarchy snapshot boot 12` | Starter på nytt i øyeblikksbilde 12 én gang |
| `omarchy snapshot restore 12` | Gjør øyeblikksbilde 12 til systemet ved neste omstart |
| `omarchy snapshot restore --cancel` | Ombestemmer deg før den omstarten |

## Med Limine

1. **Åpne oppstartsmenyen.** Den er skjult som standard, så trykk på en hvilken som helst tast så snart Limine starter for å få den fram.
2. **Start øyeblikksbildet.** Velg øyeblikksbildet du vil starte opp i, basert på dato og versjon. Versjonen av Omarchy på tidspunktet for øyeblikksbildet vises i hjørnet nederst til venstre.

   ![Limine-oppstartsmenyen med en liste over daterte øyeblikksbilder under Omarchy](images/snapshots-bootloader.webp)

3. **Gjør det til systemet ditt.** Når du er logget inn, dukker det opp et varsel som forteller deg at du er i et oppstartbart øyeblikksbilde. Klikk på det for å starte gjenopprettingen, eller kjør `omarchy snapshot restore`.

   ![Et varsel som sier at du er i et øyeblikksbilde og bør gjenopprette det før du starter på nytt](images/snapshots-restore.webp)

En Limine-installasjon går over til systemd-boot når du kjører _Setup > Security > Secure Boot_ (se [Secure Boot](49-security.md#secure-boot)). Den overgangen kan ikke angres og sletter øyeblikksbildene som ble tatt før den, så pass på at du ikke trenger noen av dem først.

## Hva en gjenoppretting ikke rører

Fordi `/home` ikke rulles tilbake, er det to ting som kan overraske deg etter en gjenoppretting:

- **Katalogen `~/.config` beholdes som den er.** Hvis du ruller tilbake til en tidligere versjon av et bibliotek eller en applikasjon som lagrer konfigurasjonsfilene sine i et nyere format, må du ordne opp i det manuelt.
- **Omarchys oversikt over hvilke migrasjoner som har kjørt, beholdes også.** Den bor i hjemmekatalogen din, så migrasjoner som kjørte etter at øyeblikksbildet ble tatt, forblir merket som fullført, selv om endringene de gjorde i rotfilsystemet har blitt rullet tilbake, og neste `omarchy update` ikke kjører dem igjen. Så hvis du oppdaterer igjen etter en gjenoppretting og noe en tidligere oppdatering hadde satt opp, fortsatt mangler, er det den sannsynlige grunnen.

## Øyeblikksbilder er ikke sikkerhetskopier

Øyeblikksbilder beskytter systemet, ikke arbeidet ditt. De inkluderer ikke hjemmekatalogen din, og de bor på samme disk som alt annet, så de kan ikke bringe tilbake en fil du slettet, og de er borte hvis disken dør eller den bærbare PC-en blir stjålet. Omarchy sikkerhetskopierer ikke filene dine for deg. Du må velge en måte og sette den opp.

Tingene som er verdt å beholde, er alle i hjemmekatalogen din: dokumentene, bildene og prosjektene dine, innstillingene dine i `~/.config`, og nøklene dine i `~/.ssh`. Tre enkle måter å beholde en ekstra kopi på:

- **Synkroniser til skyen.** Installer Dropbox med _Install > Service > Dropbox_ og behold dokumentene dine i mappen dens. Se [kommersielle apper og tjenester](22-commercial-apps-services.md).
- **Kopier til en ekstern disk.** Koble den til og sjekk hvor den vises i Files. Hvis den monteres på `/run/media/$USER/Backup`, kjører du `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Senere kjøringer kopierer endrede filer og beholder filer du har slettet fra den bærbare PC-en. Bruk en kryptert disk hvis du kopierer sensitive filer, for eksempel SSH-nøkler.
- **Kopier til en annen maskin.** Samme `rsync` fungerer over SSH: `rsync -a ~/Work/ nas:Work/`. For en mappe du vil ha speilet kontinuerlig mens du arbeider, se `rsw` i [skallfunksjoner](28-shell-functions.md).

Kode er tryggest når den er pushet til en git-remote. For hvilke innstillingsfiler som er dine å beholde, se [dotfiles](44-dotfiles.md).

Uansett hva du velger, dekker en sikkerhetskopi som ligger i samme veske som den bærbare PC-en, bare halvparten av det som kan gå galt.
