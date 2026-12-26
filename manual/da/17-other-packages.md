# Installation og fjernelse af software

Omarchy er bygget på Arch, som har en fantastisk rigdom af software, der er pakket og klar til at installere. Der findes to kilder: de officielle Arch-repositories og Arch User Repository (AUR), hvor fællesskabet pakker næsten alt andet.

Alt går gennem Omarchy-menuen (`Super + Space`):

| Du vil | Menu | Terminal |
| --- | --- | --- |
| Installere en officiel pakke | _Installer > Pakke_ | `omarchy pkg add [package]` |
| Installere fra AUR | _Installer > AUR_ | |
| Fjerne en pakke | _Fjern > Pakke_ | `omarchy pkg drop [package]` |

Hver menupost åbner en liste over pakker og filtrerer den med fuzzy-søgning, mens du skriver. Hvis du vil fjerne en app, du kan se i app-oversigten, findes der en hurtigere måde: se [afinstallation af en app](#uninstalling-an-app). Når du fjerner en pakke, fjerner du også de systemomfattende konfigurationsfiler, den installerede, og alle automatisk installerede afhængigheder, som ingen anden pakke har brug for. Dine egne indstillinger til den i din hjemmemappe bliver liggende.

Husk bare, at AUR ikke bliver kontrolleret af Arch-holdet. Det er ligesom RubyGems eller npm. Alle kan uploade.

Menuen _Installer_ har også installationsprogrammer med ét klik til de almindelige valg, sat op til at passe til Omarchy: se [browsere](18-browsers.md), [udviklingsværktøjer](31-development-tools.md), [AI](32-ai.md), [kommercielle apps og tjenester](22-commercial-apps-services.md), [web-apps](19-web-apps.md) og [spil](23-gaming.md). Hvis du vil rydde ud i den software, Omarchy kom med, så se [FAQ'en](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy sætter ikke Flatpak op fra start, fordi næsten alt allerede findes som en Arch- eller AUR-pakke, og de holdes aktuelle af den samme opdatering som resten af systemet. Men nogle apps findes kun som en Flatpak, og det kræver kun én kommando at tilføje det:

```
omarchy install flatpak
```

Derefter virker `flatpak install`, ligesom det gør alle andre steder, og appene dukker op i Omarchy-menuen og i app-oversigten ved siden af alt andet. De bliver ikke berørt af Omarchys egne opdateringer, så kør selv `flatpak update` en gang imellem. NVIDIA GeForce NOW under _Installer > Spil_ kommer som en Flatpak og sætter dette op for dig.

## AppImages

En AppImage er en enkelt fil, som er hele appen. Der er ikke noget at installere: gør den eksekverbar, og kør den.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Hvis den brokker sig over FUSE, så kør den med `--appimage-extract-and-run` tilføjet, eller installer den del, den mangler, med `omarchy pkg add fuse2`.

Den kommer ikke til at være i Omarchy-menuen eller i app-oversigten, og den opdaterer sig selv eller slet ikke. Hvis den samme app findes i AUR, er det som regel den bedre vej.

## Afinstallation af en app

Den hurtigste måde at fjerne en app på er fra app-oversigten (`Super + Alt + Space`): højreklik på appen, eller markér den, og tryk på `Delete`. Det virker, uanset om den kom fra en pakke, en Flatpak eller er en af dine [web-apps](19-web-apps.md).

Det meste af det, du installerer via menuen _Installer_, har en tilsvarende post under _Fjern_, og _Fjern > Pakke_ klarer alt andet. Afinstallation af en app beder om din adgangskode og fortæller dig, når den er væk.
