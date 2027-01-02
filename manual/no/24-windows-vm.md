# Windows VM

Når det finnes et Windows-program du absolutt må ha, som Microsoft Office, kan du kjøre Windows 11 i en virtuell maskin (VM) rett på Omarchy-skrivebordet ditt. Den er ment for vanlige applikasjoner: det er ingen GPU-passthrough, så den egner seg ikke for spilling eller videoredigering. Den er tilgjengelig på x86_64- og aarch64-maskiner (installering av Windows 11 on Arm på aarch64, inkludert Apple Silicon Mac-er som kjører Omarchy).

## Installering

Før du begynner, sjekk to ting:

- **Virtualisering.** Maskinen din trenger KVM, virtualiseringen som er innebygd i Linux, som de fleste maskiner støtter. På x86_64 er den noen ganger slått av i BIOS; på aarch64 må Linux starte opp med tilgang til hypervisor-modus (EL2). Installasjonsprogrammet vil si fra hvis KVM ikke er tilgjengelig.
- **Diskplass.** Du trenger det du gir til Windows, pluss omtrent 10GB til selve imaget.

Deretter:

1. Velg _Install > Windows_ fra Omarchy-menyen (`Super + Space`).
2. Svar på hvor mye RAM, hvor mange CPU-kjerner og hvor mye disk du vil gi den (64GB eller mer er et fornuftig minimum).
3. Velg et Windows-brukernavn og passord. Lar du dem stå tomme, får du `docker` / `admin`.
4. Vent på nedlastingen. 10-15 minutter er normalt, og du kan følge fremdriften i nettleseren på `http://127.0.0.1:8006`. Nettleseren ber om samme brukernavn og passord før den åpner konsollen.

![Et Windows-skrivebord med Outlook åpent, som kjører i et vindu på Omarchy](images/windows-vm.webp)

## Bruk

Når den er installert, start _Windows_ fra Omarchy-menyen (`Super + Space`). Det starter VM-en hvis den ikke allerede kjører, og kobler deg til den i fullskjerm over RDP, Windows' egen protokoll for eksternt skrivebord. Gi den 15-30 sekunder ved kaldstart.

Økten tar med lyd, mikrofonen din og en delt utklippstavle, så kopiering av tekst mellom Linux og Windows bare fungerer. Oppløsningen følger vinduet ditt, og Omarchy sender skjermskaleringen din videre, så det ikke blir et uskarpt rot på en HiDPI-skjerm.

Når du lukker vinduet, slår VM-en seg av automatisk. Hvis du heller vil la den kjøre, si at du har noe som jobber videre der inne, start den med `omarchy windows vm launch --keep-alive` i stedet.

Resten av kontrollene er på samme kommando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Deling av filer

Katalogen `~/Windows` i hjemmekatalogen din deles automatisk med VM-en. Legg filer der hvis du vil at de skal være tilgjengelige for Windows. VM-ens egen virtuelle disk ligger i `~/.windows`.

Windows kan ikke nå noe annet på filsystemet ditt, så du er trygg mot alt ekkelt på Windows-siden. Ingenting på nettverket ditt kan nå Windows heller: portene svarer bare på localhost, og webkonsollen på port 8006 ber om Windows-brukernavnet og passordet, så en annen lokal konto ikke kan styre VM-en.

Begge mappene kan være symlenker til kataloger du eier, noe som er praktisk når du vil ha den virtuelle disken på en større stasjon. Installasjonsprogrammet måler ledig plass på filsystemet som faktisk holder `~/.windows`. Hold de to som separate kataloger, og ikke legg den ene inni den andre: fjerning tømmer diskkatalogen og beholder den delte, og Omarchy nekter å fjerne noe hvis den ikke kan skille de to fra hverandre.

## Lisensiering

Versjonen som installeres, er Windows 11 Pro, ikke aktivert. Du trenger din egen lisensnøkkel for å bruke funksjonene som krever lisens.

Hvis denne datamaskinen ble levert med Windows, ligger OEM-nøkkelen fortsatt i fastvaren selv etter at du har installert Omarchy. Skriv den ut med `omarchy windows key`. Den nøkkelen er bundet til denne maskinen. Den vil aktivere Windows som installeres på nytt på denne maskinvaren, men den vil vanligvis ikke aktivere VM-en.

## Endre eller fjerne den

For å endre ressurstildelingen senere, kjør `omarchy windows vm install` i en terminal, som skriver VM-ens konfigurasjon på nytt ut fra svarene dine.

VM-ens Docker Compose-fil ligger på `/var/lib/omarchy/windows/docker-compose.yml` og eies av root, så en prosess som kjører som deg, kan ikke skrive den på nytt. Hvis du må redigere den manuelt (for eksempel for å montere en USB-enhet), rediger den med `sudo` og se alle alternativene på [Dockur Windows-prosjektet](https://github.com/dockur/windows).

For å bli kvitt hele greia, bruk _Remove > Windows_ fra Omarchy-menyen. Det sletter VM-ens disk i `~/.windows` og alt som er installert inne i Windows, så kopier alt du trenger, ut av VM-en først. Den delte `~/Windows`-mappen din får være i fred.
