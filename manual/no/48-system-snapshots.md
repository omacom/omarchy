# Øyeblikksbilder av systemet

Et øyeblikksbilde er en lagret kopi av systemet ditt som du kan starte tilbake til når noe går i stykker. Omarchy tar ett automatisk før hver oppdatering, så en dårlig oppdatering er aldri mer enn én omstart unna å bli angret. Du kan ta dine egne når som helst med `omarchy snapshot create`.

Et øyeblikksbilde dekker systemet, ikke dine egne filer. Det bringer tilbake rotfilsystemet, som er der operativsystemet og pakkene dets lever, men ikke `/home`. Så det er løsningen for en ødelagt systemoppdatering, og ikke en måte å gjenopprette tapte personlige filer på. For dem trenger du en egen sikkerhetskopi: se [øyeblikksbilder er ikke sikkerhetskopier](#snapshots-are-not-backups).

## Hvilken oppstartslaster har du?

Oppstartslasteren er det lille programmet som starter Omarchy når maskinen slås på, og det er også der øyeblikksbilder listes opp ved oppstart. Omarchy bruker én av to, og trinnene er forskjellige. Kjør `omarchy boot backend` for å se hvilken du har:

| Den skriver ut | Du har | Finnes på |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nye UEFI-installasjoner |
| `limine` | Limine | Eldre installasjoner, BIOS-maskiner og Intel-Macer |

## Med systemd-boot

1. **Start øyeblikksbildet.** Velg _System > Øyeblikksbilder_ i Omarchy-menyen (`Super + Space`) og velg øyeblikksbildet du vil starte i. Maskinen starter på nytt i det én gang. Hvis systemet ikke starter langt nok til det, holder du `Space` inne mens maskinen starter for å se oppstartsmenyen, der hvert øyeblikksbilde listes opp med det nyeste først, med Omarchy-versjon og dato.
2. **Prøv det ut.** Et øyeblikksbilde starter med et midlertidig lag oppå, så du kan bruke det som vanlig, men alt du endrer, er borte ved neste omstart.
3. **Gjør det til systemet ditt.** Klikk på varselet som vises når du logger inn, velg _System > Øyeblikksbilder > Gjenopprett dette øyeblikksbildet_, eller kjør `omarchy snapshot restore`. Gjenopprettingen skjer mens maskinen starter på nytt.

Systemet slik det var før gjenopprettingen, blir værende i oppstartsmenyen som _Før gjenoppretting_, og `omarchy snapshot restore backup` setter det tilbake.

Fra terminalen:

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy snapshot list` | Lister opp øyeblikksbildene du kan starte |
| `omarchy snapshot boot 12` | Starter på nytt i øyeblikksbilde 12 én gang |
| `omarchy snapshot restore 12` | Gjør øyeblikksbilde 12 til systemet ved neste omstart |
| `omarchy snapshot restore --cancel` | Lar deg ombestemme deg før den omstarten |

## Med Limine

1. **Åpne oppstartsmenyen.** Den er skjult som standard, så trykk på en hvilken som helst tast så snart Limine starter for å få den frem.
2. **Start øyeblikksbildet.** Velg øyeblikksbildet du vil starte i, basert på dato og versjon. Versjonen av Omarchy på tidspunktet for øyeblikksbildet vises i nederste venstre hjørne.

![Oppstartsmenyen i Limine med en liste over daterte øyeblikksbilder under Omarchy](images/snapshots-bootloader.webp)

3. **Gjør det til systemet ditt.** Når du er logget inn, spretter det opp et varsel som forteller deg at du er i et oppstartbart øyeblikksbilde. Klikk på det for å starte gjenopprettingen, eller kjør `omarchy snapshot restore`.

![Et varsel som sier at du er i et øyeblikksbilde og bør gjenopprette det før du starter på nytt](images/snapshots-restore.webp)

En Limine-installasjon går over til systemd-boot når du kjører _Oppsett > Sikkerhet > Secure Boot_ (se [Secure Boot](49-security.md#secure-boot)). Det grepet kan ikke angres og sletter øyeblikksbildene som ble tatt før det, så sørg først for at du ikke trenger noen av dem.

## Hva en gjenoppretting ikke rører

Fordi `/home` ikke rulles tilbake, kan to ting overraske deg etter en gjenoppretting:

- **Katalogen `~/.config` beholdes som den er.** Hvis du ruller tilbake til en eldre versjon av et bibliotek eller en applikasjon som lagrer konfigurasjonsfilene sine i et nyere format, må du ordne opp i det manuelt.
- **Omarchys oversikt over hvilke migrasjoner som har kjørt, beholdes også.** Den ligger i hjemmekatalogen din, så migrasjoner som kjørte etter at øyeblikksbildet ble tatt, blir stående som utført, selv om endringene de gjorde i rotfilsystemet, har blitt rullet tilbake, og neste `omarchy update` vil ikke kjøre dem igjen. Så hvis du oppdaterer igjen etter en gjenoppretting og noe en tidligere oppdatering hadde satt opp, fortsatt mangler, er det den sannsynlige årsaken.

## Øyeblikksbilder er ikke sikkerhetskopier

Øyeblikksbilder beskytter systemet, ikke arbeidet ditt. De inkluderer ikke hjemmekatalogen din, og de ligger på samme disk som alt annet, så de kan ikke bringe tilbake en fil du slettet, og de er borte hvis disken dør eller den bærbare PC-en blir stjålet. Omarchy sikkerhetskopierer ikke filene dine for deg. Du må velge en måte og sette den opp selv.

Tingene som er verdt å ta vare på, er alle i hjemmekatalogen din: dokumentene, bildene og prosjektene dine, innstillingene dine i `~/.config`, og nøklene dine i `~/.ssh`. Tre enkle måter å beholde en ekstra kopi på:

- **Synkroniser til skyen.** Installer Dropbox med _Installer > Tjeneste > Dropbox_ og oppbevar dokumentene dine i mappen dens. Se [kommersielle apper og tjenester](22-commercial-apps-services.md).
- **Kopier til en ekstern disk.** Koble den til og sjekk hvor den dukker opp i Filer. Hvis den monteres på `/run/media/$USER/Backup`, kjører du `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Senere kjøringer kopierer endrede filer og beholder filer du har slettet fra den bærbare PC-en. Bruk en kryptert disk hvis du kopierer sensitive filer som SSH-nøkler.
- **Kopier til en annen maskin.** Samme `rsync` fungerer over SSH: `rsync -a ~/Work/ nas:Work/`. For en mappe du vil ha speilet kontinuerlig mens du arbeider, se `rsw` i [skallfunksjoner](28-shell-functions.md).

Kode er tryggest når den er pushet til en git-remote. For hvilke innstillingsfiler som er dine å ta vare på, se [dotfiles](44-dotfiles.md).

Uansett hva du velger, dekker en sikkerhetskopi som ligger i samme bag som den bærbare PC-en, bare halvparten av det som kan gå galt.
