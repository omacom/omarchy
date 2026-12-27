# Windows VM

Når der er et Windows-program, du absolut må have, som Microsoft Office, kan du køre Windows 11 i en virtuel maskine (VM) direkte på dit Omarchy-skrivebord. Den er beregnet til almindelige programmer: der er ingen GPU-passthrough, så den er ikke egnet til gaming eller videoredigering. Den er tilgængelig på x86_64- og aarch64-maskiner (installation af Windows 11 on Arm på aarch64, herunder Apple Silicon Macs, der kører Omarchy).

## Installation

Før du går i gang, skal du tjekke to ting:

- **Virtualisering.** Din maskine skal bruge KVM, virtualiseringen indbygget i Linux, som de fleste maskiner understøtter. På x86_64 er den nogle gange slået fra i BIOS; på aarch64 skal Linux starte med adgang til hypervisor-tilstand (EL2). Installationsprogrammet fortæller dig, hvis KVM ikke er tilgængelig.
- **Diskplads.** Du skal bruge det, du giver til Windows, plus ca. 10GB til selve imaget.

Sådan gør du:

1. Vælg _Install > Windows_ i Omarchy-menuen (`Super + Space`).
2. Besvar, hvor meget RAM, hvor mange CPU-kerner og hvor meget diskplads du vil give den (64GB eller mere er det fornuftige minimum).
3. Vælg et Windows-brugernavn og en adgangskode. Lader du dem stå tomme, får du `docker` / `admin`.
4. Vent på downloadet. 10-15 minutter er normalt, og du kan følge fremskridtene i browseren på `http://127.0.0.1:8006`. Browseren beder om det samme brugernavn og den samme adgangskode, før konsollen åbnes.

![Et Windows-skrivebord med Outlook åben, der kører i et vindue på Omarchy](images/windows-vm.webp)

## Sådan bruger du den

Når den er installeret, skal du starte _Windows_ fra Omarchy-menuen (`Super + Space`). Det starter VM'en, hvis den ikke allerede kører, og forbinder dig til den i fuld skærm via RDP, Windows' egen fjernskrivebordsprotokol. Giv den 15-30 sekunder ved en kold start.

Sessionen medtager lyd, din mikrofon og et delt udklipsholder, så det bare virker at kopiere tekst mellem Linux og Windows. Opløsningen følger dit vindue, og Omarchy sender din skærmskalering igennem, så det ikke bliver et sløret rod på en HiDPI-skærm.

Når du lukker vinduet, lukker VM'en automatisk ned. Hvis du hellere vil lade den køre, f.eks. fordi du har noget kørende derinde, skal du i stedet starte den med `omarchy windows vm launch --keep-alive`.

Resten af styringen findes på den samme kommando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Deling af filer

Mappen `~/Windows` i din hjemmemappe deles automatisk med VM'en. Læg filer der, hvis du vil have dem tilgængelige for Windows. VM'ens egen virtuelle disk ligger i `~/.windows`.

Windows kan ikke nå noget andet på dit filsystem, så du er sikker mod alt ondsindet på Windows-siden. Intet på dit netværk kan heller nå Windows: dens porte svarer kun på localhost, og webkonsollen på port 8006 beder om Windows-brugernavnet og -adgangskoden, så en anden lokal konto ikke kan styre VM'en.

Begge mapper kan være symlinks til mapper, du ejer, hvilket er praktisk, når du vil have den virtuelle disk på et større drev. Installationsprogrammet måler ledig plads på det filsystem, der faktisk indeholder `~/.windows`. Hold de to som adskilte mapper, og læg ikke den ene indeni den anden: fjernelse tømmer diskmappen og beholder den delte mappe, og Omarchy nægter at fjerne noget, hvis det ikke kan kende de to fra hinanden.

## Licensering

Den installerede version er Windows 11 Pro, ikke aktiveret. Du skal bruge din egen licensnøgle for at bruge de låste funktioner.

Hvis denne computer blev leveret med Windows, ligger OEM-nøglen stadig i firmwaren, selv efter du har installeret Omarchy. Udskriv den med `omarchy windows key`. Den nøgle er bundet til denne maskine. Den aktiverer Windows, der geninstalleres på denne hardware, men den aktiverer normalt ikke VM'en.

## Ændring eller fjernelse af den

Hvis du senere vil ændre ressourceallokeringen, skal du køre `omarchy windows vm install` i en terminal, hvilket omskriver VM'ens konfiguration ud fra dine svar.

VM'ens Docker Compose-fil ligger på `/var/lib/omarchy/windows/docker-compose.yml` og ejes af root, så en proces, der kører som dig, ikke kan omskrive den. Hvis du har brug for at redigere den manuelt (for eksempel for at montere en USB-enhed), skal du redigere den med `sudo` og se alle mulighederne på [Dockur Windows-projektet](https://github.com/dockur/windows).

For at slippe af med det hele skal du bruge _Remove > Windows_ i Omarchy-menuen. Det sletter VM'ens disk i `~/.windows` og alt installeret inde i Windows, så kopiér alt, du har brug for, ud af VM'en først. Din delte `~/Windows`-mappe lades i fred.
