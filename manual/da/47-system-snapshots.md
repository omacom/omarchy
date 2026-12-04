# Systemsnapshots

Vi opretter automatisk snapshots ved hver Omarchy-opdatering, men hvis du selv vil oprette et, kan du bruge `omarchy-snapshot create`.

Hvordan du starter og gendanner et snapshot afhænger af, hvilken bootloader din maskine starter med. Nye UEFI-installationer bruger systemd-boot; ældre installationer, BIOS-maskiner og Intel-Macs bruger Limine. `omarchy-boot-backend` fortæller dig, hvilken en du har. En ældre installation flytter til systemd-boot, når du kører _Setup > Security > Secure Boot_ (se [Secure Boot](48-security.md#secure-boot)). Det skifte kan ikke fortrydes og sletter de snapshots, der blev taget før det, så sørg for, at du ikke har brug for nogen af dem først.

## Med systemd-boot

Vælg _System > Snapshots_ i Omarchy-menuen, og vælg det snapshot, du vil starte i. Maskinen genstarter i det én gang. Eller hold Space nede, mens maskinen starter, for at se bootmenuen, hvor hvert snapshot står opført med det nyeste først sammen med dets Omarchy-version og dato.

Et snapshot starter med et midlertidigt lag ovenpå, så du kan bruge det som normalt, men alt, hvad du ændrer, er væk ved næste genstart. For at beholde det skal du gøre det til dit system: klik på den notifikation, der vises, når du logger ind, vælg _System > Snapshots > Restore This Snapshot_, eller kør `omarchy-snapshot restore`. Gendannelsen sker, mens maskinen genstarter. Systemet, som det var før, forbliver i bootmenuen som _Before restore_, og `omarchy-snapshot restore backup` sætter det tilbage.

Fra terminalen:

- `omarchy-snapshot list` viser de snapshots, du kan starte;
- `omarchy-snapshot boot 12` genstarter i snapshot 12 én gang;
- `omarchy-snapshot restore 12` gør snapshot 12 til systemet ved næste genstart, og `omarchy-snapshot restore --cancel` lader dig ombestemme dig før den genstart.

## Med Limine

For at starte og gendanne et snapshot vælger du det fra Limine-bootloaderen. Bootmenuen er som standard skjult, så tryk på en vilkårlig tast, så snart Limine starter, for at få den frem.

Fra den skærm vælger du det snapshot, du vil starte i, ud fra dato og version. Versionen af Omarchy på tidspunktet for snapshottet kan ses i nederste venstre hjørne.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Når du kommer ind, dukker der en notifikation op, der fortæller dig, at du er i et startbart snapshot, og hvis du klikker på den, starter gendannelsesprocessen. Alternativt kan du bruge `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Hvad en gendannelse dækker

En gendannelse bringer dit root-filsystem tilbage, men ikke dit `/home`. Så det virker til at fortryde en ødelagt systemopdatering, men ikke til at genskabe mistede personlige filer.

Det betyder også, at din `~/.config`-mappe bevares, som den er. Så hvis du ruller tilbage til en tidligere version af et bibliotek eller en applikation, der gemmer konfigurationsfiler i et nyt format, må du selv få styr på det.

Det samme gælder for Omarchys egen oversigt over, hvilke migreringer der allerede er kørt: den ligger i din hjemmemappe, så den overlever gendannelsen. Migreringer, der kørte efter snapshottet blev taget, forbliver markeret som færdige, selvom de ændringer, de lavede i root-filsystemet, er blevet rullet tilbage, og næste `omarchy update` kører dem ikke igen. Så hvis du opdaterer igen efter en gendannelse, og noget, en tidligere opdatering havde sat op, stadig mangler, er det den sandsynlige årsag.
