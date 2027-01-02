# Systemsnapshots

Et snapshot er en gemt kopi af dit system, som du kan starte op i igen, når noget går i stykker. Omarchy tager automatisk ét før hver opdatering, så en dårlig opdatering aldrig er mere end en genstart væk fra at blive fortrudt. Du kan tage dit eget når som helst med `omarchy snapshot create`.

Et snapshot dækker systemet, ikke dine egne filer. Det bringer rodfilsystemet tilbage, som er der, hvor operativsystemet og dets pakker bor, men ikke `/home`. Så det er løsningen på en ødelagt systemopdatering, og ikke en måde at genskabe mistede personlige filer på. Til dem har du brug for din egen sikkerhedskopi: se [snapshots er ikke sikkerhedskopier](#snapshots-are-not-backups).

## Hvilken bootloader har du?

Bootloaderen er det lille program, der starter Omarchy, når maskinen tænder, og det er også der, snapshots bliver vist ved opstart. Omarchy bruger en af to, og trinnene er forskellige. Kør `omarchy boot backend` for at se, hvilken du har:

| Den udskriver | Du har | Findes på |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Nye UEFI-installationer |
| `limine` | Limine | Ældre installationer, BIOS-maskiner og Intel Macs |

## Med systemd-boot

1. **Start snapshotet.** Vælg _System > Snapshots_ i Omarchy-menuen (`Super + Space`), og vælg det snapshot, du gerne vil starte op i. Maskinen genstarter én gang i det. Hvis systemet ikke vil starte langt nok til det, skal du holde `Space` nede, mens maskinen starter, for at se opstartsmenuen, hvor hvert snapshot står med det nyeste først sammen med dets Omarchy-version og dato.
2. **Prøv det af.** Et snapshot starter med et midlertidigt lag ovenpå, så du kan bruge det som normalt, men alt, hvad du ændrer, er væk ved næste genstart.
3. **Gør det til dit system.** Klik på notifikationen, der dukker op, når du logger ind, vælg _System > Snapshots > Gendan dette snapshot_, eller kør `omarchy snapshot restore`. Gendannelsen sker, mens maskinen genstarter.

Systemet, som det var før gendannelsen, bliver i opstartsmenuen som _Before restore_, og `omarchy snapshot restore backup` sætter det tilbage.

Fra terminalen:

| Kommando | Hvad den gør |
| --- | --- |
| `omarchy snapshot list` | Viser de snapshots, du kan starte op i |
| `omarchy snapshot boot 12` | Genstarter én gang i snapshot 12 |
| `omarchy snapshot restore 12` | Gør snapshot 12 til systemet ved næste genstart |
| `omarchy snapshot restore --cancel` | Fortryder, før den genstart sker |

## Med Limine

1. **Åbn opstartsmenuen.** Den er skjult som standard, så tryk på en vilkårlig tast, så snart Limine starter, for at få den frem.
2. **Start snapshotet.** Vælg det snapshot, du gerne vil starte op i, ud fra dato og version. Versionen af Omarchy på tidspunktet for snapshotet bliver vist i nederste venstre hjørne.

   ![Limine-opstartsmenuen med en liste over daterede snapshots under Omarchy](images/snapshots-bootloader.webp)

3. **Gør det til dit system.** Når du er logget ind, dukker der en notifikation op, der fortæller dig, at du er i et snapshot, du kan starte op i. Klik på den for at starte gendannelsen, eller kør `omarchy snapshot restore`.

   ![En notifikation, der siger, at du er i et snapshot, og at du bør gendanne det, før du genstarter](images/snapshots-restore.webp)

En Limine-installation flytter til systemd-boot, når du kører _Opsætning > Sikkerhed > Secure Boot_ (se [Secure Boot](49-security.md#secure-boot)). Den flytning kan ikke fortrydes og sletter de snapshots, der blev taget før den, så sørg først for, at du ikke har brug for nogen af dem.

## Hvad en gendannelse ikke rører ved

Fordi `/home` ikke bliver rullet tilbage, kan to ting overraske dig efter en gendannelse:

- **Din `~/.config`-mappe bevares, som den er.** Hvis du ruller tilbage til en tidligere version af et bibliotek eller et program, der gemmer sine konfigurationsfiler i et nyere format, skal du selv rydde op i det.
- **Omarchys registrering af, hvilke migrationer der har kørt, bevares også.** Den bor i din hjemmemappe, så migrationer, der kørte, efter snapshotet blev taget, bliver ved med at være markeret som færdige, selv om de ændringer, de lavede i rodfilsystemet, er blevet rullet tilbage, og den næste `omarchy update` ikke vil køre dem igen. Så hvis du opdaterer igen efter en gendannelse, og noget, en tidligere opdatering havde sat op, stadig mangler, er det den sandsynlige forklaring.

## Snapshots er ikke sikkerhedskopier

Snapshots beskytter systemet, ikke dit arbejde. De omfatter ikke din hjemmemappe, og de bor på samme drev som alt andet, så de kan ikke bringe en fil tilbage, du har slettet, og de er væk, hvis drevet dør, eller den bærbare bliver stjålet. Omarchy sikkerhedskopierer ikke dine filer for dig. Du skal selv vælge en måde og sætte den op.

De ting, der er værd at beholde, er alle sammen i din hjemmemappe: dine dokumenter, billeder og projekter, dine indstillinger i `~/.config` og dine nøgler i `~/.ssh`. Tre nemme måder at beholde en ekstra kopi på:

- **Synkronisér til skyen.** Installér Dropbox med _Installér > Tjeneste > Dropbox_, og behold dine dokumenter i dens mappe. Se [kommercielle apps og tjenester](22-commercial-apps-services.md).
- **Kopiér til et eksternt drev.** Sæt det til, og tjek, hvor det dukker op i Files. Hvis det bliver monteret på `/run/media/$USER/Backup`, skal du køre `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Senere kørsler kopierer ændrede filer og beholder filer, du har slettet fra den bærbare. Brug et krypteret drev, hvis du kopierer følsomme filer såsom SSH-nøgler.
- **Kopiér til en anden maskine.** Den samme `rsync` virker over SSH: `rsync -a ~/Work/ nas:Work/`. Til en mappe, du gerne vil have spejlet løbende, mens du arbejder, se `rsw` i [shell-funktioner](28-shell-functions.md).

Kode er sikrest, når den er pushet til en git-remote. For hvilke indstillingsfiler der er dine at beholde, se [dotfiles](44-dotfiles.md).

Uanset hvad du vælger, dækker en sikkerhedskopi, der ligger i samme taske som den bærbare, kun halvdelen af det, der kan gå galt.
