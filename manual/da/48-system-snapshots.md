# Systemsnapshots

Et snapshot er en gemt kopi af dit system, som du kan starte op i igen, når noget går i stykker. Omarchy tager automatisk et før hver opdatering, så en dårlig opdatering aldrig er mere end en genstart væk fra at blive fortrudt. Du kan tage dit eget når som helst med `omarchy snapshot create`.

Et snapshot dækker systemet, ikke dine egne filer. Det bringer rodfilsystemet tilbage, som er det sted, hvor operativsystemet og dets pakker ligger, men ikke `/home`. Så det er løsningen på en ødelagt systemopdatering og ikke en måde at gendanne mistede personlige filer på. Til dem har du brug for din egen sikkerhedskopi: se [snapshots er ikke sikkerhedskopier](#snapshots-are-not-backups).

## Hvilken bootloader har du?

Bootloaderen er det lille program, der starter Omarchy, når maskinen tænder, og det er også der, snapshots vises ved opstart. Omarchy bruger en af to, og trinene er forskellige. Kør `omarchy boot backend` for at se, hvilken du har:

| Den udskriver | Du har | Findes på |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nye UEFI-installationer |
| `limine` | Limine | Ældre installationer, BIOS-maskiner og Intel-Macs |

## Med systemd-boot

1. **Start snapshotet.** Vælg _System > Snapshots_ i Omarchy-menuen (`Super + Space`), og vælg det snapshot, du gerne vil starte op i. Maskinen genstarter i det én gang. Hvis systemet ikke kan starte langt nok til det, skal du holde `Space` nede, mens maskinen starter, for at se opstartsmenuen, hvor hvert snapshot er angivet med det nyeste først sammen med dets Omarchy-version og dato.
2. **Prøv det.** Et snapshot starter med et midlertidigt lag ovenpå, så du kan bruge det som normalt, men alt, hvad du ændrer, er væk ved næste genstart.
3. **Gør det til dit system.** Klik på den notifikation, der vises, når du logger ind, vælg _System > Snapshots > Restore This Snapshot_, eller kør `omarchy snapshot restore`. Genoprettelsen sker, mens maskinen genstarter.

Systemet, som det var før genoprettelsen, bliver i opstartsmenuen som _Before restore_, og `omarchy snapshot restore backup` sætter det tilbage.

Fra terminalen:

| Command | What it does |
| --- | --- |
| `omarchy snapshot list` | Viser de snapshots, du kan starte fra |
| `omarchy snapshot boot 12` | Genstarter i snapshot 12 én gang |
| `omarchy snapshot restore 12` | Gør snapshot 12 til systemet ved næste genstart |
| `omarchy snapshot restore --cancel` | Fortryd dit valg før den genstart |

## Med Limine

1. **Åbn opstartsmenuen.** Den er skjult som standard, så tryk på en vilkårlig tast, så snart Limine starter, for at få den frem.
2. **Start snapshotet.** Vælg det snapshot, du gerne vil starte op i, ud fra datoen og versionen. Versionen af Omarchy på tidspunktet for snapshotet vises i nederste venstre hjørne.

![Limine-opstartsmenuen med en liste over daterede snapshots under Omarchy](images/snapshots-bootloader.webp)

3. **Gør det til dit system.** Når du er logget ind, vises der en notifikation, der fortæller dig, at du er i et startbart snapshot. Klik på den for at starte genoprettelsen, eller kør `omarchy snapshot restore`.

![En notifikation, der siger, at du er i et snapshot og bør genoprette det, før du genstarter](images/snapshots-restore.webp)

En Limine-installation flytter til systemd-boot, når du kører _Setup > Security > Secure Boot_ (se [Secure Boot](49-security.md#secure-boot)). Den flytning kan ikke fortrydes og sletter de snapshots, der blev taget før den, så sørg først for, at du ikke har brug for nogen af dem.

## Hvad en genoprettelse ikke rører ved

Fordi `/home` ikke rulles tilbage, kan to ting overraske dig efter en genoprettelse:

- **Din mappe `~/.config` bevares, som den er.** Hvis du ruller tilbage til en tidligere version af et bibliotek eller et program, der gemmer sine konfigurationsfiler i et nyere format, skal du selv ordne det manuelt.
- **Omarchys registrering af, hvilke migreringer der har kørt, bevares også.** Den ligger i din hjemmemappe, så migreringer, der kørte, efter snapshotet blev taget, forbliver markeret som udført, selv om de ændringer, de foretog i rodfilsystemet, er blevet rullet tilbage, og næste `omarchy update` vil ikke køre dem igen. Så hvis du opdaterer igen efter en genoprettelse, og noget, som en tidligere opdatering havde sat op, stadig mangler, er det den sandsynlige årsag.

## Snapshots er ikke sikkerhedskopier

Snapshots beskytter systemet, ikke dit arbejde. De omfatter ikke din hjemmemappe, og de ligger på samme drev som alt andet, så de kan ikke bringe en fil tilbage, som du har slettet, og de er væk, hvis drevet dør, eller den bærbare bliver stjålet. Omarchy sikkerhedskopierer ikke dine filer for dig. Du skal vælge en metode og sætte den op.

De ting, der er værd at beholde, ligger alle i din hjemmemappe: dine dokumenter, billeder og projekter, dine indstillinger i `~/.config` og dine nøgler i `~/.ssh`. Tre nemme måder at beholde en ekstra kopi på:

- **Synkroniser til skyen.** Installer Dropbox med _Install > Service > Dropbox_, og opbevar dine dokumenter i dens mappe. Se [kommercielle apps og tjenester](22-commercial-apps-services.md).
- **Kopier til et eksternt drev.** Sæt det i, og se, hvor det vises i Files. Hvis det monteres på `/run/media/$USER/Backup`, skal du køre `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Senere kørsler kopierer ændrede filer og beholder filer, du har slettet fra den bærbare. Brug et krypteret drev, hvis du kopierer følsomme filer som SSH-nøgler.
- **Kopier til en anden maskine.** Samme `rsync` virker over SSH: `rsync -a ~/Work/ nas:Work/`. For en mappe, du vil have spejlet løbende, mens du arbejder, se `rsw` i [shellfunktioner](28-shell-functions.md).

Kode er sikrest, når den er pushet til et git-remote. For hvilke indstillingsfiler der er dine at beholde, se [dotfiles](44-dotfiles.md).

Uanset hvad du vælger, dækker en sikkerhedskopi, der ligger i samme taske som den bærbare, kun halvdelen af det, der kan gå galt.
